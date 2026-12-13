defprotocol Corpus.Sales.Reports.Archive.ItemDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Reports.Archive.ItemDecoder.Export,
  for: Corpus.Sales.Reports.Archive.ItemDecoder.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Reports.Archive.ItemDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Reports.Archive.ItemDecoder.Export.export(record, options)}
    end
  end
end
