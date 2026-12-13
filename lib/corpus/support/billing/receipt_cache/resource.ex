defmodule Corpus.Support.Billing.ReceiptCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Support.Billing.ReceiptCache.Resource
  end
end

defmodule Corpus.Support.Billing.ReceiptCache.Resource do
  use Ash.Resource,
    domain: Corpus.Support.Billing.ReceiptCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:receipt_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_receipt_key, action: :read, get_by: [:receipt_key]
    define :create_record, action: :create, args: [:receipt_key]
  end
end
