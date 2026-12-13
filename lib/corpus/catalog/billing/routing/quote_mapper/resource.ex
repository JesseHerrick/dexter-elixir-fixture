defmodule Corpus.Catalog.Billing.Routing.QuoteMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Billing.Routing.QuoteMapper.Resource
  end
end

defmodule Corpus.Catalog.Billing.Routing.QuoteMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Billing.Routing.QuoteMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :batch_hint, :string, public?: true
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
