defprotocol Corpus.Catalog.Inventory.Ledger.QuoteFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Ledger.QuoteFormatter.Export,
  for: Corpus.Catalog.Inventory.Ledger.QuoteFormatter.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Ledger.QuoteFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Inventory.Ledger.QuoteFormatter.Export.export(record, options)}
    end
  end
end
