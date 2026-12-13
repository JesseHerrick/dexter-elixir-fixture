defmodule Corpus.Catalog.Billing.Events.Regional.ShipmentReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Billing.Events.Regional.ShipmentReader.Resource
  end
end

defmodule Corpus.Catalog.Billing.Events.Regional.ShipmentReader.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Billing.Events.Regional.ShipmentReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
