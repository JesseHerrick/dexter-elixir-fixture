defmodule Corpus.Sales.Orders.InvoicePlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Sales.Orders.InvoicePlanner.Resource
  end
end

defmodule Corpus.Sales.Orders.InvoicePlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Sales.Orders.InvoicePlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:invoice_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_invoice_key, action: :read, get_by: [:invoice_key]
    define :create_record, action: :create, args: [:invoice_key]
  end
end
