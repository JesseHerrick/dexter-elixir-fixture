defmodule Corpus.Reports.Support.Shared.CartCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Support.Shared.CartCache.Resource
  end
end

defmodule Corpus.Reports.Support.Shared.CartCache.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Support.Shared.CartCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
