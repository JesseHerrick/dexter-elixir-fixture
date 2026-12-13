defprotocol Corpus.Pricing.Routing.TicketRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Routing.TicketRegistry.Export,
  for: Corpus.Pricing.Routing.TicketRegistry.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Routing.TicketRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Routing.TicketRegistry.Export.export(record, options)}
    end
  end
end
