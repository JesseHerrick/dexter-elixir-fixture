defmodule Corpus.Routing.Inventory.Analytics.QuoteMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Inventory.Analytics.QuoteMapper.Resource
  end
end

defmodule Corpus.Routing.Inventory.Analytics.QuoteMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Inventory.Analytics.QuoteMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:quote_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_quote_key, action: :read, get_by: [:quote_key]
    define :create_record, action: :create, args: [:quote_key]
  end
end
