defprotocol Corpus.Reports.Sales.ItemFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Sales.ItemFormatter.Export,
  for: Corpus.Reports.Sales.ItemFormatter.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Sales.ItemFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Sales.ItemFormatter.Export.export(record, options)}
    end
  end
end
