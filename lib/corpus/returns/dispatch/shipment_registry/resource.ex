defmodule Corpus.Returns.Dispatch.ShipmentRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Returns.Dispatch.ShipmentRegistry.Resource
  end
end

defmodule Corpus.Returns.Dispatch.ShipmentRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Returns.Dispatch.ShipmentRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :charge_hint, :boolean, public?: true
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
