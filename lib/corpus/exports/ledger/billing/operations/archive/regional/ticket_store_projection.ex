defprotocol Corpus.Ledger.Billing.Operations.Archive.Regional.TicketStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Billing.Operations.Archive.Regional.TicketStore.Export,
  for: Corpus.Ledger.Billing.Operations.Archive.Regional.TicketStore.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Billing.Operations.Archive.Regional.TicketStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Ledger.Billing.Operations.Archive.Regional.TicketStore.Export.export(
         record,
         options
       )}
    end
  end
end
