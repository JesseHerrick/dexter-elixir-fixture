defprotocol Corpus.Catalog.Inventory.Orders.ParcelClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Orders.ParcelClient.Export,
  for: Corpus.Catalog.Inventory.Orders.ParcelClient.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Orders.ParcelClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Inventory.Orders.ParcelClient.Export.export(record, options)}
    end
  end
end
