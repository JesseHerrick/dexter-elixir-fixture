defprotocol Corpus.Returns.Billing.Analytics.TicketValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Billing.Analytics.TicketValidator.Export,
  for: Corpus.Returns.Billing.Analytics.TicketValidator.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Billing.Analytics.TicketValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Billing.Analytics.TicketValidator.Export.export(record, options)}
    end
  end
end
