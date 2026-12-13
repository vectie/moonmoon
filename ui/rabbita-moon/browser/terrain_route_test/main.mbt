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
  merge,
  sequence,
  entries,
  spread,
  coalesce,
  default_value,
  wait,
  promise,
  throw_value,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let bundle : Ref[V] = Ref(undef())

///|
#export_name("base__Node__Object__1")
pub fn node_init(receiver : V, tag : V) -> V {
  put(receiver, "tag", tag) |> ignore
  put(receiver, "children", sequence([])) |> ignore
  put(receiver, "attributes", obj([])) |> ignore
  put(receiver, "listeners", obj([])) |> ignore
  put(receiver, "dataset", obj([])) |> ignore
  put(receiver, "value", v("")) |> ignore
  put(receiver, "textContent", v("")) |> ignore
  put(receiver, "files", sequence([])) |> ignore
  undef()
}

///|
#export_name("method__Node__setAttribute__2")
pub fn node_set_attribute(receiver : V, k : V, v_value : V) -> V {
  put(prop(receiver, "attributes"), string(k), v_value) |> ignore
  undef()
}

///|
#export_name("method__Node__appendChild__1")
pub fn node_append_child(receiver : V, n : V) -> V {
  call(prop(receiver, "children"), "push", [n]) |> ignore
  return n
}

///|
#export_name("method__Node__replaceChildren__rest")
pub fn node_replace_children(receiver : V, n : V) -> V {
  put(receiver, "children", n) |> ignore
  undef()
}

///|
#export_name("method__Node__addEventListener__2")
pub fn node_add_event_listener(receiver : V, k : V, f : V) -> V {
  call(
    put(
      prop(receiver, "listeners"),
      string(k),
      coalesce(lookup(prop(receiver, "listeners"), k), () => sequence([])),
    ),
    "push",
    [f],
  )
  |> ignore
  undef()
}

///|
#export_name("method__Node__fire__1")
pub fn node_fire(receiver : V, k : V) -> V {
  promise(() => {
    for
      f in entries(
        coalesce(lookup(prop(receiver, "listeners"), k), () => sequence([])),
      ) {
      wait(() => invoke(f, [obj([("target", receiver)])])) |> ignore
    }
    undef()
  })
}

///|
#export_name("method__Node__focus__0")
pub fn node_focus(_receiver : V) -> V {
  undef()
}

///|
#export_name("method__Node__find__1")
pub fn node_find(receiver : V, id : V) -> V {
  return if truthy(v(same(prop(prop(receiver, "attributes"), "id"), id))) {
    receiver
  } else {
    call(
      call(prop(receiver, "children"), "map", [
        v((c : V) => call(c, "find", [id])),
      ]),
      "find",
      [global_value("Boolean")],
    )
  }
}

///|
#export_name("method__Node__all__1")
pub fn node_all(receiver : V, tag : V) -> V {
  return sequence(
    spread([
      v(
        call(global_value("Array"), "from", [
          if truthy(v(same(prop(receiver, "tag"), tag))) {
            sequence([receiver])
          } else {
            sequence([])
          },
        ]),
      ),
      v(
        call(global_value("Array"), "from", [
          call(prop(receiver, "children"), "flatMap", [
            v((c : V) => call(c, "all", [tag])),
          ]),
        ]),
      ),
    ]).cast(),
  )
}

///|
#export_name("method__Node__text__0")
pub fn node_text(receiver : V) -> V {
  return combine(
    combine(prop(receiver, "textContent"), v(" ")),
    call(
      call(prop(receiver, "children"), "map", [
        v((c : V) => call(c, "text", [])),
      ]),
      "join",
      [v(" ")],
    ),
  )
}

///|
fn response(
  source : V,
  sr : V,
  sc : V,
  gr : V,
  gc : V,
  grade : V,
  uphill : V,
  arg_7 : V,
) -> V {
  let status = default_value(arg_7, () => v("candidate-found"))
  let data = call(global_value("JSON"), "parse", [source])
  let sample = lookup(
    prop(data, "samples"),
    combine(v(number(sr) * number(prop(data, "cols"))), sc),
  )
  return call(global_value("JSON"), "stringify", [
    obj([
      ("ok", v(true)),
      (
        "route",
        obj([
          ("contract_id", v("moonmoon.terrain-route.v1")),
          ("source_bundle", data),
          (
            "parameters",
            obj([
              ("start_row", sr),
              ("start_col", sc),
              ("goal_row", gr),
              ("goal_col", gc),
              ("max_grade_deg", grade),
              ("uphill_weight", uphill),
            ]),
          ),
          ("status", status),
          (
            "summary",
            if truthy(v(same(status, v("no-path")))) {
              absent
            } else {
              obj([
                ("cell_count", v(1)),
                ("horizontal_distance_m", v(0)),
                ("ascent_m", v(0)),
                ("descent_m", v(0)),
                ("max_absolute_grade_deg", v(0)),
                ("objective_cost_m", v(0)),
              ])
            },
          ),
          (
            "path",
            if truthy(v(same(status, v("no-path")))) {
              sequence([])
            } else {
              sequence([
                obj([
                  ("step", v(0)),
                  ("row", sr),
                  ("col", sc),
                  ("x_m", prop(sample, "x")),
                  ("y_m", prop(sample, "y")),
                  ("elevation_m", prop(sample, "elevation_m")),
                  ("distance_m", v(0)),
                  ("grade_deg", absent),
                ]),
              ])
            },
          ),
          ("route_digest", v("sha256:route")),
        ]),
      ),
    ]),
  ])
}

///|
fn ui(arg_0 : V, arg_1 : V) -> V {
  let data = default_value(arg_0, () => bundle.val)
  let route = default_value(arg_1, () => v(response))
  let root = make(prop(api_bindings, "Node"), [v("div")])
  for
    name in entries(
      sequence([
        v("open"),
        v("results"),
        v("status"),
        v("file"),
        v("tile"),
        v("frame"),
        v("unit"),
        v("note"),
        v("metres"),
        v("sample"),
        v("clear"),
      ]),
    ) {
    let n = make(prop(api_bindings, "Node"), [v("div")])
    call(n, "setAttribute", [v("id"), combine(v("terrain-import-"), name)])
    |> ignore
    call(root, "appendChild", [n]) |> ignore
  }
  let document = obj([
    ("createElement", v((tag : V) => make(prop(api_bindings, "Node"), [tag]))),
    (
      "createElementNS",
      v((__value : V, tag : V) => make(prop(api_bindings, "Node"), [tag])),
    ),
    ("getElementById", v((id : V) => call(root, "find", [id]))),
  ])
  let calls = sequence([])
  invoke(prop(prop(api_bindings, "dependency_3"), "bindTerrainImport"), [
    document,
    v(() => {
      call(global_value("JSON"), "stringify", [
        obj([("ok", v(true)), ("bundle", data)]),
      ])
    }),
    v(() => {
      call(global_value("JSON"), "stringify", [
        obj([("ok", v(true)), ("bundle", data)]),
      ])
    }),
    v(() => {
      return throw_value(
        invoke(global_value("Error"), [v("No analysis requested")]),
      )
    }),
    invoke(prop(api_bindings, "collectArgs"), [
      v((args : V) => {
        call(calls, "push", [args]) |> ignore
        return invoke(
          route,
          spread([v(call(global_value("Array"), "from", [args]))]).cast(),
        )
      }),
    ]),
  ])
  |> ignore
  return obj([
    ("root", root),
    ("calls", calls),
    ("get", v((id : V) => call(root, "find", [id]))),
    (
      "select",
      v((index : V) => {
        promise(() => {
          let picker = @host.checked(() => {
            call(root, "find", [v("terrain-import-cell")])
          })
          @host.checked(() => {
            put(picker, "value", invoke(global_value("String"), [index]))
          })
          |> ignore
          wait(() => call(picker, "fire", [v("change")])) |> ignore
          undef()
        })
      }),
    ),
  ])
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  promise(() => {
    bundle.val = obj([
      ("tile_id", v("synthetic")),
      ("rows", v(2)),
      ("cols", v(3)),
      ("horizontal_unit", v("m")),
      ("coordinate_frame", v("Synthetic Cartesian frame")),
      ("source_digest", v("sha256:fixture")),
      ("sample_count", v(5)),
      ("nodata_count", v(1)),
      ("minimum_elevation_m", v(0)),
      ("maximum_elevation_m", v(5)),
      ("origin_kind", v("corner")),
      ("origin_x", v(0)),
      ("origin_y", v(0)),
      ("cell_size", v(10)),
      ("nodata_value", v(-9999.0)),
      ("nodata_declared", v(true)),
      ("source_note", v("Synthetic fixture, not terrain truth")),
      ("terrain_csv", v("fixture")),
      (
        "samples",
        call(sequence([v(0), v(1), absent, v(2), v(3), v(5)]), "map", [
          v((z : V, i : V) => {
            obj([
              ("row", call(global_value("Math"), "floor", [v(number(i) / 3.0)])),
              ("col", v(number(i).mod(3.0))),
              ("x", combine(v(number(i).mod(3.0) * 10.0), v(5))),
              (
                "y",
                v(
                  15.0 -
                  number(
                    call(global_value("Math"), "floor", [v(number(i) / 3.0)]),
                  ) *
                  10.0,
                ),
              ),
              ("elevation_m", z),
            ])
          }),
        ]),
      ),
    ])
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v("selection and preference validation occurs before shared route call"),
      v(() => {
        let state = invoke(
          prop(prop(api_bindings, "dependency_2"), "terrainRouteState"),
          [],
        )
        let mut calls = v(0)
        let route = invoke(prop(api_bindings, "collectArgs"), [
          v((args : V) => {
            ({
              let prior = calls
              ({
                calls = combine(calls, v(1))
                calls
              })
              |> ignore
              prior
            })
            |> ignore
            return invoke(
              v(response),
              spread([v(call(global_value("Array"), "from", [args]))]).cast(),
            )
          }),
        ])
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "calculateTerrainRoute"),
              [bundle.val, state, route],
            )
          }),
          make(global_value("RegExp"), [v("start cell"), v("")]),
        ])
        |> ignore
        put(state, "start", v(0)) |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "calculateTerrainRoute"),
              [bundle.val, state, route],
            )
          }),
          make(global_value("RegExp"), [v("goal cell"), v("")]),
        ])
        |> ignore
        put(state, "goal", v(2)) |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "calculateTerrainRoute"),
              [bundle.val, state, route],
            )
          }),
          make(global_value("RegExp"), [v("NODATA"), v("")]),
        ])
        |> ignore
        put(state, "goal", v(1)) |> ignore
        for grade in entries(sequence([v(""), v("NaN"), v("90"), v("-1")])) {
          put(state, "grade", grade) |> ignore
          call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
            v(() => {
              invoke(
                prop(
                  prop(api_bindings, "dependency_2"),
                  "calculateTerrainRoute",
                ),
                [bundle.val, state, route],
              )
            }),
            make(global_value("RegExp"), [v("grade"), v("")]),
          ])
          |> ignore
        }
        put(state, "grade", v("20")) |> ignore
        for uphill in entries(sequence([v(""), v("Infinity"), v("-1")])) {
          put(state, "uphill", uphill) |> ignore
          call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
            v(() => {
              invoke(
                prop(
                  prop(api_bindings, "dependency_2"),
                  "calculateTerrainRoute",
                ),
                [bundle.val, state, route],
              )
            }),
            make(global_value("RegExp"), [v("preference"), v("")]),
          ])
          |> ignore
        }
        call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
          calls,
          v(0),
        ])
        |> ignore
        put(state, "uphill", v("2")) |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
          prop(
            prop(
              invoke(
                prop(
                  prop(api_bindings, "dependency_2"),
                  "calculateTerrainRoute",
                ),
                [bundle.val, state, route],
              ),
              "parameters",
            ),
            "uphill_weight",
          ),
          v(2),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
          calls,
          v(1),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "calculateTerrainRoute"),
              [
                merge([
                  obj([]),
                  bundle.val,
                  obj([("horizontal_unit", v("degree"))]),
                ]),
                state,
                route,
              ],
            )
          }),
          make(global_value("RegExp"), [v("metre"), v("")]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "calculateTerrainRoute"),
              [bundle.val, state, undef()],
            )
          }),
          make(global_value("RegExp"), [v("unavailable"), v("")]),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v(
        "mounted import maps selected endpoints to exact callback args and route steps remain inspectable",
      ),
      v(() => {
        promise(() => {
          let a = @host.checked(() => ui(undef(), undef()))
          wait(() => {
            call(call(a, "get", [v("terrain-import-sample")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => call(a, "select", [v(3)])) |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-start")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => call(a, "select", [v(5)])) |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-goal")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            put(call(a, "get", [v("terrain-route-grade")]), "value", v("35"))
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-grade")]), "fire", [
              v("input"),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(a, "get", [v("terrain-route-uphill")]), "value", v("4"))
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-uphill")]), "fire", [
              v("input"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-calculate")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_1"), "default"),
              "deepEqual",
              [
                call(lookup(prop(a, "calls"), v(0)), "slice", [v(1)]),
                sequence([v(1), v(0), v(1), v(2), v(35), v(4)]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_1"), "default"),
              "deepEqual",
              [
                call(global_value("JSON"), "parse", [
                  lookup(lookup(prop(a, "calls"), v(0)), v(0)),
                ]),
                bundle.val,
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              call(call(a, "get", [v("terrain-route-result")]), "text", []),
              make(global_value("RegExp"), [v("Candidate: 1 cells"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(prop(a, "root"), "all", [v("polyline")]), "length"),
              v(1),
            ])
          })
          |> ignore
          wait(() => {
            call(
              lookup(
                call(call(a, "get", [v("terrain-route-steps")]), "all", [
                  v("button"),
                ]),
                v(0),
              ),
              "fire",
              [v("click")],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(a, "get", [v("terrain-import-detail")]), "textContent"),
              make(global_value("RegExp"), [v("\\[1,0\\]"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(a, "get", [v("terrain-route-endpoints")]),
                "textContent",
              ),
              make(global_value("RegExp"), [v("Goal \\[1,2\\]"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(a, "get", [v("terrain-route-grade")]), "value"),
              v("35"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              call(call(a, "get", [v("terrain-route-result")]), "text", []),
              make(global_value("RegExp"), [v("Candidate"), v("")]),
            ])
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v(
        "changed inputs clear candidate and detached controls cannot act; swap and clear are repeatable",
      ),
      v(() => {
        promise(() => {
          let a = @host.checked(() => ui(undef(), undef()))
          wait(() => {
            call(call(a, "get", [v("terrain-import-sample")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-start")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => call(a, "select", [v(1)])) |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-goal")]), "fire", [v("click")])
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-calculate")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          let old_step = @host.checked(() => {
            lookup(
              call(call(a, "get", [v("terrain-route-steps")]), "all", [
                v("button"),
              ]),
              v(0),
            )
          })
          @host.checked(() => {
            put(call(a, "get", [v("terrain-route-uphill")]), "value", v("2"))
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-uphill")]), "fire", [
              v("input"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(
                prop(call(a, "get", [v("terrain-route-result")]), "children"),
                "length",
              ),
              v(0),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(prop(a, "root"), "all", [v("polyline")]), "length"),
              v(0),
            ])
          })
          |> ignore
          wait(() => call(old_step, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(a, "get", [v("terrain-import-detail")]), "textContent"),
              make(global_value("RegExp"), [v("\\[0,1\\]"), v("")]),
            ])
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-swap")]), "fire", [v("click")])
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-calculate")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_1"), "default"),
              "deepEqual",
              [
                call(call(prop(a, "calls"), "at", [v(-1.0)]), "slice", [v(1)]),
                sequence([v(0), v(1), v(0), v(0), v(20), v(2)]),
              ],
            )
          })
          |> ignore
          let stale = @host.checked(() => {
            call(a, "get", [v("terrain-route-calculate")])
          })
          wait(() => {
            call(call(a, "get", [v("terrain-import-clear")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => call(stale, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(prop(a, "calls"), "length"),
              v(2),
            ])
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-import-sample")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(a, "get", [v("terrain-route-endpoints")]),
                "textContent",
              ),
              make(global_value("RegExp"), [
                v("Start not set; Goal not set"),
                v(""),
              ]),
            ])
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-clear")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-clear")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(prop(a, "calls"), "length"),
              v(2),
            ])
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v(
        "no-path is distinct from invalid inputs and zero distance; no fabricated totals or route overlay",
      ),
      v(() => {
        promise(() => {
          let a = @host.checked(() => {
            ui(
              bundle.val,
              invoke(prop(api_bindings, "collectArgs"), [
                v((args : V) => {
                  invoke(
                    v(response),
                    spread([
                      v(call(global_value("Array"), "from", [args])),
                      sequence([v("no-path")]),
                    ]).cast(),
                  )
                }),
              ]),
            )
          })
          wait(() => {
            call(call(a, "get", [v("terrain-import-sample")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-start")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => call(a, "select", [v(5)])) |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-goal")]), "fire", [v("click")])
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-calculate")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              call(call(a, "get", [v("terrain-route-result")]), "text", []),
              make(global_value("RegExp"), [v("No path connects"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_1"), "default"),
              "doesNotMatch",
              [
                call(call(a, "get", [v("terrain-route-result")]), "text", []),
                make(global_value("RegExp"), [v("Candidate:"), v("")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(prop(a, "root"), "all", [v("polyline")]), "length"),
              v(0),
            ])
          })
          |> ignore
          wait(() => call(a, "select", [v(2)])) |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-start")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-route-calculate")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(a, "get", [v("terrain-route-status")]), "textContent"),
              make(global_value("RegExp"), [v("NODATA"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(prop(a, "calls"), "length"),
              v(1),
            ])
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v(
        "degree grids do not expose route controls and callback errors or stale results are recoverable",
      ),
      v(() => {
        promise(() => {
          let degrees = @host.checked(() => {
            ui(
              merge([
                obj([]),
                bundle.val,
                obj([("horizontal_unit", v("degree"))]),
              ]),
              undef(),
            )
          })
          wait(() => {
            call(call(degrees, "get", [v("terrain-import-sample")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(degrees, "get", [v("terrain-route-status")]),
                "textContent",
              ),
              make(global_value("RegExp"), [v("unavailable for degree"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              call(degrees, "get", [v("terrain-route-calculate")]),
              undef(),
            ])
          })
          |> ignore
          for
            route in entries(
              sequence([
                v(() => {
                  call(global_value("JSON"), "stringify", [
                    obj([("ok", v(false)), ("error", v("Source differs"))]),
                  ])
                }),
                invoke(prop(api_bindings, "collectArgs"), [
                  v((args : V) => {
                    let r = call(global_value("JSON"), "parse", [
                      invoke(
                        v(response),
                        spread([v(call(global_value("Array"), "from", [args]))]).cast(),
                      ),
                    ])
                    put(prop(prop(r, "route"), "parameters"), "goal_col", v(99))
                    |> ignore
                    return call(global_value("JSON"), "stringify", [r])
                  }),
                ]),
              ]),
            ) {
            let a = @host.checked(() => ui(bundle.val, route))
            wait(() => {
              call(call(a, "get", [v("terrain-import-sample")]), "fire", [
                v("click"),
              ])
            })
            |> ignore
            wait(() => {
              call(call(a, "get", [v("terrain-route-start")]), "fire", [
                v("click"),
              ])
            })
            |> ignore
            wait(() => {
              call(call(a, "get", [v("terrain-route-goal")]), "fire", [
                v("click"),
              ])
            })
            |> ignore
            wait(() => {
              call(call(a, "get", [v("terrain-route-calculate")]), "fire", [
                v("click"),
              ])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "match",
                [
                  prop(
                    call(a, "get", [v("terrain-route-status")]),
                    "textContent",
                  ),
                  make(global_value("RegExp"), [
                    v("Source differs|does not match"),
                    v(""),
                  ]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  prop(
                    prop(
                      call(a, "get", [v("terrain-route-result")]),
                      "children",
                    ),
                    "length",
                  ),
                  v(0),
                ],
              )
            })
            |> ignore
          }
          undef()
        })
      }),
    ])
    |> ignore
    obj([])
  })
}
