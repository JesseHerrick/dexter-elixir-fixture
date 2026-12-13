defprotocol Corpus.Catalog.Sales.Catalog.Shared.TicketDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Sales.Catalog.Shared.TicketDecoder.Export,
  for: Corpus.Catalog.Sales.Catalog.Shared.TicketDecoder.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Sales.Catalog.Shared.TicketDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Sales.Catalog.Shared.TicketDecoder.Export.export(record, options)}
    end
  end
end
