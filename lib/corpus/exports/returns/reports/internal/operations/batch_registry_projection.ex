defprotocol Corpus.Returns.Reports.Internal.Operations.BatchRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Reports.Internal.Operations.BatchRegistry.Export,
  for: Corpus.Returns.Reports.Internal.Operations.BatchRegistry.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Reports.Internal.Operations.BatchRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Returns.Reports.Internal.Operations.BatchRegistry.Export.export(record, options)}
    end
  end
end
