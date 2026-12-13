defprotocol Corpus.Catalog.Catalog.Billing.Internal.TicketCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Catalog.Billing.Internal.TicketCache.Export,
  for: Corpus.Catalog.Catalog.Billing.Internal.TicketCache.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Catalog.Billing.Internal.TicketCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Catalog.Billing.Internal.TicketCache.Export.export(record, options)}
    end
  end
end
