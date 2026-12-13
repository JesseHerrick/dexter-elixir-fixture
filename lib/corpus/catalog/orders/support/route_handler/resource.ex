defmodule Corpus.Catalog.Orders.Support.RouteHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Orders.Support.RouteHandler.Resource
  end
end

defmodule Corpus.Catalog.Orders.Support.RouteHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Orders.Support.RouteHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :claim_hint, :boolean, public?: true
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
