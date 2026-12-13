defmodule Corpus.Pricing.Billing.Shared.ShipmentTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Pricing.Billing.Shared.ShipmentTracker.Resource
  end
end

defmodule Corpus.Pricing.Billing.Shared.ShipmentTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Pricing.Billing.Shared.ShipmentTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:shipment_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_shipment_key, action: :read, get_by: [:shipment_key]
    define :create_record, action: :create, args: [:shipment_key]
  end
end
