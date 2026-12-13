defmodule Corpus.Catalog.Reports.Billing.Operations.Operations.Analytics.Regional.ShipmentDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Reports.Billing.Operations.Operations.Analytics.Regional.ShipmentDecoder.Resource
  end
end

defmodule Corpus.Catalog.Reports.Billing.Operations.Operations.Analytics.Regional.ShipmentDecoder.Resource do
  use Ash.Resource,
    domain:
      Corpus.Catalog.Reports.Billing.Operations.Operations.Analytics.Regional.ShipmentDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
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
