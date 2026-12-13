///|
using @host {
  type V,
  v,
  prop,
  global_value,
  undef,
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
  spread,
  fallback,
  then_value,
  scalar,
  throw_value,
  wrap_exception,
  fallthrough,
  absent,
}

///|
fn plan_route_return(cells : V, cell_size : V) -> V {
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
            v((cell : V) => {
              fallback(
                fallback(
                  v(!truthy(call(global_value("Array"), "isArray", [cell]))),
                  () => v(!same(prop(cell, "length"), v(2))),
                ),
                () => {
                  call(cell, "some", [
                    v((n : V) => {
                      fallback(
                        fallback(
                          v(
                            !truthy(
                              call(global_value("Number"), "isSafeInteger", [n]),
                            ),
                          ),
                          () => v(number(n) < 0.0),
                        ),
                        () => v(number(n) > 1000000.0),
                      )
                    }),
                  ])
                },
              )
            }),
          ])
        },
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "Correct the current route first: 2–256 nonnegative row,column pairs",
        ),
      ]),
    )
  }
  if truthy(v(scalar(cells, "length") * 2.0 - 1.0 > 256.0)) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "Retraced return would exceed the 256-occurrence route limit; use at most 128 outbound occurrences",
        ),
      ]),
    )
  }
  let outbound = call(cells, "map", [
    v((cell : V) => {
      sequence(spread([v(call(global_value("Array"), "from", [cell]))]).cast())
    }),
  ])
  let return_leg = call(
    call(call(cells, "slice", [v(0), v(-1.0)]), "reverse", []),
    "map",
    [
      v((cell : V) => {
        sequence(
          spread([v(call(global_value("Array"), "from", [cell]))]).cast(),
        )
      }),
    ],
  )
  let route = sequence(
    spread([
      v(call(global_value("Array"), "from", [outbound])),
      v(call(global_value("Array"), "from", [return_leg])),
    ]).cast(),
  )
  let mut index_distance = v(0)
  for i = v(1)
      truthy(v(number(i) < scalar(outbound, "length")))
      i = v(number(i) + 1.0) {
    ({
      index_distance = combine(
        index_distance,
        call(global_value("Math"), "hypot", [
          v(
            number(lookup(lookup(outbound, i), v(0))) -
            number(lookup(lookup(outbound, v(number(i) - 1.0)), v(0))),
          ),
          v(
            number(lookup(lookup(outbound, i), v(1))) -
            number(lookup(lookup(outbound, v(number(i) - 1.0)), v(1))),
          ),
        ]),
      )
      index_distance
    })
    |> ignore
  }
  let estimate = v(number(index_distance) * number(cell_size))
  let distance_m = if truthy(
      then_value(
        then_value(
          then_value(call(global_value("Number"), "isFinite", [cell_size]), () => {
            v(number(cell_size) > 0.0)
          }),
          () => {
            call(global_value("Number"), "isFinite", [v(number(estimate) * 2.0)])
          },
        ),
        () => {
          fallback(v(same(index_distance, v(0))), () => {
            v(number(estimate) > 0.0)
          })
        },
      ),
    ) {
    obj([
      ("outbound", estimate),
      ("return", estimate),
      ("total", v(number(estimate) * 2.0)),
    ])
  } else {
    absent
  }
  return obj([
    ("route", route),
    ("returnLeg", return_leg),
    ("distanceM", distance_m),
  ])
}

///|
fn bind_route_return(document : V, host : V, arg_2 : V) -> V {
  let group_1247 = arg_2
  let cells = prop(group_1247, "cells")
  let cell_size = prop(group_1247, "cellSize")
  let live = prop(group_1247, "live")
  let commit = prop(group_1247, "commit")
  let element = v((tag : V, suffix : V, text : V) => {
    let node = call(document, "createElement", [tag])
    put(node, "id", combine(v("study-draft-map-return-"), suffix)) |> ignore
    if truthy(v(!same(text, undef()))) {
      put(node, "textContent", text) |> ignore
    }
    call(host, "appendChild", [node]) |> ignore
    return node
  })
  invoke(element, [v("h4"), v("title"), v("Author an out-and-back route")])
  |> ignore
  invoke(element, [
    v("p"),
    v("help"),
    v(
      "To keep the outbound alternative, duplicate the selected variant first using Duplicate variant. This action treats its entire current route as outbound and appends prior occurrences in reverse order, omitting only the duplicate turnaround occurrence. Existing repeated cells stay distinct. Preview and Apply affect only the selected draft. No energy, coverage, hazard or feasibility assessment is performed; run the digital mission separately.",
    ),
  ])
  |> ignore
  let status = invoke(element, [
    v("p"),
    v("status"),
    v("Preview the retraced return before applying it."),
  ])
  call(status, "setAttribute", [v("role"), v("status")]) |> ignore
  call(status, "setAttribute", [v("aria-live"), v("polite")]) |> ignore
  let preview = invoke(element, [v("pre"), v("preview")])
  let plan = invoke(element, [
    v("button"),
    v("plan"),
    v("Preview retraced return"),
  ])
  put(plan, "type", v("button")) |> ignore
  let apply_value = invoke(element, [
    v("button"),
    v("apply"),
    v("Apply retraced return"),
  ])
  put(apply_value, "type", v("button")) |> ignore
  put(apply_value, "disabled", v(true)) |> ignore
  let cancel = invoke(element, [
    v("button"),
    v("cancel"),
    v("Cancel return preview"),
  ])
  put(cancel, "type", v("button")) |> ignore
  let mut staged = absent
  let clear = v((message : V) => {
    ({
      staged = absent
      staged
    })
    |> ignore
    put(apply_value, "disabled", v(true)) |> ignore
    put(preview, "textContent", v("")) |> ignore
    put(status, "textContent", message) |> ignore
    undef()
  })
  call(cancel, "addEventListener", [
    v("click"),
    v(() => {
      if truthy(invoke(live, [])) {
        invoke(clear, [v("Return preview canceled. Current route unchanged.")])
        |> ignore
      }
      undef()
    }),
  ])
  |> ignore
  call(plan, "addEventListener", [
    v("click"),
    v(() => {
      if truthy(v(!truthy(invoke(live, [])))) {
        return undef()
      }
      invoke(clear, [v("Preparing authored return…")]) |> ignore
      let attempted = wrap_exception(() => {
        ({
          staged = plan_route_return(cells, cell_size)
          staged
        })
        |> ignore
        put(
          preview,
          "textContent",
          call(
            call(prop(staged, "returnLeg"), "map", [
              v((cell : V, i : V) => {
                v(
                  string(combine(combine(prop(cells, "length"), i), v(1))) +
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
        let distance = prop(staged, "distanceM")
        put(
          status,
          "textContent",
          combine(
            combine(
              v(
                string(prop(cells, "length")) +
                " outbound occurrences + " +
                string(prop(prop(staged, "returnLeg"), "length")) +
                " appended return occurrences = " +
                string(prop(prop(staged, "route"), "length")) +
                " total. ",
              ),
              if truthy(distance) {
                v(
                  "Authored straight-segment estimated distance: outbound " +
                  string(prop(distance, "outbound")) +
                  " m; return " +
                  string(prop(distance, "return")) +
                  " m; total " +
                  string(prop(distance, "total")) +
                  " m, using declared cell size " +
                  string(cell_size) +
                  " m/index. ",
                )
              } else {
                v(
                  "Authored estimated distance unavailable: no supported finite declared cell size. ",
                )
              },
            ),
            v(
              "Only the appended return is listed below. Terrain between samples, coverage and mission feasibility remain unassessed. Original route unchanged until Apply.",
            ),
          ),
        )
        |> ignore
        put(apply_value, "disabled", v(false)) |> ignore
        fallthrough
      })
      match attempted {
        Ok(value) => if !same(value, fallthrough) { return value }
        Err(thrown) => {
          let error_value = thrown
          invoke(clear, [
            combine(
              combine(v("No return staged: "), prop(error_value, "message")),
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
      let route = prop(staged, "route")
      invoke(clear, [v("Return applied to the selected draft only.")]) |> ignore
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
    ("planRouteReturn", v(plan_route_return)),
    ("bindRouteReturn", v(bind_route_return)),
  ])
}
