defmodule Corpus.Ledger.Orders.AddressCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Orders.AddressCache.Resource
  end
end

defmodule Corpus.Ledger.Orders.AddressCache.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Orders.AddressCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :string, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
