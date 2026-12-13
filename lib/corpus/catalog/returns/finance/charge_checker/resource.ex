defmodule Corpus.Catalog.Returns.Finance.ChargeChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Finance.ChargeChecker.Resource
  end
end

defmodule Corpus.Catalog.Returns.Finance.ChargeChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Finance.ChargeChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :order_hint, :boolean, public?: true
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
