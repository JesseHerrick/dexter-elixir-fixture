defmodule Corpus.Catalog.Inventory.Reports.RoutePlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Reports.RoutePlanner.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Reports.RoutePlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Inventory.Reports.RoutePlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :shipment_hint, :integer, public?: true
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
