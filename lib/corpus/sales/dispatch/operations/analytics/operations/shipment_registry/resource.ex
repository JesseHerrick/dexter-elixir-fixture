defmodule Corpus.Sales.Dispatch.Operations.Analytics.Operations.ShipmentRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Sales.Dispatch.Operations.Analytics.Operations.ShipmentRegistry.Resource
  end
end

defmodule Corpus.Sales.Dispatch.Operations.Analytics.Operations.ShipmentRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Sales.Dispatch.Operations.Analytics.Operations.ShipmentRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
