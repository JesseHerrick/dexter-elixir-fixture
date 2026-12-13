defprotocol Corpus.Inventory.Ledger.Archive.CreditFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Ledger.Archive.CreditFilter.Export,
  for: Corpus.Inventory.Ledger.Archive.CreditFilter.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Ledger.Archive.CreditFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Ledger.Archive.CreditFilter.Export.export(record, options)}
    end
  end
end
