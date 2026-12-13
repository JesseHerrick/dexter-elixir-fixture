defmodule Corpus.Catalog.Support.Pricing.AccountResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Support.Pricing.AccountResolver.Resource
  end
end

defmodule Corpus.Catalog.Support.Pricing.AccountResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Support.Pricing.AccountResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :invoice_hint, :boolean, public?: true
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
