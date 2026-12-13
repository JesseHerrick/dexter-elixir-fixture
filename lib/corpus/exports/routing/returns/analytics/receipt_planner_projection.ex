defprotocol Corpus.Routing.Returns.Analytics.ReceiptPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Returns.Analytics.ReceiptPlanner.Export,
  for: Corpus.Routing.Returns.Analytics.ReceiptPlanner.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Returns.Analytics.ReceiptPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Returns.Analytics.ReceiptPlanner.Export.export(record, options)}
    end
  end
end
