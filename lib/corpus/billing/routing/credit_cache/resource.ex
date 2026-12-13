defmodule Corpus.Billing.Routing.CreditCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Routing.CreditCache.Resource
  end
end

defmodule Corpus.Billing.Routing.CreditCache.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Routing.CreditCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :route_hint, :string, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :record_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
