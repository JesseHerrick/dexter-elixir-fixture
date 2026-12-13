defmodule Corpus.Catalog.Catalog.Reports.InvoiceAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Reports.InvoiceAdapter.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Reports.InvoiceAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Reports.InvoiceAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :account_hint, :boolean, public?: true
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
