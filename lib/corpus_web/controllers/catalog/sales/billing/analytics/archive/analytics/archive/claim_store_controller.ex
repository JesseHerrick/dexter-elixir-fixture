defmodule CorpusWeb.Catalog.Sales.Billing.Analytics.Archive.Analytics.Archive.ClaimStore.Controller do
  use CorpusWeb, :controller
  alias Corpus.Catalog.Sales.Billing.Analytics.Archive.Analytics.Archive.ClaimStore.Context

  def show(conn, %{"key" => key}) do
    case Context.lookup(key) do
      {:ok, %{id: id}} -> json(conn, %{id: id, key: key})
      _ -> conn |> put_status(:not_found) |> json(%{error: "missing claim_key"})
    end
  end

  def create(conn, attrs) do
    case Context.submit(attrs) do
      {:ok, {_tag, %{id: id}}} ->
        conn |> put_status(:created) |> json(%{id: id})

      {:error, _} ->
        conn |> put_status(:unprocessable_entity) |> json(%{error: "invalid claim_key"})
    end
  end
end
