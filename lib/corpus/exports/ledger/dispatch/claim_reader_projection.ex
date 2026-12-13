defprotocol Corpus.Ledger.Dispatch.ClaimReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Dispatch.ClaimReader.Export,
  for: Corpus.Ledger.Dispatch.ClaimReader.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Dispatch.ClaimReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Dispatch.ClaimReader.Export.export(record, options)}
    end
  end
end
