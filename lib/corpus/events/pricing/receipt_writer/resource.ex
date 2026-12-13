defmodule Corpus.Events.Pricing.ReceiptWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Events.Pricing.ReceiptWriter.Resource
  end
end

defmodule Corpus.Events.Pricing.ReceiptWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Events.Pricing.ReceiptWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:receipt_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_receipt_key, action: :read, get_by: [:receipt_key]
    define :create_record, action: :create, args: [:receipt_key]
  end
end
