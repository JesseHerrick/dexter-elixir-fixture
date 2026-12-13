defmodule Corpus.Events.Returns.Operations.Analytics.ChargeTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Events.Returns.Operations.Analytics.ChargeTracker.Resource
  end
end

defmodule Corpus.Events.Returns.Operations.Analytics.ChargeTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Events.Returns.Operations.Analytics.ChargeTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :credit_hint, :string, public?: true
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
