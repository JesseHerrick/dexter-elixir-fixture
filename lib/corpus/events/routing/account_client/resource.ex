defmodule Corpus.Events.Routing.AccountClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Events.Routing.AccountClient.Resource
  end
end

defmodule Corpus.Events.Routing.AccountClient.Resource do
  use Ash.Resource,
    domain: Corpus.Events.Routing.AccountClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:account_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_account_key, action: :read, get_by: [:account_key]
    define :create_record, action: :create, args: [:account_key]
  end
end
