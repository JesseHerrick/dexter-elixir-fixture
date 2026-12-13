defprotocol Corpus.Orders.Ledger.Shared.Archive.RecordValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Ledger.Shared.Archive.RecordValidator.Export,
  for: Corpus.Orders.Ledger.Shared.Archive.RecordValidator.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Ledger.Shared.Archive.RecordValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Ledger.Shared.Archive.RecordValidator.Export.export(record, options)}
    end
  end
end
