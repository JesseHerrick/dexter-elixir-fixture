defprotocol Corpus.Events.Orders.Analytics.EntryDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Orders.Analytics.EntryDecoder.Export,
  for: Corpus.Events.Orders.Analytics.EntryDecoder.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Orders.Analytics.EntryDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Orders.Analytics.EntryDecoder.Export.export(record, options)}
    end
  end
end
