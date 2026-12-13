defprotocol Corpus.Catalog.Inventory.Pricing.CartHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Pricing.CartHandler.Export,
  for: Corpus.Catalog.Inventory.Pricing.CartHandler.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Pricing.CartHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Inventory.Pricing.CartHandler.Export.export(record, options)}
    end
  end
end
