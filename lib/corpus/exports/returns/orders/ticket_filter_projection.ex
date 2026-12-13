defprotocol Corpus.Returns.Orders.TicketFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Orders.TicketFilter.Export,
  for: Corpus.Returns.Orders.TicketFilter.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Orders.TicketFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Orders.TicketFilter.Export.export(record, options)}
    end
  end
end
