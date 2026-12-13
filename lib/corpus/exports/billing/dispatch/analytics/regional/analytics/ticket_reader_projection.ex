defprotocol Corpus.Billing.Dispatch.Analytics.Regional.Analytics.TicketReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Dispatch.Analytics.Regional.Analytics.TicketReader.Export,
  for: Corpus.Billing.Dispatch.Analytics.Regional.Analytics.TicketReader.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Dispatch.Analytics.Regional.Analytics.TicketReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Billing.Dispatch.Analytics.Regional.Analytics.TicketReader.Export.export(
         record,
         options
       )}
    end
  end
end
