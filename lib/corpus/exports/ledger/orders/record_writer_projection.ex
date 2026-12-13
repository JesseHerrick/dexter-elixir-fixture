defprotocol Corpus.Ledger.Orders.RecordWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Orders.RecordWriter.Export, for: Corpus.Ledger.Orders.RecordWriter.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Orders.RecordWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Orders.RecordWriter.Export.export(record, options)}
    end
  end
end
