defprotocol Corpus.Inventory.Finance.Archive.ParcelWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Finance.Archive.ParcelWriter.Export,
  for: Corpus.Inventory.Finance.Archive.ParcelWriter.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Finance.Archive.ParcelWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Finance.Archive.ParcelWriter.Export.export(record, options)}
    end
  end
end
