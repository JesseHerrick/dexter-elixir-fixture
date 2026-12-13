defprotocol Corpus.Inventory.Inventory.TicketPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Inventory.TicketPlanner.Export,
  for: Corpus.Inventory.Inventory.TicketPlanner.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Inventory.TicketPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Inventory.TicketPlanner.Export.export(record, options)}
    end
  end
end
