defprotocol Corpus.Billing.Finance.TicketRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Finance.TicketRegistry.Export,
  for: Corpus.Billing.Finance.TicketRegistry.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Finance.TicketRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Finance.TicketRegistry.Export.export(record, options)}
    end
  end
end
