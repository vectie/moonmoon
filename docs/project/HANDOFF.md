# MoonMoon Engineering Handoff

This document records the active entry points, verification commands, and operational constraints for maintainers picking up `vectie/moonmoon`.

## Entry Points

- Root facade: `moonmoon.mbt`, `moonsuite_layout.mbt`, and `suite_adapter.mbt` expose the top-level module surface. Durable logic belongs in named packages under `src/`.
- Domain packages (`src/`): `core`, `data_core`, `data_store`, `data_validate`, `lunar_data`, `lunar_catalog`, `robot_data`, `robot_catalog`, `terrain`, `mission`, `site`, `site_catalog`, `ui`, and `kernel`.
- Main CLI (`cmd/main`): runs dossier summaries, terrain and mission checks (`horizon`, `terrain`, `energy`), `robot-mission simulate`, data-root ingestion and validation, and standalone UI JSON/HTML output.
- Capability pack CLIs (`cmd/moonflow_adapter`, `cmd/moonflow_attestor`): execute `pack.json` operations (`moonmoon/simulation.robot-mission@0.1.0` and `moonmoon/simulation.mission-result.inspect@0.1.0`) with durable session receipts and restart reconciliation.
- Terrain and study CLIs: `cmd/terrain_import`, `cmd/terrain_roundtrip`, `cmd/mission_study`, `cmd/ephemeris`, `cmd/window_search`, and `cmd/suite_preview`.
- Operator UI (`ui/rabbita-moon/`): Rabbita-native 3D terrain cockpit packaged into relative static assets for browser use or Lepusa desktop builds defined by `lepusa.json`.

## Build and Verification

Run the standard MoonBit checks from the repository root:

```sh
moon check --target native
moon test --target native
moon info
moon fmt
```

Inspect `.mbti` diffs after running `moon info` to confirm every public interface change is intentional.

For the Rabbita operator UI:

```sh
cd ui/rabbita-moon
npm install
npm run dev
```

Open `http://127.0.0.1:8766/first_trusted_square.html` during local UI work, and run `npm run build` to produce relative static assets for `lepusa://packaged/main/`.

Targeted verification helpers live under `scripts/`:

- `scripts/check-standalone-ui-runtime.mjs` checks the standalone UI runtime.
- `scripts/verify_pds3_import.mbtx`, `scripts/verify_pds3_edge_inputs.mbtx`, `scripts/verify_relief.mbtx`, `scripts/verify_terrain_coarsening.mbtx`, and `scripts/verify_terrain_destinations.mbtx` verify native terrain workflows.

## Operational Notes and Pitfalls

- Keep generated outputs out of git. Data roots under `target/`, generated HTML/JSON/Markdown exports, screenshots, and compiled browser bundles belong outside source control unless checked in as explicit test fixtures.
- Preserve the MoonRobo boundary. MoonMoon validates serialized `moonsuite.robot-design.v1` and `moonrobo.digital-model-integration-receipt.v1` artifacts and never imports a sibling MoonRobo source tree. Every simulation result keeps `physical_readiness` set to `false`.
- Enforce workspace-relative paths. Both `robot-mission simulate` and `cmd/moonflow_adapter` reject paths that escape the supplied workspace root.
- Treat rendered scenes and coarse terrain overviews as inspection views. Reduced relief can hide hazards, and missing cells stay unknown instead of being interpolated.
- Local arm64 Lepusa desktop builds are ad-hoc signed. Public macOS distribution still requires Developer ID signing and notarization credentials.

## Related Handoff and Contract Docs

- [Product Contract](../PRODUCT_CONTRACT.md): capability status, evidence claims, and release gates.
- [Architecture](../ARCHITECTURE.md): package dependency graph and locomotion boundary.
- [Book Outcome Handoff](../BOOK_OUTCOME_HANDOFF.md): explicit file workflow for returning completed digital simulation outcomes to MoonBook.
- [Capability Pack](../CAPABILITY_PACK.md): portable MoonRobo handoff, durable session files, and reconciliation rules.
- [UI Release Readiness](../UI_RELEASE_READINESS.md): browser and installed Lepusa acceptance evidence and signing status.
