defprotocol Corpus.Shipping.Payments.Internal.TicketValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Payments.Internal.TicketValidator.Export,
  for: Corpus.Shipping.Payments.Internal.TicketValidator.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Payments.Internal.TicketValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Payments.Internal.TicketValidator.Export.export(record, options)}
    end
  end
end
