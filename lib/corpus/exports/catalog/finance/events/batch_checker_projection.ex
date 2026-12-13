defprotocol Corpus.Catalog.Finance.Events.BatchChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Finance.Events.BatchChecker.Export,
  for: Corpus.Catalog.Finance.Events.BatchChecker.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Finance.Events.BatchChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Finance.Events.BatchChecker.Export.export(record, options)}
    end
  end
end
