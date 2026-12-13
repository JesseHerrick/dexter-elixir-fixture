defmodule Corpus.Catalog.Payments.Orders.Internal.Regional.CreditEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Orders.Internal.Regional.CreditEncoder.Resource
  end
end

defmodule Corpus.Catalog.Payments.Orders.Internal.Regional.CreditEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Orders.Internal.Regional.CreditEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :receipt_hint, :boolean, public?: true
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
