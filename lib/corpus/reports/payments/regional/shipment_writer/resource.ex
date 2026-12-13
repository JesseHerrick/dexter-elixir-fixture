defmodule Corpus.Reports.Payments.Regional.ShipmentWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Payments.Regional.ShipmentWriter.Resource
  end
end

defmodule Corpus.Reports.Payments.Regional.ShipmentWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Payments.Regional.ShipmentWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :charge_hint, :integer, public?: true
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
