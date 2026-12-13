defprotocol Corpus.Catalog.Inventory.Billing.Operations.TicketDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Billing.Operations.TicketDecoder.Export,
  for: Corpus.Catalog.Inventory.Billing.Operations.TicketDecoder.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Billing.Operations.TicketDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Inventory.Billing.Operations.TicketDecoder.Export.export(record, options)}
    end
  end
end
