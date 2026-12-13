defprotocol Corpus.Finance.Ledger.TicketHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Ledger.TicketHandler.Export,
  for: Corpus.Finance.Ledger.TicketHandler.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Ledger.TicketHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Ledger.TicketHandler.Export.export(record, options)}
    end
  end
end
