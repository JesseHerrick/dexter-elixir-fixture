defprotocol Corpus.Pricing.Shipping.TicketHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Shipping.TicketHandler.Export,
  for: Corpus.Pricing.Shipping.TicketHandler.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Shipping.TicketHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Shipping.TicketHandler.Export.export(record, options)}
    end
  end
end
