defprotocol Corpus.Finance.Inventory.BatchDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Inventory.BatchDecoder.Export,
  for: Corpus.Finance.Inventory.BatchDecoder.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Inventory.BatchDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Inventory.BatchDecoder.Export.export(record, options)}
    end
  end
end
