defprotocol Corpus.Returns.Ledger.TicketChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Ledger.TicketChecker.Export,
  for: Corpus.Returns.Ledger.TicketChecker.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Ledger.TicketChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Ledger.TicketChecker.Export.export(record, options)}
    end
  end
end
