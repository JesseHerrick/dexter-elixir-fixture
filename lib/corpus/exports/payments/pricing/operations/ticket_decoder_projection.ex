defprotocol Corpus.Payments.Pricing.Operations.TicketDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Pricing.Operations.TicketDecoder.Export,
  for: Corpus.Payments.Pricing.Operations.TicketDecoder.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Pricing.Operations.TicketDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Pricing.Operations.TicketDecoder.Export.export(record, options)}
    end
  end
end
