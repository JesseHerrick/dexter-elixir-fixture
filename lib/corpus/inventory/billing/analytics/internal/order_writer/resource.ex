defmodule Corpus.Inventory.Billing.Analytics.Internal.OrderWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Inventory.Billing.Analytics.Internal.OrderWriter.Resource
  end
end

defmodule Corpus.Inventory.Billing.Analytics.Internal.OrderWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Inventory.Billing.Analytics.Internal.OrderWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :cart_hint, :integer, public?: true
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
