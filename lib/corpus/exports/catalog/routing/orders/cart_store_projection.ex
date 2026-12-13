defprotocol Corpus.Catalog.Routing.Orders.CartStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Routing.Orders.CartStore.Export,
  for: Corpus.Catalog.Routing.Orders.CartStore.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Routing.Orders.CartStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Routing.Orders.CartStore.Export.export(record, options)}
    end
  end
end
