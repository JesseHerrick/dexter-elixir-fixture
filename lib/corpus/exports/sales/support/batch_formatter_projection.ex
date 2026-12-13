defprotocol Corpus.Sales.Support.BatchFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Support.BatchFormatter.Export,
  for: Corpus.Sales.Support.BatchFormatter.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Support.BatchFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Support.BatchFormatter.Export.export(record, options)}
    end
  end
end
