defmodule Corpus.Shipping.Ledger.ShipmentHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Ledger.ShipmentHandler.Resource
  end
end

defmodule Corpus.Shipping.Ledger.ShipmentHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Ledger.ShipmentHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :item_hint, :string, public?: true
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
