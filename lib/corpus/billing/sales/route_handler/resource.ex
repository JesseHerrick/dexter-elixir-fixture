defmodule Corpus.Billing.Sales.RouteHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Sales.RouteHandler.Resource
  end
end

defmodule Corpus.Billing.Sales.RouteHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Sales.RouteHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :string, public?: true
    attribute :record_hint, :string, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :quote_hint, :string, public?: true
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
