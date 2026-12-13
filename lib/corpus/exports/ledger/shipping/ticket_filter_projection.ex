defprotocol Corpus.Ledger.Shipping.TicketFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Shipping.TicketFilter.Export,
  for: Corpus.Ledger.Shipping.TicketFilter.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Shipping.TicketFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Shipping.TicketFilter.Export.export(record, options)}
    end
  end
end
