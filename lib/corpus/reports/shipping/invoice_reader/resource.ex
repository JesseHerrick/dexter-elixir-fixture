defmodule Corpus.Reports.Shipping.InvoiceReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Shipping.InvoiceReader.Resource
  end
end

defmodule Corpus.Reports.Shipping.InvoiceReader.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Shipping.InvoiceReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :order_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
