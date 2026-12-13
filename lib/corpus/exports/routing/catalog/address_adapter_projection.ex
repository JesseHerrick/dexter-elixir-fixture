defprotocol Corpus.Routing.Catalog.AddressAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Catalog.AddressAdapter.Export,
  for: Corpus.Routing.Catalog.AddressAdapter.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Catalog.AddressAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Catalog.AddressAdapter.Export.export(record, options)}
    end
  end
end
