defmodule Corpus.Catalog.Inventory.Billing.OrderStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Billing.OrderStore.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Billing.OrderStore.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Inventory.Billing.OrderStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :address_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:order_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_order_key, action: :read, get_by: [:order_key]
    define :create_record, action: :create, args: [:order_key]
  end
end
