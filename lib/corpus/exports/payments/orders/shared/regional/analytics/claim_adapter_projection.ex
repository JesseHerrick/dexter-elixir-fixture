defprotocol Corpus.Payments.Orders.Shared.Regional.Analytics.ClaimAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Orders.Shared.Regional.Analytics.ClaimAdapter.Export,
  for: Corpus.Payments.Orders.Shared.Regional.Analytics.ClaimAdapter.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Orders.Shared.Regional.Analytics.ClaimAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Payments.Orders.Shared.Regional.Analytics.ClaimAdapter.Export.export(
         record,
         options
       )}
    end
  end
end
