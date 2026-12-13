defmodule Corpus.Catalog.Shipping.Returns.Regional.Archive.InvoiceMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Shipping.Returns.Regional.Archive.InvoiceMapper.Resource
  end
end

defmodule Corpus.Catalog.Shipping.Returns.Regional.Archive.InvoiceMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Shipping.Returns.Regional.Archive.InvoiceMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
