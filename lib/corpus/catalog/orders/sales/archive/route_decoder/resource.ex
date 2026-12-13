defmodule Corpus.Catalog.Orders.Sales.Archive.RouteDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Orders.Sales.Archive.RouteDecoder.Resource
  end
end

defmodule Corpus.Catalog.Orders.Sales.Archive.RouteDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Orders.Sales.Archive.RouteDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
