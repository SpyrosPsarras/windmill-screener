# windmill-screener

Scripts and tests of the Windmill workspace `screener` (`f/`), with the workspace lock. Its history comes from [SpyrosPsarras/epaflix](https://github.com/SpyrosPsarras/epaflix), the homelab GitOps repo, where it lived in `2-k3s/34.windmill/workspace/`. Nothing here deploys anything.

- Pull requests run `test` (pytest) and `bot-paths`.
- Every push to `main` publishes `ghcr.io/spyrospsarras/windmill-screener`, an image that only carries files: `/bundle/f/`, `/bundle/wmill-lock.yaml` and `/bundle/REVISION` (the commit).
- epaflix pins that image by digest and Renovate moves the pin. Its `windmill-deploy` CronJob copies the bundle and pushes it to Windmill with the workspace's `wmill.yaml`, which stays in epaflix. A merge here reaches Windmill in about 1-2 hours.
- The `#windmill` Discord agent (GitHub App `homelab-windmill-bot`) opens PRs from `bots/windmill/*` branches with auto-merge. `bot-paths` fails a bot PR that changes anything outside `f/`, `tests/`, `requirements-test.txt` and `wmill-lock.yaml`, checking both names of a rename. The App has no Workflows permission, so it cannot change `.github/workflows`. Ruleset `owner-only` lets only the owner and Renovate create or update branches other than `bots/**`, so the bot cannot push onto another PR's branch; `main` takes changes only through a PR with passing `test` and `bot-paths`.

Run the tests:

```sh
python3 -m venv .venv
.venv/bin/pip install -r requirements-test.txt
.venv/bin/python -m pytest -q tests
```
