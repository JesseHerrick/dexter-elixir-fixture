defmodule Corpus.Catalog.Dispatch.Routing.CartReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Dispatch.Routing.CartReader.Resource
  end
end

defmodule Corpus.Catalog.Dispatch.Routing.CartReader.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Dispatch.Routing.CartReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:cart_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_cart_key, action: :read, get_by: [:cart_key]
    define :create_record, action: :create, args: [:cart_key]
  end
end
