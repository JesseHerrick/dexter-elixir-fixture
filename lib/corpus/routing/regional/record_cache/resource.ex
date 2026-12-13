defmodule Corpus.Routing.Regional.RecordCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Regional.RecordCache.Resource
  end
end

defmodule Corpus.Routing.Regional.RecordCache.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Regional.RecordCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :shipment_hint, :boolean, public?: true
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
