defmodule Corpus.Catalog.Returns.Ledger.Analytics.AddressEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Ledger.Analytics.AddressEncoder.Resource
  end
end

defmodule Corpus.Catalog.Returns.Ledger.Analytics.AddressEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Ledger.Analytics.AddressEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :receipt_hint, :boolean, public?: true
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
