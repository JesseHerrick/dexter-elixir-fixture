defmodule Corpus.Catalog.Routing.Routing.RouteMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Routing.Routing.RouteMapper.Resource
  end
end

defmodule Corpus.Catalog.Routing.Routing.RouteMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Routing.Routing.RouteMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :cart_hint, :boolean, public?: true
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
