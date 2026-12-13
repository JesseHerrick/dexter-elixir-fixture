defprotocol Corpus.Events.Finance.TicketChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Finance.TicketChecker.Export,
  for: Corpus.Events.Finance.TicketChecker.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Finance.TicketChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Finance.TicketChecker.Export.export(record, options)}
    end
  end
end
