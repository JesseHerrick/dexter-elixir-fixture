defprotocol Corpus.Catalog.Inventory.Orders.Archive.QuoteRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Orders.Archive.QuoteRegistry.Export,
  for: Corpus.Catalog.Inventory.Orders.Archive.QuoteRegistry.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Orders.Archive.QuoteRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Inventory.Orders.Archive.QuoteRegistry.Export.export(record, options)}
    end
  end
end
