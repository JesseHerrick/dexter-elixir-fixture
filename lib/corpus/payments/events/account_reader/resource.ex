defmodule Corpus.Payments.Events.AccountReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Events.AccountReader.Resource
  end
end

defmodule Corpus.Payments.Events.AccountReader.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Events.AccountReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
