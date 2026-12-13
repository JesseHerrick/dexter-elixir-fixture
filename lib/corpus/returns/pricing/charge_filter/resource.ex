defmodule Corpus.Returns.Pricing.ChargeFilter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Returns.Pricing.ChargeFilter.Resource
  end
end

defmodule Corpus.Returns.Pricing.ChargeFilter.Resource do
  use Ash.Resource,
    domain: Corpus.Returns.Pricing.ChargeFilter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :charge_hint, :integer, public?: true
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
