defmodule Corpus.Catalog.Billing.Finance.Operations.Archive.Internal.CreditReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Billing.Finance.Operations.Archive.Internal.CreditReader.Resource
  end
end

defmodule Corpus.Catalog.Billing.Finance.Operations.Archive.Internal.CreditReader.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Billing.Finance.Operations.Archive.Internal.CreditReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :route_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :order_hint, :string, public?: true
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
