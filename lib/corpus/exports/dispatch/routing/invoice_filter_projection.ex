defprotocol Corpus.Dispatch.Routing.InvoiceFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Routing.InvoiceFilter.Export,
  for: Corpus.Dispatch.Routing.InvoiceFilter.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Routing.InvoiceFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Routing.InvoiceFilter.Export.export(record, options)}
    end
  end
end
