defmodule Corpus.Ledger.Support.Analytics.ClaimFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Support.Analytics.ClaimFormatter.Resource
  end
end

defmodule Corpus.Ledger.Support.Analytics.ClaimFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Support.Analytics.ClaimFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:claim_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_claim_key, action: :read, get_by: [:claim_key]
    define :create_record, action: :create, args: [:claim_key]
  end
end
