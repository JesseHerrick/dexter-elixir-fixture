defmodule Corpus.Billing.Finance.Shared.Internal.Shared.InvoiceChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Finance.Shared.Internal.Shared.InvoiceChecker.Resource
  end
end

defmodule Corpus.Billing.Finance.Shared.Internal.Shared.InvoiceChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Finance.Shared.Internal.Shared.InvoiceChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :item_hint, :string, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :address_hint, :string, public?: true
    attribute :budget_hint, :boolean, public?: true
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
