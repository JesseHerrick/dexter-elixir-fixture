defmodule Corpus.Catalog.Sales.Dispatch.Regional.Shared.RouteCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Sales.Dispatch.Regional.Shared.RouteCache.Resource
  end
end

defmodule Corpus.Catalog.Sales.Dispatch.Regional.Shared.RouteCache.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Sales.Dispatch.Regional.Shared.RouteCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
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
