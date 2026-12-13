defmodule CorpusWeb.Catalog.Sales.Billing.Analytics.Archive.Analytics.Archive.ClaimStore.ControllerTest do
  use CorpusWeb.ConnCase, async: true
  @path "/api/v146/catalogsalesbilling_claim_store"

  test "round trips a record through the router", %{conn: conn} do
    attrs = Corpus.Fixtures.attrs("claim_key")
    %{"id" => id} = conn |> post(@path, attrs) |> json_response(201)
    key = attrs["claim_key"]
    assert %{"id" => ^id, "key" => ^key} = conn |> get(@path <> "/" <> key) |> json_response(200)
  end

  test "rejects an empty request", %{conn: conn} do
    assert %{"error" => _} = conn |> post(@path, %{}) |> json_response(422)
  end
end
