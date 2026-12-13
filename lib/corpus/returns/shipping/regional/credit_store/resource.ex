defmodule Corpus.Returns.Shipping.Regional.CreditStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Returns.Shipping.Regional.CreditStore.Resource
  end
end

defmodule Corpus.Returns.Shipping.Regional.CreditStore.Resource do
  use Ash.Resource,
    domain: Corpus.Returns.Shipping.Regional.CreditStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:credit_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_credit_key, action: :read, get_by: [:credit_key]
    define :create_record, action: :create, args: [:credit_key]
  end
end
