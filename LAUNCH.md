# Launch this site

The site is staged, not sold. It is public, carries `noindex, nofollow`, and a
CI gate fails the build if either the noindex tag or the "In development"
marker disappears.

## Before flipping

- The App Store record exists and the product page link works.
- The price is set and matches the page.
- The press kit, trailer, screenshots, and soundtrack preview are final.

## Flip to live

1. In `release-surfaces.toml`, change `lifecycle = "development"` to
   `lifecycle = "live"` and change the `markers` entry from `"In development"`
   to the live headline you use on the page.
2. Remove `<meta name="robots" content="noindex, nofollow">` from all six HTML
   pages, and replace `robots.txt` with an allow-all file.
3. Replace the "Availability" CTA and the in-development badge with the App
   Store link, and update `pricing.html` with the real price.
4. Commit and push. CI runs the surface gate: a live manifest with noindex, or
   a missing marker, fails until both sides agree.

## Reuse from the staged page

- `assets/hero-loop.mp4` and `assets/hero-loop-poster.jpg` are the launch hero.
  `assets/make-hero.sh` regenerates them from `journey.png`, `family.png`, and
  `route.png`, so a newer build only needs those three captures replaced.
- `assets/trailer/landscape.mp4`, `portrait.mp4`, and `square.mp4` are the
  launch teaser. `assets/trailer/trailer.toml` regenerates all three from the
  stored gameplay source and captures; change the end card from "In development"
  to the live store link at launch.
- The three screenshots and `assets/preview-road.mp3` are already approved for
  the page and social posts.

## Verify

- GitHub Actions `CI` is green.
- `curl -sI https://leavingkentucky.remnantsecurity.com/` shows the page, and
  the HTML no longer contains `noindex`.
- The App Store link opens the right product.
- The X thread is queued only after the live link exists.
