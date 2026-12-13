defprotocol Corpus.Events.Billing.Internal.Operations.Shared.BatchTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Billing.Internal.Operations.Shared.BatchTracker.Export,
  for: Corpus.Events.Billing.Internal.Operations.Shared.BatchTracker.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Billing.Internal.Operations.Shared.BatchTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Events.Billing.Internal.Operations.Shared.BatchTracker.Export.export(
         record,
         options
       )}
    end
  end
end
