defprotocol Corpus.Support.Billing.Regional.Regional.AccountChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Billing.Regional.Regional.AccountChecker.Export,
  for: Corpus.Support.Billing.Regional.Regional.AccountChecker.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Billing.Regional.Regional.AccountChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Billing.Regional.Regional.AccountChecker.Export.export(record, options)}
    end
  end
end
