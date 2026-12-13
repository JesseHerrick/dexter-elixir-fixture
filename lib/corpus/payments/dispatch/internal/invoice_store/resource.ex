defmodule Corpus.Payments.Dispatch.Internal.InvoiceStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Dispatch.Internal.InvoiceStore.Resource
  end
end

defmodule Corpus.Payments.Dispatch.Internal.InvoiceStore.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Dispatch.Internal.InvoiceStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
