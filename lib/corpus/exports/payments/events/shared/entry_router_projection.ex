defprotocol Corpus.Payments.Events.Shared.EntryRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Events.Shared.EntryRouter.Export,
  for: Corpus.Payments.Events.Shared.EntryRouter.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Events.Shared.EntryRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Events.Shared.EntryRouter.Export.export(record, options)}
    end
  end
end
