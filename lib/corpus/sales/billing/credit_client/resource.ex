defmodule Corpus.Sales.Billing.CreditClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Sales.Billing.CreditClient.Resource
  end
end

defmodule Corpus.Sales.Billing.CreditClient.Resource do
  use Ash.Resource,
    domain: Corpus.Sales.Billing.CreditClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :string, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:credit_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_credit_key, action: :read, get_by: [:credit_key]
    define :create_record, action: :create, args: [:credit_key]
  end
end
