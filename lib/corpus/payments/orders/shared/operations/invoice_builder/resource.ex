defmodule Corpus.Payments.Orders.Shared.Operations.InvoiceBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Orders.Shared.Operations.InvoiceBuilder.Resource
  end
end

defmodule Corpus.Payments.Orders.Shared.Operations.InvoiceBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Orders.Shared.Operations.InvoiceBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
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
