defmodule Corpus.Shipping.Pricing.ReceiptMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Pricing.ReceiptMapper.Resource
  end
end

defmodule Corpus.Shipping.Pricing.ReceiptMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Pricing.ReceiptMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :receipt_hint, :integer, public?: true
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
