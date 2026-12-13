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
  sequence,
  entries,
  spread,
  fallback,
  coalesce,
  then_value,
  default_value,
  throw_value,
  wrap_exception,
  fallthrough,
  absent,
}

///|
let example_analysis_ascii : V = v(
  "ncols 7\nnrows 5\nxllcorner 1000\nyllcorner 2000\ncellsize 10\nNODATA_value -9999\n104 105 107 115 107 105 104\n103 104 106 114 106 104 103\n102 103 105 113 105 103 102\n101 102 104 112 104 -9999 101\n100 101 103 111 103 101 100\n",
)

///|
fn analysis_state() -> V {
  return obj([
    ("axis", v("row")),
    ("index", v("0")),
    ("threshold", v("15")),
    ("result", absent),
  ])
}

///|
fn calculate_analysis(bundle : V, state : V, analyze : V) -> V {
  let index = invoke(global_value("Number"), [prop(state, "index")])
  let threshold = invoke(global_value("Number"), [prop(state, "threshold")])
  if truthy(
      fallback(
        fallback(
          fallback(v(!truthy(call(prop(state, "index"), "trim", []))), () => {
            v(!truthy(call(global_value("Number"), "isSafeInteger", [index])))
          }),
          () => v(number(index) < 0.0),
        ),
        () => {
          v(
            number(index) >=
            number(
              if truthy(v(same(prop(state, "axis"), v("row")))) {
                prop(bundle, "rows")
              } else {
                prop(bundle, "cols")
              },
            ),
          )
        },
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("Choose a zero-based transect index within the raster"),
      ]),
    )
  }
  if truthy(
      fallback(
        fallback(
          fallback(v(!truthy(call(prop(state, "threshold"), "trim", []))), () => {
            v(!truthy(call(global_value("Number"), "isFinite", [threshold])))
          }),
          () => v(number(threshold) < 0.0),
        ),
        () => v(number(threshold) >= 90.0),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("Choose a screening threshold from 0 to less than 90 degrees"),
      ]),
    )
  }
  let checked = call(global_value("JSON"), "parse", [
    invoke(analyze, [
      call(global_value("JSON"), "stringify", [bundle]),
      prop(state, "axis"),
      index,
      threshold,
    ]),
  ])
  if truthy(v(!truthy(prop(checked, "ok")))) {
    return throw_value(
      make(global_value("Error"), [
        fallback(prop(checked, "error"), () => v("Terrain analysis failed")),
      ]),
    )
  }
  return prop(checked, "analysis")
}

///|
fn profile_runs(points : V) -> V {
  let runs = sequence([])
  let mut current = sequence([])
  for point in entries(points) {
    if truthy(v(same(prop(point, "elevation_m"), absent))) {
      if truthy(prop(current, "length")) {
        call(runs, "push", [current]) |> ignore
      }
      ({
        current = sequence([])
        current
      })
      |> ignore
    } else {
      call(current, "push", [point]) |> ignore
    }
  }
  if truthy(prop(current, "length")) {
    call(runs, "push", [current]) |> ignore
  }
  return runs
}

///|
fn render_terrain_analysis(arg_0 : V) -> V {
  let group_1644 = arg_0
  let document = prop(group_1644, "document")
  let output = prop(group_1644, "output")
  let bundle = prop(group_1644, "bundle")
  let analyze = prop(group_1644, "analyze")
  let state = prop(group_1644, "state")
  let download = prop(group_1644, "download")
  let active = prop(group_1644, "active")
  let select_cell = prop(group_1644, "selectCell")
  let selected = prop(group_1644, "selected")
  let el = v((tag : V, text : V, arg_2 : V) => {
    let attrs = default_value(arg_2, () => obj([]))
    let node = call(document, "createElement", [tag])
    if truthy(v(!same(text, undef()))) {
      put(node, "textContent", text) |> ignore
    }
    for
      element_1886 in entries(call(global_value("Object"), "entries", [attrs])) {
      let group_1886 = element_1886
      let key = opt(group_1886, "0")
      let value = opt(group_1886, "1")
      call(node, "setAttribute", [key, value]) |> ignore
    }
    return node
  })
  let section = invoke(el, [
    v("section"),
    undef(),
    obj([
      ("class", v("terrain-analysis")),
      ("aria-label", v("Metric terrain analysis")),
    ]),
  ])
  call(output, "appendChild", [section]) |> ignore
  call(section, "appendChild", [
    invoke(el, [v("h3"), v("Analyze slopes, roughness and a terrain profile")]),
  ])
  |> ignore
  call(section, "appendChild", [
    invoke(el, [
      v("p"),
      v(
        "A local 3×3 plane estimates slope and RMS vertical roughness. Boundary cells and incomplete neighborhoods remain unknown. Row/column profiles use adjacent known elevations only. Screening is exploratory and is not a rover limit or safety certification.",
      ),
    ]),
  ])
  |> ignore
  if truthy(v(!same(prop(bundle, "horizontal_unit"), v("m")))) {
    call(section, "appendChild", [
      invoke(el, [
        v("p"),
        v(
          "Analysis unavailable for degree grids. Reproject externally into a documented metre frame before importing again. Elevation inspection and source export remain available.",
        ),
        obj([("role", v("status"))]),
      ]),
    ])
    |> ignore
    return undef()
  }
  let axis = invoke(el, [
    v("select"),
    undef(),
    obj([("id", v("terrain-analysis-axis"))]),
  ])
  for
    element_2857 in entries(
      sequence([
        sequence([v("row"), v("Row: increasing source x")]),
        sequence([v("column"), v("Column: decreasing source y")]),
      ]),
    ) {
    let group_2857 = element_2857
    let value = opt(group_2857, "0")
    let text = opt(group_2857, "1")
    let option = invoke(el, [v("option"), text])
    put(option, "value", value) |> ignore
    call(axis, "appendChild", [option]) |> ignore
  }
  put(axis, "value", prop(state, "axis")) |> ignore
  let index = invoke(el, [
    v("input"),
    undef(),
    obj([
      ("id", v("terrain-analysis-index")),
      ("type", v("number")),
      ("min", v("0")),
      ("step", v("1")),
    ]),
  ])
  put(index, "value", prop(state, "index")) |> ignore
  let threshold = invoke(el, [
    v("input"),
    undef(),
    obj([
      ("id", v("terrain-analysis-threshold")),
      ("type", v("number")),
      ("min", v("0")),
      ("max", v("89.999999")),
      ("step", v("any")),
    ]),
  ])
  put(threshold, "value", prop(state, "threshold")) |> ignore
  for
    element_3399 in entries(
      sequence([
        sequence([axis, v("Transect direction")]),
        sequence([index, v("Row/column index (zero-based)")]),
        sequence([threshold, v("Slope screening threshold (degrees)")]),
      ]),
    ) {
    let group_3399 = element_3399
    let control = opt(group_3399, "0")
    let label = opt(group_3399, "1")
    let wrapper = invoke(el, [v("label"), label])
    call(wrapper, "appendChild", [control]) |> ignore
    call(section, "appendChild", [wrapper]) |> ignore
  }
  let status = invoke(el, [
    v("p"),
    v("Choose a transect and screening threshold, then calculate."),
    obj([
      ("id", v("terrain-analysis-status")),
      ("role", v("status")),
      ("aria-live", v("polite")),
    ]),
  ])
  let refresh_index = v(() => {
    call(index, "setAttribute", [
      v("max"),
      invoke(global_value("String"), [
        v(
          number(
            if truthy(v(same(prop(state, "axis"), v("row")))) {
              prop(bundle, "rows")
            } else {
              prop(bundle, "cols")
            },
          ) -
          1.0,
        ),
      ]),
    ])
  })
  invoke(refresh_index, []) |> ignore
  call(axis, "addEventListener", [
    v("change"),
    v(() => {
      if truthy(v(!truthy(invoke(active, [])))) {
        return undef()
      }
      put(state, "axis", prop(axis, "value")) |> ignore
      invoke(refresh_index, []) |> ignore
      put(
        status,
        "textContent",
        v(
          "Inputs changed. Calculate to update the evidence. Existing exports still describe the last calculation.",
        ),
      )
      |> ignore
      undef()
    }),
  ])
  |> ignore
  for
    element_4196 in entries(
      sequence([
        sequence([index, v("index")]),
        sequence([threshold, v("threshold")]),
      ]),
    ) {
    let group_4196 = element_4196
    let control = opt(group_4196, "0")
    let key = opt(group_4196, "1")
    call(control, "addEventListener", [
      v("input"),
      v(() => {
        if truthy(v(!truthy(invoke(active, [])))) {
          return undef()
        }
        put(state, string(key), prop(control, "value")) |> ignore
        put(
          status,
          "textContent",
          v(
            "Inputs changed. Calculate to update the evidence. Existing exports still describe the last calculation.",
          ),
        )
        |> ignore
        undef()
      }),
    ])
    |> ignore
  }
  let calculate = invoke(el, [
    v("button"),
    v("Calculate terrain analysis"),
    obj([("id", v("terrain-analysis-calculate")), ("type", v("button"))]),
  ])
  call(section, "appendChild", [calculate]) |> ignore
  call(section, "appendChild", [status]) |> ignore
  let results = invoke(el, [
    v("div"),
    undef(),
    obj([("id", v("terrain-analysis-results"))]),
  ])
  call(section, "appendChild", [results]) |> ignore
  let render = v(() => {
    call(results, "replaceChildren", []) |> ignore
    let result_value = prop(state, "result")
    if truthy(v(!truthy(result_value))) {
      return undef()
    }
    let params = prop(result_value, "parameters")
    let summary = prop(result_value, "profile_summary")
    let grid = prop(result_value, "grid_summary")
    call(results, "appendChild", [
      invoke(el, [
        v("h4"),
        v(
          "Calculated " +
          string(prop(params, "axis")) +
          " " +
          string(prop(params, "index")) +
          "; screening above " +
          string(prop(params, "slope_threshold_deg")) +
          "°",
        ),
      ]),
    ])
    |> ignore
    call(results, "appendChild", [
      invoke(el, [
        v("p"),
        v(
          string(prop(grid, "estimated_cells")) +
          " local estimates; " +
          string(prop(grid, "unknown_cells")) +
          " unknown cells; " +
          string(prop(grid, "threshold_exceeded_cells")) +
          " above threshold. A below-threshold estimate is not a safety finding.",
        ),
      ]),
    ])
    |> ignore
    call(results, "appendChild", [
      invoke(el, [
        v("p"),
        v(
          string(prop(summary, "known_samples")) +
          "/" +
          string(prop(summary, "sample_count")) +
          " known profile elevations. Horizontal span " +
          string(prop(summary, "horizontal_span_m")) +
          " m; measured adjacent distance " +
          string(prop(summary, "measured_segment_distance_m")) +
          " m; " +
          string(prop(summary, "unknown_segments")) +
          " unknown segments. Observed ascent " +
          string(prop(summary, "observed_ascent_m")) +
          " m; descent " +
          string(prop(summary, "observed_descent_m")) +
          " m" +
          string(
            if truthy(prop(summary, "complete_elevation_coverage")) {
              v("")
            } else {
              v(" (partial coverage)")
            },
          ) +
          ".",
        ),
      ]),
    ])
    |> ignore
    let current = lookup(prop(result_value, "cells"), selected)
    call(results, "appendChild", [
      invoke(el, [
        v("p"),
        v(
          "Selected cell [" +
          string(prop(current, "row")) +
          "," +
          string(prop(current, "col")) +
          "]: " +
          string(prop(current, "estimate_status")) +
          "; slope " +
          string(coalesce(prop(current, "slope_deg"), () => v("unknown"))) +
          "°; roughness RMS " +
          string(coalesce(prop(current, "roughness_rms_m"), () => v("unknown"))) +
          " m; " +
          string(prop(current, "slope_screening")) +
          ".",
        ),
        obj([("id", v("terrain-analysis-cell-detail"))]),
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
    call(svg, "setAttribute", [v("class"), v("terrain-import-map")]) |> ignore
    call(svg, "setAttribute", [v("role"), v("img")]) |> ignore
    call(svg, "setAttribute", [
      v("aria-label"),
      v(
        "Slope screening map. Red exceeds threshold, blue is within threshold, crossed gray is unknown. Cell selector above gives textual estimates.",
      ),
    ])
    |> ignore
    for cell in entries(prop(result_value, "cells")) {
      let rect = call(document, "createElementNS", [
        v("http://www.w3.org/2000/svg"),
        v("rect"),
      ])
      for
        element_6616 in entries(
          call(global_value("Object"), "entries", [
            obj([
              ("x", prop(cell, "col")),
              ("y", prop(cell, "row")),
              ("width", v(1)),
              ("height", v(1)),
              (
                "fill",
                if truthy(v(same(prop(cell, "slope_screening"), v("unknown")))) {
                  v("#666")
                } else if truthy(
                    v(
                      same(
                        prop(cell, "slope_screening"),
                        v("threshold-exceeded"),
                      ),
                    ),
                  ) {
                  v("#d2533e")
                } else {
                  v("#247b9e")
                },
              ),
              (
                "stroke",
                if truthy(
                    v(
                      same(
                        combine(
                          v(
                            number(prop(cell, "row")) *
                            number(prop(bundle, "cols")),
                          ),
                          prop(cell, "col"),
                        ),
                        selected,
                      ),
                    ),
                  ) {
                  v("#fff")
                } else {
                  v("#222")
                },
              ),
              ("stroke-width", v(0.04)),
            ]),
          ]),
        ) {
        let group_6616 = element_6616
        let key = opt(group_6616, "0")
        let value = opt(group_6616, "1")
        call(rect, "setAttribute", [
          key,
          invoke(global_value("String"), [value]),
        ])
        |> ignore
      }
      call(rect, "addEventListener", [
        v("click"),
        v(() => {
          if truthy(invoke(active, [])) {
            invoke(select_cell, [
              combine(
                v(number(prop(cell, "row")) * number(prop(bundle, "cols"))),
                prop(cell, "col"),
              ),
            ])
            |> ignore
          }
          undef()
        }),
      ])
      |> ignore
      call(svg, "appendChild", [rect]) |> ignore
      if truthy(v(same(prop(cell, "slope_screening"), v("unknown")))) {
        let cross = call(document, "createElementNS", [
          v("http://www.w3.org/2000/svg"),
          v("path"),
        ])
        for
          element_7238 in entries(
            call(global_value("Object"), "entries", [
              obj([
                (
                  "d",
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
                ),
                ("stroke", v("#ddd")),
                ("stroke-width", v(0.06)),
                ("pointer-events", v("none")),
              ]),
            ]),
          ) {
          let group_7238 = element_7238
          let key = opt(group_7238, "0")
          let value = opt(group_7238, "1")
          call(cross, "setAttribute", [
            key,
            invoke(global_value("String"), [value]),
          ])
          |> ignore
        }
        call(svg, "appendChild", [cross]) |> ignore
      }
    }
    call(results, "appendChild", [svg]) |> ignore
    call(results, "appendChild", [
      invoke(el, [
        v("p"),
        v(
          "Slope screening: red exceeds threshold; blue is within threshold; gray × is unknown. Roughness is a separate vertical RMS residual, not used in the slope screening.",
        ),
      ]),
    ])
    |> ignore
    let profile = call(document, "createElementNS", [
      v("http://www.w3.org/2000/svg"),
      v("svg"),
    ])
    call(profile, "setAttribute", [v("viewBox"), v("0 0 640 200")]) |> ignore
    call(profile, "setAttribute", [v("class"), v("terrain-analysis-profile")])
    |> ignore
    call(profile, "setAttribute", [v("role"), v("img")]) |> ignore
    call(profile, "setAttribute", [
      v("aria-label"),
      v(
        "Elevation profile. Gaps are not connected. Exact coordinates and signed grades are in the table below.",
      ),
    ])
    |> ignore
    let known = call(prop(result_value, "profile"), "filter", [
      v((point : V) => v(!same(prop(point, "elevation_m"), absent))),
    ])
    if truthy(prop(known, "length")) {
      let low = call(
        global_value("Math"),
        "min",
        spread([
          v(
            call(global_value("Array"), "from", [
              call(known, "map", [v((p : V) => prop(p, "elevation_m"))]),
            ]),
          ),
        ]).cast(),
      )
      let high = call(
        global_value("Math"),
        "max",
        spread([
          v(
            call(global_value("Array"), "from", [
              call(known, "map", [v((p : V) => prop(p, "elevation_m"))]),
            ]),
          ),
        ]).cast(),
      )
      let x = v((p : V) => {
        combine(
          v(30),
          v(
            580.0 *
            number(prop(p, "distance_m")) /
            number(fallback(prop(summary, "horizontal_span_m"), () => v(1))),
          ),
        )
      })
      let scale = call(global_value("Math"), "max", [
        call(global_value("Math"), "abs", [low]),
        call(global_value("Math"), "abs", [high]),
        v(1),
      ])
      let y = v((p : V) => {
        v(
          170.0 -
          140.0 *
          (
            number(prop(p, "elevation_m")) / number(scale) -
            number(low) / number(scale)
          ) /
          number(
            fallback(
              v(number(high) / number(scale) - number(low) / number(scale)),
              () => v(1),
            ),
          ),
        )
      })
      for run in entries(profile_runs(prop(result_value, "profile"))) {
        let path = call(document, "createElementNS", [
          v("http://www.w3.org/2000/svg"),
          v("polyline"),
        ])
        call(path, "setAttribute", [
          v("points"),
          call(
            call(run, "map", [
              v((p : V) => {
                v(string(invoke(x, [p])) + "," + string(invoke(y, [p])))
              }),
            ]),
            "join",
            [v(" ")],
          ),
        ])
        |> ignore
        call(path, "setAttribute", [v("fill"), v("none")]) |> ignore
        call(path, "setAttribute", [v("stroke"), v("#5bbfdd")]) |> ignore
        call(path, "setAttribute", [v("stroke-width"), v("2")]) |> ignore
        call(profile, "appendChild", [path]) |> ignore
        for point in entries(run) {
          let dot = call(document, "createElementNS", [
            v("http://www.w3.org/2000/svg"),
            v("circle"),
          ])
          call(dot, "setAttribute", [
            v("cx"),
            invoke(global_value("String"), [invoke(x, [point])]),
          ])
          |> ignore
          call(dot, "setAttribute", [
            v("cy"),
            invoke(global_value("String"), [invoke(y, [point])]),
          ])
          |> ignore
          call(dot, "setAttribute", [v("r"), v("3")]) |> ignore
          call(dot, "setAttribute", [v("fill"), v("#fff")]) |> ignore
          call(profile, "appendChild", [dot]) |> ignore
        }
      }
      call(results, "appendChild", [
        invoke(el, [
          v("p"),
          v(
            "Profile axes: horizontal distance 0–" +
            string(prop(summary, "horizontal_span_m")) +
            " m; elevation " +
            string(low) +
            "–" +
            string(high) +
            " m. Dots are cell-center samples; lines are visual guides only.",
          ),
        ]),
      ])
      |> ignore
    } else {
      call(results, "appendChild", [
        invoke(el, [
          v("p"),
          v(
            "No known elevations in this transect. No profile line can be drawn.",
          ),
        ]),
      ])
      |> ignore
    }
    call(results, "appendChild", [profile]) |> ignore
    let table = invoke(el, [v("table")])
    call(table, "appendChild", [
      invoke(el, [
        v("caption"),
        v(
          "Exact transect samples; grade describes the segment ending at that sample",
        ),
      ]),
    ])
    |> ignore
    let heading = invoke(el, [v("tr")])
    for
      text in entries(
        sequence([
          v("Row/col"),
          v("Distance (m)"),
          v("Elevation (m)"),
          v("Segment"),
          v("Rise (m)"),
          v("Grade (%)"),
          v("Grade (°)"),
        ]),
      ) {
      call(heading, "appendChild", [
        invoke(el, [v("th"), text, obj([("scope", v("col"))])]),
      ])
      |> ignore
    }
    call(table, "appendChild", [heading]) |> ignore
    for point in entries(prop(result_value, "profile")) {
      let row = invoke(el, [v("tr")])
      for
        value in entries(
          sequence([
            v(string(prop(point, "row")) + "/" + string(prop(point, "col"))),
            prop(point, "distance_m"),
            coalesce(prop(point, "elevation_m"), () => v("NODATA")),
            prop(point, "segment_status"),
            coalesce(prop(point, "rise_m"), () => v("unknown")),
            coalesce(prop(point, "grade_percent"), () => v("unknown")),
            coalesce(prop(point, "grade_deg"), () => v("unknown")),
          ]),
        ) {
        call(row, "appendChild", [
          invoke(el, [v("td"), invoke(global_value("String"), [value])]),
        ])
        |> ignore
      }
      call(table, "appendChild", [row]) |> ignore
    }
    let scroll = invoke(el, [
      v("div"),
      undef(),
      obj([("class", v("terrain-import-table"))]),
    ])
    call(scroll, "appendChild", [table]) |> ignore
    call(results, "appendChild", [scroll]) |> ignore
    call(results, "appendChild", [
      invoke(el, [
        v("p"),
        prop(result_value, "analysis_digest"),
        obj([("class", v("terrain-import-digest"))]),
      ]),
    ])
    |> ignore
    for
      element_10581 in entries(
        sequence([
          sequence([
            v("profile-csv"),
            v("Download profile CSV"),
            prop(result_value, "profile_csv"),
            v("-profile.csv"),
            v("text/csv"),
          ]),
          sequence([
            v("cells-csv"),
            v("Download slope/roughness CSV"),
            prop(result_value, "cells_csv"),
            v("-cells.csv"),
            v("text/csv"),
          ]),
          sequence([
            v("report"),
            v("Download readable analysis report"),
            prop(result_value, "report_markdown"),
            v("-analysis.md"),
            v("text/markdown"),
          ]),
          sequence([
            v("evidence"),
            v("Download complete analysis evidence"),
            combine(
              call(global_value("JSON"), "stringify", [
                result_value,
                absent,
                v(2),
              ]),
              v("\n"),
            ),
            v("-analysis.json"),
            v("application/json"),
          ]),
        ]),
      ) {
      let group_10581 = element_10581
      let name = opt(group_10581, "0")
      let label = opt(group_10581, "1")
      let text = opt(group_10581, "2")
      let suffix = opt(group_10581, "3")
      let type_value = opt(group_10581, "4")
      let button = invoke(el, [
        v("button"),
        label,
        obj([
          ("id", combine(v("terrain-analysis-"), name)),
          ("type", v("button")),
        ]),
      ])
      call(button, "addEventListener", [
        v("click"),
        v(() => {
          if truthy(
              then_value(invoke(active, []), () => {
                v(same(prop(state, "result"), result_value))
              }),
            ) {
            invoke(download, [
              text,
              combine(prop(bundle, "tile_id"), suffix),
              type_value,
            ])
            |> ignore
          }
          undef()
        }),
      ])
      |> ignore
      call(results, "appendChild", [button]) |> ignore
    }
    call(results, "appendChild", [
      invoke(el, [
        v("p"),
        v(
          "Evidence includes the verified source bundle, method, parameters, null estimates and CSV digests. Recompute revised assumptions as new evidence. Source frame, units and truth remain unverified; no mission acceptance or physical readiness.",
        ),
      ]),
    ])
    |> ignore
    undef()
  })
  call(calculate, "addEventListener", [
    v("click"),
    v(() => {
      if truthy(v(!truthy(invoke(active, [])))) {
        return undef()
      }
      let attempted = wrap_exception(() => {
        put(state, "result", calculate_analysis(bundle, state, analyze))
        |> ignore
        invoke(render, []) |> ignore
        put(
          status,
          "textContent",
          v(
            "Analysis calculated for the imported source. Unknown coverage remains explicit.",
          ),
        )
        |> ignore
        fallthrough
      })
      match attempted {
        Ok(value) => if !same(value, fallthrough) { return value }
        Err(thrown) => {
          let error_value = thrown
          put(
            status,
            "textContent",
            v(
              string(prop(error_value, "message")) +
              ". " +
              string(
                if truthy(prop(state, "result")) {
                  v("Previous calculation remains available.")
                } else {
                  v("")
                },
              ),
            ),
          )
          |> ignore
        }
      }
      undef()
    }),
  ])
  |> ignore
  invoke(render, []) |> ignore
  undef()
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  @host.set_thrower(prop(bindings, "throwValue"))
  obj([
    ("exampleAnalysisAscii", example_analysis_ascii),
    ("analysisState", v(analysis_state)),
    ("calculateAnalysis", v(calculate_analysis)),
    ("profileRuns", v(profile_runs)),
    ("renderTerrainAnalysis", v(render_terrain_analysis)),
  ])
}
