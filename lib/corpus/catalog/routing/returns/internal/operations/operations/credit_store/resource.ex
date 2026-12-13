defmodule Corpus.Catalog.Routing.Returns.Internal.Operations.Operations.CreditStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Routing.Returns.Internal.Operations.Operations.CreditStore.Resource
  end
end

defmodule Corpus.Catalog.Routing.Returns.Internal.Operations.Operations.CreditStore.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Routing.Returns.Internal.Operations.Operations.CreditStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :record_hint, :string, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:credit_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_credit_key, action: :read, get_by: [:credit_key]
    define :create_record, action: :create, args: [:credit_key]
  end
end
