defprotocol Corpus.Reports.Support.Operations.AddressStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Support.Operations.AddressStore.Export,
  for: Corpus.Reports.Support.Operations.AddressStore.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Support.Operations.AddressStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Support.Operations.AddressStore.Export.export(record, options)}
    end
  end
end
