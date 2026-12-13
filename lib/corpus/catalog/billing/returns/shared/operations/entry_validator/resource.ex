defmodule Corpus.Catalog.Billing.Returns.Shared.Operations.EntryValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Billing.Returns.Shared.Operations.EntryValidator.Resource
  end
end

defmodule Corpus.Catalog.Billing.Returns.Shared.Operations.EntryValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Billing.Returns.Shared.Operations.EntryValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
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
