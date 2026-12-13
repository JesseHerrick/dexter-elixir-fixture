defmodule Corpus.Catalog.Orders.Sales.InvoiceFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Orders.Sales.InvoiceFormatter.Resource
  end
end

defmodule Corpus.Catalog.Orders.Sales.InvoiceFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Orders.Sales.InvoiceFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
