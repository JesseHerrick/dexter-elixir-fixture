defprotocol Corpus.Pricing.Inventory.Operations.ChargeClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Inventory.Operations.ChargeClient.Export,
  for: Corpus.Pricing.Inventory.Operations.ChargeClient.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Inventory.Operations.ChargeClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Inventory.Operations.ChargeClient.Export.export(record, options)}
    end
  end
end
