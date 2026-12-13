defprotocol Corpus.Catalog.Payments.Shipping.Internal.TicketFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Payments.Shipping.Internal.TicketFormatter.Export,
  for: Corpus.Catalog.Payments.Shipping.Internal.TicketFormatter.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Payments.Shipping.Internal.TicketFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Payments.Shipping.Internal.TicketFormatter.Export.export(record, options)}
    end
  end
end
