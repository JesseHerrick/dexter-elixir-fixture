defmodule Corpus.Orders.Sales.RouteCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Sales.RouteCache.Resource
  end
end

defmodule Corpus.Orders.Sales.RouteCache.Resource do
  use Ash.Resource, domain: Corpus.Orders.Sales.RouteCache.Domain, data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :route_hint, :string, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
