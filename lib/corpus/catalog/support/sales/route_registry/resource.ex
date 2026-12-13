defmodule Corpus.Catalog.Support.Sales.RouteRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Support.Sales.RouteRegistry.Resource
  end
end

defmodule Corpus.Catalog.Support.Sales.RouteRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Support.Sales.RouteRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:route_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_route_key, action: :read, get_by: [:route_key]
    define :create_record, action: :create, args: [:route_key]
  end
end
