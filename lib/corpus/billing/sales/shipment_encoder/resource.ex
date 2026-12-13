defmodule Corpus.Billing.Sales.ShipmentEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Sales.ShipmentEncoder.Resource
  end
end

defmodule Corpus.Billing.Sales.ShipmentEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Sales.ShipmentEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
