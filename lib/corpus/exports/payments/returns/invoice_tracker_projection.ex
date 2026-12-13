defprotocol Corpus.Payments.Returns.InvoiceTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Returns.InvoiceTracker.Export,
  for: Corpus.Payments.Returns.InvoiceTracker.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Returns.InvoiceTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Returns.InvoiceTracker.Export.export(record, options)}
    end
  end
end
