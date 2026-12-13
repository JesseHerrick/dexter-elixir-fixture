defprotocol Corpus.Catalog.Returns.Shipping.Archive.Archive.Regional.AddressPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Returns.Shipping.Archive.Archive.Regional.AddressPlanner.Export,
  for: Corpus.Catalog.Returns.Shipping.Archive.Archive.Regional.AddressPlanner.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Returns.Shipping.Archive.Archive.Regional.AddressPlanner.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Returns.Shipping.Archive.Archive.Regional.AddressPlanner.Export.export(
         record,
         options
       )}
    end
  end
end
