defmodule Corpus.Catalog.Routing.Billing.ParcelBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Routing.Billing.ParcelBuilder.Resource
  end
end

defmodule Corpus.Catalog.Routing.Billing.ParcelBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Routing.Billing.ParcelBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :account_hint, :string, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :order_hint, :integer, public?: true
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
