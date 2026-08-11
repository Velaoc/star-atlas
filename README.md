<!-- foundation:identity -->
# Star Atlas

Hand-drawn star maps as instant downloads.

- Site: https://example.com
- Support: support@example.com
<!-- /foundation:identity -->

A small digital shop built on Vela's Rails production foundation. Pick a
chart of the night sky, check out as a guest, and the map is yours to
download right away — no account required.

## What you get

- A Material Design 3 storefront, seeded with three hand-drawn star maps
  between $5 and $12.
- Guest-first checkout: an email is all it takes, and the receipt page is
  reachable through a signed, expiring access link. Signed-in owners see
  their own orders.
- Digital fulfillment only: each purchase unlocks the downloadable map.
- Stripe-ready payments, server-authoritative: prices come from the server,
  fulfillment happens only from a verified idempotent webhook, and no live
  or test keys live in this repository. In the hosted preview, checkout
  completes through the app's own local test simulator — no card data is
  entered or stored.
- Account linking via Google/GitHub OAuth, Devise email/password accounts
  with confirmation, and a Madmin orders dashboard for the operator.
- Terms of Service and Privacy Policy pages linked from the footer and
  signup.

## Stack

Rails 8.1 on Ruby 4.0, PostgreSQL, Propshaft + import maps + Hotwire, Solid
Queue / Cache / Cable, Tailwind CSS v4 compiled against Material Design 3
tokens, Devise, OmniAuth, Pay, and Madmin. No Node build step.

## Run it

```sh
bin/setup          # installs gems, prepares the database
bin/rails db:seed  # loads the demo catalog (dev/preview only)
bin/dev            # app server + Thruster
```

The demo catalog is limited to development and hosted previews on purpose —
a production deployment never finds invented products in its database.

## Demo deck

The Holodex preview wipes daily at 3AM Mexico City. The repository is the
keeper: fork it, set your own `APP_HOST`, SMTP, Stripe, and OAuth
environment values on your own server, and it runs the same app.

## License

MIT. The foundation this app was generated from is clean-room, MIT-licensed
Rails with no proprietary dependencies.
