defmodule Corpus.Catalog.Payments.Ledger.Internal.ParcelEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Ledger.Internal.ParcelEncoder.Resource
  end
end

defmodule Corpus.Catalog.Payments.Ledger.Internal.ParcelEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Ledger.Internal.ParcelEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :string, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
