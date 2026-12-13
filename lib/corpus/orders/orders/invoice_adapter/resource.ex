defmodule Corpus.Orders.Orders.InvoiceAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Orders.InvoiceAdapter.Resource
  end
end

defmodule Corpus.Orders.Orders.InvoiceAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Orders.InvoiceAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :record_hint, :string, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :route_hint, :string, public?: true
    attribute :batch_hint, :integer, public?: true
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
