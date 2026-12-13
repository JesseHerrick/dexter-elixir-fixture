defmodule Corpus.Payments.Shipping.QuoteHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Shipping.QuoteHandler.Resource
  end
end

defmodule Corpus.Payments.Shipping.QuoteHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Shipping.QuoteHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :record_hint, :string, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:quote_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_quote_key, action: :read, get_by: [:quote_key]
    define :create_record, action: :create, args: [:quote_key]
  end
end
