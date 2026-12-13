defprotocol Corpus.Inventory.Orders.Regional.TicketWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Orders.Regional.TicketWriter.Export,
  for: Corpus.Inventory.Orders.Regional.TicketWriter.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Orders.Regional.TicketWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Orders.Regional.TicketWriter.Export.export(record, options)}
    end
  end
end
