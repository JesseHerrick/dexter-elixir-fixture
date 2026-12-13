defprotocol Corpus.Pricing.Ledger.Analytics.Shared.Shared.Shared.ItemStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Ledger.Analytics.Shared.Shared.Shared.ItemStore.Export,
  for: Corpus.Pricing.Ledger.Analytics.Shared.Shared.Shared.ItemStore.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Ledger.Analytics.Shared.Shared.Shared.ItemStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Pricing.Ledger.Analytics.Shared.Shared.Shared.ItemStore.Export.export(
         record,
         options
       )}
    end
  end
end
