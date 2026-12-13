defprotocol Corpus.Support.Payments.Analytics.Internal.ItemChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Payments.Analytics.Internal.ItemChecker.Export,
  for: Corpus.Support.Payments.Analytics.Internal.ItemChecker.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Payments.Analytics.Internal.ItemChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Payments.Analytics.Internal.ItemChecker.Export.export(record, options)}
    end
  end
end
