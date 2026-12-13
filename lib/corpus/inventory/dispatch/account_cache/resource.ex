defmodule Corpus.Inventory.Dispatch.AccountCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Inventory.Dispatch.AccountCache.Resource
  end
end

defmodule Corpus.Inventory.Dispatch.AccountCache.Resource do
  use Ash.Resource,
    domain: Corpus.Inventory.Dispatch.AccountCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:account_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_account_key, action: :read, get_by: [:account_key]
    define :create_record, action: :create, args: [:account_key]
  end
end
