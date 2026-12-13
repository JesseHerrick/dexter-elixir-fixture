defprotocol Corpus.Billing.Finance.Shared.Internal.Shared.InvoiceChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Finance.Shared.Internal.Shared.InvoiceChecker.Export,
  for: Corpus.Billing.Finance.Shared.Internal.Shared.InvoiceChecker.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Finance.Shared.Internal.Shared.InvoiceChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Billing.Finance.Shared.Internal.Shared.InvoiceChecker.Export.export(record, options)}
    end
  end
end
