defmodule Corpus.Catalog.Orders.Dispatch.ParcelRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Orders.Dispatch.ParcelRegistry.Resource
  end
end

defmodule Corpus.Catalog.Orders.Dispatch.ParcelRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Orders.Dispatch.ParcelRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :record_hint, :string, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :receipt_hint, :string, public?: true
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
