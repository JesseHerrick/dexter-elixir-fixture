defmodule Corpus.Payments.Returns.ItemDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Returns.ItemDecoder.Resource
  end
end

defmodule Corpus.Payments.Returns.ItemDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Returns.ItemDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:item_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_item_key, action: :read, get_by: [:item_key]
    define :create_record, action: :create, args: [:item_key]
  end
end
