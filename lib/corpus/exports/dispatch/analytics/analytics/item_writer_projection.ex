defprotocol Corpus.Dispatch.Analytics.Analytics.ItemWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Analytics.Analytics.ItemWriter.Export,
  for: Corpus.Dispatch.Analytics.Analytics.ItemWriter.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Analytics.Analytics.ItemWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Analytics.Analytics.ItemWriter.Export.export(record, options)}
    end
  end
end
