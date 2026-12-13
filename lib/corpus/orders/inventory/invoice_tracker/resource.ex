defmodule Corpus.Orders.Inventory.InvoiceTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Inventory.InvoiceTracker.Resource
  end
end

defmodule Corpus.Orders.Inventory.InvoiceTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Inventory.InvoiceTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
