defprotocol Corpus.Inventory.Sales.Regional.Internal.AddressClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Sales.Regional.Internal.AddressClient.Export,
  for: Corpus.Inventory.Sales.Regional.Internal.AddressClient.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Sales.Regional.Internal.AddressClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Sales.Regional.Internal.AddressClient.Export.export(record, options)}
    end
  end
end
