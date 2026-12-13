defprotocol Corpus.Catalog.Orders.Finance.Shared.Shared.RecordTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Orders.Finance.Shared.Shared.RecordTracker.Export,
  for: Corpus.Catalog.Orders.Finance.Shared.Shared.RecordTracker.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Orders.Finance.Shared.Shared.RecordTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Orders.Finance.Shared.Shared.RecordTracker.Export.export(record, options)}
    end
  end
end
