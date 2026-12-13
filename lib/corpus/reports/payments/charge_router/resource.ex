defmodule Corpus.Reports.Payments.ChargeRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Payments.ChargeRouter.Resource
  end
end

defmodule Corpus.Reports.Payments.ChargeRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Payments.ChargeRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :record_hint, :string, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :entry_hint, :string, public?: true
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
