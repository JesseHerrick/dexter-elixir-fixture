defmodule Corpus.Catalog.Dispatch.RecordReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Dispatch.RecordReader.Resource
  end
end

defmodule Corpus.Catalog.Dispatch.RecordReader.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Dispatch.RecordReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :stock_hint, :string, public?: true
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
