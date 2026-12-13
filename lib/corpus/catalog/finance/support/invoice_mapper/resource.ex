defmodule Corpus.Catalog.Finance.Support.InvoiceMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Finance.Support.InvoiceMapper.Resource
  end
end

defmodule Corpus.Catalog.Finance.Support.InvoiceMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Finance.Support.InvoiceMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :charge_hint, :boolean, public?: true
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
