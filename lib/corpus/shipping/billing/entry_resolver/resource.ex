defmodule Corpus.Shipping.Billing.EntryResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Billing.EntryResolver.Resource
  end
end

defmodule Corpus.Shipping.Billing.EntryResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Billing.EntryResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :route_hint, :string, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:entry_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_entry_key, action: :read, get_by: [:entry_key]
    define :create_record, action: :create, args: [:entry_key]
  end
end
