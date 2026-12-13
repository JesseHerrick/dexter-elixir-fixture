defmodule Corpus.Billing.Billing.Analytics.Analytics.OrderRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Billing.Analytics.Analytics.OrderRouter.Resource
  end
end

defmodule Corpus.Billing.Billing.Analytics.Analytics.OrderRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Billing.Analytics.Analytics.OrderRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :record_hint, :string, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:order_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_order_key, action: :read, get_by: [:order_key]
    define :create_record, action: :create, args: [:order_key]
  end
end
