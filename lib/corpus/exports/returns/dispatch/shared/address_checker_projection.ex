defprotocol Corpus.Returns.Dispatch.Shared.AddressChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Dispatch.Shared.AddressChecker.Export,
  for: Corpus.Returns.Dispatch.Shared.AddressChecker.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Dispatch.Shared.AddressChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Dispatch.Shared.AddressChecker.Export.export(record, options)}
    end
  end
end
