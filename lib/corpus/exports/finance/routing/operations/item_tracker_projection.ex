defprotocol Corpus.Finance.Routing.Operations.ItemTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Routing.Operations.ItemTracker.Export,
  for: Corpus.Finance.Routing.Operations.ItemTracker.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Routing.Operations.ItemTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Routing.Operations.ItemTracker.Export.export(record, options)}
    end
  end
end
