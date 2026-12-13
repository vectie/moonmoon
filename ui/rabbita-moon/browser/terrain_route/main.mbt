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
  fallback,
  coalesce,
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
fn terrain_route_state() -> V {
  return obj([
    ("start", absent),
    ("goal", absent),
    ("grade", v("20")),
    ("uphill", v("0")),
    ("result", absent),
  ])
}

///|
fn calculate_terrain_route(bundle : V, state : V, route : V) -> V {
  if truthy(v(!same(prop(bundle, "horizontal_unit"), v("m")))) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "Routes require a declared metre grid; reproject degree grids separately",
        ),
      ]),
    )
  }
  for
    element_471 in entries(
      sequence([
        sequence([v("Start"), prop(state, "start")]),
        sequence([v("Goal"), prop(state, "goal")]),
      ]),
    ) {
    let group_471 = element_471
    let label = opt(group_471, "0")
    let index = opt(group_471, "1")
    if truthy(
        fallback(
          fallback(
            v(!truthy(call(global_value("Number"), "isInteger", [index]))),
            () => v(number(index) < 0.0),
          ),
          () => v(number(index) >= scalar(prop(bundle, "samples"), "length")),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Choose a " + string(call(label, "toLowerCase", [])) + " cell first",
          ),
        ]),
      )
    }
    if truthy(
        v(
          same(
            prop(lookup(prop(bundle, "samples"), index), "elevation_m"),
            absent,
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(string(label) + " cell is NODATA; choose a known elevation"),
        ]),
      )
    }
  }
  let grade = invoke(global_value("Number"), [prop(state, "grade")])
  let uphill = invoke(global_value("Number"), [prop(state, "uphill")])
  if truthy(
      fallback(
        fallback(
          fallback(v(!truthy(call(prop(state, "grade"), "trim", []))), () => {
            v(!truthy(call(global_value("Number"), "isFinite", [grade])))
          }),
          () => v(number(grade) < 0.0),
        ),
        () => v(number(grade) >= 90.0),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("Maximum adjacent grade must be from 0 to less than 90 degrees"),
      ]),
    )
  }
  if truthy(
      fallback(
        fallback(v(!truthy(call(prop(state, "uphill"), "trim", []))), () => {
          v(!truthy(call(global_value("Number"), "isFinite", [uphill])))
        }),
        () => v(number(uphill) < 0.0),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("Uphill preference must be finite and nonnegative"),
      ]),
    )
  }
  if truthy(v(!same(v(type_name(route)), v("function")))) {
    return throw_value(
      make(global_value("Error"), [
        v("The terrain route engine is unavailable in this build"),
      ]),
    )
  }
  let start = lookup(prop(bundle, "samples"), prop(state, "start"))
  let goal = lookup(prop(bundle, "samples"), prop(state, "goal"))
  let response = call(global_value("JSON"), "parse", [
    invoke(route, [
      call(global_value("JSON"), "stringify", [bundle]),
      prop(start, "row"),
      prop(start, "col"),
      prop(goal, "row"),
      prop(goal, "col"),
      grade,
      uphill,
    ]),
  ])
  if truthy(v(!truthy(prop(response, "ok")))) {
    return throw_value(
      make(global_value("Error"), [
        fallback(prop(response, "error"), () => v("Route calculation failed")),
      ]),
    )
  }
  let result_value = prop(response, "route")
  let p = opt(result_value, "parameters")
  if truthy(
      fallback(
        fallback(
          fallback(
            fallback(
              fallback(
                fallback(
                  fallback(
                    fallback(
                      fallback(
                        fallback(
                          v(
                            !same(
                              opt(result_value, "contract_id"),
                              v("moonmoon.terrain-route.v1"),
                            ),
                          ),
                          () => {
                            v(
                              !truthy(
                                call(
                                  sequence([v("candidate-found"), v("no-path")]),
                                  "includes",
                                  [prop(result_value, "status")],
                                ),
                              ),
                            )
                          },
                        ),
                        () => {
                          v(
                            !truthy(
                              call(global_value("Array"), "isArray", [
                                prop(result_value, "path"),
                              ]),
                            ),
                          )
                        },
                      ),
                      () => {
                        v(
                          !same(
                            opt(
                              prop(result_value, "source_bundle"),
                              "source_digest",
                            ),
                            prop(bundle, "source_digest"),
                          ),
                        )
                      },
                    ),
                    () => v(!truthy(p)),
                  ),
                  () => v(!same(prop(p, "start_row"), prop(start, "row"))),
                ),
                () => v(!same(prop(p, "start_col"), prop(start, "col"))),
              ),
              () => v(!same(prop(p, "goal_row"), prop(goal, "row"))),
            ),
            () => v(!same(prop(p, "goal_col"), prop(goal, "col"))),
          ),
          () => v(!same(prop(p, "max_grade_deg"), grade)),
        ),
        () => v(!same(prop(p, "uphill_weight"), uphill)),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("Route response does not match the selected source and preferences"),
      ]),
    )
  }
  return result_value
}

///|
fn render_terrain_route(arg_0 : V) -> V {
  let group_2147 = arg_0
  let document = prop(group_2147, "document")
  let output = prop(group_2147, "output")
  let bundle = prop(group_2147, "bundle")
  let state = prop(group_2147, "state")
  let route = prop(group_2147, "route")
  let selected = prop(group_2147, "selected")
  let select_cell = prop(group_2147, "selectCell")
  let active = prop(group_2147, "active")
  let map_value = prop(group_2147, "map")
  let el = v((tag : V, text : V, arg_2 : V) => {
    let attrs = default_value(arg_2, () => obj([]))
    let node = call(document, "createElement", [tag])
    if truthy(v(!same(text, undef()))) {
      put(node, "textContent", text) |> ignore
    }
    for
      element_2382 in entries(call(global_value("Object"), "entries", [attrs])) {
      let group_2382 = element_2382
      let name = opt(group_2382, "0")
      let value = opt(group_2382, "1")
      call(node, "setAttribute", [name, value]) |> ignore
    }
    return node
  })
  let section = invoke(el, [
    v("section"),
    undef(),
    obj([("aria-label", v("Explore a terrain route"))]),
  ])
  call(output, "appendChild", [section]) |> ignore
  call(section, "appendChild", [
    invoke(el, [v("h3"), v("Explore a route between selected cells")]),
  ])
  |> ignore
  call(section, "appendChild", [
    invoke(el, [
      v("p"),
      v(
        "Select a cell on the map or with the cell selector, then set Start or Goal. The shared terrain engine searches known four-neighbor cell centers. This does not change mission inputs or establish physical readiness.",
      ),
    ]),
  ])
  |> ignore
  if truthy(v(!same(prop(bundle, "horizontal_unit"), v("m")))) {
    call(section, "appendChild", [
      invoke(el, [
        v("p"),
        v(
          "Routing unavailable for degree grids. Reproject externally into a documented metre frame first.",
        ),
        obj([("id", v("terrain-route-status")), ("role", v("status"))]),
      ]),
    ])
    |> ignore
    return undef()
  }
  let endpoints = invoke(el, [
    v("p"),
    v(""),
    obj([("id", v("terrain-route-endpoints"))]),
  ])
  call(section, "appendChild", [endpoints]) |> ignore
  let status = invoke(el, [
    v("p"),
    v(""),
    obj([
      ("id", v("terrain-route-status")),
      ("role", v("status")),
      ("aria-live", v("polite")),
    ]),
  ])
  let result_view = invoke(el, [
    v("div"),
    undef(),
    obj([("id", v("terrain-route-result"))]),
  ])
  let overlay = call(document, "createElementNS", [
    v("http://www.w3.org/2000/svg"),
    v("g"),
  ])
  call(overlay, "setAttribute", [v("pointer-events"), v("none")]) |> ignore
  call(map_value, "appendChild", [overlay]) |> ignore
  let marker = v((tag : V, attrs : V) => {
    let node = call(document, "createElementNS", [
      v("http://www.w3.org/2000/svg"),
      tag,
    ])
    for
      element_3683 in entries(call(global_value("Object"), "entries", [attrs])) {
      let group_3683 = element_3683
      let key = opt(group_3683, "0")
      let value = opt(group_3683, "1")
      call(node, "setAttribute", [key, invoke(global_value("String"), [value])])
      |> ignore
    }
    call(overlay, "appendChild", [node]) |> ignore
    return node
  })
  let label = v((index : V) => {
    if truthy(v(same(index, absent))) {
      v("not set")
    } else {
      v(
        "[" +
        string(prop(lookup(prop(bundle, "samples"), index), "row")) +
        "," +
        string(prop(lookup(prop(bundle, "samples"), index), "col")) +
        "] (" +
        string(
          coalesce(
            prop(lookup(prop(bundle, "samples"), index), "elevation_m"),
            () => v("NODATA"),
          ),
        ) +
        " m)",
      )
    }
  })
  let refresh = v((arg_0 : V) => {
    let message = default_value(arg_0, () => v(""))
    call(result_view, "replaceChildren", []) |> ignore
    call(overlay, "replaceChildren", []) |> ignore
    put(
      endpoints,
      "textContent",
      v(
        "Start " +
        string(invoke(label, [prop(state, "start")])) +
        "; Goal " +
        string(invoke(label, [prop(state, "goal")])) +
        ". Green S and orange G mark endpoints; white line marks the calculated candidate.",
      ),
    )
    |> ignore
    for
      element_4250 in entries(
        sequence([
          sequence([prop(state, "start"), v("S"), v("#47ee97")]),
          sequence([prop(state, "goal"), v("G"), v("#ffb347")]),
        ]),
      ) {
      let group_4250 = element_4250
      let index = opt(group_4250, "0")
      let letter = opt(group_4250, "1")
      let color = opt(group_4250, "2")
      if truthy(v(same(index, absent))) {
        continue
      }
      let cell = lookup(prop(bundle, "samples"), index)
      invoke(marker, [
        v("circle"),
        obj([
          ("cx", combine(prop(cell, "col"), v(0.5))),
          ("cy", combine(prop(cell, "row"), v(0.5))),
          ("r", v(0.34)),
          ("fill", color),
          ("stroke", v("#111")),
          ("stroke-width", v(0.04)),
        ]),
      ])
      |> ignore
      put(
        invoke(marker, [
          v("text"),
          obj([
            ("x", combine(prop(cell, "col"), v(0.5))),
            ("y", combine(prop(cell, "row"), v(0.64))),
            ("text-anchor", v("middle")),
            ("font-size", v(0.4)),
            ("fill", v("#111")),
          ]),
        ]),
        "textContent",
        letter,
      )
      |> ignore
    }
    if truthy(
        then_value(v(same(prop(state, "start"), prop(state, "goal"))), () => {
          v(!same(prop(state, "start"), absent))
        }),
      ) {
      put(
        endpoints,
        "textContent",
        combine(
          prop(endpoints, "textContent"),
          v(" Start and goal are the same cell."),
        ),
      )
      |> ignore
    }
    put(
      status,
      "textContent",
      fallback(message, () => {
        if truthy(prop(state, "result")) {
          v("Calculated for these endpoints and preferences.")
        } else {
          v(
            "Choose endpoints and preferences, then calculate. Previous route results clear when these inputs change.",
          )
        }
      }),
    )
    |> ignore
    let result_value = prop(state, "result")
    if truthy(v(!truthy(result_value))) {
      return undef()
    }
    if truthy(v(same(prop(result_value, "status"), v("no-path")))) {
      call(result_view, "appendChild", [
        invoke(el, [
          v("p"),
          v(
            "No path connects these endpoints under this grade cap and known-cell coverage. No distance or ascent total is available. Try different endpoints or preferences; this is not proof that no real-world route exists.",
          ),
        ]),
      ])
      |> ignore
    } else {
      let summary = prop(result_value, "summary")
      call(result_view, "appendChild", [
        invoke(el, [
          v("p"),
          v(
            "Candidate: " +
            string(prop(summary, "cell_count")) +
            " cells; " +
            string(prop(summary, "horizontal_distance_m")) +
            " m horizontal distance; " +
            string(prop(summary, "ascent_m")) +
            " m ascent; " +
            string(prop(summary, "descent_m")) +
            " m descent; maximum adjacent grade " +
            string(prop(summary, "max_absolute_grade_deg")) +
            "°. Objective " +
            string(prop(summary, "objective_cost_m")) +
            " metre-equivalent units, not energy.",
          ),
        ]),
      ])
      |> ignore
      invoke(marker, [
        v("polyline"),
        obj([
          (
            "points",
            call(
              call(prop(result_value, "path"), "map", [
                v((point : V) => {
                  v(
                    string(combine(prop(point, "col"), v(0.5))) +
                    "," +
                    string(combine(prop(point, "row"), v(0.5))),
                  )
                }),
              ]),
              "join",
              [v(" ")],
            ),
          ),
          ("fill", v("none")),
          ("stroke", v("#fff")),
          ("stroke-width", v(0.12)),
        ]),
      ])
      |> ignore
      let list = invoke(el, [
        v("ol"),
        undef(),
        obj([("id", v("terrain-route-steps"))]),
      ])
      for point in entries(prop(result_value, "path")) {
        let row = invoke(el, [v("li")])
        let button = invoke(el, [
          v("button"),
          v(
            "Step " +
            string(prop(point, "step")) +
            ": [" +
            string(prop(point, "row")) +
            "," +
            string(prop(point, "col")) +
            "] x " +
            string(prop(point, "x_m")) +
            ", y " +
            string(prop(point, "y_m")) +
            " m; elevation " +
            string(prop(point, "elevation_m")) +
            " m; distance " +
            string(prop(point, "distance_m")) +
            " m; segment grade " +
            string(coalesce(prop(point, "grade_deg"), () => v("start"))) +
            "°",
          ),
          obj([("type", v("button"))]),
        ])
        call(button, "addEventListener", [
          v("click"),
          v(() => {
            if truthy(
                then_value(invoke(active, []), () => {
                  v(same(prop(state, "result"), result_value))
                }),
              ) {
              invoke(select_cell, [
                combine(
                  v(number(prop(point, "row")) * number(prop(bundle, "cols"))),
                  prop(point, "col"),
                ),
              ])
              |> ignore
            }
            undef()
          }),
        ])
        |> ignore
        call(row, "appendChild", [button]) |> ignore
        call(list, "appendChild", [row]) |> ignore
      }
      call(result_view, "appendChild", [list]) |> ignore
    }
    call(result_view, "appendChild", [
      invoke(el, [
        v("p"),
        v(
          "Source " +
          string(prop(bundle, "source_digest")) +
          "; frame " +
          string(prop(bundle, "coordinate_frame")) +
          "; route " +
          string(prop(result_value, "route_digest")) +
          ".",
        ),
      ]),
    ])
    |> ignore
    call(result_view, "appendChild", [
      invoke(el, [
        v("p"),
        v(
          "NODATA is excluded, never filled. Adjacent-center grade is not surface slope. No footprint, clearance, roughness, energy, illumination or rover safety is assessed. Source declarations remain unverified.",
        ),
      ]),
    ])
    |> ignore
    undef()
  })
  for
    element_6923 in entries(
      sequence([
        sequence([v("start"), v("Use selected cell as Start")]),
        sequence([v("goal"), v("Use selected cell as Goal")]),
      ]),
    ) {
    let group_6923 = element_6923
    let name = opt(group_6923, "0")
    let text = opt(group_6923, "1")
    let button = invoke(el, [
      v("button"),
      text,
      obj([("id", combine(v("terrain-route-"), name)), ("type", v("button"))]),
    ])
    call(button, "addEventListener", [
      v("click"),
      v(() => {
        if truthy(v(!truthy(invoke(active, [])))) {
          return undef()
        }
        put(state, string(name), selected) |> ignore
        put(state, "result", absent) |> ignore
        invoke(refresh, []) |> ignore
        undef()
      }),
    ])
    |> ignore
    call(section, "appendChild", [button]) |> ignore
  }
  for
    element_7282 in entries(
      sequence([
        sequence([v("grade"), v("Maximum adjacent-center grade (degrees)")]),
        sequence([v("uphill"), v("Uphill preference (dimensionless)")]),
      ]),
    ) {
    let group_7282 = element_7282
    let key = opt(group_7282, "0")
    let title = opt(group_7282, "1")
    let input = invoke(el, [
      v("input"),
      undef(),
      obj([
        ("id", combine(v("terrain-route-"), key)),
        ("type", v("number")),
        ("min", v("0")),
        ("step", v("any")),
      ]),
    ])
    put(input, "value", lookup(state, key)) |> ignore
    if truthy(v(same(key, v("grade")))) {
      call(input, "setAttribute", [v("max"), v("89.999999")]) |> ignore
    }
    let wrapper = invoke(el, [v("label"), title])
    call(wrapper, "appendChild", [input]) |> ignore
    call(section, "appendChild", [wrapper]) |> ignore
    call(input, "addEventListener", [
      v("input"),
      v(() => {
        if truthy(v(!truthy(invoke(active, [])))) {
          return undef()
        }
        put(state, string(key), prop(input, "value")) |> ignore
        put(state, "result", absent) |> ignore
        invoke(refresh, [
          v("Preferences changed. Calculate to inspect a new candidate."),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
  }
  let swap = invoke(el, [
    v("button"),
    v("Swap start and goal"),
    obj([("id", v("terrain-route-swap")), ("type", v("button"))]),
  ])
  call(section, "appendChild", [swap]) |> ignore
  call(swap, "addEventListener", [
    v("click"),
    v(() => {
      if truthy(v(!truthy(invoke(active, [])))) {
        return undef()
      }
      ({
        let assigned = sequence([prop(state, "goal"), prop(state, "start")])
        put(state, "start", prop(assigned, "0")) |> ignore
        put(state, "goal", prop(assigned, "1")) |> ignore
        assigned
      })
      |> ignore
      put(state, "result", absent) |> ignore
      invoke(refresh, [
        v(
          "Endpoints reversed. Recalculate because uphill preference is directional.",
        ),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  let calculate = invoke(el, [
    v("button"),
    v("Calculate candidate route"),
    obj([("id", v("terrain-route-calculate")), ("type", v("button"))]),
  ])
  call(section, "appendChild", [calculate]) |> ignore
  call(calculate, "addEventListener", [
    v("click"),
    v(() => {
      if truthy(v(!truthy(invoke(active, [])))) {
        return undef()
      }
      put(state, "result", absent) |> ignore
      let attempted = wrap_exception(() => {
        put(state, "result", calculate_terrain_route(bundle, state, route))
        |> ignore
        invoke(refresh, []) |> ignore
        fallthrough
      })
      match attempted {
        Ok(value) => if !same(value, fallthrough) { return value }
        Err(thrown) => {
          let error_value = thrown
          invoke(refresh, [
            combine(
              prop(error_value, "message"),
              v(". Source terrain and mission are unchanged."),
            ),
          ])
          |> ignore
        }
      }
      undef()
    }),
  ])
  |> ignore
  let clear = invoke(el, [
    v("button"),
    v("Clear route selection"),
    obj([("id", v("terrain-route-clear")), ("type", v("button"))]),
  ])
  call(section, "appendChild", [clear]) |> ignore
  call(clear, "addEventListener", [
    v("click"),
    v(() => {
      if truthy(v(!truthy(invoke(active, [])))) {
        return undef()
      }
      put(state, "start", put(state, "goal", absent)) |> ignore
      put(state, "result", absent) |> ignore
      invoke(refresh, [
        v("Route selection cleared. Imported terrain remains available."),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  call(section, "appendChild", [status]) |> ignore
  call(section, "appendChild", [result_view]) |> ignore
  invoke(refresh, []) |> ignore
  undef()
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  @host.set_thrower(prop(bindings, "throwValue"))
  obj([
    ("terrainRouteState", v(terrain_route_state)),
    ("calculateTerrainRoute", v(calculate_terrain_route)),
    ("renderTerrainRoute", v(render_terrain_route)),
  ])
}
