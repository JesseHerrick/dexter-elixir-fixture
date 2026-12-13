defprotocol Corpus.Inventory.Inventory.ClaimBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Inventory.ClaimBuilder.Export,
  for: Corpus.Inventory.Inventory.ClaimBuilder.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Inventory.ClaimBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Inventory.ClaimBuilder.Export.export(record, options)}
    end
  end
end
