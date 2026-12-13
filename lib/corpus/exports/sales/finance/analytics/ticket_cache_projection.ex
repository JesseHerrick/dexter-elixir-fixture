defprotocol Corpus.Sales.Finance.Analytics.TicketCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Finance.Analytics.TicketCache.Export,
  for: Corpus.Sales.Finance.Analytics.TicketCache.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Finance.Analytics.TicketCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Finance.Analytics.TicketCache.Export.export(record, options)}
    end
  end
end
