defmodule Corpus.Catalog.Shared.TicketReader.AuditTest do
  use ExUnit.Case, async: true
  alias Corpus.Catalog.Shared.TicketReader.{Export, Schema}

  test "casts a nested audit revision and excludes it from the default projection" do
    attrs = %{"ticket_key" => "T-48", "audit" => %{"source" => "replay", "revision" => "7"}}
    changeset = Schema.changeset(%Schema{id: 48}, attrs)
    assert {:ok, record} = Ecto.Changeset.apply_action(changeset, :insert)
    assert %Schema.Audit{source: "replay", revision: 7} = record.audit
    assert %{48 => %{key: "T-48"} = fields} = Export.export([record], %{})
    refute Map.has_key?(fields, :audit)
    assert Export.export(record, %{include: [:audit]}).audit == record.audit
  end
end
