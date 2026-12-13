defprotocol Corpus.Reports.Inventory.Internal.Analytics.RecordFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Inventory.Internal.Analytics.RecordFormatter.Export,
  for: Corpus.Reports.Inventory.Internal.Analytics.RecordFormatter.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Inventory.Internal.Analytics.RecordFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Reports.Inventory.Internal.Analytics.RecordFormatter.Export.export(record, options)}
    end
  end
end
