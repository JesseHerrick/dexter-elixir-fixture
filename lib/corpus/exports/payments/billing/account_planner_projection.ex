defprotocol Corpus.Payments.Billing.AccountPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Billing.AccountPlanner.Export,
  for: Corpus.Payments.Billing.AccountPlanner.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Billing.AccountPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Billing.AccountPlanner.Export.export(record, options)}
    end
  end
end
