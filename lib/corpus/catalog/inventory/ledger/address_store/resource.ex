defmodule Corpus.Catalog.Inventory.Ledger.AddressStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Ledger.AddressStore.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Ledger.AddressStore.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Inventory.Ledger.AddressStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :item_hint, :string, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:address_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_address_key, action: :read, get_by: [:address_key]
    define :create_record, action: :create, args: [:address_key]
  end
end
