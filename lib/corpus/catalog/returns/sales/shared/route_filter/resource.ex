defmodule Corpus.Catalog.Returns.Sales.Shared.RouteFilter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Sales.Shared.RouteFilter.Resource
  end
end

defmodule Corpus.Catalog.Returns.Sales.Shared.RouteFilter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Sales.Shared.RouteFilter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:route_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_route_key, action: :read, get_by: [:route_key]
    define :create_record, action: :create, args: [:route_key]
  end
end
