defmodule Corpus.Pricing.Ledger.Shared.Archive.InvoiceBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Pricing.Ledger.Shared.Archive.InvoiceBuilder.Resource
  end
end

defmodule Corpus.Pricing.Ledger.Shared.Archive.InvoiceBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Pricing.Ledger.Shared.Archive.InvoiceBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :route_hint, :string, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :account_hint, :string, public?: true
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
