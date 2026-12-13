defprotocol Corpus.Reports.Finance.Analytics.TicketPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Finance.Analytics.TicketPlanner.Export,
  for: Corpus.Reports.Finance.Analytics.TicketPlanner.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Finance.Analytics.TicketPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Finance.Analytics.TicketPlanner.Export.export(record, options)}
    end
  end
end
