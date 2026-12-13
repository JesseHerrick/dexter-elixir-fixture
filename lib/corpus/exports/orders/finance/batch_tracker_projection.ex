defprotocol Corpus.Orders.Finance.BatchTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Finance.BatchTracker.Export,
  for: Corpus.Orders.Finance.BatchTracker.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Finance.BatchTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Finance.BatchTracker.Export.export(record, options)}
    end
  end
end
