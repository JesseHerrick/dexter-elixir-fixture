defmodule Corpus.Ledger.Billing.ShipmentPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Billing.ShipmentPlanner.Resource
  end
end

defmodule Corpus.Ledger.Billing.ShipmentPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Billing.ShipmentPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:shipment_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_shipment_key, action: :read, get_by: [:shipment_key]
    define :create_record, action: :create, args: [:shipment_key]
  end
end
