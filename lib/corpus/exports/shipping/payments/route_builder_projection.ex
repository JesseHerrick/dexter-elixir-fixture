defprotocol Corpus.Shipping.Payments.RouteBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Payments.RouteBuilder.Export,
  for: Corpus.Shipping.Payments.RouteBuilder.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Payments.RouteBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Payments.RouteBuilder.Export.export(record, options)}
    end
  end
end
