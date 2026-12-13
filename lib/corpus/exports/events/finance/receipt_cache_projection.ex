defprotocol Corpus.Events.Finance.ReceiptCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Finance.ReceiptCache.Export,
  for: Corpus.Events.Finance.ReceiptCache.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Finance.ReceiptCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Finance.ReceiptCache.Export.export(record, options)}
    end
  end
end
