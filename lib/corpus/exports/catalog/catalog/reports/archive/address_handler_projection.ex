defprotocol Corpus.Catalog.Catalog.Reports.Archive.AddressHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Catalog.Reports.Archive.AddressHandler.Export,
  for: Corpus.Catalog.Catalog.Reports.Archive.AddressHandler.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Catalog.Reports.Archive.AddressHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Catalog.Reports.Archive.AddressHandler.Export.export(record, options)}
    end
  end
end
