defmodule Corpus.Catalog.Inventory.Inventory.ParcelBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Inventory.ParcelBuilder.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Inventory.ParcelBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Inventory.Inventory.ParcelBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :string, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:parcel_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_parcel_key, action: :read, get_by: [:parcel_key]
    define :create_record, action: :create, args: [:parcel_key]
  end
end
