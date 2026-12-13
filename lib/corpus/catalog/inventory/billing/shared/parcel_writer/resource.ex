defmodule Corpus.Catalog.Inventory.Billing.Shared.ParcelWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Billing.Shared.ParcelWriter.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Billing.Shared.ParcelWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Inventory.Billing.Shared.ParcelWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :item_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :account_hint, :string, public?: true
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
