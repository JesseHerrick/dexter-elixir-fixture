defprotocol Corpus.Dispatch.Inventory.ChargeStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Inventory.ChargeStore.Export,
  for: Corpus.Dispatch.Inventory.ChargeStore.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Inventory.ChargeStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Inventory.ChargeStore.Export.export(record, options)}
    end
  end
end
