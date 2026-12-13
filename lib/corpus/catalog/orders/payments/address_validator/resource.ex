defmodule Corpus.Catalog.Orders.Payments.AddressValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Orders.Payments.AddressValidator.Resource
  end
end

defmodule Corpus.Catalog.Orders.Payments.AddressValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Orders.Payments.AddressValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :order_hint, :boolean, public?: true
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
