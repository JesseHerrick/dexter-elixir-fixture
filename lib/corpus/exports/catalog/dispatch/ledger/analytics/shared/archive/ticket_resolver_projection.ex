defprotocol Corpus.Catalog.Dispatch.Ledger.Analytics.Shared.Archive.TicketResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Dispatch.Ledger.Analytics.Shared.Archive.TicketResolver.Export,
  for: Corpus.Catalog.Dispatch.Ledger.Analytics.Shared.Archive.TicketResolver.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Dispatch.Ledger.Analytics.Shared.Archive.TicketResolver.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Dispatch.Ledger.Analytics.Shared.Archive.TicketResolver.Export.export(
         record,
         options
       )}
    end
  end
end
