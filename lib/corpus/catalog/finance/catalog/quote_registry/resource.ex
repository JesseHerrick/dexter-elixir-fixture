defmodule Corpus.Catalog.Finance.Catalog.QuoteRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Finance.Catalog.QuoteRegistry.Resource
  end
end

defmodule Corpus.Catalog.Finance.Catalog.QuoteRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Finance.Catalog.QuoteRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :shipment_hint, :string, public?: true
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
