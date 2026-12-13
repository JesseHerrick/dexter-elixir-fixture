defprotocol Corpus.Returns.Inventory.AddressRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Inventory.AddressRouter.Export,
  for: Corpus.Returns.Inventory.AddressRouter.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Inventory.AddressRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Inventory.AddressRouter.Export.export(record, options)}
    end
  end
end
