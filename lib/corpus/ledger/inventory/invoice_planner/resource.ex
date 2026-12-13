defmodule Corpus.Ledger.Inventory.InvoicePlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Inventory.InvoicePlanner.Resource
  end
end

defmodule Corpus.Ledger.Inventory.InvoicePlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Inventory.InvoicePlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :shipment_hint, :boolean, public?: true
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
