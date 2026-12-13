defmodule Corpus.Routing.Events.CreditClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Events.CreditClient.Resource
  end
end

defmodule Corpus.Routing.Events.CreditClient.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Events.CreditClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :route_hint, :string, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
