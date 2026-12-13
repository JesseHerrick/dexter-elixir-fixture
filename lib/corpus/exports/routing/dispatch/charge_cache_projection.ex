defprotocol Corpus.Routing.Dispatch.ChargeCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Dispatch.ChargeCache.Export,
  for: Corpus.Routing.Dispatch.ChargeCache.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Dispatch.ChargeCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Dispatch.ChargeCache.Export.export(record, options)}
    end
  end
end
