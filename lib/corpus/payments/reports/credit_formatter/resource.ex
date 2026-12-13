defmodule Corpus.Payments.Reports.CreditFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Reports.CreditFormatter.Resource
  end
end

defmodule Corpus.Payments.Reports.CreditFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Reports.CreditFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :record_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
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
