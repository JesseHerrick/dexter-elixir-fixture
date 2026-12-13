defprotocol Corpus.Events.Pricing.ReceiptWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Pricing.ReceiptWriter.Export,
  for: Corpus.Events.Pricing.ReceiptWriter.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Pricing.ReceiptWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Pricing.ReceiptWriter.Export.export(record, options)}
    end
  end
end
