defmodule Corpus.Catalog.Finance.Payments.ReceiptDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Finance.Payments.ReceiptDecoder.Resource
  end
end

defmodule Corpus.Catalog.Finance.Payments.ReceiptDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Finance.Payments.ReceiptDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :account_hint, :string, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
