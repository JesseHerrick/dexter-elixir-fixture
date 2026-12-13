defmodule Corpus.Dispatch.Ledger.InvoiceTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Ledger.InvoiceTracker.Resource
  end
end

defmodule Corpus.Dispatch.Ledger.InvoiceTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Ledger.InvoiceTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :item_hint, :string, public?: true
    attribute :record_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:invoice_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_invoice_key, action: :read, get_by: [:invoice_key]
    define :create_record, action: :create, args: [:invoice_key]
  end
end
