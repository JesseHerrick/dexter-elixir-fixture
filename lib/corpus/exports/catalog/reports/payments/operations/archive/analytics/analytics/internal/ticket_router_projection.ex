defprotocol Corpus.Catalog.Reports.Payments.Operations.Archive.Analytics.Analytics.Internal.TicketRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Reports.Payments.Operations.Archive.Analytics.Analytics.Internal.TicketRouter.Export,
  for:
    Corpus.Catalog.Reports.Payments.Operations.Archive.Analytics.Analytics.Internal.TicketRouter.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Reports.Payments.Operations.Archive.Analytics.Analytics.Internal.TicketRouter.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Reports.Payments.Operations.Archive.Analytics.Analytics.Internal.TicketRouter.Export.export(
         record,
         options
       )}
    end
  end
end
