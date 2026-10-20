# Leaving Kentucky website

Public pages for https://leavingkentucky.remnantsecurity.com. They use the shared Remnant stylesheet. The only design change is `--accent: #E9811C`.

Pages: home, journey, availability, updates, privacy, and support. Support mail is iantrimble@remnantsecurity.com. There is no App Store download link and no announced price.

Preview locally:

```bash
python3 -m http.server 8768 --bind 127.0.0.1 --directory website
```

Publish with the Apple app website script (a public `itrimble/leavingkentucky-site` repo). Do not publish this into the main remnantsecurity.com site.

```bash
SRC="$PWD/website" SLUG=leavingkentucky /Users/ian/.grok/skills/apple-app-website/scripts/deploy.sh setup
SRC="$PWD/website" SLUG=leavingkentucky /Users/ian/.grok/skills/apple-app-website/scripts/deploy.sh publish --push
```

Namecheap still needs `CNAME leavingkentucky → itrimble.github.io` before the hostname answers. GitHub Pages must be enabled on the site repo.
