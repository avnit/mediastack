// The Worker named "mediastack" that Cloudflare Workers Builds deploys from
// this repository on every push.
//
// The stack itself runs in Docker on the host (full-download-vpn/,
// seperate-services/) and nothing in it depends on this Worker. Nothing from
// the repository is served: only this file is uploaded, and every request
// gets the same one-line answer.
export default {
  fetch() {
    return new Response("mediastack: nothing is served here.\n", {
      headers: {
        "content-type": "text/plain; charset=utf-8",
        "cache-control": "no-store",
        "x-robots-tag": "noindex",
      },
    });
  },
};
