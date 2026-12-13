defmodule Corpus.Sales.Billing.OrderChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Sales.Billing.OrderChecker.Resource
  end
end

defmodule Corpus.Sales.Billing.OrderChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Sales.Billing.OrderChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :order_hint, :string, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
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
