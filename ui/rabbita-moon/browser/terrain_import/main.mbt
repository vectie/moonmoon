///|
using @host {
  type V,
  v,
  prop,
  global_value,
  undef,
  opt,
  call,
  invoke,
  make,
  put,
  lookup,
  truthy,
  string,
  number,
  same,
  combine,
  obj,
  merge,
  sequence,
  entries,
  spread,
  fallback,
  coalesce,
  then_value,
  default_value,
  optional_method,
  optional_lookup,
  wait,
  promise,
  scalar,
  throw_value,
  wrap_async,
  fallthrough,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let example_ascii : V = v(
  "ncols 4\nnrows 3\nxllcorner 100\nyllcorner -50\ncellsize 20\nNODATA_value -9999\n11 12 -9999 14\n10 11 12 13\n9 10 11 -9999\n",
)

///|
let need : V = v((value : V, message : V) => {
  if truthy(v(!truthy(value))) {
    return throw_value(make(global_value("Error"), [message]))
  }
  undef()
})

///|
fn bind_terrain_import(
  document : V,
  convert : V,
  reopen : V,
  analyze : V,
  route : V,
) -> V {
  let get_value = v((name : V) => {
    call(document, "getElementById", [combine(v("terrain-import-"), name)])
  })
  if truthy(
      fallback(v(!truthy(invoke(get_value, [v("open")]))), () => {
        prop(prop(invoke(get_value, [v("open")]), "dataset"), "bound")
      }),
    ) {
    return undef()
  }
  put(prop(invoke(get_value, [v("open")]), "dataset"), "bound", v("true"))
  |> ignore
  let mut bundle = absent
  let mut selected = v(0)
  let mut generation = v(0)
  let mut display_generation = v(0)
  let mut busy = v(false)
  let mut analysis = invoke(
    prop(prop(api_bindings, "dependency_2"), "analysisState"),
    [],
  )
  let mut band = invoke(
    prop(prop(api_bindings, "dependency_0"), "elevationBandState"),
    [],
  )
  let mut route_state = invoke(
    prop(prop(api_bindings, "dependency_1"), "terrainRouteState"),
    [],
  )
  let status = v((text : V) => {
    put(invoke(get_value, [v("status")]), "textContent", text) |> ignore
    undef()
  })
  let element = v((tag : V, text : V, arg_2 : V) => {
    let attrs = default_value(arg_2, () => obj([]))
    let node = call(document, "createElement", [tag])
    if truthy(v(!same(text, undef()))) {
      put(node, "textContent", text) |> ignore
    }
    for
      element_1296 in entries(call(global_value("Object"), "entries", [attrs])) {
      let group_1296 = element_1296
      let key = opt(group_1296, "0")
      let value = opt(group_1296, "1")
      call(node, "setAttribute", [key, value]) |> ignore
    }
    return node
  })
  let mut parse = undef()
  parse = v((text : V, tile : V, frame : V, unit : V, note : V) => {
    let result_value = call(global_value("JSON"), "parse", [
      invoke(convert, [text, tile, frame, unit, note]),
    ])
    invoke(need, [
      prop(result_value, "ok"),
      fallback(prop(result_value, "error"), () => v("Terrain import failed")),
    ])
    |> ignore
    return prop(result_value, "bundle")
  })
  let metadata = v(() => {
    sequence([
      call(prop(invoke(get_value, [v("tile")]), "value"), "trim", []),
      call(prop(invoke(get_value, [v("frame")]), "value"), "trim", []),
      prop(invoke(get_value, [v("unit")]), "value"),
      call(prop(invoke(get_value, [v("note")]), "value"), "trim", []),
    ])
  })
  let mut download = undef()
  download = v((text : V, filename : V, type_value : V) => {
    let url = call(global_value("URL"), "createObjectURL", [
      make(global_value("Blob"), [sequence([text]), obj([("type", type_value)])]),
    ])
    let link = invoke(element, [v("a")])
    put(link, "href", url) |> ignore
    put(link, "download", filename) |> ignore
    call(link, "click", []) |> ignore
    call(global_value("URL"), "revokeObjectURL", [url]) |> ignore
    undef()
  })
  let mut render = undef()
  render = v(() => {
    let output = invoke(get_value, [v("results")])
    let current = {
      display_generation = combine(display_generation, v(1))
      display_generation
    }
    call(output, "replaceChildren", []) |> ignore
    if truthy(v(!truthy(bundle))) {
      return undef()
    }
    let active = bundle
    let select_value = v((index : V) => {
      if truthy(
          fallback(
            fallback(
              fallback(v(!same(current, display_generation)), () => {
                v(!same(bundle, active))
              }),
              () => v(number(index) < 0.0),
            ),
            () => v(number(index) >= scalar(prop(bundle, "samples"), "length")),
          ),
        ) {
        return undef()
      }
      ({
        selected = index
        selected
      })
      |> ignore
      invoke(render, []) |> ignore
      undef()
    })
    call(output, "appendChild", [
      invoke(element, [
        v("h3"),
        v(
          string(prop(bundle, "tile_id")) +
          ": " +
          string(prop(bundle, "rows")) +
          " rows × " +
          string(prop(bundle, "cols")) +
          " columns",
        ),
      ]),
    ])
    |> ignore
    call(output, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          string(prop(bundle, "sample_count")) +
          " elevation values; " +
          string(prop(bundle, "nodata_count")) +
          " NODATA cells remain unknown. Elevation range " +
          string(
            coalesce(prop(bundle, "minimum_elevation_m"), () => v("unknown")),
          ) +
          " to " +
          string(
            coalesce(prop(bundle, "maximum_elevation_m"), () => v("unknown")),
          ) +
          " m. NODATA " +
          string(prop(bundle, "nodata_value")) +
          " (" +
          string(
            if truthy(prop(bundle, "nodata_declared")) {
              v("declared")
            } else {
              v("format default")
            },
          ) +
          ").",
        ),
      ]),
    ])
    |> ignore
    call(output, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          string(prop(bundle, "coordinate_frame")) +
          "; horizontal units " +
          string(prop(bundle, "horizontal_unit")) +
          ". Lower-left " +
          string(prop(bundle, "origin_kind")) +
          " origin (" +
          string(prop(bundle, "origin_x")) +
          ", " +
          string(prop(bundle, "origin_y")) +
          "), cell size " +
          string(prop(bundle, "cell_size")) +
          ". Row zero is the top row; coordinates below are cell centers. No reprojection.",
        ),
      ]),
    ])
    |> ignore
    call(output, "appendChild", [
      invoke(element, [v("p"), prop(bundle, "source_note")]),
    ])
    |> ignore
    call(output, "appendChild", [
      invoke(element, [
        v("p"),
        prop(bundle, "source_digest"),
        obj([("class", v("terrain-import-digest"))]),
      ]),
    ])
    |> ignore
    let picker_label = invoke(element, [v("label"), v("Inspect a cell ")])
    let picker = invoke(element, [
      v("select"),
      undef(),
      obj([("id", v("terrain-import-cell"))]),
    ])
    call(prop(bundle, "samples"), "forEach", [
      v((sample : V, index : V) => {
        let option = invoke(element, [
          v("option"),
          v(
            "[" +
            string(prop(sample, "row")) +
            "," +
            string(prop(sample, "col")) +
            "] " +
            string(
              if truthy(v(same(prop(sample, "elevation_m"), absent))) {
                v("NODATA / unknown")
              } else {
                combine(prop(sample, "elevation_m"), v(" m"))
              },
            ),
          ),
        ])
        put(option, "value", invoke(global_value("String"), [index])) |> ignore
        call(picker, "appendChild", [option]) |> ignore
        undef()
      }),
    ])
    |> ignore
    put(picker, "value", invoke(global_value("String"), [selected])) |> ignore
    call(picker, "addEventListener", [
      v("change"),
      v(() => {
        invoke(select_value, [
          invoke(global_value("Number"), [prop(picker, "value")]),
        ])
        |> ignore
        optional_method(invoke(get_value, [v("cell")]), "focus", []) |> ignore
        undef()
      }),
    ])
    |> ignore
    call(picker_label, "appendChild", [picker]) |> ignore
    call(output, "appendChild", [picker_label]) |> ignore
    for
      element_3816 in entries(
        sequence([
          sequence([v("previous"), v("Previous cell"), v(-1.0)]),
          sequence([v("next"), v("Next cell"), v(1)]),
        ]),
      ) {
      let group_3816 = element_3816
      let name = opt(group_3816, "0")
      let label = opt(group_3816, "1")
      let delta = opt(group_3816, "2")
      let button = invoke(element, [
        v("button"),
        label,
        obj([("type", v("button")), ("id", combine(v("terrain-import-"), name))]),
      ])
      put(
        button,
        "disabled",
        fallback(v(number(combine(selected, delta)) < 0.0), () => {
          v(
            number(combine(selected, delta)) >=
            scalar(prop(bundle, "samples"), "length"),
          )
        }),
      )
      |> ignore
      call(button, "addEventListener", [
        v("click"),
        v(() => {
          invoke(select_value, [combine(selected, delta)]) |> ignore
          optional_method(invoke(get_value, [name]), "focus", []) |> ignore
          undef()
        }),
      ])
      |> ignore
      call(output, "appendChild", [button]) |> ignore
    }
    let sample = lookup(prop(bundle, "samples"), selected)
    call(output, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          "Cell [" +
          string(prop(sample, "row")) +
          "," +
          string(prop(sample, "col")) +
          "]: center x " +
          string(prop(sample, "x")) +
          ", y " +
          string(prop(sample, "y")) +
          " " +
          string(prop(bundle, "horizontal_unit")) +
          "; elevation " +
          string(
            if truthy(v(same(prop(sample, "elevation_m"), absent))) {
              v("UNKNOWN (NODATA); omitted from terrain CSV")
            } else {
              combine(prop(sample, "elevation_m"), v(" m"))
            },
          ) +
          ".",
        ),
        obj([
          ("id", v("terrain-import-detail")),
          ("role", v("status")),
          ("aria-live", v("polite")),
        ]),
      ]),
    ])
    |> ignore
    let svg = call(document, "createElementNS", [
      v("http://www.w3.org/2000/svg"),
      v("svg"),
    ])
    call(svg, "setAttribute", [
      v("viewBox"),
      v(
        "0 0 " +
        string(prop(bundle, "cols")) +
        " " +
        string(prop(bundle, "rows")),
      ),
    ])
    |> ignore
    call(svg, "setAttribute", [v("role"), v("img")]) |> ignore
    call(svg, "setAttribute", [
      v("aria-label"),
      v(
        "Imported raster elevation preview. Gray cells are NODATA; use the cell selector for exact values.",
      ),
    ])
    |> ignore
    call(svg, "setAttribute", [v("class"), v("terrain-import-map")]) |> ignore
    let map_cells = sequence([])
    let range = v(
      number(prop(bundle, "maximum_elevation_m")) -
      number(prop(bundle, "minimum_elevation_m")),
    )
    call(prop(bundle, "samples"), "forEach", [
      v((cell : V, index : V) => {
        let rect = call(document, "createElementNS", [
          v("http://www.w3.org/2000/svg"),
          v("rect"),
        ])
        call(map_cells, "push", [rect]) |> ignore
        call(rect, "setAttribute", [
          v("x"),
          invoke(global_value("String"), [prop(cell, "col")]),
        ])
        |> ignore
        call(rect, "setAttribute", [
          v("y"),
          invoke(global_value("String"), [prop(cell, "row")]),
        ])
        |> ignore
        call(rect, "setAttribute", [v("width"), v("1")]) |> ignore
        call(rect, "setAttribute", [v("height"), v("1")]) |> ignore
        let level = if truthy(range) {
          v(
            (
              number(prop(cell, "elevation_m")) -
              number(prop(bundle, "minimum_elevation_m"))
            ) /
            number(range),
          )
        } else {
          v(0.5)
        }
        call(rect, "setAttribute", [
          v("fill"),
          if truthy(v(same(prop(cell, "elevation_m"), absent))) {
            v("#666")
          } else {
            v(
              "hsl(" +
              string(v(230.0 - number(level) * 190.0)) +
              " 65% " +
              string(combine(v(35), v(number(level) * 20.0))) +
              "%)",
            )
          },
        ])
        |> ignore
        call(rect, "setAttribute", [
          v("stroke"),
          if truthy(v(same(index, selected))) {
            v("#fff")
          } else {
            v("#222")
          },
        ])
        |> ignore
        call(rect, "setAttribute", [
          v("stroke-width"),
          if truthy(v(same(index, selected))) {
            v("0.12")
          } else {
            v("0.025")
          },
        ])
        |> ignore
        call(rect, "addEventListener", [
          v("click"),
          v(() => invoke(select_value, [index])),
        ])
        |> ignore
        call(svg, "appendChild", [rect]) |> ignore
        if truthy(v(same(prop(cell, "elevation_m"), absent))) {
          let cross = call(document, "createElementNS", [
            v("http://www.w3.org/2000/svg"),
            v("path"),
          ])
          call(cross, "setAttribute", [
            v("d"),
            v(
              "M " +
              string(combine(prop(cell, "col"), v(0.2))) +
              " " +
              string(combine(prop(cell, "row"), v(0.2))) +
              " l .6 .6 M " +
              string(combine(prop(cell, "col"), v(0.8))) +
              " " +
              string(combine(prop(cell, "row"), v(0.2))) +
              " l -.6 .6",
            ),
          ])
          |> ignore
          call(cross, "setAttribute", [v("stroke"), v("#ddd")]) |> ignore
          call(cross, "setAttribute", [v("stroke-width"), v("0.06")]) |> ignore
          call(cross, "setAttribute", [v("pointer-events"), v("none")])
          |> ignore
          call(svg, "appendChild", [cross]) |> ignore
        }
        undef()
      }),
    ])
    |> ignore
    call(output, "appendChild", [svg]) |> ignore
    call(output, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          "Low elevation: blue. High: orange. Gray ×: unknown. Colors are a relative display scale, not a slope or hazard assessment.",
        ),
      ]),
    ])
    |> ignore
    let table = invoke(element, [v("table")])
    let caption = invoke(element, [
      v("caption"),
      v("Exact values for selected row " + string(prop(sample, "row"))),
    ])
    call(table, "appendChild", [caption]) |> ignore
    let heading = invoke(element, [v("tr")])
    for
      label in entries(
        sequence([v("Column"), v("Center x"), v("Center y"), v("Elevation (m)")]),
      ) {
      call(heading, "appendChild", [
        invoke(element, [v("th"), label, obj([("scope", v("col"))])]),
      ])
      |> ignore
    }
    call(table, "appendChild", [heading]) |> ignore
    for
      cell in entries(
        call(prop(bundle, "samples"), "filter", [
          v((cell : V) => v(same(prop(cell, "row"), prop(sample, "row")))),
        ]),
      ) {
      let row = invoke(element, [v("tr")])
      for
        value in entries(
          sequence([
            prop(cell, "col"),
            prop(cell, "x"),
            prop(cell, "y"),
            coalesce(prop(cell, "elevation_m"), () => v("NODATA")),
          ]),
        ) {
        call(row, "appendChild", [
          invoke(element, [v("td"), invoke(global_value("String"), [value])]),
        ])
        |> ignore
      }
      call(table, "appendChild", [row]) |> ignore
    }
    let scroll = invoke(element, [
      v("div"),
      undef(),
      obj([("class", v("terrain-import-table"))]),
    ])
    call(scroll, "appendChild", [table]) |> ignore
    call(output, "appendChild", [scroll]) |> ignore
    for
      element_7202 in entries(
        sequence([
          sequence([
            v("csv"),
            v("Download sparse terrain CSV"),
            prop(bundle, "terrain_csv"),
            v(".csv"),
            v("text/csv"),
          ]),
          sequence([
            v("bundle"),
            v("Download source bundle (reopenable)"),
            combine(
              call(global_value("JSON"), "stringify", [bundle, absent, v(2)]),
              v("\n"),
            ),
            v("-terrain-import.json"),
            v("application/json"),
          ]),
        ]),
      ) {
      let group_7202 = element_7202
      let name = opt(group_7202, "0")
      let label = opt(group_7202, "1")
      let text = opt(group_7202, "2")
      let suffix = opt(group_7202, "3")
      let type_value = opt(group_7202, "4")
      let button = invoke(element, [
        v("button"),
        label,
        obj([("type", v("button")), ("id", combine(v("terrain-import-"), name))]),
      ])
      call(button, "addEventListener", [
        v("click"),
        v(() => {
          if truthy(
              fallback(v(!same(current, display_generation)), () => {
                v(!same(bundle, active))
              }),
            ) {
            return undef()
          }
          invoke(download, [
            text,
            combine(prop(bundle, "tile_id"), suffix),
            type_value,
          ])
          |> ignore
          invoke(status, [
            v(
              "Download prepared for the currently imported source. NODATA stays unknown. The mission study is unchanged.",
            ),
          ])
          |> ignore
          undef()
        }),
      ])
      |> ignore
      call(output, "appendChild", [button]) |> ignore
    }
    call(output, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          "CSV preserves source row/column indices and omits missing cells. Keep its companion bundle for coordinates, units, raw source and digests. Degree grids require a separate reviewed reprojection before use as metric mission terrain.",
        ),
      ]),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_0"), "renderElevationBand"), [
      obj([
        ("document", document),
        ("output", output),
        ("bundle", bundle),
        ("state", band),
        (
          "active",
          v(() => {
            then_value(v(same(current, display_generation)), () => {
              v(same(bundle, active))
            })
          }),
        ),
        ("selectCell", select_value),
        ("selected", selected),
        ("mapCells", map_cells),
      ]),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "renderTerrainRoute"), [
      obj([
        ("document", document),
        ("output", output),
        ("bundle", bundle),
        ("state", route_state),
        ("route", route),
        (
          "active",
          v(() => {
            then_value(v(same(current, display_generation)), () => {
              v(same(bundle, active))
            })
          }),
        ),
        ("selectCell", select_value),
        ("selected", selected),
        ("map", svg),
      ]),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_2"), "renderTerrainAnalysis"), [
      obj([
        ("document", document),
        ("output", output),
        ("bundle", bundle),
        ("analyze", analyze),
        ("state", analysis),
        ("download", download),
        (
          "active",
          v(() => {
            then_value(v(same(current, display_generation)), () => {
              v(same(bundle, active))
            })
          }),
        ),
        ("selectCell", select_value),
        ("selected", selected),
      ]),
    ])
    |> ignore
    undef()
  })
  let adopt = v((next : V) => {
    ({
      bundle = next
      bundle
    })
    |> ignore
    ({
      selected = v(0)
      selected
    })
    |> ignore
    ({
      analysis = invoke(
        prop(prop(api_bindings, "dependency_2"), "analysisState"),
        [],
      )
      analysis
    })
    |> ignore
    ({
      band = invoke(
        prop(prop(api_bindings, "dependency_0"), "elevationBandState"),
        [],
      )
      band
    })
    |> ignore
    ({
      route_state = invoke(
        prop(prop(api_bindings, "dependency_1"), "terrainRouteState"),
        [],
      )
      route_state
    })
    |> ignore
    invoke(render, []) |> ignore
    invoke(status, [
      v(
        "Imported " +
        string(prop(bundle, "sample_count")) +
        " values and " +
        string(prop(bundle, "nodata_count")) +
        " unknown cells. Ready to inspect and export; no mission inputs changed.",
      ),
    ])
    |> ignore
    undef()
  })
  let run = v((action : V) => {
    v(() => {
      promise(() => {
        if truthy(busy) {
          return undef()
        }
        @host.checked(() => {
          busy = v(true)
          busy
        })
        |> ignore
        let attempted = wrap_async(() => {
          wait(() => invoke(action, [])) |> ignore
          fallthrough
        })
        {
          defer @host.checked(() => {
              busy = v(false)
              busy
            })
            |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => {
              let error_value = thrown
              @host.checked(() => {
                invoke(status, [
                  combine(
                    prop(error_value, "message"),
                    if truthy(bundle) {
                      v(" Previous imported terrain remains available.")
                    } else {
                      v("")
                    },
                  ),
                ])
              })
              |> ignore
            }
          }
        }
        undef()
      })
    })
  })
  for
    name in entries(
      sequence([
        v("file"),
        v("tile"),
        v("frame"),
        v("unit"),
        v("note"),
        v("metres"),
      ]),
    ) {
    call(invoke(get_value, [name]), "addEventListener", [
      if truthy(
          fallback(
            fallback(v(same(name, v("file"))), () => v(same(name, v("unit")))),
            () => v(same(name, v("metres"))),
          ),
        ) {
        v("change")
      } else {
        v("input")
      },
      v(() => {
        ({
          let prior = generation
          ({
            generation = combine(generation, v(1))
            generation
          })
          |> ignore
          prior
        })
        |> ignore
        invoke(status, [
          v(
            "Inputs changed. Choose Import and inspect terrain to apply them. Existing exports still describe the previously imported source.",
          ),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
  }
  call(invoke(get_value, [v("open")]), "addEventListener", [
    v("click"),
    invoke(run, [
      v(() => {
        promise(() => {
          let file = @host.checked(() => {
            optional_lookup(prop(invoke(get_value, [v("file")]), "files"), v(0))
          })
          let stamp = generation
          let is_bundle = optional_method(
            optional_method(opt(file, "name"), "toLowerCase", []),
            "endsWith",
            [v(".json")],
          )
          @host.checked(() => {
            invoke(need, [
              then_value(file, () => {
                v(
                  number(prop(file, "size")) <=
                  number(
                    if truthy(is_bundle) {
                      v(4194304)
                    } else {
                      v(1048576)
                    },
                  ),
                )
              }),
              v("Choose an ASCII grid up to 1 MiB or exported JSON up to 4 MiB"),
            ])
          })
          |> ignore
          let text = wait(() => call(file, "text", []))
          @host.checked(() => {
            invoke(need, [
              v(same(stamp, generation)),
              v("Inputs changed during file read; retry"),
            ])
          })
          |> ignore
          if truthy(is_bundle) {
            let checked = @host.checked(() => {
              call(global_value("JSON"), "parse", [invoke(reopen, [text])])
            })
            @host.checked(() => {
              invoke(need, [
                prop(checked, "ok"),
                fallback(prop(checked, "error"), () => {
                  v("Terrain bundle could not be reopened")
                }),
              ])
            })
            |> ignore
            let next = prop(checked, "bundle")
            @host.checked(() => {
              put(
                invoke(get_value, [v("tile")]),
                "value",
                prop(next, "tile_id"),
              )
            })
            |> ignore
            @host.checked(() => {
              put(
                invoke(get_value, [v("frame")]),
                "value",
                prop(next, "coordinate_frame"),
              )
            })
            |> ignore
            @host.checked(() => {
              put(
                invoke(get_value, [v("unit")]),
                "value",
                prop(next, "horizontal_unit"),
              )
            })
            |> ignore
            @host.checked(() => {
              put(
                invoke(get_value, [v("note")]),
                "value",
                prop(next, "source_note"),
              )
            })
            |> ignore
            @host.checked(() => {
              put(invoke(get_value, [v("metres")]), "checked", v(true))
            })
            |> ignore
            @host.checked(() => invoke(adopt, [next])) |> ignore
          } else {
            @host.checked(() => {
              invoke(need, [
                prop(invoke(get_value, [v("metres")]), "checked"),
                v("Confirm that source elevations are already metres"),
              ])
            })
            |> ignore
            @host.checked(() => {
              invoke(adopt, [
                invoke(
                  parse,
                  spread([
                    sequence([text]),
                    v(
                      call(global_value("Array"), "from", [invoke(metadata, [])]),
                    ),
                  ]).cast(),
                ),
              ])
            })
            |> ignore
          }
          undef()
        })
      }),
    ]),
  ])
  |> ignore
  call(invoke(get_value, [v("sample")]), "addEventListener", [
    v("click"),
    v(() => {
      ({
        let prior = generation
        ({
          generation = combine(generation, v(1))
          generation
        })
        |> ignore
        prior
      })
      |> ignore
      let next = invoke(parse, [
        prop(prop(api_bindings, "dependency_2"), "exampleAnalysisAscii"),
        v("synthetic-ridge"),
        v("Synthetic local Cartesian frame; no surveyed lunar coordinates"),
        v("m"),
        v(
          "Bundled synthetic ridge demonstration, Apache-2.0; not observed lunar terrain.",
        ),
      ])
      put(invoke(get_value, [v("tile")]), "value", prop(next, "tile_id"))
      |> ignore
      put(
        invoke(get_value, [v("frame")]),
        "value",
        prop(next, "coordinate_frame"),
      )
      |> ignore
      put(invoke(get_value, [v("unit")]), "value", v("m")) |> ignore
      put(invoke(get_value, [v("note")]), "value", prop(next, "source_note"))
      |> ignore
      put(invoke(get_value, [v("metres")]), "checked", v(true)) |> ignore
      invoke(adopt, [next]) |> ignore
      undef()
    }),
  ])
  |> ignore
  call(invoke(get_value, [v("clear")]), "addEventListener", [
    v("click"),
    v(() => {
      ({
        let prior = generation
        ({
          generation = combine(generation, v(1))
          generation
        })
        |> ignore
        prior
      })
      |> ignore
      ({
        bundle = absent
        bundle
      })
      |> ignore
      ({
        selected = v(0)
        selected
      })
      |> ignore
      invoke(render, []) |> ignore
      invoke(status, [
        v("Imported terrain cleared. The existing mission study is unchanged."),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  undef()
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  put(
    global_value("globalThis"),
    "__moonmoonBindTerrainImport",
    v((convert : V, reopen : V, analyze : V, route : V) => {
      bind_terrain_import(
        global_value("document"),
        convert,
        reopen,
        analyze,
        route,
      )
    }),
  )
  |> ignore
  obj([
    ("exampleAscii", example_ascii),
    ("bindTerrainImport", v(bind_terrain_import)),
  ])
}
