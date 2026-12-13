defmodule Corpus.Reports.ReceiptStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false
  resources do
    resource Corpus.Reports.ReceiptStore.Resource
  end
end

defmodule Corpus.Reports.ReceiptStore.Resource do
  use Ash.Resource, domain: Corpus.Reports.ReceiptStore.Domain, data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :record_hint, :string, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :parcel_hint, :string, public?: true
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
