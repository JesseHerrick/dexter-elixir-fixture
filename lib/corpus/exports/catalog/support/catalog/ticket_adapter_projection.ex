defprotocol Corpus.Catalog.Support.Catalog.TicketAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Support.Catalog.TicketAdapter.Export,
  for: Corpus.Catalog.Support.Catalog.TicketAdapter.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Support.Catalog.TicketAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Support.Catalog.TicketAdapter.Export.export(record, options)}
    end
  end
end
