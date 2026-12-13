defmodule CorpusWeb.Catalog.Billing.Billing.Internal.StockResolver.ControllerTest do
  use CorpusWeb.ConnCase, async: true
  @path "/api/v111/catalogbillingbilling_stock_resolver"

  test "round trips a record through the router", %{conn: conn} do
    attrs = Corpus.Fixtures.attrs("stock_key")
    %{"id" => id} = conn |> post(@path, attrs) |> json_response(201)
    key = attrs["stock_key"]
    assert %{"id" => ^id, "key" => ^key} = conn |> get(@path <> "/" <> key) |> json_response(200)
  end

  test "rejects an empty request", %{conn: conn} do
    assert %{"error" => _} = conn |> post(@path, %{}) |> json_response(422)
  end
end
