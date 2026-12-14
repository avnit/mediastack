# Configure Authentik domain-level forward-auth for *.asbblog.com and bind it to
# the embedded outpost. Idempotent - safe to re-run.
#
# Run with:  docker exec -i authentik-worker ak shell < fix-authentik-outpost.py
#
# Who gets through: members of ONE group ("authentik Admins" unless you say
# otherwise). To use a different group, or to keep the old behaviour where any
# Authentik account passes:
#   docker exec -e FORWARD_AUTH_GROUP="Media Admins" -i authentik-worker ak shell < fix-authentik-outpost.py
#   docker exec -e FORWARD_AUTH_GROUP=""             -i authentik-worker ak shell < fix-authentik-outpost.py
# Bindings add up: a run with another group lets that group in as well. Remove
# one in the admin UI (Applications > asbblog Services > Policy / Group / User
# Bindings). The script refuses to bind a group that has no active member.
#
# Why: the embedded outpost is RUNNING (/outpost.goauthentik.io/ping -> 204) but has
# 0 providers and Authentik has 0 applications, so /outpost.goauthentik.io/auth/traefik
# returns 404 for every X-Forwarded-Host. That 404 is what made every router carrying
# authentik-forwardauth@file fail - the outpost was never broken, just unconfigured.
import os

from authentik.providers.proxy.models import ProxyProvider, ProxyMode
from authentik.core.models import Application, Group
from authentik.outposts.models import Outpost
from authentik.flows.models import Flow
from authentik.policies.models import PolicyBinding

DOMAIN = "asbblog.com"
AUTH_HOST = f"https://auth.{DOMAIN}"

# This single provider sits in front of every forward-auth host on the domain:
# Portainer, the Traefik dashboard, UniFi, n8n, Guacamole, the *arr apps ...
# With no binding on the application, EVERY Authentik account passes it, so an
# account created for one person to use one thing (or self-registered through
# an OIDC application) reaches all of them. Bind it to a group instead.
#
# Applications that people outside this group need should not rely on this
# provider: give them their own Application + OIDC provider (as Immich, Open
# WebUI and Vaultwarden already have) or a separate proxy provider.
ALLOWED_GROUP = os.environ.get("FORWARD_AUTH_GROUP", "authentik Admins")

defaults = dict(
    # forward_domain = ONE provider covers every *.asbblog.com host.
    mode=ProxyMode.FORWARD_DOMAIN,
    external_host=AUTH_HOST,
    cookie_domain=DOMAIN,
    authorization_flow=Flow.objects.get(slug="default-provider-authorization-implicit-consent"),
    authentication_flow=Flow.objects.get(slug="default-authentication-flow"),
    invalidation_flow=Flow.objects.get(slug="default-provider-invalidation-flow"),
)

prov, created = ProxyProvider.objects.update_or_create(
    name="asbblog forward-auth", defaults=defaults
)

# REQUIRED. Writing the model directly bypasses the API serializer hook that
# populates redirect_uris, leaving it empty. The outpost then sends the browser
# to /application/o/authorize/ with a redirect_uri that the provider does not
# recognise, and every protected host dies on "Redirect URI Error" instead of
# showing the login page. set_oauth_defaults() fills in the outpost callback.
prov.set_oauth_defaults()
prov.save()
prov.refresh_from_db()
print(f"PROVIDER   : {prov.name} ({'created' if created else 'updated'}) "
      f"mode={prov.mode} external_host={prov.external_host} cookie_domain={prov.cookie_domain}")
print(f"REDIRECTS  : {len(prov.redirect_uris)} uri(s) -> "
      f"{', '.join(r.url for r in prov.redirect_uris)}")
assert prov.redirect_uris, "redirect_uris empty - login would fail with Redirect URI Error"

app, created = Application.objects.update_or_create(
    slug="asbblog", defaults=dict(name="asbblog Services", provider=prov)
)
print(f"APPLICATION: {app.slug} ({'created' if created else 'updated'})")

if ALLOWED_GROUP:
    group = Group.objects.get(name=ALLOWED_GROUP)
    members = sorted(group.users.filter(is_active=True)
                     .exclude(username__startswith="ak-outpost-")
                     .values_list("username", flat=True))
    # Never bind to a group nobody is in: that would lock every user, including
    # you, out of every protected host at once.
    assert members, (f"group '{ALLOWED_GROUP}' has no active members - not binding. "
                     "Add yourself to it first, or pick another group with FORWARD_AUTH_GROUP.")
    binding, created = PolicyBinding.objects.update_or_create(
        target=app, group=group, defaults=dict(order=0, enabled=True, negate=False),
    )
    print(f"ACCESS     : group '{group.name}' ({'bound' if created else 'already bound'}) "
          f"members={members}")
else:
    count = PolicyBinding.objects.filter(target=app, enabled=True).count()
    print(f"ACCESS     : FORWARD_AUTH_GROUP is empty - no group bound by this script; "
          f"{count} existing binding(s) left as they are. "
          + ("With none, every Authentik account passes." if count == 0 else ""))

outpost = Outpost.objects.get(managed="goauthentik.io/outposts/embedded")
outpost.providers.add(prov)
outpost.save()
print(f"OUTPOST    : {outpost.name} now has {outpost.providers.count()} provider(s)")
