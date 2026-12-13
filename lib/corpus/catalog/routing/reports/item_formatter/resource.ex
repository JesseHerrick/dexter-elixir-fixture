defmodule Corpus.Catalog.Routing.Reports.ItemFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Routing.Reports.ItemFormatter.Resource
  end
end

defmodule Corpus.Catalog.Routing.Reports.ItemFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Routing.Reports.ItemFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :receipt_hint, :boolean, public?: true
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
