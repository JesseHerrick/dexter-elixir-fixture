defprotocol Corpus.Events.Reports.Archive.Regional.CartTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Reports.Archive.Regional.CartTracker.Export,
  for: Corpus.Events.Reports.Archive.Regional.CartTracker.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Reports.Archive.Regional.CartTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Reports.Archive.Regional.CartTracker.Export.export(record, options)}
    end
  end
end
