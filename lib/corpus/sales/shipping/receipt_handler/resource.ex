defmodule Corpus.Sales.Shipping.ReceiptHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Sales.Shipping.ReceiptHandler.Resource
  end
end

defmodule Corpus.Sales.Shipping.ReceiptHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Sales.Shipping.ReceiptHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :batch_hint, :boolean, public?: true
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
