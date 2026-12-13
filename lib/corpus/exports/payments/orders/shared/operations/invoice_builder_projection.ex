defprotocol Corpus.Payments.Orders.Shared.Operations.InvoiceBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Orders.Shared.Operations.InvoiceBuilder.Export,
  for: Corpus.Payments.Orders.Shared.Operations.InvoiceBuilder.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Orders.Shared.Operations.InvoiceBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Orders.Shared.Operations.InvoiceBuilder.Export.export(record, options)}
    end
  end
end
