defprotocol Corpus.Events.Shared.TicketMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Shared.TicketMapper.Export, for: Corpus.Events.Shared.TicketMapper.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Shared.TicketMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Shared.TicketMapper.Export.export(record, options)}
    end
  end
end
