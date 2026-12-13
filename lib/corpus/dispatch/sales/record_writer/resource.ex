defmodule Corpus.Dispatch.Sales.RecordWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Sales.RecordWriter.Resource
  end
end

defmodule Corpus.Dispatch.Sales.RecordWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Sales.RecordWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :receipt_hint, :boolean, public?: true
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
