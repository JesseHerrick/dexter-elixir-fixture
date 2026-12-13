defmodule Corpus.Orders.InvoiceCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false
  resources do
    resource Corpus.Orders.InvoiceCache.Resource
  end
end

defmodule Corpus.Orders.InvoiceCache.Resource do
  use Ash.Resource, domain: Corpus.Orders.InvoiceCache.Domain, data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :item_hint, :string, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :claim_hint, :integer, public?: true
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
