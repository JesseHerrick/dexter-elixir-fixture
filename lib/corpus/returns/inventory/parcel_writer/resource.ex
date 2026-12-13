defmodule Corpus.Returns.Inventory.ParcelWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Returns.Inventory.ParcelWriter.Resource
  end
end

defmodule Corpus.Returns.Inventory.ParcelWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Returns.Inventory.ParcelWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :address_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
