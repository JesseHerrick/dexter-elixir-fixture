defmodule Corpus.Payments.Pricing.Operations.Archive.ShipmentCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Pricing.Operations.Archive.ShipmentCache.Resource
  end
end

defmodule Corpus.Payments.Pricing.Operations.Archive.ShipmentCache.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Pricing.Operations.Archive.ShipmentCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
