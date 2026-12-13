defmodule Corpus.Dispatch.Finance.ChargeHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Finance.ChargeHandler.Resource
  end
end

defmodule Corpus.Dispatch.Finance.ChargeHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Finance.ChargeHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :route_hint, :string, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:charge_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_charge_key, action: :read, get_by: [:charge_key]
    define :create_record, action: :create, args: [:charge_key]
  end
end
