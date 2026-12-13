defmodule Corpus.Shipping.Catalog.AddressHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Catalog.AddressHandler.Resource
  end
end

defmodule Corpus.Shipping.Catalog.AddressHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Catalog.AddressHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :ticket_hint, :boolean, public?: true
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
