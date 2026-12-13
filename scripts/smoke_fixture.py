#!/usr/bin/env python3
"""Copy the checked-in v0 API and its tests into a small Mix project."""

import argparse
import re
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PEER = re.compile(r"^  alias Corpus\.([\w.]+)\.Schema,\s+as: Peer$", re.MULTILINE)


def feature_path(namespace):
    return Path(*(re.sub(r"(?<!^)(?=[A-Z])", "_", part).lower() for part in namespace.split(".")))


def write_smoke_project(target):
    routes = (ROOT / "lib/corpus_web/routes.ex").read_text()
    shard = re.search(r"^defmodule Corpus\.Web\.Routes0 do\n.*?^end$", routes, re.MULTILINE | re.DOTALL)
    if shard is None:
        raise ValueError("Could not find the v0 router shard")
    controllers = sorted(set(re.findall(r"\bCorpusWeb\.([\w.]+)\.Controller\b", shard[0])))
    if not controllers:
        raise ValueError("The v0 router shard contains no controllers")

    target.mkdir(parents=True)

    def copy(path):
        destination = target / path
        destination.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(ROOT / path, destination)

    for path in (".formatter.exs", "mix.exs", "mix.lock", "lib/corpus/application.ex", "test/test_helper.exs",
                 "lib/corpus_web/controllers/error_json.ex", "test/corpus_web/controllers/error_json_test.exs",
                 "test/integration/catalog/record_isolation_test.exs"):
        copy(path)
    for path in ("config", "priv", "test/support"):
        shutil.copytree(ROOT / path, target / path)
    for pattern in ("lib/*.ex", "lib/corpus_web/*.ex"):
        for path in ROOT.glob(pattern):
            if path.name != "routes.ex":
                copy(path.relative_to(ROOT))

    for namespace in controllers:
        feature = feature_path(namespace)
        domain = Path("lib/corpus") / feature
        shutil.copytree(ROOT / domain, target / domain, dirs_exist_ok=True)
        for path in (
            f"lib/corpus/workers/{feature}_processor.ex",
            f"lib/corpus/exports/{feature}_projection.ex",
            f"lib/corpus_web/controllers/{feature}_controller.ex",
            f"test/corpus/{feature}_context_test.exs",
            f"test/corpus_web/controllers/{feature}_controller_test.exs",
        ):
            copy(path)
        for pattern in (f"test/corpus/{feature}/*_test.exs", f"test/corpus/workers/{feature}_*_test.exs"):
            for test in ROOT.glob(pattern):
                copy(test.relative_to(ROOT))
        # Batch queries refer to a peer schema that may live outside v0.
        for peer in PEER.findall((ROOT / domain / "batch.ex").read_text()):
            copy(Path("lib/corpus") / feature_path(peer) / "schema.ex")

    (target / "lib/corpus_web/routes.ex").write_text(
        shard[0] + '\n\ndefmodule Corpus.Web.Router do\n'
        '  use Phoenix.Router, helpers: false\n\n'
        '  scope "/" do\n'
        '    forward "/v0", Corpus.Web.Routes0\n'
        '  end\nend\n'
    )
    print(f"Copied {len(controllers)} features and their tests to {target}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path, help="new directory for the smoke project")
    write_smoke_project(parser.parse_args().target)
