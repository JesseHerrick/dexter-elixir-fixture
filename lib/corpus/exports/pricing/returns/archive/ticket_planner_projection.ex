defprotocol Corpus.Pricing.Returns.Archive.TicketPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Returns.Archive.TicketPlanner.Export,
  for: Corpus.Pricing.Returns.Archive.TicketPlanner.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Returns.Archive.TicketPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Returns.Archive.TicketPlanner.Export.export(record, options)}
    end
  end
end
