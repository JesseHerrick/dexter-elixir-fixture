defmodule Corpus.Catalog.Pricing.Returns.AddressEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Pricing.Returns.AddressEncoder.Resource
  end
end

defmodule Corpus.Catalog.Pricing.Returns.AddressEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Pricing.Returns.AddressEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :route_hint, :string, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :record_hint, :string, public?: true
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
