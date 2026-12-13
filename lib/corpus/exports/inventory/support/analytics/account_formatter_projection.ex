defprotocol Corpus.Inventory.Support.Analytics.AccountFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Support.Analytics.AccountFormatter.Export,
  for: Corpus.Inventory.Support.Analytics.AccountFormatter.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Support.Analytics.AccountFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Support.Analytics.AccountFormatter.Export.export(record, options)}
    end
  end
end
