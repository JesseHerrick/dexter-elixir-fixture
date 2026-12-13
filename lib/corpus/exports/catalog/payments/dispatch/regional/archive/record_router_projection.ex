defprotocol Corpus.Catalog.Payments.Dispatch.Regional.Archive.RecordRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Payments.Dispatch.Regional.Archive.RecordRouter.Export,
  for: Corpus.Catalog.Payments.Dispatch.Regional.Archive.RecordRouter.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Payments.Dispatch.Regional.Archive.RecordRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Payments.Dispatch.Regional.Archive.RecordRouter.Export.export(
         record,
         options
       )}
    end
  end
end
