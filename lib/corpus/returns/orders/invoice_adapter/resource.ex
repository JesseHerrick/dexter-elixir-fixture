defmodule Corpus.Returns.Orders.InvoiceAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Returns.Orders.InvoiceAdapter.Resource
  end
end

defmodule Corpus.Returns.Orders.InvoiceAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Returns.Orders.InvoiceAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :credit_hint, :string, public?: true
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
