defmodule Corpus.Reports.Catalog.Internal.ItemChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Catalog.Internal.ItemChecker.Resource
  end
end

defmodule Corpus.Reports.Catalog.Internal.ItemChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Catalog.Internal.ItemChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :record_hint, :string, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:item_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_item_key, action: :read, get_by: [:item_key]
    define :create_record, action: :create, args: [:item_key]
  end
end
