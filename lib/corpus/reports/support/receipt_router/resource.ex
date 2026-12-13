defmodule Corpus.Reports.Support.ReceiptRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Support.ReceiptRouter.Resource
  end
end

defmodule Corpus.Reports.Support.ReceiptRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Support.ReceiptRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :parcel_hint, :boolean, public?: true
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
