defmodule Corpus.Pricing.Ledger.Regional.Analytics.ChargeResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Pricing.Ledger.Regional.Analytics.ChargeResolver.Resource
  end
end

defmodule Corpus.Pricing.Ledger.Regional.Analytics.ChargeResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Pricing.Ledger.Regional.Analytics.ChargeResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:charge_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_charge_key, action: :read, get_by: [:charge_key]
    define :create_record, action: :create, args: [:charge_key]
  end
end
