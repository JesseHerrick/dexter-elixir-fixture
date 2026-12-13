defmodule Corpus.Catalog.Inventory.Finance.Operations.QuoteFilter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Finance.Operations.QuoteFilter.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Finance.Operations.QuoteFilter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Inventory.Finance.Operations.QuoteFilter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:quote_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_quote_key, action: :read, get_by: [:quote_key]
    define :create_record, action: :create, args: [:quote_key]
  end
end
