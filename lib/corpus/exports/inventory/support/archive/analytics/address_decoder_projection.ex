defprotocol Corpus.Inventory.Support.Archive.Analytics.AddressDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Support.Archive.Analytics.AddressDecoder.Export,
  for: Corpus.Inventory.Support.Archive.Analytics.AddressDecoder.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Support.Archive.Analytics.AddressDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Inventory.Support.Archive.Analytics.AddressDecoder.Export.export(record, options)}
    end
  end
end
