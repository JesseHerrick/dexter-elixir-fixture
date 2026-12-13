defmodule Corpus.Catalog.Dispatch.Dispatch.ReceiptCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Dispatch.Dispatch.ReceiptCache.Resource
  end
end

defmodule Corpus.Catalog.Dispatch.Dispatch.ReceiptCache.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Dispatch.Dispatch.ReceiptCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :item_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :budget_hint, :string, public?: true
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
