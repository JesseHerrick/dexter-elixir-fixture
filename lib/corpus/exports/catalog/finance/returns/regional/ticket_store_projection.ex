defprotocol Corpus.Catalog.Finance.Returns.Regional.TicketStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Finance.Returns.Regional.TicketStore.Export,
  for: Corpus.Catalog.Finance.Returns.Regional.TicketStore.Schema do
  def export(%{id: id, ticket_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Finance.Returns.Regional.TicketStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Finance.Returns.Regional.TicketStore.Export.export(record, options)}
    end
  end
end
