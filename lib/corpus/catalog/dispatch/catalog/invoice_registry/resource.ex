defmodule Corpus.Catalog.Dispatch.Catalog.InvoiceRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Dispatch.Catalog.InvoiceRegistry.Resource
  end
end

defmodule Corpus.Catalog.Dispatch.Catalog.InvoiceRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Dispatch.Catalog.InvoiceRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :shipment_hint, :string, public?: true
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
