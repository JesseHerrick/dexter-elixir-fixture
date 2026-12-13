defmodule Corpus.Catalog.Catalog.Orders.Archive.ShipmentFilter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Orders.Archive.ShipmentFilter.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Orders.Archive.ShipmentFilter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Orders.Archive.ShipmentFilter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:shipment_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_shipment_key, action: :read, get_by: [:shipment_key]
    define :create_record, action: :create, args: [:shipment_key]
  end
end
