defmodule Corpus.Reports.Routing.CreditChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Routing.CreditChecker.Resource
  end
end

defmodule Corpus.Reports.Routing.CreditChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Routing.CreditChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :account_hint, :integer, public?: true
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
