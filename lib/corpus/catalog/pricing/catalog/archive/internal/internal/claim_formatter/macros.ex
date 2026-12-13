defmodule Corpus.Catalog.Pricing.Catalog.Archive.Internal.Internal.ClaimFormatter.Tagged do
  defmacro dispatch(event, do: body) do
    quote do
      case unquote(event) do
        {:ok, payload} when is_map(payload) -> unquote(body).(payload)
        {:error, _} = failure -> failure
        other -> {:error, {:unexpected, other}}
      end
    end
  end

  defmacro __using__(opts) do
    tag = Keyword.fetch!(opts, :tag)

    accessors =
      for field <- [
            :item_hint,
            :entry_hint,
            :cart_hint,
            :record_hint,
            :credit_hint,
            :shipment_hint
          ] do
        quote do
          def unquote(:"fetch_#{field}")(record), do: Map.fetch(record, unquote(field))
        end
      end

    quote do
      import Corpus.Catalog.Pricing.Catalog.Archive.Internal.Internal.ClaimFormatter.Tagged,
        only: [dispatch: 2]

      unquote_splicing(accessors)
      def tagged(value), do: {unquote(tag), value}
      defoverridable tagged: 1
    end
  end
end
