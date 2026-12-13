defmodule Corpus.Catalog.Catalog.Payments.ItemBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Payments.ItemBuilder.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Payments.ItemBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Payments.ItemBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :item_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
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
