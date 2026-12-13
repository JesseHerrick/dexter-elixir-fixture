defmodule Corpus.Dispatch.Shipping.AccountFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Shipping.AccountFormatter.Resource
  end
end

defmodule Corpus.Dispatch.Shipping.AccountFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Shipping.AccountFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :record_hint, :string, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :account_hint, :integer, public?: true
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
