defmodule Corpus.Catalog.Billing.Events.Shared.ReceiptResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Billing.Events.Shared.ReceiptResolver.Resource
  end
end

defmodule Corpus.Catalog.Billing.Events.Shared.ReceiptResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Billing.Events.Shared.ReceiptResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :entry_hint, :integer, public?: true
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
