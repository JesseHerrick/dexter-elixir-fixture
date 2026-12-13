defmodule Corpus.Catalog.Orders.Finance.BatchBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Orders.Finance.BatchBuilder.Resource
  end
end

defmodule Corpus.Catalog.Orders.Finance.BatchBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Orders.Finance.BatchBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :string, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:batch_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_batch_key, action: :read, get_by: [:batch_key]
    define :create_record, action: :create, args: [:batch_key]
  end
end
