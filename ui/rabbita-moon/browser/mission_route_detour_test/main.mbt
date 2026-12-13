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
  string,
  number,
  obj,
  merge,
  sequence,
  entries,
  spread,
  default_value,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let grid : Ref[V] = Ref(undef())

///|
let heights : Ref[V] = Ref(undef())

///|
let limited : Ref[V] = Ref(undef())

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  grid.val = v((rows : V, cols : V) => {
    obj([
      ("available", v(true)),
      (
        "byCell",
        make(global_value("Map"), [
          call(global_value("Array"), "from", [
            obj([("length", v(number(rows) * number(cols)))]),
            v((__value : V, i : V) => {
              sequence([
                v(
                  string(
                    call(global_value("Math"), "floor", [
                      v(number(i) / number(cols)),
                    ]),
                  ) +
                  "," +
                  string(v(number(i).mod(number(cols)))),
                ),
                obj([]),
              ])
            }),
          ]),
        ]),
      ),
    ])
  })
  heights.val = v((rows : V, arg_1 : V) => {
    let cell_size = default_value(arg_1, () => v(1))
    obj([
      ("available", v(true)),
      ("cellSize", cell_size),
      (
        "byCell",
        make(global_value("Map"), [
          call(rows, "flatMap", [
            v((row : V, r : V) => {
              call(row, "map", [
                v((elevation : V, c : V) => {
                  sequence([
                    v(string(r) + "," + string(c)),
                    obj([("elevation", elevation)]),
                  ])
                }),
              ])
            }),
          ]),
        ]),
      ),
    ])
  })
  limited.val = v((max_abs_grade : V) => {
    obj([("mode", v("grade-limited")), ("maxAbsGrade", max_abs_grade)])
  })
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v(
      "detour finds deterministic shortest cardinal path around exclusions without mutating inputs",
    ),
    v(() => {
      let terrain = invoke(grid.val, [v(3), v(3)])
      let cells = sequence([
        sequence([v(0), v(0)]),
        sequence([v(0), v(1)]),
        sequence([v(0), v(2)]),
      ])
      let original = invoke(global_value("structuredClone"), [cells])
      let result_value = invoke(
        prop(prop(api_bindings, "dependency_2"), "planRouteDetour"),
        [terrain, cells, v(0), v(2), sequence([sequence([v(0), v(1)])])],
      )
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(result_value, "path"),
        sequence([
          sequence([v(0), v(0)]),
          sequence([v(1), v(0)]),
          sequence([v(1), v(1)]),
          sequence([v(1), v(2)]),
          sequence([v(0), v(2)]),
        ]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
          terrain,
          cells,
          v(0),
          v(2),
          sequence([sequence([v(0), v(1)])]),
        ]),
        result_value,
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        cells, original,
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(prop(terrain, "byCell"), "size"),
        v(9),
      ])
      |> ignore
      put(lookup(prop(result_value, "route"), v(0)), string(v(0)), v(99))
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        cells, original,
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v(
      "occurrence indices preserve repeated prefix/suffix and warn about exclusions outside selected span",
    ),
    v(() => {
      let cells = sequence([
        sequence([v(0), v(1)]),
        sequence([v(0), v(0)]),
        sequence([v(0), v(1)]),
        sequence([v(0), v(2)]),
        sequence([v(0), v(1)]),
        sequence([v(0), v(0)]),
      ])
      let result_value = invoke(
        prop(prop(api_bindings, "dependency_2"), "planRouteDetour"),
        [
          invoke(grid.val, [v(3), v(3)]),
          cells,
          v(1),
          v(3),
          sequence([sequence([v(0), v(1)])]),
        ],
      )
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(result_value, "route"),
        sequence([
          sequence([v(0), v(1)]),
          sequence([v(0), v(0)]),
          sequence([v(1), v(0)]),
          sequence([v(1), v(1)]),
          sequence([v(1), v(2)]),
          sequence([v(0), v(2)]),
          sequence([v(0), v(1)]),
          sequence([v(0), v(0)]),
        ]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(result_value, "outsideAvoid"),
        v(2),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            invoke(grid.val, [v(3), v(3)]),
            sequence([sequence([v(0), v(0)]), sequence([v(0), v(1)])]),
            v(0),
            v(1),
          ]),
          "unchanged",
        ),
        v(true),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v("missing samples and diagonal-only connections do not invent coverage"),
    v(() => {
      let terrain = invoke(grid.val, [v(1), v(3)])
      call(prop(terrain, "byCell"), "delete", [v("0,1")]) |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            terrain,
            sequence([sequence([v(0), v(0)]), sequence([v(0), v(2)])]),
            v(0),
            v(1),
          ])
        }),
        make(global_value("RegExp"), [v("No four-neighbor"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            terrain,
            sequence([sequence([v(0), v(1)]), sequence([v(0), v(2)])]),
            v(0),
            v(1),
          ])
        }),
        make(global_value("RegExp"), [v("exact frozen"), v("")]),
      ])
      |> ignore
      let diagonal = invoke(grid.val, [v(2), v(2)])
      call(prop(diagonal, "byCell"), "delete", [v("0,1")]) |> ignore
      call(prop(diagonal, "byCell"), "delete", [v("1,0")]) |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            diagonal,
            sequence([sequence([v(0), v(0)]), sequence([v(1), v(1)])]),
            v(0),
            v(1),
          ])
        }),
        make(global_value("RegExp"), [v("No four-neighbor"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            invoke(grid.val, [v(2), v(2)]),
            sequence([sequence([v(0), v(0)]), sequence([v(1), v(1)])]),
            v(0),
            v(1),
            sequence([sequence([v(0), v(1)]), sequence([v(1), v(0)])]),
          ])
        }),
        make(global_value("RegExp"), [v("No four-neighbor"), v("")]),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v(
      "input bounds, closed endpoints, excluded endpoints and overflow fail closed",
    ),
    v(() => {
      let terrain = invoke(grid.val, [v(2), v(2)])
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            obj([("available", v(false))]),
            sequence([sequence([v(0), v(0)]), sequence([v(0), v(1)])]),
            v(0),
            v(1),
          ])
        }),
        make(global_value("RegExp"), [v("unavailable"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            terrain,
            sequence([sequence([v(0), v(0)]), sequence([v(0), v(0)])]),
            v(0),
            v(1),
          ])
        }),
        make(global_value("RegExp"), [v("closed loops"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            terrain,
            sequence([sequence([v(0), v(0)]), sequence([v(0), v(1)])]),
            v(0),
            v(1),
            sequence([sequence([v(0), v(0)])]),
          ])
        }),
        make(global_value("RegExp"), [v("endpoint"), v("")]),
      ])
      |> ignore
      for
        element_2540 in entries(
          sequence([
            sequence([v(1), v(0)]),
            sequence([v(-1.0), v(1)]),
            sequence([v(0), v(2)]),
            sequence([v(0), v(0.5)]),
          ]),
        ) {
        let group_2540 = element_2540
        let from_value = opt(group_2540, "0")
        let to = opt(group_2540, "1")
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "planRouteDetour"),
              [
                terrain,
                sequence([sequence([v(0), v(0)]), sequence([v(0), v(1)])]),
                from_value,
                to,
              ],
            )
          }),
          make(global_value("RegExp"), [v("occurrence"), v("")]),
        ])
        |> ignore
      }
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            invoke(grid.val, [v(1), v(257)]),
            sequence([sequence([v(0), v(0)]), sequence([v(0), v(256)])]),
            v(0),
            v(1),
          ])
        }),
        make(global_value("RegExp"), [v("256-occurrence"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            invoke(grid.val, [v(1), v(4097)]),
            sequence([sequence([v(0), v(0)]), sequence([v(0), v(1)])]),
            v(0),
            v(1),
          ])
        }),
        make(global_value("RegExp"), [v("4096-sample"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        invoke(prop(prop(api_bindings, "dependency_2"), "parseAvoidCells"), [
          v(" \r\n"),
        ]),
        sequence([]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        invoke(prop(prop(api_bindings, "dependency_2"), "parseAvoidCells"), [
          v("0,1\r\n1,2"),
        ]),
        sequence([sequence([v(0), v(1)]), sequence([v(1), v(2)])]),
      ])
      |> ignore
      for
        text in entries(
          sequence([
            v("0,"),
            v("-1,2"),
            v("1,2,3"),
            v("1e1,0"),
            v("1000001,0"),
            call(
              call(invoke(global_value("Array"), [v(257)]), "fill", [v("1,1")]),
              "join",
              [v("\n")],
            ),
            call(v(" "), "repeat", [v(16385)]),
          ]),
        ) {
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "parseAvoidCells"),
              [text],
            )
          }),
        ])
        |> ignore
      }
      undef()
    }),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v(
      "sampled grade chooses shortest eligible shallow route rather than shorter steep route",
    ),
    v(() => {
      let terrain = invoke(heights.val, [
        sequence([sequence([v(0), v(10), v(0)]), sequence([v(0), v(0), v(0)])]),
      ])
      let route = sequence([sequence([v(0), v(0)]), sequence([v(0), v(2)])])
      let snapshot = invoke(global_value("structuredClone"), [terrain])
      let cells = invoke(global_value("structuredClone"), [route])
      let constraint = invoke(limited.val, [v(0)])
      let unrestricted = invoke(
        prop(prop(api_bindings, "dependency_2"), "planRouteDetour"),
        [
          terrain,
          route,
          v(0),
          v(1),
          sequence([]),
          obj([("mode", v("unrestricted"))]),
        ],
      )
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(unrestricted, "path"),
        sequence([
          sequence([v(0), v(0)]),
          sequence([v(0), v(1)]),
          sequence([v(0), v(2)]),
        ]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(unrestricted, "constraint"),
        obj([("mode", v("unrestricted"))]),
      ])
      |> ignore
      let proposal = invoke(
        prop(prop(api_bindings, "dependency_2"), "planRouteDetour"),
        [terrain, route, v(0), v(1), sequence([]), constraint],
      )
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(proposal, "path"),
        sequence([
          sequence([v(0), v(0)]),
          sequence([v(1), v(0)]),
          sequence([v(1), v(1)]),
          sequence([v(1), v(2)]),
          sequence([v(0), v(2)]),
        ]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(proposal, "constraint"),
        obj([
          ("mode", v("grade-limited")),
          ("maxAbsGrade", v(0)),
          ("cellSize", v(1)),
          ("peakAbsGrade", v(0)),
        ]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
          terrain,
          route,
          v(0),
          v(1),
          sequence([]),
          constraint,
        ]),
        proposal,
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        terrain, snapshot,
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        route, cells,
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        constraint,
        invoke(limited.val, [v(0)]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            terrain,
            route,
            v(0),
            v(1),
            sequence([sequence([v(1), v(1)])]),
            constraint,
          ])
        }),
        make(global_value("RegExp"), [v("grade bound"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            terrain,
            route,
            v(0),
            v(1),
            sequence([]),
            invoke(limited.val, [v(10)]),
          ]),
          "path",
        ),
        prop(unrestricted, "path"),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v(
      "absolute grade is inclusive at exact bound, symmetric, and zero permits only equal heights",
    ),
    v(() => {
      let terrain = invoke(heights.val, [
        sequence([sequence([v(0), v(0.5), v(0)])]),
        v(2),
      ])
      let route = sequence([sequence([v(0), v(0)]), sequence([v(0), v(2)])])
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            terrain,
            route,
            v(0),
            v(1),
            sequence([]),
            invoke(limited.val, [v(0.25)]),
          ]),
          "path",
        ),
        sequence([
          sequence([v(0), v(0)]),
          sequence([v(0), v(1)]),
          sequence([v(0), v(2)]),
        ]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(
          prop(
            invoke(
              prop(prop(api_bindings, "dependency_2"), "planRouteDetour"),
              [
                terrain,
                route,
                v(0),
                v(1),
                sequence([]),
                invoke(limited.val, [v(0.25)]),
              ],
            ),
            "constraint",
          ),
          "peakAbsGrade",
        ),
        v(0.25),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            terrain,
            call(
              sequence(
                spread([v(call(global_value("Array"), "from", [route]))]).cast(),
              ),
              "reverse",
              [],
            ),
            v(0),
            v(1),
            sequence([]),
            invoke(limited.val, [v(0.25)]),
          ]),
          "path",
        ),
        sequence([
          sequence([v(0), v(2)]),
          sequence([v(0), v(1)]),
          sequence([v(0), v(0)]),
        ]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            terrain,
            route,
            v(0),
            v(1),
            sequence([]),
            invoke(limited.val, [v(0.249999999999)]),
          ])
        }),
        make(global_value("RegExp"), [v("grade bound"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            terrain,
            route,
            v(0),
            v(1),
            sequence([]),
            invoke(limited.val, [v(0)]),
          ])
        }),
        make(global_value("RegExp"), [v("grade bound"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(
          prop(
            invoke(
              prop(prop(api_bindings, "dependency_2"), "planRouteDetour"),
              [
                invoke(heights.val, [sequence([sequence([v(2), v(2), v(2)])])]),
                route,
                v(0),
                v(1),
                sequence([]),
                invoke(limited.val, [v(0)]),
              ],
            ),
            "path",
          ),
          "length",
        ),
        v(3),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v(
      "grade-limited mode never fills unknown cells or changes prefix, suffix and repeated occurrences",
    ),
    v(() => {
      let terrain = invoke(heights.val, [
        sequence([sequence([v(0), v(10), v(0)]), sequence([v(0), v(0), v(0)])]),
      ])
      let cells = sequence([
        sequence([v(99), v(99)]),
        sequence([v(0), v(1)]),
        sequence([v(0), v(0)]),
        sequence([v(0), v(1)]),
        sequence([v(0), v(2)]),
        sequence([v(0), v(1)]),
        sequence([v(99), v(99)]),
      ])
      let result_value = invoke(
        prop(prop(api_bindings, "dependency_2"), "planRouteDetour"),
        [
          terrain,
          cells,
          v(2),
          v(4),
          sequence([sequence([v(0), v(1)])]),
          invoke(limited.val, [v(0)]),
        ],
      )
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(result_value, "route"),
        sequence([
          sequence([v(99), v(99)]),
          sequence([v(0), v(1)]),
          sequence([v(0), v(0)]),
          sequence([v(1), v(0)]),
          sequence([v(1), v(1)]),
          sequence([v(1), v(2)]),
          sequence([v(0), v(2)]),
          sequence([v(0), v(1)]),
          sequence([v(99), v(99)]),
        ]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(result_value, "outsideAvoid"),
        v(2),
      ])
      |> ignore
      call(prop(terrain, "byCell"), "delete", [v("1,1")]) |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            terrain,
            sequence([sequence([v(0), v(0)]), sequence([v(0), v(2)])]),
            v(0),
            v(1),
            sequence([]),
            invoke(limited.val, [v(0)]),
          ])
        }),
        make(global_value("RegExp"), [v("No four-neighbor"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            terrain,
            sequence([sequence([v(1), v(1)]), sequence([v(0), v(2)])]),
            v(0),
            v(1),
            sequence([]),
            invoke(limited.val, [v(0)]),
          ])
        }),
        make(global_value("RegExp"), [v("exact frozen"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            invoke(heights.val, [
              sequence([
                call(invoke(global_value("Array"), [v(257)]), "fill", [v(0)]),
              ]),
            ]),
            sequence([sequence([v(0), v(0)]), sequence([v(0), v(256)])]),
            v(0),
            v(1),
            sequence([]),
            invoke(limited.val, [v(0)]),
          ])
        }),
        make(global_value("RegExp"), [v("256-occurrence"), v("")]),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v(
      "invalid bound and frozen geometry fail closed while explicit unrestricted stays grade-independent",
    ),
    v(() => {
      let cells = sequence([sequence([v(0), v(0)]), sequence([v(0), v(1)])])
      for
        value in entries(
          sequence([
            undef(),
            absent,
            v(""),
            v("0"),
            v(-1.0),
            global_value("NaN"),
            global_value("Infinity"),
            v(-number(global_value("Infinity"))),
          ]),
        ) {
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "planRouteDetour"),
              [
                invoke(heights.val, [sequence([sequence([v(0), v(1)])])]),
                cells,
                v(0),
                v(1),
                sequence([]),
                invoke(limited.val, [value]),
              ],
            )
          }),
          make(global_value("RegExp"), [v("finite nonnegative"), v("")]),
        ])
        |> ignore
      }
      for
        value in entries(
          sequence([
            absent,
            obj([]),
            obj([("mode", v("auto"))]),
            obj([("mode", v("unrestricted")), ("maxAbsGrade", v(0))]),
          ]),
        ) {
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "planRouteDetour"),
              [
                invoke(heights.val, [sequence([sequence([v(0), v(1)])])]),
                cells,
                v(0),
                v(1),
                sequence([]),
                value,
              ],
            )
          }),
          make(global_value("RegExp"), [v("routing"), v("")]),
        ])
        |> ignore
      }
      for
        size in entries(
          sequence([
            v(0),
            v(-1.0),
            absent,
            undef(),
            global_value("NaN"),
            global_value("Infinity"),
          ]),
        ) {
        let terrain = invoke(heights.val, [sequence([sequence([v(0), v(0)])])])
        put(terrain, "cellSize", size) |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "planRouteDetour"),
              [
                terrain,
                cells,
                v(0),
                v(1),
                sequence([]),
                invoke(limited.val, [v(0)]),
              ],
            )
          }),
          make(global_value("RegExp"), [v("cell size"), v("")]),
        ])
        |> ignore
      }
      for
        value in entries(
          sequence([
            undef(),
            absent,
            v("1"),
            global_value("NaN"),
            global_value("Infinity"),
            v(-number(global_value("Infinity"))),
          ]),
        ) {
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "planRouteDetour"),
              [
                invoke(heights.val, [sequence([sequence([v(0), value])])]),
                cells,
                v(0),
                v(1),
                sequence([]),
                invoke(limited.val, [v(1)]),
              ],
            )
          }),
          make(global_value("RegExp"), [v("elevations"), v("")]),
        ])
        |> ignore
      }
      for
        terrain in entries(
          sequence([
            invoke(heights.val, [
              sequence([
                sequence([
                  v(-number(prop(global_value("Number"), "MAX_VALUE"))),
                  prop(global_value("Number"), "MAX_VALUE"),
                ]),
              ]),
            ]),
            invoke(heights.val, [
              sequence([sequence([v(0), v(1)])]),
              prop(global_value("Number"), "MIN_VALUE"),
            ]),
            invoke(heights.val, [
              sequence([
                sequence([v(0), prop(global_value("Number"), "MIN_VALUE")]),
              ]),
              prop(global_value("Number"), "MAX_VALUE"),
            ]),
          ]),
        ) {
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "planRouteDetour"),
              [
                terrain,
                cells,
                v(0),
                v(1),
                sequence([]),
                invoke(limited.val, [v(1)]),
              ],
            )
          }),
          make(global_value("RegExp"), [v("arithmetic"), v("")]),
        ])
        |> ignore
      }
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteDetour"), [
            invoke(grid.val, [v(1), v(2)]),
            cells,
            v(0),
            v(1),
            sequence([]),
            obj([("mode", v("unrestricted"))]),
          ]),
          "path",
        ),
        cells,
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  obj([])
}
