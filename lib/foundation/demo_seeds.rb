# frozen_string_literal: true

module Foundation
  # Optional demo catalog rows (SPEC M10.3).
  #
  # The application boots and serves every page with an empty database, so no
  # seed is ever required. These rows exist only to make the storefront and
  # checkout walkable on a developer machine or in a hosted preview, and they
  # are refused everywhere else — a production deployment must never find
  # invented products in its catalog.
  module DemoSeeds
    PRODUCTS = [
      {
        slug: "orions-belt-star-map", sku: "STAR-ORION", name: "Orion's Belt Star Map",
        description: "A hand-drawn chart of Orion and the winter sky around it, inked on deep blue paper and delivered as a print-ready PDF.",
        price_cents: 800, position: 0, inventory_quantity: 250
      },
      {
        slug: "north-circumpolar-map", sku: "STAR-CIRCUMPOLAR", name: "North Circumpolar Map",
        description: "Polaris and the never-setting stars of the far north — Cassiopeia, Draco, Ursa Major — in one folded chart.",
        price_cents: 600, position: 1, inventory_quantity: 200
      },
      {
        slug: "summer-triangle-map", sku: "STAR-TRIANGLE", name: "The Summer Triangle",
        description: "Vega, Deneb, and Altair traced in ink, with the Milky Way's band drawn faintly behind the constellation lines.",
        price_cents: 1000, position: 2, inventory_quantity: 150
      }
    ].freeze

    # Development or a hosted preview only. Preview runs in the production
    # Rails environment, so the preview flag — not RAILS_ENV alone — is what
    # separates a disposable demo from a real deployment.
    def self.permitted?(rails_env: Rails.env, preview: Foundation.preview?)
      rails_env.development? || preview
    end

    def self.run!(io: $stdout)
      unless permitted?
        io.puts("Skipping demo seeds: they are limited to development and hosted previews.")
        return 0
      end

      unless Foundation.storefront_enabled?
        io.puts("Skipping demo seeds: the storefront is disabled in config/foundation.yml.")
        return 0
      end

      created = seed_products!
      io.puts("Demo catalog ready: #{PRODUCTS.length} products (#{created} created).")
      created
    end

    # Upserts by slug so repeated runs converge on the same catalog instead of
    # duplicating rows.
    def self.seed_products!
      created = 0

      PRODUCTS.each do |attributes|
        product = Foundation::Storefront::Product.find_or_initialize_by(slug: attributes[:slug])
        created += 1 if product.new_record?
        product.update!(attributes)
      end

      created
    end
  end
end
