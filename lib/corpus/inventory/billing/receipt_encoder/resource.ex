defmodule Corpus.Inventory.Billing.ReceiptEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Inventory.Billing.ReceiptEncoder.Resource
  end
end

defmodule Corpus.Inventory.Billing.ReceiptEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Inventory.Billing.ReceiptEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
