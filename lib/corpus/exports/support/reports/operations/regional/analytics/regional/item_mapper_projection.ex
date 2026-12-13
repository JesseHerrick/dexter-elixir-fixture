defprotocol Corpus.Support.Reports.Operations.Regional.Analytics.Regional.ItemMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Reports.Operations.Regional.Analytics.Regional.ItemMapper.Export,
  for: Corpus.Support.Reports.Operations.Regional.Analytics.Regional.ItemMapper.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Reports.Operations.Regional.Analytics.Regional.ItemMapper.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Support.Reports.Operations.Regional.Analytics.Regional.ItemMapper.Export.export(
         record,
         options
       )}
    end
  end
end
