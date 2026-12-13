defmodule Corpus.Support.Finance.Analytics.CartMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Support.Finance.Analytics.CartMapper.Resource
  end
end

defmodule Corpus.Support.Finance.Analytics.CartMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Support.Finance.Analytics.CartMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:cart_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_cart_key, action: :read, get_by: [:cart_key]
    define :create_record, action: :create, args: [:cart_key]
  end
end
