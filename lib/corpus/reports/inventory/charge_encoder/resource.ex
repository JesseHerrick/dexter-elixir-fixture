defmodule Corpus.Reports.Inventory.ChargeEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Inventory.ChargeEncoder.Resource
  end
end

defmodule Corpus.Reports.Inventory.ChargeEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Inventory.ChargeEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:charge_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_charge_key, action: :read, get_by: [:charge_key]
    define :create_record, action: :create, args: [:charge_key]
  end
end
