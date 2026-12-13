defmodule Corpus.Inventory.Dispatch.AddressCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Inventory.Dispatch.AddressCache.Resource
  end
end

defmodule Corpus.Inventory.Dispatch.AddressCache.Resource do
  use Ash.Resource,
    domain: Corpus.Inventory.Dispatch.AddressCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:address_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_address_key, action: :read, get_by: [:address_key]
    define :create_record, action: :create, args: [:address_key]
  end
end
