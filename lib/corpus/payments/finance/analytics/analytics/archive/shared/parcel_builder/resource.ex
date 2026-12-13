defmodule Corpus.Payments.Finance.Analytics.Analytics.Archive.Shared.ParcelBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Finance.Analytics.Analytics.Archive.Shared.ParcelBuilder.Resource
  end
end

defmodule Corpus.Payments.Finance.Analytics.Analytics.Archive.Shared.ParcelBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Finance.Analytics.Analytics.Archive.Shared.ParcelBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :record_hint, :string, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :invoice_hint, :string, public?: true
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
