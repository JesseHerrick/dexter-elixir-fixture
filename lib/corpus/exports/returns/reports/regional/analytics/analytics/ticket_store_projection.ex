defprotocol Corpus.Returns.Reports.Regional.Analytics.Analytics.TicketStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Reports.Regional.Analytics.Analytics.TicketStore.Export,
  for: Corpus.Returns.Reports.Regional.Analytics.Analytics.TicketStore.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Reports.Regional.Analytics.Analytics.TicketStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Returns.Reports.Regional.Analytics.Analytics.TicketStore.Export.export(
         record,
         options
       )}
    end
  end
end
