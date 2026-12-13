defmodule Corpus.Orders.Inventory.AccountFilter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Inventory.AccountFilter.Resource
  end
end

defmodule Corpus.Orders.Inventory.AccountFilter.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Inventory.AccountFilter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :string, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :order_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:account_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_account_key, action: :read, get_by: [:account_key]
    define :create_record, action: :create, args: [:account_key]
  end
end
