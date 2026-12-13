defprotocol Corpus.Events.Ledger.ClaimRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Ledger.ClaimRegistry.Export,
  for: Corpus.Events.Ledger.ClaimRegistry.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Ledger.ClaimRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Ledger.ClaimRegistry.Export.export(record, options)}
    end
  end
end
