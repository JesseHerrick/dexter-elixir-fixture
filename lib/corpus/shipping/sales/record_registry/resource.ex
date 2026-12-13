defmodule Corpus.Shipping.Sales.RecordRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Sales.RecordRegistry.Resource
  end
end

defmodule Corpus.Shipping.Sales.RecordRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Sales.RecordRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :item_hint, :string, public?: true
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
