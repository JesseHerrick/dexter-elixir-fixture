defmodule Corpus.Pricing.Billing.ChargeTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Pricing.Billing.ChargeTracker.Resource
  end
end

defmodule Corpus.Pricing.Billing.ChargeTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Pricing.Billing.ChargeTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :string, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :cart_hint, :string, public?: true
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
