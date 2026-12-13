defmodule Corpus.Inventory.Events.Internal.Analytics.QuoteCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Inventory.Events.Internal.Analytics.QuoteCache.Resource
  end
end

defmodule Corpus.Inventory.Events.Internal.Analytics.QuoteCache.Resource do
  use Ash.Resource,
    domain: Corpus.Inventory.Events.Internal.Analytics.QuoteCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :route_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:quote_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_quote_key, action: :read, get_by: [:quote_key]
    define :create_record, action: :create, args: [:quote_key]
  end
end
