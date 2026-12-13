defprotocol Corpus.Dispatch.Finance.Analytics.Internal.Regional.OrderValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Finance.Analytics.Internal.Regional.OrderValidator.Export,
  for: Corpus.Dispatch.Finance.Analytics.Internal.Regional.OrderValidator.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Finance.Analytics.Internal.Regional.OrderValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Dispatch.Finance.Analytics.Internal.Regional.OrderValidator.Export.export(
         record,
         options
       )}
    end
  end
end
