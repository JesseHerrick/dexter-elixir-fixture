defmodule Corpus.Catalog.CartWriter.ChangesetTest do
  use ExUnit.Case, async: true
  alias Corpus.Catalog.CartWriter.{Batch, Schema}

  describe "importing cart priorities" do
    test "rejects a negative priority before constructing a transaction" do
      attrs = %{"cart_key" => "cart-8", "priority" => "-1"}
      changeset = Schema.changeset(%Schema{}, attrs)
      assert {:priority, {_, opts}} = List.keyfind(changeset.errors, :priority, 0)
      assert opts[:validation] == :number
      assert [] = Batch.transaction([{:retry, attrs}], :retry) |> Ecto.Multi.to_list()
    end

    test "filters unrelated entries and preserves order when assigning operation keys" do
      entries = for key <- ~w(first second), do: {:retry, %{"cart_key" => key}}
      multi = Batch.transaction([{:skip, %{}} | entries], :retry)

      assert [first, second] =
               for(
                 {{_, index}, {:insert, changeset, _}} <- Ecto.Multi.to_list(multi),
                 do: {index, Ecto.Changeset.get_field(changeset, :cart_key)}
               )

      assert {first, second} == {{0, "first"}, {1, "second"}}
    end
  end
end
