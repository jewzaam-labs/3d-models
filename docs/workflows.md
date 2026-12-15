# Workflows

Both follow [standards/build/github-workflows.md](https://github.com/jewzaam/standards/blob/main/build/github-workflows.md): triggers `push` to main, `pull_request` and `merge_group`; concurrency cancel; read-only token.

| Workflow | Runs | Required check |
| --- | --- | --- |
| `structure` | `make test-tools test-structure` | yes |
| `render` | `make test-render` (changed models only) | yes |

Every workflow that runs on `pull_request` must also run on `merge_group`, or a queued PR never gets its required check and cannot merge.
