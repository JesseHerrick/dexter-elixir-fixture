defmodule Corpus.Support.Inventory.BatchFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Support.Inventory.BatchFormatter.Resource
  end
end

defmodule Corpus.Support.Inventory.BatchFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Support.Inventory.BatchFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:batch_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_batch_key, action: :read, get_by: [:batch_key]
    define :create_record, action: :create, args: [:batch_key]
  end
end
