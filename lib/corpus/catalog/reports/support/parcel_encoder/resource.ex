defmodule Corpus.Catalog.Reports.Support.ParcelEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Reports.Support.ParcelEncoder.Resource
  end
end

defmodule Corpus.Catalog.Reports.Support.ParcelEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Reports.Support.ParcelEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :receipt_hint, :string, public?: true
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
