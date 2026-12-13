defprotocol Corpus.Reports.Operations.AccountMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Operations.AccountMapper.Export,
  for: Corpus.Reports.Operations.AccountMapper.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Operations.AccountMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Operations.AccountMapper.Export.export(record, options)}
    end
  end
end
