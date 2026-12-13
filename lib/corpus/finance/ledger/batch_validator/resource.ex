defmodule Corpus.Finance.Ledger.BatchValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Finance.Ledger.BatchValidator.Resource
  end
end

defmodule Corpus.Finance.Ledger.BatchValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Finance.Ledger.BatchValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :record_hint, :string, public?: true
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
