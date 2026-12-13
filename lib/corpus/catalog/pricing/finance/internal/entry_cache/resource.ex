defmodule Corpus.Catalog.Pricing.Finance.Internal.EntryCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Pricing.Finance.Internal.EntryCache.Resource
  end
end

defmodule Corpus.Catalog.Pricing.Finance.Internal.EntryCache.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Pricing.Finance.Internal.EntryCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:entry_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_entry_key, action: :read, get_by: [:entry_key]
    define :create_record, action: :create, args: [:entry_key]
  end
end
