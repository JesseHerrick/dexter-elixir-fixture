defmodule Corpus.Shipping.Inventory.Internal.RoutePlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Inventory.Internal.RoutePlanner.Resource
  end
end

defmodule Corpus.Shipping.Inventory.Internal.RoutePlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Inventory.Internal.RoutePlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :cart_hint, :boolean, public?: true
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
