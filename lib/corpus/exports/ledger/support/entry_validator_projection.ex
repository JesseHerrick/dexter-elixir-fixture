defprotocol Corpus.Ledger.Support.EntryValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Support.EntryValidator.Export,
  for: Corpus.Ledger.Support.EntryValidator.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Support.EntryValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Support.EntryValidator.Export.export(record, options)}
    end
  end
end
