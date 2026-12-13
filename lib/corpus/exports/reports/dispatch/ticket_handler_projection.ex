defprotocol Corpus.Reports.Dispatch.TicketHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Dispatch.TicketHandler.Export,
  for: Corpus.Reports.Dispatch.TicketHandler.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Dispatch.TicketHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Dispatch.TicketHandler.Export.export(record, options)}
    end
  end
end
