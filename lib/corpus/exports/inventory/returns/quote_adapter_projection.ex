defprotocol Corpus.Inventory.Returns.QuoteAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Returns.QuoteAdapter.Export,
  for: Corpus.Inventory.Returns.QuoteAdapter.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Returns.QuoteAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Returns.QuoteAdapter.Export.export(record, options)}
    end
  end
end
