defprotocol Corpus.Routing.Sales.TicketCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Sales.TicketCache.Export, for: Corpus.Routing.Sales.TicketCache.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Sales.TicketCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Sales.TicketCache.Export.export(record, options)}
    end
  end
end
