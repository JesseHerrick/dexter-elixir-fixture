defmodule Corpus.Catalog.Operations.RecordDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Operations.RecordDecoder.Resource
  end
end

defmodule Corpus.Catalog.Operations.RecordDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Operations.RecordDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
