defprotocol Corpus.Catalog.Sales.Dispatch.Regional.EntryValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Sales.Dispatch.Regional.EntryValidator.Export,
  for: Corpus.Catalog.Sales.Dispatch.Regional.EntryValidator.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Sales.Dispatch.Regional.EntryValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Sales.Dispatch.Regional.EntryValidator.Export.export(record, options)}
    end
  end
end
