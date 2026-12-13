defprotocol Corpus.Orders.Payments.Analytics.Internal.Archive.Internal.EntryReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Payments.Analytics.Internal.Archive.Internal.EntryReader.Export,
  for: Corpus.Orders.Payments.Analytics.Internal.Archive.Internal.EntryReader.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Payments.Analytics.Internal.Archive.Internal.EntryReader.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Orders.Payments.Analytics.Internal.Archive.Internal.EntryReader.Export.export(
         record,
         options
       )}
    end
  end
end
