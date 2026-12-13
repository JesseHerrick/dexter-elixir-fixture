defprotocol Corpus.Orders.Pricing.Regional.RecordMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Pricing.Regional.RecordMapper.Export,
  for: Corpus.Orders.Pricing.Regional.RecordMapper.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Pricing.Regional.RecordMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Pricing.Regional.RecordMapper.Export.export(record, options)}
    end
  end
end
