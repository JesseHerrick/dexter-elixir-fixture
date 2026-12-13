defprotocol Corpus.Orders.Shipping.CartFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Shipping.CartFormatter.Export,
  for: Corpus.Orders.Shipping.CartFormatter.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Shipping.CartFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Shipping.CartFormatter.Export.export(record, options)}
    end
  end
end
