defmodule Corpus.Events.Payments.AccountClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Events.Payments.AccountClient.Resource
  end
end

defmodule Corpus.Events.Payments.AccountClient.Resource do
  use Ash.Resource,
    domain: Corpus.Events.Payments.AccountClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
