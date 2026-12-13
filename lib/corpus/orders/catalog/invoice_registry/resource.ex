defmodule Corpus.Orders.Catalog.InvoiceRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Catalog.InvoiceRegistry.Resource
  end
end

defmodule Corpus.Orders.Catalog.InvoiceRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Catalog.InvoiceRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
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
