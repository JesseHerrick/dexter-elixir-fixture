defmodule Corpus.Inventory.Billing.Analytics.ChargeMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Inventory.Billing.Analytics.ChargeMapper.Resource
  end
end

defmodule Corpus.Inventory.Billing.Analytics.ChargeMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Inventory.Billing.Analytics.ChargeMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
