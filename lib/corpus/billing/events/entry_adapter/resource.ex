defmodule Corpus.Billing.Events.EntryAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Events.EntryAdapter.Resource
  end
end

defmodule Corpus.Billing.Events.EntryAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Events.EntryAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:entry_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_entry_key, action: :read, get_by: [:entry_key]
    define :create_record, action: :create, args: [:entry_key]
  end
end
