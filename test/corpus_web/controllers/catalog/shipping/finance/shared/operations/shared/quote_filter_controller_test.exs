defmodule CorpusWeb.Catalog.Shipping.Finance.Shared.Operations.Shared.QuoteFilter.ControllerTest do
  use CorpusWeb.ConnCase, async: true
  @path "/api/v143/catalogshippingfinance_quote_filter"

  test "round trips a record through the router", %{conn: conn} do
    attrs = Corpus.Fixtures.attrs("quote_key")
    %{"id" => id} = conn |> post(@path, attrs) |> json_response(201)
    key = attrs["quote_key"]
    assert %{"id" => ^id, "key" => ^key} = conn |> get(@path <> "/" <> key) |> json_response(200)
  end

  test "rejects an empty request", %{conn: conn} do
    assert %{"error" => _} = conn |> post(@path, %{}) |> json_response(422)
  end
end
