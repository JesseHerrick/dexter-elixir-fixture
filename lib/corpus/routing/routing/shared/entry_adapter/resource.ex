defmodule Corpus.Routing.Routing.Shared.EntryAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Routing.Shared.EntryAdapter.Resource
  end
end

defmodule Corpus.Routing.Routing.Shared.EntryAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Routing.Shared.EntryAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
