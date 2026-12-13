defprotocol Corpus.Payments.Shipping.RouteEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Shipping.RouteEncoder.Export,
  for: Corpus.Payments.Shipping.RouteEncoder.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Shipping.RouteEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Shipping.RouteEncoder.Export.export(record, options)}
    end
  end
end
