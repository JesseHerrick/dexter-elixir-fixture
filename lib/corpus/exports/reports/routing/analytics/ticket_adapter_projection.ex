defprotocol Corpus.Reports.Routing.Analytics.TicketAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Routing.Analytics.TicketAdapter.Export,
  for: Corpus.Reports.Routing.Analytics.TicketAdapter.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Routing.Analytics.TicketAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Routing.Analytics.TicketAdapter.Export.export(record, options)}
    end
  end
end
