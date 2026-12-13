defprotocol Corpus.Inventory.Dispatch.ClaimEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Dispatch.ClaimEncoder.Export,
  for: Corpus.Inventory.Dispatch.ClaimEncoder.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Dispatch.ClaimEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Dispatch.ClaimEncoder.Export.export(record, options)}
    end
  end
end
