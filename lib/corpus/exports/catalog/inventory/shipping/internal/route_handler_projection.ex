defprotocol Corpus.Catalog.Inventory.Shipping.Internal.RouteHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Shipping.Internal.RouteHandler.Export,
  for: Corpus.Catalog.Inventory.Shipping.Internal.RouteHandler.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Shipping.Internal.RouteHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Inventory.Shipping.Internal.RouteHandler.Export.export(record, options)}
    end
  end
end
