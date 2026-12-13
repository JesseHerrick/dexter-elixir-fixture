defmodule Corpus.Catalog.Payments.Orders.AccountChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Orders.AccountChecker.Resource
  end
end

defmodule Corpus.Catalog.Payments.Orders.AccountChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Orders.AccountChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
