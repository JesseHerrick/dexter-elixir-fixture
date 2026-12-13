defprotocol Corpus.Reports.Dispatch.Regional.OrderHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Dispatch.Regional.OrderHandler.Export,
  for: Corpus.Reports.Dispatch.Regional.OrderHandler.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Dispatch.Regional.OrderHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Dispatch.Regional.OrderHandler.Export.export(record, options)}
    end
  end
end
