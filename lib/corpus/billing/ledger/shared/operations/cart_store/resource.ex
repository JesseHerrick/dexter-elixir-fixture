defmodule Corpus.Billing.Ledger.Shared.Operations.CartStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Ledger.Shared.Operations.CartStore.Resource
  end
end

defmodule Corpus.Billing.Ledger.Shared.Operations.CartStore.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Ledger.Shared.Operations.CartStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:cart_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_cart_key, action: :read, get_by: [:cart_key]
    define :create_record, action: :create, args: [:cart_key]
  end
end
