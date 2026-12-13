defmodule Corpus.Dispatch.Returns.CreditAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Returns.CreditAdapter.Resource
  end
end

defmodule Corpus.Dispatch.Returns.CreditAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Returns.CreditAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :string, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :item_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:credit_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_credit_key, action: :read, get_by: [:credit_key]
    define :create_record, action: :create, args: [:credit_key]
  end
end
