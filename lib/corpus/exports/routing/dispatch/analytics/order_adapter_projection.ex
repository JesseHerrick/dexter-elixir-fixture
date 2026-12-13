defprotocol Corpus.Routing.Dispatch.Analytics.OrderAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Dispatch.Analytics.OrderAdapter.Export,
  for: Corpus.Routing.Dispatch.Analytics.OrderAdapter.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Dispatch.Analytics.OrderAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Dispatch.Analytics.OrderAdapter.Export.export(record, options)}
    end
  end
end
