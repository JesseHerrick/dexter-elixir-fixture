defprotocol Corpus.Dispatch.Sales.Analytics.EntryFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Sales.Analytics.EntryFormatter.Export,
  for: Corpus.Dispatch.Sales.Analytics.EntryFormatter.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Sales.Analytics.EntryFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Sales.Analytics.EntryFormatter.Export.export(record, options)}
    end
  end
end
