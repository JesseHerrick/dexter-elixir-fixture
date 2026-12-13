defmodule Corpus.Payments.Support.AccountClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Support.AccountClient.Resource
  end
end

defmodule Corpus.Payments.Support.AccountClient.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Support.AccountClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :string, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
