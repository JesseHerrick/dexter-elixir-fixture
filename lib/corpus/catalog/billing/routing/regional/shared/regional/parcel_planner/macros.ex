defmodule Corpus.Catalog.Billing.Routing.Regional.Shared.Regional.ParcelPlanner.Tagged do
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
            :record_hint,
            :batch_hint,
            :charge_hint,
            :item_hint,
            :budget_hint,
            :credit_hint
          ] do
        quote do
          def unquote(:"fetch_#{field}")(record), do: Map.fetch(record, unquote(field))
        end
      end

    quote do
      import Corpus.Catalog.Billing.Routing.Regional.Shared.Regional.ParcelPlanner.Tagged,
        only: [dispatch: 2]

      unquote_splicing(accessors)
      def tagged(value), do: {unquote(tag), value}
      defoverridable tagged: 1
    end
  end
end
