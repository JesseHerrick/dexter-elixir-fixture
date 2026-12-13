defmodule Corpus.Payments.Payments.ChargeMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Payments.ChargeMapper.Resource
  end
end

defmodule Corpus.Payments.Payments.ChargeMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Payments.ChargeMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :string, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :batch_hint, :integer, public?: true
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
