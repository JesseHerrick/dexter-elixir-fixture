defmodule Corpus.Catalog.Inventory.Payments.Internal.AddressValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Payments.Internal.AddressValidator.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Payments.Internal.AddressValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Inventory.Payments.Internal.AddressValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:address_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_address_key, action: :read, get_by: [:address_key]
    define :create_record, action: :create, args: [:address_key]
  end
end
