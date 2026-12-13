defmodule Corpus.Catalog.Reports.Shipping.ReceiptChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Reports.Shipping.ReceiptChecker.Resource
  end
end

defmodule Corpus.Catalog.Reports.Shipping.ReceiptChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Reports.Shipping.ReceiptChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :account_hint, :boolean, public?: true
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
