defprotocol Corpus.Returns.Support.TicketFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Support.TicketFilter.Export,
  for: Corpus.Returns.Support.TicketFilter.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Support.TicketFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Support.TicketFilter.Export.export(record, options)}
    end
  end
end
