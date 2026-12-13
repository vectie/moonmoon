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
  then_value,
  type_name,
  scalar,
  throw_value,
  wrap_exception,
  absent,
}

///|
let k_study_map_limits : V = call(global_value("Object"), "freeze", [
  obj([("samples", v(4096)), ("routeCells", v(256)), ("alternatives", v(8))]),
])

///|
let need : V = v((ok : V, message : V) => {
  if truthy(v(!truthy(ok))) {
    return throw_value(make(global_value("Error"), [message]))
  }
  undef()
})

///|
let integer : V = v((value : V) => {
  then_value(
    then_value(call(global_value("Number"), "isInteger", [value]), () => {
      v(number(value) >= -2147483648.0)
    }),
    () => v(number(value) <= 2147483647.0),
  )
})

///|
let cell_key : V = v((row : V, col : V) => v(string(row) + "," + string(col)))

///|
let edge_key : V = v((from_value : V, to : V) => {
  v(
    string(prop(from_value, "row")) +
    "," +
    string(prop(from_value, "col")) +
    ">" +
    string(prop(to, "row")) +
    "," +
    string(prop(to, "col")),
  )
})

///|
let number_text : V = make(global_value("RegExp"), [
  v("^[+-]?(?:\\d+(?:\\.\\d*)?|\\.\\d+)(?:[eE][+-]?\\d+)?$"),
  v(""),
])

///|
let numeric : V = v((text : V) => {
  then_value(call(number_text, "test", [text]), () => {
    call(global_value("Number"), "isFinite", [
      invoke(global_value("Number"), [text]),
    ])
  })
})

///|
fn terrain_samples(source : V) -> V {
  invoke(need, [
    then_value(source, () => {
      v(same(v(type_name(prop(source, "text"))), v("string")))
    }),
    v("Exact frozen terrain source is missing"),
  ])
  |> ignore
  let lines = call(prop(source, "text"), "split", [
    make(global_value("RegExp"), [v("\\r?\\n"), v("")]),
  ])
  invoke(need, [
    v(
      same(
        call(call(lines, "shift", []), "trim", []),
        v("tile_id,row,col,elevation_m"),
      ),
    ),
    v("Unsupported terrain CSV header; expected tile_id,row,col,elevation_m"),
  ])
  |> ignore
  let samples = sequence([])
  let by_cell = make(global_value("Map"), [])
  for element_1061 in entries(call(lines, "entries", [])) {
    let group_1061 = element_1061
    let index = opt(group_1061, "0")
    let line = opt(group_1061, "1")
    if truthy(v(!truthy(call(line, "trim", [])))) {
      continue
    }
    invoke(need, [
      v(scalar(samples, "length") < number(prop(k_study_map_limits, "samples"))),
      v("Terrain exceeds the 4096-sample map limit; no samples were truncated"),
    ])
    |> ignore
    let fields = call(call(line, "split", [v(",")]), "map", [
      v((value : V) => call(value, "trim", [])),
    ])
    invoke(need, [
      then_value(
        then_value(v(same(prop(fields, "length"), v(4))), () => {
          lookup(fields, v(0))
        }),
        () => v(!truthy(call(line, "includes", [v("\"")]))),
      ),
      v(
        "Unsupported terrain CSV record on line " + string(combine(index, v(2))),
      ),
    ])
    |> ignore
    invoke(need, [
      then_value(
        then_value(
          then_value(
            then_value(
              call(
                make(global_value("RegExp"), [v("^[+-]?\\d+$"), v("")]),
                "test",
                [lookup(fields, v(1))],
              ),
              () => {
                call(
                  make(global_value("RegExp"), [v("^[+-]?\\d+$"), v("")]),
                  "test",
                  [lookup(fields, v(2))],
                )
              },
            ),
            () => {
              invoke(integer, [
                invoke(global_value("Number"), [lookup(fields, v(1))]),
              ])
            },
          ),
          () => {
            invoke(integer, [
              invoke(global_value("Number"), [lookup(fields, v(2))]),
            ])
          },
        ),
        () => invoke(numeric, [lookup(fields, v(3))]),
      ),
      v(
        "Malformed or nonfinite terrain sample on line " +
        string(combine(index, v(2))),
      ),
    ])
    |> ignore
    let group_1660 = call(call(fields, "slice", [v(1)]), "map", [
      global_value("Number"),
    ])
    let row = opt(group_1660, "0")
    let col = opt(group_1660, "1")
    let elevation = opt(group_1660, "2")
    let key = invoke(cell_key, [row, col])
    invoke(need, [
      v(!truthy(call(by_cell, "has", [key]))),
      v(
        "Ambiguous duplicate terrain cell [" +
        string(row) +
        "," +
        string(col) +
        "]; no sample was chosen",
      ),
    ])
    |> ignore
    let sample = obj([
      ("row", row),
      ("col", col),
      ("elevation", elevation),
      ("tile", lookup(fields, v(0))),
    ])
    call(by_cell, "set", [key, sample]) |> ignore
    call(samples, "push", [sample]) |> ignore
  }
  invoke(need, [
    v(scalar(samples, "length") > 0.0),
    v("Terrain CSV contains no samples"),
  ])
  |> ignore
  return obj([("samples", samples), ("byCell", by_cell)])
}

///|
fn study_route_map(study : V) -> V {
  let attempted = wrap_exception(() => {
    let alternatives = prop(study, "alternatives")
    let site = prop(prop(study, "dossier"), "site")
    invoke(need, [
      then_value(
        then_value(call(global_value("Array"), "isArray", [alternatives]), () => {
          v(scalar(alternatives, "length") > 0.0)
        }),
        () => {
          v(
            scalar(alternatives, "length") <=
            number(prop(k_study_map_limits, "alternatives")),
          )
        },
      ),
      v("Map supports at most 8 alternatives"),
    ])
    |> ignore
    invoke(need, [
      then_value(v(same(v(type_name(prop(site, "frame"))), v("string"))), () => {
        call(prop(site, "frame"), "trim", [])
      }),
      v("Declared site frame is missing"),
    ])
    |> ignore
    let environment = prop(
      prop(lookup(alternatives, v(0)), "design"),
      "environment",
    )
    let source_ref = prop(environment, "terrain_source_path")
    let sources = call(prop(prop(study, "dossier"), "sources"), "filter", [
      v((source : V) => v(same(prop(source, "artifact_ref"), source_ref))),
    ])
    invoke(need, [
      v(same(prop(sources, "length"), v(1))),
      v("Exact frozen terrain source is missing or ambiguous"),
    ])
    |> ignore
    let source = lookup(sources, v(0))
    let group_2901 = terrain_samples(source)
    let samples = prop(group_2901, "samples")
    let by_cell = prop(group_2901, "byCell")
    let cell_size = prop(environment, "cell_size_m")
    invoke(need, [
      then_value(call(global_value("Number"), "isFinite", [cell_size]), () => {
        v(number(cell_size) > 0.0)
      }),
      v("Map requires a finite positive declared cell_size_m"),
    ])
    |> ignore
    let routes = call(alternatives, "map", [
      v((item : V, index : V) => {
        let env = prop(prop(item, "design"), "environment")
        let cells = prop(env, "path_cells")
        invoke(need, [
          then_value(v(same(prop(env, "terrain_source_path"), source_ref)), () => {
            v(same(prop(env, "cell_size_m"), cell_size))
          }),
          v(
            "Map alternatives must share the exact frozen terrain and cell size",
          ),
        ])
        |> ignore
        invoke(need, [
          then_value(
            then_value(call(global_value("Array"), "isArray", [cells]), () => {
              v(scalar(cells, "length") >= 2.0)
            }),
            () => {
              v(
                scalar(cells, "length") <=
                number(prop(k_study_map_limits, "routeCells")),
              )
            },
          ),
          v(
            string(prop(item, "session_id")) +
            ": map requires 2–256 route cells; no route was truncated",
          ),
        ])
        |> ignore
        let points = call(cells, "map", [
          v((cell : V, ordinal : V) => {
            invoke(need, [
              then_value(
                then_value(call(global_value("Array"), "isArray", [cell]), () => {
                  v(same(prop(cell, "length"), v(2)))
                }),
                () => call(cell, "every", [integer]),
              ),
              v(
                string(prop(item, "session_id")) +
                ": malformed [row,column] at route cell " +
                string(combine(ordinal, v(1))),
              ),
            ])
            |> ignore
            let group_3769 = cell
            let row = opt(group_3769, "0")
            let col = opt(group_3769, "1")
            let sample = call(by_cell, "get", [invoke(cell_key, [row, col])])
            return obj([
              ("row", row),
              ("col", col),
              ("ordinal", ordinal),
              ("sample", fallback(sample, () => absent)),
            ])
          }),
        ])
        let route_counts = make(global_value("Map"), [])
        let evidence = make(global_value("Map"), [])
        for n = v(1)
            truthy(v(number(n) < scalar(points, "length")))
            n = v(number(n) + 1.0) {
          let key = invoke(edge_key, [
            lookup(points, v(number(n) - 1.0)),
            lookup(points, n),
          ])
          call(route_counts, "set", [
            key,
            combine(
              fallback(call(route_counts, "get", [key]), () => v(0)),
              v(1),
            ),
          ])
          |> ignore
        }
        let retained = prop(prop(item, "result"), "segment_evidence")
        let evidence_supported = then_value(
          call(global_value("Array"), "isArray", [retained]),
          () => {
            v(
              scalar(retained, "length") <=
              number(prop(k_study_map_limits, "routeCells")) - 1.0,
            )
          },
        )
        if truthy(evidence_supported) {
          for entry in entries(retained) {
            if truthy(
                fallback(v(!truthy(entry)), () => {
                  v(
                    !truthy(
                      call(
                        sequence([
                          prop(entry, "from_row"),
                          prop(entry, "from_col"),
                          prop(entry, "to_row"),
                          prop(entry, "to_col"),
                        ]),
                        "every",
                        [integer],
                      ),
                    ),
                  )
                }),
              ) {
              continue
            }
            let key = invoke(edge_key, [
              obj([
                ("row", prop(entry, "from_row")),
                ("col", prop(entry, "from_col")),
              ]),
              obj([
                ("row", prop(entry, "to_row")),
                ("col", prop(entry, "to_col")),
              ]),
            ])
            if truthy(v(!truthy(call(evidence, "has", [key])))) {
              call(evidence, "set", [key, sequence([])]) |> ignore
            }
            call(call(evidence, "get", [key]), "push", [entry]) |> ignore
          }
        }
        let occurrences = make(global_value("Map"), [])
        let segments = call(call(points, "slice", [v(1)]), "map", [
          v((to : V, n : V) => {
            let from_value = lookup(points, n)
            let key = invoke(edge_key, [from_value, to])
            let entries_value = fallback(call(evidence, "get", [key]), () => {
              sequence([])
            })
            let occurrence = fallback(call(occurrences, "get", [key]), () => {
              v(0)
            })
            call(occurrences, "set", [key, combine(occurrence, v(1))]) |> ignore
            let entry = if truthy(
                v(
                  same(
                    prop(entries_value, "length"),
                    call(route_counts, "get", [key]),
                  ),
                ),
              ) {
              lookup(entries_value, occurrence)
            } else {
              absent
            }
            let valid = then_value(
              then_value(entry, () => {
                call(
                  sequence([
                    v("elevation_delta_m"),
                    v("distance_m"),
                    v("slope_deg"),
                  ]),
                  "every",
                  [
                    v((field : V) => {
                      call(global_value("Number"), "isFinite", [
                        lookup(entry, field),
                      ])
                    }),
                  ],
                )
              }),
              () => v(same(v(type_name(prop(entry, "accepted"))), v("boolean"))),
            )
            let reason = if truthy(
                fallback(v(!truthy(prop(from_value, "sample"))), () => {
                  v(!truthy(prop(to, "sample")))
                }),
              ) {
              v("Exact terrain cell missing; coverage unknown")
            } else if truthy(v(!truthy(evidence_supported))) {
              v("Native segment evidence missing, unsupported or over limit")
            } else if truthy(
                v(
                  !same(
                    prop(entries_value, "length"),
                    call(route_counts, "get", [key]),
                  ),
                ),
              ) {
              v("Exact native segment evidence missing or ambiguous")
            } else if truthy(v(!truthy(valid))) {
              v("Malformed or nonfinite native segment evidence")
            } else {
              v("")
            }
            return obj([
              ("from", from_value),
              ("to", to),
              ("ordinal", n),
              (
                "evidence",
                if truthy(valid) {
                  merge([obj([]), entry, obj([])])
                } else {
                  absent
                },
              ),
              (
                "status",
                if truthy(reason) {
                  v("unknown")
                } else if truthy(prop(entry, "accepted")) {
                  v("accepted")
                } else {
                  v("rejected")
                },
              ),
              ("reason", reason),
            ])
          }),
        ])
        return obj([
          ("session", prop(item, "session_id")),
          ("routeId", prop(prop(item, "result"), "route_id")),
          ("result", prop(prop(item, "result"), "result")),
          ("index", index),
          ("points", points),
          ("segments", segments),
        ])
      }),
    ])
    let locations = sequence(
      spread([
        v(call(global_value("Array"), "from", [samples])),
        v(
          call(global_value("Array"), "from", [
            call(routes, "flatMap", [v((route : V) => prop(route, "points"))]),
          ]),
        ),
      ]).cast(),
    )
    invoke(need, [
      call(locations, "every", [
        v((point : V) => {
          then_value(
            call(global_value("Number"), "isFinite", [
              v(number(prop(point, "row")) * number(cell_size)),
            ]),
            () => {
              call(global_value("Number"), "isFinite", [
                v(number(prop(point, "col")) * number(cell_size)),
              ])
            },
          )
        }),
      ]),
      v("Declared coordinates overflow display metres"),
    ])
    |> ignore
    let rows = call(locations, "map", [v((point : V) => prop(point, "row"))])
    let cols = call(locations, "map", [v((point : V) => prop(point, "col"))])
    let bounds = obj([
      (
        "minRow",
        call(
          global_value("Math"),
          "min",
          spread([v(call(global_value("Array"), "from", [rows]))]).cast(),
        ),
      ),
      (
        "maxRow",
        call(
          global_value("Math"),
          "max",
          spread([v(call(global_value("Array"), "from", [rows]))]).cast(),
        ),
      ),
      (
        "minCol",
        call(
          global_value("Math"),
          "min",
          spread([v(call(global_value("Array"), "from", [cols]))]).cast(),
        ),
      ),
      (
        "maxCol",
        call(
          global_value("Math"),
          "max",
          spread([v(call(global_value("Array"), "from", [cols]))]).cast(),
        ),
      ),
    ])
    invoke(need, [
      then_value(
        call(global_value("Number"), "isFinite", [
          v(
            (number(prop(bounds, "maxRow")) - number(prop(bounds, "minRow"))) *
            number(cell_size),
          ),
        ]),
        () => {
          call(global_value("Number"), "isFinite", [
            v(
              (number(prop(bounds, "maxCol")) - number(prop(bounds, "minCol"))) *
              number(cell_size),
            ),
          ])
        },
      ),
      v("Declared coordinate extent overflows display metres"),
    ])
    |> ignore
    return obj([
      ("available", v(true)),
      ("frame", prop(site, "frame")),
      ("coverage", prop(site, "coverage")),
      ("uncertainty", prop(site, "uncertainty")),
      ("cellSize", cell_size),
      ("sourceRef", source_ref),
      ("sourceDigest", prop(source, "digest")),
      ("samples", samples),
      ("routes", routes),
      ("bounds", bounds),
    ])
  })
  match attempted {
    Ok(value) => return value
    Err(thrown) => {
      let error_value = thrown
      return obj([
        ("available", v(false)),
        ("reason", prop(error_value, "message")),
      ])
    }
  }
}

///|
fn project_study_cell(model : V, point : V) -> V {
  let group_7023 = prop(model, "bounds")
  let min_row = prop(group_7023, "minRow")
  let max_row = prop(group_7023, "maxRow")
  let min_col = prop(group_7023, "minCol")
  let max_col = prop(group_7023, "maxCol")
  let scale = call(global_value("Math"), "min", [
    v(
      550.0 /
      number(
        call(global_value("Math"), "max", [
          v(1),
          v(number(max_col) - number(min_col)),
        ]),
      ),
    ),
    v(
      350.0 /
      number(
        call(global_value("Math"), "max", [
          v(1),
          v(number(max_row) - number(min_row)),
        ]),
      ),
    ),
  ])
  return obj([
    (
      "x",
      combine(
        combine(
          v(70),
          v((550.0 - (number(max_col) - number(min_col)) * number(scale)) / 2.0),
        ),
        v((number(prop(point, "col")) - number(min_col)) * number(scale)),
      ),
    ),
    (
      "y",
      combine(
        combine(
          v(55),
          v((350.0 - (number(max_row) - number(min_row)) * number(scale)) / 2.0),
        ),
        v((number(prop(point, "row")) - number(min_row)) * number(scale)),
      ),
    ),
  ])
}

///|
let colors : V = sequence([
  v("#67e8f9"),
  v("#f9a8d4"),
  v("#a5b4fc"),
  v("#fde047"),
  v("#6ee7b7"),
  v("#fdba74"),
  v("#d8b4fe"),
  v("#f8fafc"),
])

///|
let coordinates : V = v((point : V, model : V) => {
  v(
    "[" +
    string(prop(point, "row")) +
    "," +
    string(prop(point, "col")) +
    "] · column offset " +
    string(v(number(prop(point, "col")) * number(prop(model, "cellSize")))) +
    " m, row offset " +
    string(v(number(prop(point, "row")) * number(prop(model, "cellSize")))) +
    " m",
  )
})

///|
let cell_detail : V = v((point : V, model : V) => {
  v(
    string(invoke(coordinates, [point, model])) +
    " · " +
    string(
      if truthy(prop(point, "sample")) {
        v(
          "exact elevation " +
          string(prop(prop(point, "sample"), "elevation")) +
          " m; tile " +
          string(prop(prop(point, "sample"), "tile")),
        )
      } else {
        v("UNKNOWN: exact terrain cell absent; no interpolation")
      },
    ),
  )
})

///|
let segment_detail : V = v((segment : V) => {
  v(
    "Segment " +
    string(combine(prop(segment, "ordinal"), v(1))) +
    ": [" +
    string(prop(prop(segment, "from"), "row")) +
    "," +
    string(prop(prop(segment, "from"), "col")) +
    "] → [" +
    string(prop(prop(segment, "to"), "row")) +
    "," +
    string(prop(prop(segment, "to"), "col")) +
    "] · " +
    string(
      if truthy(v(same(prop(segment, "status"), v("unknown")))) {
        v("UNKNOWN: " + string(prop(segment, "reason")))
      } else {
        v("native " + string(prop(segment, "status")))
      },
    ) +
    string(
      if truthy(prop(segment, "evidence")) {
        v(
          " · retained native slope " +
          string(prop(prop(segment, "evidence"), "slope_deg")) +
          " degrees; elevation delta " +
          string(prop(prop(segment, "evidence"), "elevation_delta_m")) +
          " m; distance " +
          string(prop(prop(segment, "evidence"), "distance_m")) +
          " m; accepted " +
          string(prop(prop(segment, "evidence"), "accepted")),
        )
      } else {
        v("; slope, distance and acceptance unknown")
      },
    ),
  )
})

///|
fn bind_study_route_map(document : V) -> V {
  let host = call(document, "getElementById", [v("study-route-map")])
  if truthy(v(!truthy(opt(host, "replaceChildren")))) {
    return v(() => undef())
  }
  let mut current = absent
  let element = v((tag : V, text : V) => {
    let node = call(document, "createElement", [tag])
    if truthy(v(!same(text, undef()))) {
      put(node, "textContent", text) |> ignore
    }
    return node
  })
  let attribute = v((node : V, name : V, value : V) => {
    call(node, "setAttribute", [name, invoke(global_value("String"), [value])])
  })
  let label = v((text : V, input : V) => {
    let node = invoke(element, [v("label"), text])
    call(node, "appendChild", [input]) |> ignore
    return node
  })
  return v((study : V) => {
    let identity = fallback(opt(opt(study, "envelope"), "dossier_digest"), () =>
      absent)
    if truthy(
        then_value(current, () => v(same(prop(current, "identity"), identity))),
      ) {
      return undef()
    }
    let state = obj([
      ("identity", identity),
      ("selected", v(0)),
      ("overlay", v(false)),
    ])
    ({
      current = state
      current
    })
    |> ignore
    call(host, "replaceChildren", []) |> ignore
    call(host, "appendChild", [
      invoke(element, [v("h3"), v("Frozen study route map · read-only")]),
    ])
    |> ignore
    if truthy(v(!truthy(study))) {
      call(host, "appendChild", [
        invoke(element, [
          v("p"),
          v(
            "Import or reopen a verified study to inspect its exact frozen route cells",
          ),
        ]),
      ])
      |> ignore
      return undef()
    }
    let model = study_route_map(study)
    if truthy(v(!truthy(prop(model, "available")))) {
      call(host, "appendChild", [
        invoke(element, [
          v("p"),
          combine(
            combine(v("Map unavailable: "), prop(model, "reason")),
            v(
              ". Study comparison, review, save and exact export remain available",
            ),
          ),
        ]),
      ])
      |> ignore
      return undef()
    }
    call(host, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          string(prop(prop(study, "dossier"), "study_id")) +
          " / " +
          string(prop(prop(study, "dossier"), "revision")) +
          " · " +
          string(identity),
        ),
      ]),
    ])
    |> ignore
    call(host, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          "Declared frame: " +
          string(prop(model, "frame")) +
          ". [row,column]; column increases right, row increases down. Offsets are indices × " +
          string(prop(model, "cellSize")) +
          " m, relative to declared index zero, not latitude/longitude or a surveyed origin.",
        ),
      ]),
    ])
    |> ignore
    call(host, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          "Frozen terrain: " +
          string(prop(model, "sourceRef")) +
          " · " +
          string(prop(model, "sourceDigest")) +
          ". " +
          string(prop(prop(model, "samples"), "length")) +
          " exact samples; gaps and outside coverage unknown. " +
          string(prop(model, "coverage")) +
          ". " +
          string(prop(model, "uncertainty")),
        ),
      ]),
    ])
    |> ignore
    call(host, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          "S/E mark route start/end. Solid lines: exact native segment evidence; dashed amber: unknown; red: native rejected segment. The selected route is drawn last. Overlaps retain their exact coordinates; select each session or use the full text listing to distinguish them. Dots are sample locations, not surveyed cell footprints.",
        ),
      ]),
    ])
    |> ignore
    call(host, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          "Digital-only. Native acceptance and slopes are displayed unchanged, never recomputed. Whole-grid status, unmodeled hazards and physical readiness are not inferred from this map.",
        ),
      ]),
    ])
    |> ignore
    let selection = invoke(element, [v("select")])
    put(selection, "id", v("study-map-session")) |> ignore
    for route in entries(prop(model, "routes")) {
      let option = invoke(element, [
        v("option"),
        v(
          string(combine(prop(route, "index"), v(1))) +
          ". " +
          string(prop(route, "session")) +
          " · " +
          string(prop(route, "routeId")),
        ),
      ])
      put(
        option,
        "value",
        invoke(global_value("String"), [prop(route, "index")]),
      )
      |> ignore
      call(selection, "appendChild", [option]) |> ignore
    }
    put(selection, "value", v("0")) |> ignore
    let overlay = invoke(element, [v("input")])
    put(overlay, "type", v("checkbox")) |> ignore
    put(overlay, "id", v("study-map-overlay")) |> ignore
    call(host, "appendChild", [
      invoke(label, [v("Session to inspect"), selection]),
    ])
    |> ignore
    call(host, "appendChild", [
      invoke(label, [
        v("Overlay all alternatives on the same frozen source"),
        overlay,
      ]),
    ])
    |> ignore
    let legend = invoke(element, [v("p")])
    put(legend, "id", v("study-map-legend")) |> ignore
    call(host, "appendChild", [legend]) |> ignore
    let graphic = invoke(element, [v("div")])
    put(graphic, "className", v("study-route-graphic")) |> ignore
    call(host, "appendChild", [graphic]) |> ignore
    let detail_select = invoke(element, [v("select")])
    put(detail_select, "id", v("study-map-detail-selection")) |> ignore
    call(host, "appendChild", [
      invoke(label, [
        v("Inspect route cell or exact native segment (keyboard accessible)"),
        detail_select,
      ]),
    ])
    |> ignore
    let sample_select = invoke(element, [v("select")])
    put(sample_select, "id", v("study-map-sample-selection")) |> ignore
    let placeholder = invoke(element, [
      v("option"),
      v("Choose an exact frozen sample"),
    ])
    put(placeholder, "value", v("")) |> ignore
    call(sample_select, "appendChild", [placeholder]) |> ignore
    for element_12022 in entries(call(prop(model, "samples"), "entries", [])) {
      let group_12022 = element_12022
      let index = opt(group_12022, "0")
      let sample = opt(group_12022, "1")
      let option = invoke(element, [
        v("option"),
        v(
          "[" +
          string(prop(sample, "row")) +
          "," +
          string(prop(sample, "col")) +
          "] · " +
          string(prop(sample, "elevation")) +
          " m",
        ),
      ])
      put(option, "value", invoke(global_value("String"), [index])) |> ignore
      call(sample_select, "appendChild", [option]) |> ignore
    }
    put(sample_select, "value", v("")) |> ignore
    call(host, "appendChild", [
      invoke(label, [
        v("Inspect any frozen terrain sample (keyboard accessible)"),
        sample_select,
      ]),
    ])
    |> ignore
    let detail = invoke(element, [v("p")])
    put(detail, "id", v("study-map-detail")) |> ignore
    invoke(attribute, [detail, v("role"), v("status")]) |> ignore
    invoke(attribute, [detail, v("aria-live"), v("polite")]) |> ignore
    call(host, "appendChild", [detail]) |> ignore
    let listing = invoke(element, [v("details")])
    call(listing, "appendChild", [
      invoke(element, [
        v("summary"),
        v("Full selected route text: all cells and native segments"),
      ]),
    ])
    |> ignore
    let list = invoke(element, [v("ol")])
    put(list, "id", v("study-map-list")) |> ignore
    call(listing, "appendChild", [list]) |> ignore
    call(host, "appendChild", [listing]) |> ignore
    let live = v(() => v(same(current, state)))
    let inspect_route = v((value : V) => {
      if truthy(v(!truthy(invoke(live, [])))) {
        return undef()
      }
      let route = lookup(prop(model, "routes"), prop(state, "selected"))
      let group_12927 = call(value, "split", [v(":")])
      let kind = opt(group_12927, "0")
      let raw_value = opt(group_12927, "1")
      let n = invoke(global_value("Number"), [raw_value])
      if truthy(
          fallback(v(!truthy(call(global_value("Number"), "isInteger", [n]))), () => {
            v(number(n) < 0.0)
          }),
        ) {
        return undef()
      }
      let point = lookup(prop(route, "points"), n)
      let segment = lookup(prop(route, "segments"), n)
      if truthy(then_value(v(same(kind, v("cell"))), () => point)) {
        put(
          detail,
          "textContent",
          v(
            string(prop(route, "session")) +
            " · Cell " +
            string(combine(n, v(1))) +
            string(if truthy(v(same(n, v(0)))) { v(" START") } else { v("") }) +
            string(
              if truthy(
                  v(same(n, v(scalar(prop(route, "points"), "length") - 1.0))),
                ) {
                v(" END")
              } else {
                v("")
              },
            ) +
            ": " +
            string(invoke(cell_detail, [point, model])),
          ),
        )
        |> ignore
      } else if truthy(then_value(v(same(kind, v("segment"))), () => segment)) {
        put(
          detail,
          "textContent",
          v(
            string(prop(route, "session")) +
            " · " +
            string(invoke(segment_detail, [segment])),
          ),
        )
        |> ignore
      } else {
        return undef()
      }
      put(detail_select, "value", value) |> ignore
      put(sample_select, "value", v("")) |> ignore
      undef()
    })
    let inspect_sample = v((n : V) => {
      if truthy(
          fallback(
            fallback(
              fallback(v(!truthy(invoke(live, []))), () => {
                v(!truthy(call(global_value("Number"), "isInteger", [n])))
              }),
              () => v(number(n) < 0.0),
            ),
            () => v(!truthy(lookup(prop(model, "samples"), n))),
          ),
        ) {
        return undef()
      }
      let sample = lookup(prop(model, "samples"), n)
      put(
        detail,
        "textContent",
        v(
          "Frozen terrain sample: " +
          string(
            invoke(cell_detail, [
              merge([obj([]), sample, obj([("sample", sample)])]),
              model,
            ]),
          ),
        ),
      )
      |> ignore
      put(sample_select, "value", invoke(global_value("String"), [n])) |> ignore
      undef()
    })
    let draw = v(() => {
      if truthy(v(!truthy(invoke(live, [])))) {
        return undef()
      }
      let route = lookup(prop(model, "routes"), prop(state, "selected"))
      let visible = if truthy(prop(state, "overlay")) {
        sequence(
          spread([
            v(
              call(global_value("Array"), "from", [
                call(prop(model, "routes"), "filter", [
                  v((item : V) => v(!same(item, route))),
                ]),
              ]),
            ),
            sequence([route]),
          ]).cast(),
        )
      } else {
        sequence([route])
      }
      put(
        legend,
        "textContent",
        call(
          call(visible, "map", [
            v((item : V) => {
              v(
                string(combine(prop(item, "index"), v(1))) +
                ". " +
                string(prop(item, "session")) +
                string(
                  if truthy(v(same(item, route))) {
                    v(" (selected)")
                  } else {
                    v("")
                  },
                ) +
                ": native mission " +
                string(prop(item, "result")) +
                "; " +
                string(
                  prop(
                    call(prop(item, "segments"), "filter", [
                      v((segment : V) => {
                        v(same(prop(segment, "status"), v("unknown")))
                      }),
                    ]),
                    "length",
                  ),
                ) +
                " unknown segments",
              )
            }),
          ]),
          "join",
          [v(" · ")],
        ),
      )
      |> ignore
      call(detail_select, "replaceChildren", []) |> ignore
      call(list, "replaceChildren", []) |> ignore
      put(sample_select, "value", v("")) |> ignore
      for element_14330 in entries(call(prop(route, "points"), "entries", [])) {
        let group_14330 = element_14330
        let n = opt(group_14330, "0")
        let point = opt(group_14330, "1")
        let name = v(
          "Cell " +
          string(combine(n, v(1))) +
          string(if truthy(v(same(n, v(0)))) { v(" START") } else { v("") }) +
          string(
            if truthy(
                v(same(n, v(scalar(prop(route, "points"), "length") - 1.0))),
              ) {
              v(" END")
            } else {
              v("")
            },
          ) +
          ": " +
          string(invoke(cell_detail, [point, model])),
        )
        let option = invoke(element, [v("option"), name])
        put(option, "value", v("cell:" + string(n))) |> ignore
        call(detail_select, "appendChild", [option]) |> ignore
        call(list, "appendChild", [invoke(element, [v("li"), name])]) |> ignore
        if truthy(lookup(prop(route, "segments"), n)) {
          let text = invoke(segment_detail, [lookup(prop(route, "segments"), n)])
          let option = invoke(element, [v("option"), text])
          put(option, "value", v("segment:" + string(n))) |> ignore
          call(detail_select, "appendChild", [option]) |> ignore
          call(list, "appendChild", [invoke(element, [v("li"), text])])
          |> ignore
        }
      }
      invoke(inspect_route, [v("cell:0")]) |> ignore
      call(graphic, "replaceChildren", []) |> ignore
      if truthy(v(!truthy(prop(document, "createElementNS")))) {
        call(graphic, "appendChild", [
          invoke(element, [
            v("p"),
            v(
              "SVG unavailable; complete cell and segment evidence is listed below",
            ),
          ]),
        ])
        |> ignore
        return undef()
      }
      let svg = v((tag : V, attrs : V, text : V) => {
        let node = call(document, "createElementNS", [
          v("http://www.w3.org/2000/svg"),
          tag,
        ])
        for
          element_15274 in entries(
            call(global_value("Object"), "entries", [attrs]),
          ) {
          let group_15274 = element_15274
          let name = opt(group_15274, "0")
          let value = opt(group_15274, "1")
          invoke(attribute, [node, name, value]) |> ignore
        }
        if truthy(v(!same(text, undef()))) {
          put(node, "textContent", text) |> ignore
        }
        return node
      })
      let canvas = invoke(svg, [
        v("svg"),
        obj([
          ("viewBox", v("0 0 700 480")),
          ("role", v("group")),
          (
            "aria-label",
            v(
              "Frozen local row-column study map. All evidence is also available in the keyboard-accessible selectors and full text listing.",
            ),
          ),
        ]),
      ])
      call(canvas, "appendChild", [
        invoke(svg, [
          v("rect"),
          obj([
            ("x", v(35)),
            ("y", v(25)),
            ("width", v(630)),
            ("height", v(410)),
            ("fill", v("#0f172a")),
            ("stroke", v("#64748b")),
          ]),
        ]),
      ])
      |> ignore
      call(canvas, "appendChild", [
        invoke(svg, [
          v("text"),
          obj([("x", v(45)), ("y", v(20)), ("fill", v("#cbd5e1"))]),
          v(
            "row ↓ " +
            string(prop(prop(model, "bounds"), "minRow")) +
            " to " +
            string(prop(prop(model, "bounds"), "maxRow")),
          ),
        ]),
      ])
      |> ignore
      call(canvas, "appendChild", [
        invoke(svg, [
          v("text"),
          obj([("x", v(45)), ("y", v(460)), ("fill", v("#cbd5e1"))]),
          v(
            "column → " +
            string(prop(prop(model, "bounds"), "minCol")) +
            " to " +
            string(prop(prop(model, "bounds"), "maxCol")) +
            " · " +
            string(prop(model, "cellSize")) +
            " m / index",
          ),
        ]),
      ])
      |> ignore
      for element_16075 in entries(call(prop(model, "samples"), "entries", [])) {
        let group_16075 = element_16075
        let n = opt(group_16075, "0")
        let sample = opt(group_16075, "1")
        let group_16131 = project_study_cell(model, sample)
        let x = prop(group_16131, "x")
        let y = prop(group_16131, "y")
        let dot = invoke(svg, [
          v("circle"),
          obj([("cx", x), ("cy", y), ("r", v(3.5)), ("fill", v("#94a3b8"))]),
        ])
        call(dot, "appendChild", [
          invoke(svg, [
            v("title"),
            obj([]),
            v(
              "Frozen sample [" +
              string(prop(sample, "row")) +
              "," +
              string(prop(sample, "col")) +
              "]: " +
              string(prop(sample, "elevation")) +
              " m",
            ),
          ]),
        ])
        |> ignore
        call(dot, "addEventListener", [
          v("click"),
          v(() => invoke(inspect_sample, [n])),
        ])
        |> ignore
        call(canvas, "appendChild", [dot]) |> ignore
      }
      for item in entries(visible) {
        let selected = v(same(item, route))
        let color = lookup(colors, prop(item, "index"))
        for segment in entries(prop(item, "segments")) {
          let from_value = project_study_cell(model, prop(segment, "from"))
          let to = project_study_cell(model, prop(segment, "to"))
          let line = invoke(svg, [
            v("line"),
            obj([
              ("x1", prop(from_value, "x")),
              ("y1", prop(from_value, "y")),
              ("x2", prop(to, "x")),
              ("y2", prop(to, "y")),
              (
                "stroke",
                if truthy(v(same(prop(segment, "status"), v("unknown")))) {
                  v("#fbbf24")
                } else if truthy(
                    v(same(prop(segment, "status"), v("rejected"))),
                  ) {
                  v("#f87171")
                } else {
                  color
                },
              ),
              ("stroke-width", if truthy(selected) { v(5) } else { v(9) }),
              ("opacity", if truthy(selected) { v(1) } else { v(0.4) }),
              (
                "stroke-dasharray",
                if truthy(v(same(prop(segment, "status"), v("unknown")))) {
                  v("7 5")
                } else {
                  v("none")
                },
              ),
            ]),
          ])
          call(line, "appendChild", [
            invoke(svg, [
              v("title"),
              obj([]),
              v(
                string(prop(item, "session")) +
                " · " +
                string(invoke(segment_detail, [segment])),
              ),
            ]),
          ])
          |> ignore
          if truthy(selected) {
            invoke(attribute, [line, v("tabindex"), v(0)]) |> ignore
            invoke(attribute, [line, v("role"), v("button")]) |> ignore
            invoke(attribute, [
              line,
              v("aria-label"),
              invoke(segment_detail, [segment]),
            ])
            |> ignore
            let inspect = v(() => {
              invoke(inspect_route, [
                v("segment:" + string(prop(segment, "ordinal"))),
              ])
            })
            call(line, "addEventListener", [v("click"), inspect]) |> ignore
            call(line, "addEventListener", [v("focus"), inspect]) |> ignore
            call(line, "addEventListener", [
              v("keydown"),
              v((event : V) => {
                if truthy(
                    fallback(v(same(prop(event, "key"), v("Enter"))), () => {
                      v(same(prop(event, "key"), v(" ")))
                    }),
                  ) {
                  call(event, "preventDefault", []) |> ignore
                  invoke(inspect, []) |> ignore
                }
                undef()
              }),
            ])
            |> ignore
          }
          call(canvas, "appendChild", [line]) |> ignore
        }
        for point in entries(prop(item, "points")) {
          let group_17745 = project_study_cell(model, point)
          let x = prop(group_17745, "x")
          let y = prop(group_17745, "y")
          let n = prop(point, "ordinal")
          let dot = invoke(svg, [
            v("circle"),
            obj([
              ("cx", x),
              ("cy", y),
              ("r", if truthy(selected) { v(6) } else { v(8) }),
              (
                "fill",
                if truthy(prop(point, "sample")) {
                  color
                } else {
                  v("#0f172a")
                },
              ),
              (
                "stroke",
                if truthy(prop(point, "sample")) {
                  color
                } else {
                  v("#fbbf24")
                },
              ),
              ("stroke-width", v(2)),
              (
                "stroke-dasharray",
                if truthy(prop(point, "sample")) {
                  v("none")
                } else {
                  v("2 2")
                },
              ),
              ("opacity", if truthy(selected) { v(1) } else { v(0.5) }),
            ]),
          ])
          let name = v(
            string(prop(item, "session")) +
            " · Cell " +
            string(combine(n, v(1))) +
            ": " +
            string(invoke(cell_detail, [point, model])),
          )
          call(dot, "appendChild", [invoke(svg, [v("title"), obj([]), name])])
          |> ignore
          if truthy(selected) {
            invoke(attribute, [dot, v("tabindex"), v(0)]) |> ignore
            invoke(attribute, [dot, v("role"), v("button")]) |> ignore
            invoke(attribute, [dot, v("aria-label"), name]) |> ignore
            let inspect = v(() => {
              invoke(inspect_route, [v("cell:" + string(n))])
            })
            call(dot, "addEventListener", [v("click"), inspect]) |> ignore
            call(dot, "addEventListener", [v("focus"), inspect]) |> ignore
            call(dot, "addEventListener", [
              v("keydown"),
              v((event : V) => {
                if truthy(
                    fallback(v(same(prop(event, "key"), v("Enter"))), () => {
                      v(same(prop(event, "key"), v(" ")))
                    }),
                  ) {
                  call(event, "preventDefault", []) |> ignore
                  invoke(inspect, []) |> ignore
                }
                undef()
              }),
            ])
            |> ignore
          }
          call(canvas, "appendChild", [dot]) |> ignore
          if truthy(
              fallback(v(same(n, v(0))), () => {
                v(same(n, v(scalar(prop(item, "points"), "length") - 1.0)))
              }),
            ) {
            call(canvas, "appendChild", [
              invoke(svg, [
                v("text"),
                obj([
                  ("x", combine(x, v(10))),
                  (
                    "y",
                    combine(
                      combine(
                        y,
                        if truthy(v(same(n, v(0)))) {
                          v(-10.0)
                        } else {
                          v(18)
                        },
                      ),
                      if truthy(selected) {
                        v(0)
                      } else {
                        v(12)
                      },
                    ),
                  ),
                  ("fill", color),
                ]),
                v(
                  string(if truthy(v(same(n, v(0)))) { v("S") } else { v("E") }) +
                  string(combine(prop(item, "index"), v(1))),
                ),
              ]),
            ])
            |> ignore
          }
        }
      }
      call(graphic, "appendChild", [canvas]) |> ignore
      undef()
    })
    call(selection, "addEventListener", [
      v("change"),
      v(() => {
        let n = invoke(global_value("Number"), [prop(selection, "value")])
        if truthy(
            then_value(
              then_value(invoke(live, []), () => {
                call(global_value("Number"), "isInteger", [n])
              }),
              () => lookup(prop(model, "routes"), n),
            ),
          ) {
          put(state, "selected", n) |> ignore
          invoke(draw, []) |> ignore
        }
        undef()
      }),
    ])
    |> ignore
    call(overlay, "addEventListener", [
      v("change"),
      v(() => {
        if truthy(invoke(live, [])) {
          put(state, "overlay", prop(overlay, "checked")) |> ignore
          invoke(draw, []) |> ignore
        }
        undef()
      }),
    ])
    |> ignore
    call(detail_select, "addEventListener", [
      v("change"),
      v(() => invoke(inspect_route, [prop(detail_select, "value")])),
    ])
    |> ignore
    call(sample_select, "addEventListener", [
      v("change"),
      v(() => {
        if truthy(v(!same(prop(sample_select, "value"), v("")))) {
          invoke(inspect_sample, [
            invoke(global_value("Number"), [prop(sample_select, "value")]),
          ])
          |> ignore
        }
        undef()
      }),
    ])
    |> ignore
    invoke(draw, []) |> ignore
    undef()
  })
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  @host.set_thrower(prop(bindings, "throwValue"))
  obj([
    ("STUDY_MAP_LIMITS", k_study_map_limits),
    ("terrainSamples", v(terrain_samples)),
    ("studyRouteMap", v(study_route_map)),
    ("projectStudyCell", v(project_study_cell)),
    ("bindStudyRouteMap", v(bind_study_route_map)),
  ])
}
