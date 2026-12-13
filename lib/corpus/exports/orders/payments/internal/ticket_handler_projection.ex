defprotocol Corpus.Orders.Payments.Internal.TicketHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Payments.Internal.TicketHandler.Export,
  for: Corpus.Orders.Payments.Internal.TicketHandler.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Payments.Internal.TicketHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Payments.Internal.TicketHandler.Export.export(record, options)}
    end
  end
end
