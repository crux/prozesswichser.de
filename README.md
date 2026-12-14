# prozesswichser.de

People over process. Short answers to process myths, with sources, ready to paste into any thread.

The site is a static Hugo site. GitHub Actions builds it and deploys it to GitHub Pages on every push to `main`.

## Commands

Run `make` to see all targets.

| Target | What it does |
|---|---|
| `make run` | Serves the site with live reload on http://localhost:1313. |
| `make build` | Builds the site into `public/`. |
| `make test` | Builds into a temp folder and checks the result. CI runs it before every deploy. |
| `make clean` | Removes `public/` and Hugo's generated images. |
| `make dns-lookup` | Asks http.net's nameserver directly with `dig`. No API, no key. `DNS_SERVER=1.1.1.1 make dns-lookup` asks a public resolver instead. |
| `make dns-check` | Validates the DNS config offline. |
| `make dns-creds` | Read-only: checks the API key and lists the zones it can see. |
| `make dns-export` | Read-only: saves the live zone to `dns/x.zone-<time>.txt`, outside git. |
| `make dns-preview` | Shows what `make dns-push` would change in the live zone. |
| `make dns-push` | Applies the DNS config to the live zone at http.net. |

Requirements: Hugo, at the version in `.hugo-version`, and DNSControl for the DNS targets. On macOS: `brew install hugo dnscontrol`.

## Layout

```
content/en/          English pages. English is the default language and has no prefix: /safe/
content/de/          German pages, under /de/: /de/safe/
content/*/myths/     One file per myth. The slug in the front matter is the short address.
data/sources.yaml    Every source the site cites, with a checked date.
data/manifesto.yaml  The four Manifesto values, word for word, in both languages.
i18n/                Interface strings for both languages.
layouts/             Templates. The design is called "Plakat".
assets/css/main.css  The stylesheet.
assets/og/           Base image and font for the link-preview cards.
static/fonts/        Self-hosted web fonts (SIL Open Font License, see the OFL files).
dns/                 DNS as code for DNSControl.
scripts/             The scripts behind the Makefile targets.
```

## Add a myth

1. Create `content/en/myths/<slug>.md`. Copy an existing myth for the front matter.
2. Set `title` (the claim), `slug` (the short address), `reply` (the short answer), `card` (the text on the preview card), `weight` (the order) and `sources` (ids from `data/sources.yaml`).
3. Write the argument in the body. Quote sources word for word. Put the source name in a `<cite>` line under each quote.
4. Add the German version as `content/de/myths/<slug>.md` with the same file name. A German page may also exist without an English twin.
5. Run `make test`.

A source id that is not in `data/sources.yaml` stops the build.

## Content rules

- Every claim links to its source. Every quote matches its source word for word, including punctuation.
- Quotes from English sources stay in English on German pages. Manifesto lines use the official German translation.
- The polemic targets frameworks, methods and the certification industry. It never targets a person.

## Link previews

Hugo draws a preview image (1200x630) for every page at build time. Myth pages show their address, the claim and the `card` text. The template is `layouts/_partials/og-image.html`.

## Tracking

The site counts visits with Umami. Umami sets no cookies. The tag is in production builds only and counts the live domain only. The website ID is in `hugo.toml`. It is public by design, because every page contains it.

To see which thread sends visitors, add a tag to the link when you paste it:

```
https://prozesswichser.de/safe/?ref=li-safe-thread
```

Umami reports the full address, including `?ref=`. Two events are also tracked:

- `source`: a click on a source link, with the source id.
- `copy-link`: a click on the "Copy link" button of a myth page.

## DNS

The zone is managed as code in `dns/dnsconfig.js`. DNSControl applies it through the http.net API. DNSControl owns the whole zone: a push deletes every record that is not in the file. Always run `make dns-preview` first.

The API key comes from the environment variable `HTTPNET_API_KEY`. The DNS script also reads it from a `.env` file in the repo root. Copy `.env.example` to `.env` and fill in the key. `.env` is not in git. Create the key in the http.net control panel with DNS rights only.

## Legal pages

The Impressum and the privacy page are in German only, at `/de/impressum/` and `/de/datenschutz/`. `make test` fails while they contain `[TODO ...]` placeholders, so CI cannot deploy the site without them.
