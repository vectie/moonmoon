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
  then_value,
  default_value,
  type_name,
  scalar,
  throw_value,
  wrap_exception,
  fallthrough,
  absent,
}

///|
let key : V = v((cell : V) => call(cell, "join", [v(",")]))

///|
let valid_cell : V = v((cell : V) => {
  then_value(
    then_value(call(global_value("Array"), "isArray", [cell]), () => {
      v(same(prop(cell, "length"), v(2)))
    }),
    () => {
      call(cell, "every", [
        v((n : V) => {
          then_value(
            then_value(call(global_value("Number"), "isSafeInteger", [n]), () => {
              v(number(n) >= 0.0)
            }),
            () => v(number(n) <= 1000000.0),
          )
        }),
      ])
    },
  )
})

///|
fn parse_avoid_cells(text : V) -> V {
  if truthy(
      fallback(v(!same(v(type_name(text)), v("string"))), () => {
        v(scalar(text, "length") > 16384.0)
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [v("Avoid list must be at most 16 KiB")]),
    )
  }
  if truthy(v(!truthy(call(text, "trim", [])))) {
    return sequence([])
  }
  let cells = call(
    call(call(text, "trim", []), "split", [
      make(global_value("RegExp"), [v("\\r?\\n"), v("")]),
    ]),
    "map",
    [
      v((line : V) => {
        let parts = call(call(line, "split", [v(",")]), "map", [
          v((part : V) => call(part, "trim", [])),
        ])
        if truthy(
            fallback(v(!same(prop(parts, "length"), v(2))), () => {
              call(parts, "some", [
                v((part : V) => {
                  v(
                    !truthy(
                      call(
                        make(global_value("RegExp"), [v("^\\d+$"), v("")]),
                        "test",
                        [part],
                      ),
                    ),
                  )
                }),
              ])
            }),
          ) {
          return throw_value(
            make(global_value("Error"), [
              v("Avoid cells need nonnegative row,column pairs"),
            ]),
          )
        }
        return call(parts, "map", [global_value("Number")])
      }),
    ],
  )
  if truthy(
      fallback(v(scalar(cells, "length") > 256.0), () => {
        call(cells, "some", [
          v((cell : V) => v(!truthy(invoke(valid_cell, [cell])))),
        ])
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("Avoid list needs at most 256 valid cells"),
      ]),
    )
  }
  return cells
}

///|
fn plan_route_detour(
  terrain : V,
  cells : V,
  from_value : V,
  to : V,
  arg_4 : V,
  arg_5 : V,
) -> V {
  let avoid = default_value(arg_4, () => sequence([]))
  let constraint = default_value(arg_5, () => obj([("mode", v("unrestricted"))]))
  if truthy(v(!truthy(opt(terrain, "available")))) {
    return throw_value(
      make(global_value("Error"), [v("Exact frozen terrain is unavailable")]),
    )
  }
  if truthy(
      fallback(
        fallback(
          fallback(
            v(!truthy(call(global_value("Array"), "isArray", [cells]))),
            () => v(scalar(cells, "length") < 2.0),
          ),
          () => v(scalar(cells, "length") > 256.0),
        ),
        () => {
          call(cells, "some", [
            v((cell : V) => v(!truthy(invoke(valid_cell, [cell])))),
          ])
        },
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [v("Correct the current route first")]),
    )
  }
  if truthy(
      fallback(
        fallback(
          fallback(
            fallback(
              v(
                !truthy(call(global_value("Number"), "isInteger", [from_value])),
              ),
              () => v(!truthy(call(global_value("Number"), "isInteger", [to]))),
            ),
            () => v(number(from_value) < 0.0),
          ),
          () => v(number(to) >= scalar(cells, "length")),
        ),
        () => v(number(from_value) >= number(to)),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("Choose a start occurrence before the end occurrence"),
      ]),
    )
  }
  if truthy(
      fallback(
        fallback(v(!truthy(call(global_value("Array"), "isArray", [avoid]))), () => {
          v(scalar(avoid, "length") > 256.0)
        }),
        () => {
          call(avoid, "some", [
            v((cell : V) => v(!truthy(invoke(valid_cell, [cell])))),
          ])
        },
      ),
    ) {
    return throw_value(make(global_value("Error"), [v("Invalid avoid cells")]))
  }
  if truthy(
      v(
        !truthy(
          call(prop(global_value("Map"), "prototype"), "isPrototypeOf", [
            prop(terrain, "byCell"),
          ]),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("Exact frozen terrain samples are unavailable"),
      ]),
    )
  }
  if truthy(v(number(prop(prop(terrain, "byCell"), "size")) > 4096.0)) {
    return throw_value(
      make(global_value("Error"), [
        v("Terrain exceeds the 4096-sample planner limit"),
      ]),
    )
  }
  if truthy(
      fallback(v(!truthy(constraint)), () => {
        v(
          !truthy(
            call(
              sequence([v("unrestricted"), v("grade-limited")]),
              "includes",
              [prop(constraint, "mode")],
            ),
          ),
        )
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("Choose unrestricted or grade-limited routing explicitly"),
      ]),
    )
  }
  let limited = v(same(prop(constraint, "mode"), v("grade-limited")))
  if truthy(
      then_value(limited, () => {
        fallback(
          v(
            !truthy(
              call(global_value("Number"), "isFinite", [
                prop(constraint, "maxAbsGrade"),
              ]),
            ),
          ),
          () => v(number(prop(constraint, "maxAbsGrade")) < 0.0),
        )
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "Maximum absolute sampled edge grade must be a finite nonnegative m/m value",
        ),
      ]),
    )
  }
  if truthy(
      then_value(v(!truthy(limited)), () => {
        v(!same(prop(constraint, "maxAbsGrade"), undef()))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("Unrestricted routing cannot carry a grade bound"),
      ]),
    )
  }
  let elevations = make(global_value("Map"), [])
  if truthy(limited) {
    if truthy(
        fallback(
          v(
            !truthy(
              call(global_value("Number"), "isFinite", [
                prop(terrain, "cellSize"),
              ]),
            ),
          ),
          () => v(number(prop(terrain, "cellSize")) <= 0.0),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v("Grade-limited routing needs a finite positive declared cell size"),
        ]),
      )
    }
    for element_2616 in entries(prop(terrain, "byCell")) {
      let group_2616 = element_2616
      let id = opt(group_2616, "0")
      let sample = opt(group_2616, "1")
      if truthy(
          v(
            !truthy(
              call(global_value("Number"), "isFinite", [
                opt(sample, "elevation"),
              ]),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("Grade-limited routing needs finite frozen sample elevations"),
          ]),
        )
      }
      call(elevations, "set", [id, prop(sample, "elevation")]) |> ignore
    }
  }
  let edge_grade = v((a : V, b : V) => {
    let delta = call(global_value("Math"), "abs", [
      v(
        number(call(elevations, "get", [b])) -
        number(call(elevations, "get", [a])),
      ),
    ])
    let grade = v(number(delta) / number(prop(terrain, "cellSize")))
    if truthy(
        fallback(
          v(!truthy(call(global_value("Number"), "isFinite", [grade]))),
          () => then_value(v(number(delta) > 0.0), () => v(same(grade, v(0)))),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Sampled edge grade arithmetic is outside the finite supported range",
          ),
        ]),
      )
    }
    return grade
  })
  let blocked = make(global_value("Set"), [call(avoid, "map", [key])])
  let start = invoke(key, [lookup(cells, from_value)])
  let end = invoke(key, [lookup(cells, to)])
  if truthy(v(same(start, end))) {
    return throw_value(
      make(global_value("Error"), [
        v("Choose endpoints at different cells; closed loops are not rewritten"),
      ]),
    )
  }
  if truthy(
      fallback(call(blocked, "has", [start]), () => call(blocked, "has", [end])),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("An endpoint is in the avoid list; choose different endpoints"),
      ]),
    )
  }
  if truthy(
      fallback(v(!truthy(call(prop(terrain, "byCell"), "has", [start]))), () => {
        v(!truthy(call(prop(terrain, "byCell"), "has", [end])))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("Both endpoints need exact frozen samples"),
      ]),
    )
  }
  let queue = sequence([lookup(cells, from_value)])
  let previous = make(global_value("Map"), [
    sequence([sequence([start, absent])]),
  ])
  for head = v(0)
      truthy(
       then_value(v(number(head) < scalar(queue, "length")), () => {
         v(!truthy(call(previous, "has", [end])))
       }),
     )
      head = v(number(head) + 1.0) {
    let group_3890 = lookup(queue, head)
    let row = opt(group_3890, "0")
    let col = opt(group_3890, "1")
    for
      next in entries(
        sequence([
          sequence([v(number(row) - 1.0), col]),
          sequence([row, v(number(col) - 1.0)]),
          sequence([row, combine(col, v(1))]),
          sequence([combine(row, v(1)), col]),
        ]),
      ) {
      let id = invoke(key, [next])
      if truthy(
          fallback(
            fallback(
              fallback(v(!truthy(invoke(valid_cell, [next]))), () => {
                call(previous, "has", [id])
              }),
              () => call(blocked, "has", [id]),
            ),
            () => v(!truthy(call(prop(terrain, "byCell"), "has", [id]))),
          ),
        ) {
        continue
      }
      if truthy(
          then_value(limited, () => {
            v(
              number(
                invoke(edge_grade, [invoke(key, [lookup(queue, head)]), id]),
              ) >
              number(prop(constraint, "maxAbsGrade")),
            )
          }),
        ) {
        continue
      }
      call(previous, "set", [id, invoke(key, [lookup(queue, head)])]) |> ignore
      call(queue, "push", [next]) |> ignore
    }
  }
  if truthy(v(!truthy(call(previous, "has", [end])))) {
    return throw_value(
      make(global_value("Error"), [
        combine(
          combine(
            v(
              "No four-neighbor path through known samples meets the avoid list",
            ),
            if truthy(limited) {
              v(" and sampled edge grade bound")
            } else {
              v("")
            },
          ),
          v("; no gap was filled"),
        ),
      ]),
    )
  }
  let path = sequence([])
  for id = end; truthy(v(!same(id, absent))); id = call(previous, "get", [id]) {
    call(path, "push", [
      call(call(id, "split", [v(",")]), "map", [global_value("Number")]),
    ])
    |> ignore
  }
  call(path, "reverse", []) |> ignore
  let route = call(
    sequence(
      spread([
        v(
          call(global_value("Array"), "from", [
            call(cells, "slice", [v(0), from_value]),
          ]),
        ),
        v(call(global_value("Array"), "from", [path])),
        v(
          call(global_value("Array"), "from", [
            call(cells, "slice", [combine(to, v(1))]),
          ]),
        ),
      ]).cast(),
    ),
    "map",
    [
      v((cell : V) => {
        sequence(
          spread([v(call(global_value("Array"), "from", [cell]))]).cast(),
        )
      }),
    ],
  )
  if truthy(v(scalar(route, "length") > 256.0)) {
    return throw_value(
      make(global_value("Error"), [
        v("Detour would exceed the 256-occurrence route limit"),
      ]),
    )
  }
  let grade_constraint = if truthy(limited) {
    obj([
      ("mode", v("grade-limited")),
      ("maxAbsGrade", prop(constraint, "maxAbsGrade")),
      ("cellSize", prop(terrain, "cellSize")),
      (
        "peakAbsGrade",
        call(
          global_value("Math"),
          "max",
          spread([
            v(
              call(global_value("Array"), "from", [
                call(call(path, "slice", [v(1)]), "map", [
                  v((cell : V, i : V) => {
                    invoke(edge_grade, [
                      invoke(key, [lookup(path, i)]),
                      invoke(key, [cell]),
                    ])
                  }),
                ]),
              ]),
            ),
          ]).cast(),
        ),
      ),
    ])
  } else {
    obj([("mode", v("unrestricted"))])
  }
  return obj([
    ("route", route),
    ("path", path),
    ("constraint", grade_constraint),
    ("replaced", combine(v(number(to) - number(from_value)), v(1))),
    (
      "unchanged",
      v(
        same(
          call(global_value("JSON"), "stringify", [route]),
          call(global_value("JSON"), "stringify", [cells]),
        ),
      ),
    ),
    (
      "outsideAvoid",
      prop(
        call(route, "filter", [
          v((cell : V, n : V) => {
            then_value(
              fallback(v(number(n) < number(from_value)), () => {
                v(
                  number(n) >= number(combine(from_value, prop(path, "length"))),
                )
              }),
              () => call(blocked, "has", [invoke(key, [cell])]),
            )
          }),
        ]),
        "length",
      ),
    ),
  ])
}

///|
fn bind_route_detour(document : V, host : V, arg_2 : V) -> V {
  let group_5353 = arg_2
  let cells = prop(group_5353, "cells")
  let terrain = prop(group_5353, "terrain")
  let live = prop(group_5353, "live")
  let commit = prop(group_5353, "commit")
  let element = v((tag : V, suffix : V, text : V) => {
    let node = call(document, "createElement", [tag])
    put(node, "id", combine(v("study-draft-map-detour-"), suffix)) |> ignore
    if truthy(v(!same(text, undef()))) {
      put(node, "textContent", text) |> ignore
    }
    call(host, "appendChild", [node]) |> ignore
    return node
  })
  invoke(element, [v("h4"), v("title"), v("Plan a known-cell detour")])
  |> ignore
  invoke(element, [
    v("p"),
    v("help"),
    v(
      "Replace a route span with the fewest eligible four-neighbor index steps on this frozen source. Optional sampled edge grade is |elevation difference| / declared cell size, in m/m (0.1 means 10%). It applies only to the replacement span, including its endpoints. Intermediate waypoints in the span are replaced; prefix and suffix stay exact and are not assessed. Avoid cells are designer exclusions, not verified hazards. This digital sampled constraint does not assess terrain between samples, roughness, energy, robot limits or physical feasibility. Run digital mission separately.",
    ),
  ])
  |> ignore
  let from_value = invoke(element, [v("select"), v("from")])
  let to = invoke(element, [v("select"), v("to")])
  for
    element_6364 in entries(
      sequence([
        sequence([from_value, v("Detour start occurrence")]),
        sequence([to, v("Detour end occurrence")]),
      ]),
    ) {
    let group_6364 = element_6364
    let control = opt(group_6364, "0")
    let label = opt(group_6364, "1")
    call(control, "setAttribute", [v("aria-label"), label]) |> ignore
    call(cells, "forEach", [
      v((cell : V, index : V) => {
        let option = call(document, "createElement", [v("option")])
        put(option, "value", invoke(global_value("String"), [index])) |> ignore
        put(
          option,
          "textContent",
          v(string(combine(index, v(1))) + ". [" + string(cell) + "]"),
        )
        |> ignore
        call(control, "appendChild", [option]) |> ignore
        undef()
      }),
    ])
    |> ignore
  }
  put(from_value, "value", v("0")) |> ignore
  put(
    to,
    "value",
    invoke(global_value("String"), [v(scalar(cells, "length") - 1.0)]),
  )
  |> ignore
  let mode = invoke(element, [v("select"), v("mode")])
  call(mode, "setAttribute", [
    v("aria-label"),
    v("Detour sampled edge grade mode"),
  ])
  |> ignore
  for
    element_6876 in entries(
      sequence([
        sequence([v("unrestricted"), v("Unrestricted sampled edge grade")]),
        sequence([
          v("grade-limited"),
          v("Limit maximum absolute sampled edge grade"),
        ]),
      ]),
    ) {
    let group_6876 = element_6876
    let value = opt(group_6876, "0")
    let label = opt(group_6876, "1")
    let option = call(document, "createElement", [v("option")])
    put(option, "value", value) |> ignore
    put(option, "textContent", label) |> ignore
    call(mode, "appendChild", [option]) |> ignore
  }
  put(mode, "value", v("unrestricted")) |> ignore
  let bound = invoke(element, [v("input"), v("grade")])
  put(bound, "type", v("number")) |> ignore
  put(bound, "min", v("0")) |> ignore
  put(bound, "step", v("any")) |> ignore
  put(bound, "value", v("")) |> ignore
  put(bound, "disabled", v(true)) |> ignore
  call(bound, "setAttribute", [
    v("aria-label"),
    v("Maximum absolute sampled edge grade in m/m"),
  ])
  |> ignore
  put(bound, "placeholder", v("Required in limited mode, e.g. 0.1")) |> ignore
  let avoid = invoke(element, [v("textarea"), v("avoid")])
  put(avoid, "value", v("")) |> ignore
  call(avoid, "setAttribute", [
    v("aria-label"),
    v("Cells to avoid, one row,column pair per line"),
  ])
  |> ignore
  put(avoid, "placeholder", v("Optional: row,column per line")) |> ignore
  let status = invoke(element, [
    v("p"),
    v("status"),
    if truthy(prop(terrain, "available")) {
      v(
        "Frozen source: " +
        string(prop(prop(terrain, "source"), "artifact_ref")) +
        " · " +
        string(prop(prop(terrain, "source"), "digest")) +
        ". Choose endpoints and exclusions, then preview.",
      )
    } else {
      combine(v("Planner unavailable: "), prop(terrain, "reason"))
    },
  ])
  call(status, "setAttribute", [v("role"), v("status")]) |> ignore
  call(status, "setAttribute", [v("aria-live"), v("polite")]) |> ignore
  let preview = invoke(element, [v("pre"), v("preview")])
  let plan = invoke(element, [v("button"), v("plan"), v("Preview detour")])
  put(plan, "type", v("button")) |> ignore
  put(plan, "disabled", v(!truthy(prop(terrain, "available")))) |> ignore
  let apply_value = invoke(element, [
    v("button"),
    v("apply"),
    v("Apply previewed span"),
  ])
  put(apply_value, "type", v("button")) |> ignore
  put(apply_value, "disabled", v(true)) |> ignore
  let cancel = invoke(element, [
    v("button"),
    v("cancel"),
    v("Clear detour preview"),
  ])
  put(cancel, "type", v("button")) |> ignore
  let mut staged = absent
  let mut stamp = absent
  let inputs = v(() => {
    call(global_value("JSON"), "stringify", [
      sequence([
        prop(from_value, "value"),
        prop(to, "value"),
        prop(avoid, "value"),
        prop(mode, "value"),
        prop(bound, "value"),
      ]),
    ])
  })
  let clear = v((message : V) => {
    ({
      staged = absent
      staged
    })
    |> ignore
    ({
      stamp = absent
      stamp
    })
    |> ignore
    put(apply_value, "disabled", v(true)) |> ignore
    put(preview, "textContent", v("")) |> ignore
    put(status, "textContent", message) |> ignore
    undef()
  })
  for control in entries(sequence([from_value, to, avoid, mode, bound])) {
    for event in entries(sequence([v("input"), v("change")])) {
      call(control, "addEventListener", [
        event,
        v(() => {
          if truthy(invoke(live, [])) {
            put(
              bound,
              "disabled",
              v(!same(prop(mode, "value"), v("grade-limited"))),
            )
            |> ignore
            invoke(clear, [
              v(
                "Planner inputs changed; preview again. Current route unchanged.",
              ),
            ])
            |> ignore
          }
          undef()
        }),
      ])
      |> ignore
    }
  }
  call(cancel, "addEventListener", [
    v("click"),
    v(() => {
      if truthy(invoke(live, [])) {
        invoke(clear, [v("Preview cleared. Current route unchanged.")])
        |> ignore
      }
      undef()
    }),
  ])
  |> ignore
  call(plan, "addEventListener", [
    v("click"),
    v(() => {
      if truthy(
          fallback(v(!truthy(invoke(live, []))), () => prop(plan, "disabled")),
        ) {
        return undef()
      }
      invoke(clear, [v("Planning…")]) |> ignore
      let attempted = wrap_exception(() => {
        if truthy(
            fallback(
              v(
                !truthy(
                  call(
                    make(global_value("RegExp"), [v("^\\d+$"), v("")]),
                    "test",
                    [prop(from_value, "value")],
                  ),
                ),
              ),
              () => {
                v(
                  !truthy(
                    call(
                      make(global_value("RegExp"), [v("^\\d+$"), v("")]),
                      "test",
                      [prop(to, "value")],
                    ),
                  ),
                )
              },
            ),
          ) {
          return throw_value(
            make(global_value("Error"), [v("Select valid endpoint occurrences")]),
          )
        }
        if truthy(
            then_value(v(same(prop(mode, "value"), v("grade-limited"))), () => {
              v(
                !truthy(
                  call(
                    make(global_value("RegExp"), [
                      v("^(?:\\d+(?:\\.\\d*)?|\\.\\d+)(?:[eE][+-]?\\d+)?$"),
                      v(""),
                    ]),
                    "test",
                    [call(prop(bound, "value"), "trim", [])],
                  ),
                ),
              )
            }),
          ) {
          return throw_value(
            make(global_value("Error"), [
              v(
                "Enter an explicit nonnegative maximum absolute sampled edge grade in m/m",
              ),
            ]),
          )
        }
        let constraint = if truthy(
            v(same(prop(mode, "value"), v("grade-limited"))),
          ) {
          obj([
            ("mode", prop(mode, "value")),
            (
              "maxAbsGrade",
              invoke(global_value("Number"), [prop(bound, "value")]),
            ),
          ])
        } else {
          obj([("mode", prop(mode, "value"))])
        }
        ({
          staged = plan_route_detour(
            terrain,
            cells,
            invoke(global_value("Number"), [prop(from_value, "value")]),
            invoke(global_value("Number"), [prop(to, "value")]),
            parse_avoid_cells(prop(avoid, "value")),
            constraint,
          )
          staged
        })
        |> ignore
        ({
          stamp = invoke(inputs, [])
          stamp
        })
        |> ignore
        put(
          preview,
          "textContent",
          call(
            call(prop(staged, "path"), "map", [
              v((cell : V, i : V) => {
                v(
                  string(combine(i, v(1))) +
                  ". " +
                  string(call(cell, "join", [v(",")])),
                )
              }),
            ]),
            "join",
            [v("\n")],
          ),
        )
        |> ignore
        let grade_status = if truthy(
            v(
              same(prop(prop(staged, "constraint"), "mode"), v("grade-limited")),
            ),
          ) {
          v(
            "Replacement span only: maximum absolute sampled edge grade ≤ " +
            string(prop(prop(staged, "constraint"), "maxAbsGrade")) +
            " m/m; proposed peak " +
            string(prop(prop(staged, "constraint"), "peakAbsGrade")) +
            " m/m; frozen cell size " +
            string(prop(prop(staged, "constraint"), "cellSize")) +
            " m.",
          )
        } else {
          v(
            "Unrestricted sampled edge grade; elevations do not constrain this proposal.",
          )
        }
        put(
          status,
          "textContent",
          v(
            string(prop(staged, "replaced")) +
            " span occurrences → " +
            string(prop(prop(staged, "path"), "length")) +
            "; " +
            string(prop(prop(staged, "route"), "length")) +
            " total. " +
            string(grade_status) +
            " " +
            string(prop(staged, "outsideAvoid")) +
            " excluded occurrences remain outside this span. " +
            string(
              if truthy(prop(staged, "unchanged")) {
                v("Route already matches; no edit needed.")
              } else {
                v(
                  "Review the replacement, then apply. Original route is unchanged until Apply.",
                )
              },
            ) +
            " This is an unvalidated geometric proposal; all native blockers remain unresolved. Planner mode and bound are temporary; export retains the applied route in the existing draft contract.",
          ),
        )
        |> ignore
        put(apply_value, "disabled", prop(staged, "unchanged")) |> ignore
        fallthrough
      })
      match attempted {
        Ok(value) => if !same(value, fallthrough) { return value }
        Err(thrown) => {
          let error_value = thrown
          invoke(clear, [
            combine(
              combine(v("No detour staged: "), prop(error_value, "message")),
              v(". Current route unchanged."),
            ),
          ])
          |> ignore
        }
      }
      undef()
    }),
  ])
  |> ignore
  call(apply_value, "addEventListener", [
    v("click"),
    v(() => {
      if truthy(
          fallback(
            fallback(v(!truthy(invoke(live, []))), () => v(!truthy(staged))),
            () => prop(apply_value, "disabled"),
          ),
        ) {
        return undef()
      }
      if truthy(v(!same(stamp, invoke(inputs, [])))) {
        invoke(clear, [
          v("Planner inputs changed; preview again. Current route unchanged."),
        ])
        |> ignore
        return undef()
      }
      let route = prop(staged, "route")
      ({
        staged = absent
        staged
      })
      |> ignore
      put(apply_value, "disabled", v(true)) |> ignore
      invoke(commit, [route]) |> ignore
      undef()
    }),
  ])
  |> ignore
  undef()
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  @host.set_thrower(prop(bindings, "throwValue"))
  obj([
    ("parseAvoidCells", v(parse_avoid_cells)),
    ("planRouteDetour", v(plan_route_detour)),
    ("bindRouteDetour", v(bind_route_detour)),
  ])
}
