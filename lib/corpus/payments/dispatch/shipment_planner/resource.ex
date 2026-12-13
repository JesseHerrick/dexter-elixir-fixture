defmodule Corpus.Payments.Dispatch.ShipmentPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Dispatch.ShipmentPlanner.Resource
  end
end

defmodule Corpus.Payments.Dispatch.ShipmentPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Dispatch.ShipmentPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :invoice_hint, :boolean, public?: true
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
