defmodule Corpus.Finance.Catalog.ReceiptAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Finance.Catalog.ReceiptAdapter.Resource
  end
end

defmodule Corpus.Finance.Catalog.ReceiptAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Finance.Catalog.ReceiptAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :item_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :entry_hint, :string, public?: true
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
