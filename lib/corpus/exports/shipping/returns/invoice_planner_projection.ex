defprotocol Corpus.Shipping.Returns.InvoicePlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Returns.InvoicePlanner.Export,
  for: Corpus.Shipping.Returns.InvoicePlanner.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Returns.InvoicePlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Returns.InvoicePlanner.Export.export(record, options)}
    end
  end
end
