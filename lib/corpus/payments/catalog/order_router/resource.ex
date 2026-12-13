defmodule Corpus.Payments.Catalog.OrderRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Catalog.OrderRouter.Resource
  end
end

defmodule Corpus.Payments.Catalog.OrderRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Catalog.OrderRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:order_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_order_key, action: :read, get_by: [:order_key]
    define :create_record, action: :create, args: [:order_key]
  end
end
