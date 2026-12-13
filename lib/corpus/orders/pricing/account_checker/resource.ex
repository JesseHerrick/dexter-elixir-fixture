defmodule Corpus.Orders.Pricing.AccountChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Pricing.AccountChecker.Resource
  end
end

defmodule Corpus.Orders.Pricing.AccountChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Pricing.AccountChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:account_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_account_key, action: :read, get_by: [:account_key]
    define :create_record, action: :create, args: [:account_key]
  end
end
