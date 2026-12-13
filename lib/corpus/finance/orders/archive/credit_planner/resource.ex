defmodule Corpus.Finance.Orders.Archive.CreditPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Finance.Orders.Archive.CreditPlanner.Resource
  end
end

defmodule Corpus.Finance.Orders.Archive.CreditPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Finance.Orders.Archive.CreditPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :string, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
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
