defprotocol Corpus.Returns.Sales.EntryFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Sales.EntryFilter.Export, for: Corpus.Returns.Sales.EntryFilter.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Sales.EntryFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Sales.EntryFilter.Export.export(record, options)}
    end
  end
end
