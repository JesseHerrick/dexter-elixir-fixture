defmodule Corpus.Shipping.Shipping.ParcelChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Shipping.ParcelChecker.Resource
  end
end

defmodule Corpus.Shipping.Shipping.ParcelChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Shipping.ParcelChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
