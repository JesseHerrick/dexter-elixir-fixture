defmodule Corpus.Catalog.Reports.Orders.Analytics.CreditResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Reports.Orders.Analytics.CreditResolver.Resource
  end
end

defmodule Corpus.Catalog.Reports.Orders.Analytics.CreditResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Reports.Orders.Analytics.CreditResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
