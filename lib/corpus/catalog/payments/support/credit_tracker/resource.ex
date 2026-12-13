defmodule Corpus.Catalog.Payments.Support.CreditTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Support.CreditTracker.Resource
  end
end

defmodule Corpus.Catalog.Payments.Support.CreditTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Support.CreditTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :item_hint, :integer, public?: true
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
