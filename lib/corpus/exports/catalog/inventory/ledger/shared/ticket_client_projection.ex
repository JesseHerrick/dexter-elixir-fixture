defprotocol Corpus.Catalog.Inventory.Ledger.Shared.TicketClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Ledger.Shared.TicketClient.Export,
  for: Corpus.Catalog.Inventory.Ledger.Shared.TicketClient.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Ledger.Shared.TicketClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Inventory.Ledger.Shared.TicketClient.Export.export(record, options)}
    end
  end
end
