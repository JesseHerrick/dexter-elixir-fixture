defprotocol Corpus.Catalog.Returns.Orders.Archive.Archive.AddressRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Returns.Orders.Archive.Archive.AddressRegistry.Export,
  for: Corpus.Catalog.Returns.Orders.Archive.Archive.AddressRegistry.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Returns.Orders.Archive.Archive.AddressRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Returns.Orders.Archive.Archive.AddressRegistry.Export.export(
         record,
         options
       )}
    end
  end
end
