defmodule Corpus.Catalog.Inventory.Events.Internal.Operations.InvoiceRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Events.Internal.Operations.InvoiceRegistry.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Events.Internal.Operations.InvoiceRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Inventory.Events.Internal.Operations.InvoiceRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :account_hint, :string, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :order_hint, :integer, public?: true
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
