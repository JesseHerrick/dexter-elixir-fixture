defmodule Corpus.Catalog.Inventory.Sales.Internal.AccountDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Sales.Internal.AccountDecoder.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Sales.Internal.AccountDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Inventory.Sales.Internal.AccountDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :item_hint, :string, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:account_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_account_key, action: :read, get_by: [:account_key]
    define :create_record, action: :create, args: [:account_key]
  end
end
