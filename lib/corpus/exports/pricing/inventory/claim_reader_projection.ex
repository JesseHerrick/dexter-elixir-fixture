defprotocol Corpus.Pricing.Inventory.ClaimReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Inventory.ClaimReader.Export,
  for: Corpus.Pricing.Inventory.ClaimReader.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Inventory.ClaimReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Inventory.ClaimReader.Export.export(record, options)}
    end
  end
end
