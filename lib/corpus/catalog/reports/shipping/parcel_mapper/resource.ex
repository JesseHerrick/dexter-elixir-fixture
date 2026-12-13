defmodule Corpus.Catalog.Reports.Shipping.ParcelMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Reports.Shipping.ParcelMapper.Resource
  end
end

defmodule Corpus.Catalog.Reports.Shipping.ParcelMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Reports.Shipping.ParcelMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
