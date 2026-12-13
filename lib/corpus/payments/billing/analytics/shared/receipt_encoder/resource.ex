defmodule Corpus.Payments.Billing.Analytics.Shared.ReceiptEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Billing.Analytics.Shared.ReceiptEncoder.Resource
  end
end

defmodule Corpus.Payments.Billing.Analytics.Shared.ReceiptEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Billing.Analytics.Shared.ReceiptEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
