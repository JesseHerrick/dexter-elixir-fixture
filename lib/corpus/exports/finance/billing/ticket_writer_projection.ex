defprotocol Corpus.Finance.Billing.TicketWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Billing.TicketWriter.Export,
  for: Corpus.Finance.Billing.TicketWriter.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Billing.TicketWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Billing.TicketWriter.Export.export(record, options)}
    end
  end
end
