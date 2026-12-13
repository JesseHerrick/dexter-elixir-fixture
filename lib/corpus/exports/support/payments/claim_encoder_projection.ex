defprotocol Corpus.Support.Payments.ClaimEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Payments.ClaimEncoder.Export,
  for: Corpus.Support.Payments.ClaimEncoder.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Payments.ClaimEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Payments.ClaimEncoder.Export.export(record, options)}
    end
  end
end
