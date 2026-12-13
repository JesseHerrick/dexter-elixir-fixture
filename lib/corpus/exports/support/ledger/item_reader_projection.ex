defprotocol Corpus.Support.Ledger.ItemReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Ledger.ItemReader.Export, for: Corpus.Support.Ledger.ItemReader.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Ledger.ItemReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Ledger.ItemReader.Export.export(record, options)}
    end
  end
end
