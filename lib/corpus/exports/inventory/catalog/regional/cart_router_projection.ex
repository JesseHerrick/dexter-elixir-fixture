defprotocol Corpus.Inventory.Catalog.Regional.CartRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Catalog.Regional.CartRouter.Export,
  for: Corpus.Inventory.Catalog.Regional.CartRouter.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Catalog.Regional.CartRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Catalog.Regional.CartRouter.Export.export(record, options)}
    end
  end
end
