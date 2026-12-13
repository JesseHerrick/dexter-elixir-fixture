defmodule Corpus.Inventory.Inventory.CartTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Inventory.Inventory.CartTracker.Resource
  end
end

defmodule Corpus.Inventory.Inventory.CartTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Inventory.Inventory.CartTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:cart_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_cart_key, action: :read, get_by: [:cart_key]
    define :create_record, action: :create, args: [:cart_key]
  end
end
