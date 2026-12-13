defmodule Corpus.Catalog.Payments.Billing.ShipmentStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Billing.ShipmentStore.Resource
  end
end

defmodule Corpus.Catalog.Payments.Billing.ShipmentStore.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Billing.ShipmentStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :account_hint, :string, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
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
