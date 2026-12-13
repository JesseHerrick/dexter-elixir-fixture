defmodule Corpus.Catalog.Pricing.Inventory.AccountDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Pricing.Inventory.AccountDecoder.Resource
  end
end

defmodule Corpus.Catalog.Pricing.Inventory.AccountDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Pricing.Inventory.AccountDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
