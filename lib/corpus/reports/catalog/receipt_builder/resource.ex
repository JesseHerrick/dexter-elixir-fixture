defmodule Corpus.Reports.Catalog.ReceiptBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Catalog.ReceiptBuilder.Resource
  end
end

defmodule Corpus.Reports.Catalog.ReceiptBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Catalog.ReceiptBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :cart_hint, :integer, public?: true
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
