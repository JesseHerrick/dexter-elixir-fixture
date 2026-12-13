defprotocol Corpus.Payments.Events.Shared.RouteBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Events.Shared.RouteBuilder.Export,
  for: Corpus.Payments.Events.Shared.RouteBuilder.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Events.Shared.RouteBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Events.Shared.RouteBuilder.Export.export(record, options)}
    end
  end
end
