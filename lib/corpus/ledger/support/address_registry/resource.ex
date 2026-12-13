defmodule Corpus.Ledger.Support.AddressRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Support.AddressRegistry.Resource
  end
end

defmodule Corpus.Ledger.Support.AddressRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Support.AddressRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :item_hint, :string, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:address_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_address_key, action: :read, get_by: [:address_key]
    define :create_record, action: :create, args: [:address_key]
  end
end
