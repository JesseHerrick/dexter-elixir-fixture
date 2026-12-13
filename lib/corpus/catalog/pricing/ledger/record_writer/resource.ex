defmodule Corpus.Catalog.Pricing.Ledger.RecordWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Pricing.Ledger.RecordWriter.Resource
  end
end

defmodule Corpus.Catalog.Pricing.Ledger.RecordWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Pricing.Ledger.RecordWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:record_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_record_key, action: :read, get_by: [:record_key]
    define :create_record, action: :create, args: [:record_key]
  end
end
