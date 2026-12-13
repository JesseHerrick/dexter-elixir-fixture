defmodule Corpus.Catalog.Catalog.Shipping.ParcelAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Shipping.ParcelAdapter.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Shipping.ParcelAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Shipping.ParcelAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :record_hint, :string, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:parcel_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_parcel_key, action: :read, get_by: [:parcel_key]
    define :create_record, action: :create, args: [:parcel_key]
  end
end
