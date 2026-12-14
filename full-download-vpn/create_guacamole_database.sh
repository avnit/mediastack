#!/usr/bin/env bash
#
# create_guacamole_database.sh — create and initialise the Guacamole database,
# and (optionally) give Guacamole its own, non-superuser PostgreSQL role.
#
# Safe to re-run. On a deployment whose database already exists it skips the
# creation and only applies the role part, which is how an existing install
# moves Guacamole off the shared superuser:
#
#   1. add to .env:   GUACAMOLE_DB_USERNAME=mediastack-guacamole
#                     GUACAMOLE_DB_PASSWORD=<openssl rand -base64 36>
#   2. ./create_guacamole_database.sh
#   3. docker compose up -d guacamole
#
# Without those two variables Guacamole keeps using POSTGRESQL_USERNAME, the
# image's superuser, which can also read and rewrite the Authentik database.
#
set -e

POSTGRESQL_CONTAINER="postgresql"
ENV_FILE=".env"

# Check if .env exists
if [ ! -f "$ENV_FILE" ]; then
    echo "❌ Error: .env file not found in $(pwd)"
    exit 1
fi

# Read values from .env and clean them
GUACAMOLE_DATABASE=$(grep  -E '^GUACAMOLE_DATABASE='  "$ENV_FILE" | cut -d '=' -f2- | xargs | tr -d '\r')
POSTGRESQL_USERNAME=$(grep -E '^POSTGRESQL_USERNAME=' "$ENV_FILE" | cut -d '=' -f2- | xargs | tr -d '\r')
POSTGRESQL_PASSWORD=$(grep -E '^POSTGRESQL_PASSWORD=' "$ENV_FILE" | cut -d '=' -f2- | xargs | tr -d '\r')
GUACAMOLE_DB_USERNAME=$(grep -E '^GUACAMOLE_DB_USERNAME=' "$ENV_FILE" | cut -d '=' -f2- | xargs | tr -d '\r' || true)
GUACAMOLE_DB_PASSWORD=$(grep -E '^GUACAMOLE_DB_PASSWORD=' "$ENV_FILE" | cut -d '=' -f2- | xargs | tr -d '\r' || true)

# Passwords are never echoed: terminal output gets pasted into issues and, in
# this repository's history, committed.
echo "✅ Found the following variables / values:"
echo "   - GUACAMOLE_DATABASE=$GUACAMOLE_DATABASE"
echo "   - POSTGRESQL_USERNAME=$POSTGRESQL_USERNAME"
echo "   - POSTGRESQL_PASSWORD=$([ -n "$POSTGRESQL_PASSWORD" ] && echo '(set, not shown)' || echo '(empty)')"
echo "   - GUACAMOLE_DB_USERNAME=${GUACAMOLE_DB_USERNAME:-(not set - Guacamole uses the superuser)}"

# Validate required vars
MISSING_VARS=()
[ -z "$GUACAMOLE_DATABASE" ]  && MISSING_VARS+=("GUACAMOLE_DATABASE")
[ -z "$POSTGRESQL_USERNAME" ] && MISSING_VARS+=("POSTGRESQL_USERNAME")
[ -z "$POSTGRESQL_PASSWORD" ] && MISSING_VARS+=("POSTGRESQL_PASSWORD")

if [ ${#MISSING_VARS[@]} -ne 0 ]; then
    echo "❌ Error: The following required variables are missing or empty in $ENV_FILE:"
    for var in "${MISSING_VARS[@]}"; do
        echo "   - $var"
    done
    exit 1
fi

if [ -n "$GUACAMOLE_DB_USERNAME" ] && [ -z "$GUACAMOLE_DB_PASSWORD" ]; then
    echo "❌ Error: GUACAMOLE_DB_USERNAME is set but GUACAMOLE_DB_PASSWORD is empty in $ENV_FILE."
    exit 1
fi
if [ -n "$GUACAMOLE_DB_USERNAME" ] && [ "$GUACAMOLE_DB_USERNAME" = "$POSTGRESQL_USERNAME" ]; then
    echo "❌ Error: GUACAMOLE_DB_USERNAME must differ from POSTGRESQL_USERNAME (the superuser)."
    exit 1
fi

# Check if database exists
echo "🔍 Checking if database '$GUACAMOLE_DATABASE' already exists..."
if sudo docker exec -e PGPASSWORD="$POSTGRESQL_PASSWORD" "$POSTGRESQL_CONTAINER" \
    psql -U "$POSTGRESQL_USERNAME" -d postgres -tAc "SELECT 1 FROM pg_database WHERE datname = '$GUACAMOLE_DATABASE';" | grep -q 1; then
    echo "✅ Database '$GUACAMOLE_DATABASE' already exists. Skipping creation."
else
    # Create the database
    echo "📦 Creating database '$GUACAMOLE_DATABASE'..."
    sudo docker exec -e PGPASSWORD="$POSTGRESQL_PASSWORD" "$POSTGRESQL_CONTAINER" \
        psql -U "$POSTGRESQL_USERNAME" -d postgres -c "CREATE DATABASE \"$GUACAMOLE_DATABASE\";"

    # Initialise the schema
    echo "⚙️  Initialising Guacamole schema in '$GUACAMOLE_DATABASE'..."
    sudo docker run --rm guacamole/guacamole /opt/guacamole/bin/initdb.sh --postgresql | \
    sudo docker exec -e PGPASSWORD="$POSTGRESQL_PASSWORD" -i "$POSTGRESQL_CONTAINER" \
         psql -v ON_ERROR_STOP=1 -U "$POSTGRESQL_USERNAME" -d "$GUACAMOLE_DATABASE"
    echo "✅ Database '$GUACAMOLE_DATABASE' created and initialised successfully."
fi

# Guacamole's own role.
#
# The block that used to be here created POSTGRESQL_USERNAME "if it did not
# exist" and granted it privileges - but that is the superuser the script was
# already connected as, so it did nothing. This creates a separate login role
# that can read and write the Guacamole tables and nothing else: no superuser,
# no CREATEDB, no CREATEROLE, and no access to the Authentik database.
if [ -n "$GUACAMOLE_DB_USERNAME" ]; then
    echo "🔐 Ensuring role '$GUACAMOLE_DB_USERNAME' exists with access to '$GUACAMOLE_DATABASE' only..."
    # Role name and password go in as psql variables (:"role" / :'pass'), so
    # psql quotes them; nothing from .env is pasted into the SQL text.
    sudo docker exec -e PGPASSWORD="$POSTGRESQL_PASSWORD" -i "$POSTGRESQL_CONTAINER" \
        psql -v ON_ERROR_STOP=1 -v role="$GUACAMOLE_DB_USERNAME" -v pass="$GUACAMOLE_DB_PASSWORD" \
             -v db="$GUACAMOLE_DATABASE" -v authdb="$(grep -E '^AUTHENTIK_DATABASE=' "$ENV_FILE" | cut -d '=' -f2- | xargs | tr -d '\r')" \
             -U "$POSTGRESQL_USERNAME" -d "$GUACAMOLE_DATABASE" --quiet <<'EOF'
SELECT format('CREATE ROLE %I LOGIN', :'role')
 WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = :'role') \gexec

ALTER ROLE :"role" WITH LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION PASSWORD :'pass';

GRANT CONNECT ON DATABASE :"db" TO :"role";
GRANT USAGE ON SCHEMA public TO :"role";
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO :"role";
GRANT SELECT, USAGE ON ALL SEQUENCES IN SCHEMA public TO :"role";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO :"role";
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, SELECT ON SEQUENCES TO :"role";

-- PostgreSQL lets every role connect to every database by default (the
-- PUBLIC grant). Take that away for the Authentik database so the Guacamole
-- role cannot even open a session there.
SELECT format('REVOKE CONNECT ON DATABASE %I FROM PUBLIC', :'authdb')
 WHERE :'authdb' <> '' AND EXISTS (SELECT FROM pg_database WHERE datname = :'authdb') \gexec
EOF
    echo "✅ Role '$GUACAMOLE_DB_USERNAME' is ready. Recreate Guacamole to use it: docker compose up -d guacamole"
else
    echo "ℹ️  GUACAMOLE_DB_USERNAME is not set: Guacamole connects as the superuser '$POSTGRESQL_USERNAME'."
    echo "   See the header of this script to give it a role of its own."
fi

echo 
echo 
sudo docker exec postgresql psql -U "$POSTGRESQL_USERNAME" -l
echo 
