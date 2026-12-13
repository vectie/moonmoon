# MoonMoon browser and local tools

Edit MoonBit in `main/` for the Rabbita view and `browser/` for its runtime, local host, commands and regression tests. `browser/host` provides the DOM and Node value bindings, receiver calls, promise rejection handling and object access. Each package's `module.json` lists its module dependencies and public names. The compiler emits the implementation. `build-browser.mbtx` links the public entry points, including Node tests, the Vite config and the classic script embedded in the standalone CLI report. Generated files stay in the checkout so the CLI, test runner and importers can use them directly.

Use the workspace's MoonBit toolchain, Node 24 and npm. Install the locked dependencies with `npm ci`. Run the following in this directory.

```sh
npm run compile
npm run check:generated
moon test main --target js
npm test
```

`npm run dev` and `npm run build` both compile the browser packages and prepare the E1 assembly and simulation assets. These commands use the existing MoonRobo export commands and the local E1 archive. Set `E1_ASM_ARCHIVE` to select the archive explicitly. Only `npm run prepare:lola-terrain` retrieves the optional 5 m LOLA terrain tile from the public data server. The regular build uses the local tile.

## Extended checks

Run `npm run check:gait:heavy` to exercise the 24-sample simulation, generated evidence, mesh reduction and MoonPhys checks. Use `PLAYWRIGHT_MODULE` to point to an installed Playwright package and run `npm run test:moonrend` with Chrome available. It checks five rendered frames, the pixel palette and the non-authoritative gait diagnostics on the rendered canvas. Set `MOONREND_IMAGES` to save the screenshot.

To enable all optional Node cases, supply the native `cmd/mission_study` executable in `MOONMOON_NATIVE_CLI`, the absolute dist path in `MOONMOON_BUILD_DIST`, Playwright's ESM entry in `MOONMOON_BROWSER_MODULE`, Chrome in `MOONMOON_BROWSER_EXE` and an isolated MoonBook fixture readback in `MOON_OUTCOME_BOOK_RECEIPT`. The Book fixture must be generated from the package exported by the outcome test through `MOON_OUTCOME_PACKAGE_OUTPUT`. No physical device is involved.

From the repository root, run `node scripts/check-standalone-ui-runtime.mjs` to verify the embedded globe matches the compiler output. Its source is in `browser/standalone_globe`, and the root UI package uses `moon tool embed` to include the compiled script.
