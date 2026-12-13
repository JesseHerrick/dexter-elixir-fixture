defmodule Corpus.Support.Billing.InvoiceValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Support.Billing.InvoiceValidator.Resource
  end
end

defmodule Corpus.Support.Billing.InvoiceValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Support.Billing.InvoiceValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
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
