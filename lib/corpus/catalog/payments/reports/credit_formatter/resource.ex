defmodule Corpus.Catalog.Payments.Reports.CreditFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Reports.CreditFormatter.Resource
  end
end

defmodule Corpus.Catalog.Payments.Reports.CreditFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Reports.CreditFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
