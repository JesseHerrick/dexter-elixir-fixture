defmodule Corpus.Events.Ledger.Archive.Shared.ChargeFilter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Events.Ledger.Archive.Shared.ChargeFilter.Resource
  end
end

defmodule Corpus.Events.Ledger.Archive.Shared.ChargeFilter.Resource do
  use Ash.Resource,
    domain: Corpus.Events.Ledger.Archive.Shared.ChargeFilter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:charge_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_charge_key, action: :read, get_by: [:charge_key]
    define :create_record, action: :create, args: [:charge_key]
  end
end
