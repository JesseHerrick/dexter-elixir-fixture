defmodule Corpus.Payments.Payments.Operations.OrderHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Payments.Operations.OrderHandler.Resource
  end
end

defmodule Corpus.Payments.Payments.Operations.OrderHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Payments.Operations.OrderHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:order_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_order_key, action: :read, get_by: [:order_key]
    define :create_record, action: :create, args: [:order_key]
  end
end
