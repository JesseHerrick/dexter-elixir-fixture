defprotocol Corpus.Support.Payments.InvoiceBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Payments.InvoiceBuilder.Export,
  for: Corpus.Support.Payments.InvoiceBuilder.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Payments.InvoiceBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Payments.InvoiceBuilder.Export.export(record, options)}
    end
  end
end
