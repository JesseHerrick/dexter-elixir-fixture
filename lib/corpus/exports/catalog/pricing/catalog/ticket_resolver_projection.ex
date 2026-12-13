defprotocol Corpus.Catalog.Pricing.Catalog.TicketResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Pricing.Catalog.TicketResolver.Export,
  for: Corpus.Catalog.Pricing.Catalog.TicketResolver.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Pricing.Catalog.TicketResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Pricing.Catalog.TicketResolver.Export.export(record, options)}
    end
  end
end
