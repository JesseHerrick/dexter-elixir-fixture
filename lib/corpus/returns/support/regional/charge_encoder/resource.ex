defmodule Corpus.Returns.Support.Regional.ChargeEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Returns.Support.Regional.ChargeEncoder.Resource
  end
end

defmodule Corpus.Returns.Support.Regional.ChargeEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Returns.Support.Regional.ChargeEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :budget_hint, :string, public?: true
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
