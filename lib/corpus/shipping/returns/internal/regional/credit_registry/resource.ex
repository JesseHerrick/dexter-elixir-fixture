defmodule Corpus.Shipping.Returns.Internal.Regional.CreditRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Returns.Internal.Regional.CreditRegistry.Resource
  end
end

defmodule Corpus.Shipping.Returns.Internal.Regional.CreditRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Returns.Internal.Regional.CreditRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :address_hint, :integer, public?: true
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
