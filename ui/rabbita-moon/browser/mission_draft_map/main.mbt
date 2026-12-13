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
  default_value,
  scalar,
  throw_value,
  wrap_exception,
  fallthrough,
  absent,
}

///|
let api_bindings : V = obj([])

///|
fn parse_draft_cells(text : V) -> V {
  let cells = call(call(call(text, "trim", []), "split", [v("\n")]), "map", [
    v((line : V) => {
      call(call(line, "split", [v(",")]), "map", [
        v((part : V) => {
          if truthy(
              v(
                !truthy(
                  call(
                    make(global_value("RegExp"), [v("^\\d+$"), v("")]),
                    "test",
                    [call(part, "trim", [])],
                  ),
                ),
              ),
            ) {
            return throw_value(
              make(global_value("Error"), [
                v("Use nonnegative integer row,column pairs"),
              ]),
            )
          }
          return invoke(global_value("Number"), [call(part, "trim", [])])
        }),
      ])
    }),
  ])
  if truthy(
      fallback(
        fallback(v(scalar(cells, "length") < 2.0), () => {
          v(scalar(cells, "length") > 256.0)
        }),
        () => {
          call(cells, "some", [
            v((cell : V) => {
              fallback(v(!same(prop(cell, "length"), v(2))), () => {
                call(cell, "some", [
                  v((n : V) => {
                    fallback(
                      v(
                        !truthy(
                          call(global_value("Number"), "isSafeInteger", [n]),
                        ),
                      ),
                      () => v(number(n) > 1000000.0),
                    )
                  }),
                ])
              })
            }),
          ])
        },
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("Route needs 2–256 nonnegative row,column pairs"),
      ]),
    )
  }
  return cells
}

///|
fn draft_terrain(dossier : V, design : V) -> V {
  let attempted = wrap_exception(() => {
    let env = prop(design, "environment")
    let sources = call(prop(dossier, "sources"), "filter", [
      v((s : V) => {
        v(same(prop(s, "artifact_ref"), prop(env, "terrain_source_path")))
      }),
    ])
    if truthy(v(!same(prop(sources, "length"), v(1)))) {
      return throw_value(
        make(global_value("Error"), [
          v("Exact frozen terrain source is missing or ambiguous"),
        ]),
      )
    }
    let group_1136 = invoke(
      prop(prop(api_bindings, "dependency_0"), "terrainSamples"),
      [lookup(sources, v(0))],
    )
    let samples = prop(group_1136, "samples")
    let by_cell = prop(group_1136, "byCell")
    if truthy(
        fallback(
          v(
            !truthy(
              call(global_value("Number"), "isFinite", [
                prop(env, "cell_size_m"),
              ]),
            ),
          ),
          () => v(number(prop(env, "cell_size_m")) <= 0.0),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [v("Invalid declared cell size")]),
      )
    }
    let rows = call(samples, "map", [v((s : V) => prop(s, "row"))])
    let cols = call(samples, "map", [v((s : V) => prop(s, "col"))])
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
    if truthy(
        v(
          !truthy(
            call(
              sequence(
                spread([
                  v(call(global_value("Array"), "from", [rows])),
                  v(call(global_value("Array"), "from", [cols])),
                  sequence([
                    v(
                      number(prop(bounds, "maxRow")) -
                      number(prop(bounds, "minRow")),
                    ),
                  ]),
                  sequence([
                    v(
                      number(prop(bounds, "maxCol")) -
                      number(prop(bounds, "minCol")),
                    ),
                  ]),
                ]).cast(),
              ),
              "every",
              [
                v((n : V) => {
                  call(global_value("Number"), "isFinite", [
                    v(number(n) * number(prop(env, "cell_size_m"))),
                  ])
                }),
              ],
            ),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v("Declared extent overflows display metres"),
        ]),
      )
    }
    return obj([
      ("available", v(true)),
      ("samples", samples),
      ("byCell", by_cell),
      ("bounds", bounds),
      ("cellSize", prop(env, "cell_size_m")),
      ("source", lookup(sources, v(0))),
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
fn bind_draft_route_map(document : V, arg_1 : V) -> V {
  let group_2082 = arg_1
  let read_text = prop(group_2082, "readText")
  let write_text = prop(group_2082, "writeText")
  let host = call(document, "getElementById", [v("study-draft-map")])
  if truthy(v(!truthy(opt(host, "replaceChildren")))) {
    return v(() => undef())
  }
  let mut generation = v(0)
  let mut identity = absent
  let mut history = sequence([])
  let mut last_text = absent
  let element = v((tag : V, text : V) => {
    let node = call(document, "createElement", [tag])
    if truthy(v(!same(text, undef()))) {
      put(node, "textContent", text) |> ignore
    }
    return node
  })
  return v((context : V) => {
    let stamp = {
      generation = combine(generation, v(1))
      generation
    }
    call(host, "replaceChildren", []) |> ignore
    if truthy(v(!truthy(context))) {
      ({
        identity = absent
        identity
      })
      |> ignore
      ({
        history = sequence([])
        history
      })
      |> ignore
      ({
        last_text = absent
        last_text
      })
      |> ignore
      return undef()
    }
    if truthy(v(!same(identity, prop(context, "identity")))) {
      ({
        identity = prop(context, "identity")
        identity
      })
      |> ignore
      ({
        history = sequence([])
        history
      })
      |> ignore
      ({
        last_text = absent
        last_text
      })
      |> ignore
    }
    let text = invoke(read_text, [])
    if truthy(
        then_value(v(!same(last_text, absent)), () => v(!same(last_text, text))),
      ) {
      call(history, "push", [last_text]) |> ignore
      if truthy(v(scalar(history, "length") > 64.0)) {
        call(history, "shift", []) |> ignore
      }
    }
    ({
      last_text = text
      last_text
    })
    |> ignore
    let live = v(() => {
      then_value(v(same(stamp, generation)), () => {
        v(same(invoke(read_text, []), text))
      })
    })
    let button = v((id : V, title : V, action : V, arg_3 : V) => {
      let disabled = default_value(arg_3, () => v(false))
      let node = invoke(element, [v("button"), title])
      put(node, "id", combine(v("study-draft-map-"), id)) |> ignore
      put(node, "type", v("button")) |> ignore
      put(node, "disabled", disabled) |> ignore
      call(node, "addEventListener", [
        v("click"),
        v(() => {
          if truthy(
              then_value(invoke(live, []), () => {
                v(!truthy(prop(node, "disabled")))
              }),
            ) {
            invoke(action, []) |> ignore
          }
          undef()
        }),
      ])
      |> ignore
      call(host, "appendChild", [node]) |> ignore
      return node
    })
    let commit = v((cells : V) => {
      invoke(write_text, [
        call(
          call(cells, "map", [v((cell : V) => call(cell, "join", [v(",")]))]),
          "join",
          [v("\n")],
        ),
      ])
      |> ignore
      undef()
    })
    call(host, "appendChild", [
      invoke(element, [v("h3"), v("Draft route on frozen terrain")]),
    ])
    |> ignore
    call(host, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          "Unsaved selected variant only. Lines show authored order, not validated segments. The optional detour grade limit uses frozen sample differences and declared cell size only. No terrain-between-samples, mission acceptance or physical readiness is established. Export or Run digital mission remains a separate explicit action.",
        ),
      ]),
    ])
    |> ignore
    invoke(button, [
      v("undo"),
      v("Undo last route edit"),
      v(() => {
        let previous = call(history, "pop", [])
        ({
          last_text = previous
          last_text
        })
        |> ignore
        invoke(write_text, [previous]) |> ignore
        undef()
      }),
      v(same(prop(history, "length"), v(0))),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "bindRouteCSV"), [
      document,
      host,
      obj([
        ("text", text),
        ("live", live),
        ("commit", commit),
        (
          "terrain",
          draft_terrain(prop(context, "dossier"), prop(context, "design")),
        ),
      ]),
    ])
    |> ignore
    let mut cells = undef()
    let attempted = wrap_exception(() => {
      ({
        cells = parse_draft_cells(text)
        cells
      })
      |> ignore
      fallthrough
    })
    match attempted {
      Ok(value) => if !same(value, fallthrough) { return value }
      Err(thrown) => {
        let error_value = thrown
        call(host, "appendChild", [
          invoke(element, [
            v("p"),
            combine(
              prop(error_value, "message"),
              v(
                ". Correct the authoritative route textarea; no visual edit is applied.",
              ),
            ),
          ]),
        ])
        |> ignore
        return undef()
      }
    }
    let route = invoke(element, [v("select")])
    put(route, "id", v("study-draft-map-route")) |> ignore
    call(route, "setAttribute", [
      v("aria-label"),
      v("Route occurrence to remove or reorder"),
    ])
    |> ignore
    for element_4483 in entries(call(cells, "entries", [])) {
      let group_4483 = element_4483
      let n = opt(group_4483, "0")
      let cell = opt(group_4483, "1")
      let option = invoke(element, [
        v("option"),
        v(string(combine(n, v(1))) + ". [" + string(cell) + "]"),
      ])
      put(option, "value", invoke(global_value("String"), [n])) |> ignore
      call(route, "appendChild", [option]) |> ignore
    }
    put(route, "value", v("0")) |> ignore
    call(host, "appendChild", [route]) |> ignore
    let selected = v(() => {
      let n = invoke(global_value("Number"), [prop(route, "value")])
      return if truthy(
          then_value(
            then_value(call(global_value("Number"), "isInteger", [n]), () => {
              v(number(n) >= 0.0)
            }),
            () => v(number(n) < scalar(cells, "length")),
          ),
        ) {
        n
      } else {
        v(-1.0)
      }
    })
    invoke(button, [
      v("remove"),
      v("Remove selected occurrence"),
      v(() => {
        let n = invoke(selected, [])
        if truthy(v(number(n) < 0.0)) {
          return undef()
        }
        invoke(commit, [
          call(cells, "filter", [v((__value : V, i : V) => v(!same(i, n)))]),
        ])
        |> ignore
        undef()
      }),
      v(scalar(cells, "length") <= 2.0),
    ])
    |> ignore
    for
      element_4978 in entries(
        sequence([
          sequence([v("earlier"), v(-1.0)]),
          sequence([v("later"), v(1)]),
        ]),
      ) {
      let group_4978 = element_4978
      let name = opt(group_4978, "0")
      let offset = opt(group_4978, "1")
      invoke(button, [
        name,
        combine(v("Move selected occurrence "), name),
        v(() => {
          let n = invoke(selected, [])
          let next = combine(n, offset)
          if truthy(
              fallback(
                fallback(v(number(n) < 0.0), () => v(number(next) < 0.0)),
                () => v(number(next) >= scalar(cells, "length")),
              ),
            ) {
            return undef()
          }
          let copy = call(cells, "map", [
            v((c : V) => {
              sequence(
                spread([v(call(global_value("Array"), "from", [c]))]).cast(),
              )
            }),
          ])
          ({
            let assigned = sequence([lookup(copy, next), lookup(copy, n)])
            put(copy, string(n), prop(assigned, "0")) |> ignore
            put(copy, string(next), prop(assigned, "1")) |> ignore
            assigned
          })
          |> ignore
          invoke(commit, [copy]) |> ignore
          undef()
        }),
      ])
      |> ignore
    }
    let model = draft_terrain(prop(context, "dossier"), prop(context, "design"))
    invoke(prop(prop(api_bindings, "dependency_3"), "bindRouteReturn"), [
      document,
      host,
      obj([
        ("cells", cells),
        (
          "cellSize",
          opt(opt(prop(context, "design"), "environment"), "cell_size_m"),
        ),
        ("live", live),
        ("commit", commit),
      ]),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_2"), "bindRouteDetour"), [
      document,
      host,
      obj([
        ("cells", cells),
        ("terrain", model),
        ("live", live),
        ("commit", commit),
      ]),
    ])
    |> ignore
    if truthy(v(!truthy(prop(model, "available")))) {
      call(host, "appendChild", [
        invoke(element, [
          v("p"),
          combine(
            combine(v("Terrain map unavailable: "), prop(model, "reason")),
            v(
              ". Route textarea, occurrence controls and exact export remain available.",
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
          "Frozen source " +
          string(prop(prop(model, "source"), "artifact_ref")) +
          " · " +
          string(prop(prop(model, "source"), "digest")) +
          ". Row increases down, column right; " +
          string(prop(model, "cellSize")) +
          " m/index. Gaps are unknown; no interpolation. " +
          string(
            fallback(
              opt(prop(prop(context, "dossier"), "site"), "uncertainty"),
              () => v(""),
            ),
          ),
        ),
      ]),
    ])
    |> ignore
    let samples = invoke(element, [v("select")])
    put(samples, "id", v("study-draft-map-sample")) |> ignore
    call(samples, "setAttribute", [
      v("aria-label"),
      v("Exact frozen sample to append"),
    ])
    |> ignore
    let eligible = call(prop(model, "samples"), "filter", [
      v((s : V) => {
        then_value(
          then_value(
            then_value(v(number(prop(s, "row")) >= 0.0), () => {
              v(number(prop(s, "col")) >= 0.0)
            }),
            () => v(number(prop(s, "row")) <= 1000000.0),
          ),
          () => v(number(prop(s, "col")) <= 1000000.0),
        )
      }),
    ])
    for element_6262 in entries(call(eligible, "entries", [])) {
      let group_6262 = element_6262
      let n = opt(group_6262, "0")
      let s = opt(group_6262, "1")
      let option = invoke(element, [
        v("option"),
        v(
          "[" +
          string(prop(s, "row")) +
          "," +
          string(prop(s, "col")) +
          "] · frozen elevation " +
          string(prop(s, "elevation")) +
          " m",
        ),
      ])
      put(option, "value", invoke(global_value("String"), [n])) |> ignore
      call(samples, "appendChild", [option]) |> ignore
    }
    put(samples, "value", v("0")) |> ignore
    call(host, "appendChild", [samples]) |> ignore
    let append = v((sample : V) => {
      if truthy(
          then_value(
            then_value(invoke(live, []), () => {
              v(scalar(cells, "length") < 256.0)
            }),
            () => sample,
          ),
        ) {
        invoke(commit, [
          sequence(
            spread([
              v(call(global_value("Array"), "from", [cells])),
              sequence([sequence([prop(sample, "row"), prop(sample, "col")])]),
            ]).cast(),
          ),
        ])
        |> ignore
      }
      undef()
    })
    invoke(button, [
      v("append"),
      v("Append selected frozen cell"),
      v(() => {
        invoke(append, [
          lookup(
            eligible,
            invoke(global_value("Number"), [prop(samples, "value")]),
          ),
        ])
      }),
      fallback(v(scalar(cells, "length") >= 256.0), () => {
        v(!truthy(prop(eligible, "length")))
      }),
    ])
    |> ignore
    let missing = call(cells, "filter", [
      v((arg_0 : V) => {
        let group_6790 = arg_0
        let row = opt(group_6790, "0")
        let col = opt(group_6790, "1")
        v(
          !truthy(
            call(prop(model, "byCell"), "has", [
              v(string(row) + "," + string(col)),
            ]),
          ),
        )
      }),
    ])
    call(host, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          string(prop(cells, "length")) +
          " route occurrences; " +
          string(prop(missing, "length")) +
          " without exact terrain samples. Repeated cells and segments remain distinct ordered occurrences. Native validation may reject disconnected or unsupported routes.",
        ),
      ]),
    ])
    |> ignore
    if truthy(v(!truthy(prop(document, "createElementNS")))) {
      return undef()
    }
    let svg = v((tag : V, attrs : V) => {
      let node = call(document, "createElementNS", [
        v("http://www.w3.org/2000/svg"),
        tag,
      ])
      for
        element_7254 in entries(
          call(global_value("Object"), "entries", [attrs]),
        ) {
        let group_7254 = element_7254
        let k = opt(group_7254, "0")
        let v_value = opt(group_7254, "1")
        call(node, "setAttribute", [
          k,
          invoke(global_value("String"), [v_value]),
        ])
        |> ignore
      }
      return node
    })
    let view = merge([
      obj([]),
      model,
      obj([
        (
          "bounds",
          obj([
            (
              "minRow",
              call(
                global_value("Math"),
                "min",
                spread([
                  sequence([prop(prop(model, "bounds"), "minRow")]),
                  v(
                    call(global_value("Array"), "from", [
                      call(cells, "map", [v((c : V) => lookup(c, v(0)))]),
                    ]),
                  ),
                ]).cast(),
              ),
            ),
            (
              "maxRow",
              call(
                global_value("Math"),
                "max",
                spread([
                  sequence([prop(prop(model, "bounds"), "maxRow")]),
                  v(
                    call(global_value("Array"), "from", [
                      call(cells, "map", [v((c : V) => lookup(c, v(0)))]),
                    ]),
                  ),
                ]).cast(),
              ),
            ),
            (
              "minCol",
              call(
                global_value("Math"),
                "min",
                spread([
                  sequence([prop(prop(model, "bounds"), "minCol")]),
                  v(
                    call(global_value("Array"), "from", [
                      call(cells, "map", [v((c : V) => lookup(c, v(1)))]),
                    ]),
                  ),
                ]).cast(),
              ),
            ),
            (
              "maxCol",
              call(
                global_value("Math"),
                "max",
                spread([
                  sequence([prop(prop(model, "bounds"), "maxCol")]),
                  v(
                    call(global_value("Array"), "from", [
                      call(cells, "map", [v((c : V) => lookup(c, v(1)))]),
                    ]),
                  ),
                ]).cast(),
              ),
            ),
          ]),
        ),
      ]),
    ])
    let canvas = invoke(svg, [
      v("svg"),
      obj([
        ("viewBox", v("0 0 700 480")),
        ("role", v("group")),
        (
          "aria-label",
          v(
            "Draft route; append exact samples with Enter or Space, or use the sample selector",
          ),
        ),
      ]),
    ])
    for n = v(1)
        truthy(v(number(n) < scalar(cells, "length")))
        n = v(number(n) + 1.0) {
      let a = invoke(
        prop(prop(api_bindings, "dependency_0"), "projectStudyCell"),
        [
          view,
          obj([
            ("row", lookup(lookup(cells, v(number(n) - 1.0)), v(0))),
            ("col", lookup(lookup(cells, v(number(n) - 1.0)), v(1))),
          ]),
        ],
      )
      let b = invoke(
        prop(prop(api_bindings, "dependency_0"), "projectStudyCell"),
        [
          view,
          obj([
            ("row", lookup(lookup(cells, n), v(0))),
            ("col", lookup(lookup(cells, n), v(1))),
          ]),
        ],
      )
      call(canvas, "appendChild", [
        invoke(svg, [
          v("line"),
          obj([
            ("x1", prop(a, "x")),
            ("y1", prop(a, "y")),
            ("x2", prop(b, "x")),
            ("y2", prop(b, "y")),
            ("stroke", v("#fbbf24")),
            ("stroke-width", v(3)),
            ("stroke-dasharray", v("6 4")),
          ]),
        ]),
      ])
      |> ignore
    }
    for sample in entries(eligible) {
      let p = invoke(
        prop(prop(api_bindings, "dependency_0"), "projectStudyCell"),
        [view, sample],
      )
      let label = v(
        "Append frozen cell [" +
        string(prop(sample, "row")) +
        "," +
        string(prop(sample, "col")) +
        "]",
      )
      let dot = invoke(svg, [
        v("circle"),
        obj([
          ("cx", prop(p, "x")),
          ("cy", prop(p, "y")),
          ("r", v(5)),
          ("fill", v("#67e8f9")),
          ("tabindex", v(0)),
          ("role", v("button")),
          ("aria-label", label),
          ("aria-disabled", v(scalar(cells, "length") >= 256.0)),
        ]),
      ])
      let title = invoke(svg, [v("title"), obj([])])
      put(title, "textContent", label) |> ignore
      call(dot, "appendChild", [title]) |> ignore
      call(dot, "addEventListener", [
        v("click"),
        v(() => invoke(append, [sample])),
      ])
      |> ignore
      call(dot, "addEventListener", [
        v("keydown"),
        v((event : V) => {
          if truthy(
              fallback(v(same(prop(event, "key"), v("Enter"))), () => {
                v(same(prop(event, "key"), v(" ")))
              }),
            ) {
            call(event, "preventDefault", []) |> ignore
            invoke(append, [sample]) |> ignore
          }
          undef()
        }),
      ])
      |> ignore
      call(canvas, "appendChild", [dot]) |> ignore
    }
    call(host, "appendChild", [canvas]) |> ignore
    undef()
  })
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  obj([
    ("parseDraftCells", v(parse_draft_cells)),
    ("draftTerrain", v(draft_terrain)),
    ("bindDraftRouteMap", v(bind_draft_route_map)),
  ])
}
