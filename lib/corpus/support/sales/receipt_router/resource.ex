defmodule Corpus.Support.Sales.ReceiptRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Support.Sales.ReceiptRouter.Resource
  end
end

defmodule Corpus.Support.Sales.ReceiptRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Support.Sales.ReceiptRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :parcel_hint, :integer, public?: true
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
