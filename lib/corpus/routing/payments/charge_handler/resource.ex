defmodule Corpus.Routing.Payments.ChargeHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Payments.ChargeHandler.Resource
  end
end

defmodule Corpus.Routing.Payments.ChargeHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Payments.ChargeHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :parcel_hint, :integer, public?: true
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
