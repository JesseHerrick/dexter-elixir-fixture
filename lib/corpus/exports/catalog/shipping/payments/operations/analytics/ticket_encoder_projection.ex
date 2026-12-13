defprotocol Corpus.Catalog.Shipping.Payments.Operations.Analytics.TicketEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Shipping.Payments.Operations.Analytics.TicketEncoder.Export,
  for: Corpus.Catalog.Shipping.Payments.Operations.Analytics.TicketEncoder.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Shipping.Payments.Operations.Analytics.TicketEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Shipping.Payments.Operations.Analytics.TicketEncoder.Export.export(
         record,
         options
       )}
    end
  end
end
