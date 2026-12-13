defprotocol Corpus.Ledger.Events.TicketBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Events.TicketBuilder.Export,
  for: Corpus.Ledger.Events.TicketBuilder.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Events.TicketBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Events.TicketBuilder.Export.export(record, options)}
    end
  end
end
