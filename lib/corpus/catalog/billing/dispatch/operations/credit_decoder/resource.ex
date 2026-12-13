defmodule Corpus.Catalog.Billing.Dispatch.Operations.CreditDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Billing.Dispatch.Operations.CreditDecoder.Resource
  end
end

defmodule Corpus.Catalog.Billing.Dispatch.Operations.CreditDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Billing.Dispatch.Operations.CreditDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :stock_hint, :string, public?: true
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
