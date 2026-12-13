defprotocol Corpus.Catalog.Reports.Events.TicketStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Reports.Events.TicketStore.Export,
  for: Corpus.Catalog.Reports.Events.TicketStore.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Reports.Events.TicketStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Reports.Events.TicketStore.Export.export(record, options)}
    end
  end
end
