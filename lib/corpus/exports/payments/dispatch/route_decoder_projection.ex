defprotocol Corpus.Payments.Dispatch.RouteDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Dispatch.RouteDecoder.Export,
  for: Corpus.Payments.Dispatch.RouteDecoder.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Dispatch.RouteDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Dispatch.RouteDecoder.Export.export(record, options)}
    end
  end
end
