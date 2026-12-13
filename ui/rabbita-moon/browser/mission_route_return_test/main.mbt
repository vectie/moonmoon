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
  string,
  obj,
  merge,
  sequence,
  entries,
  spread,
  absent,
}

///|
let api_bindings : V = obj([])

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v(
      "return reverses occurrences without duplicating the turnaround or deduplicating repeats",
    ),
    v(() => {
      let cells = sequence([
        sequence([v(0), v(0)]),
        sequence([v(0), v(0)]),
        sequence([v(3), v(4)]),
        sequence([v(0), v(0)]),
        sequence([v(3), v(4)]),
      ])
      let before = invoke(global_value("structuredClone"), [cells])
      let plan = invoke(
        prop(prop(api_bindings, "dependency_2"), "planRouteReturn"),
        [cells, v(2)],
      )
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(plan, "returnLeg"),
        sequence([
          sequence([v(0), v(0)]),
          sequence([v(3), v(4)]),
          sequence([v(0), v(0)]),
          sequence([v(0), v(0)]),
        ]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(plan, "route"),
        sequence(
          spread([
            v(call(global_value("Array"), "from", [cells])),
            v(call(global_value("Array"), "from", [prop(plan, "returnLeg")])),
          ]).cast(),
        ),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(plan, "distanceM"),
        obj([("outbound", v(30)), ("return", v(30)), ("total", v(60))]),
      ])
      |> ignore
      put(lookup(prop(plan, "route"), v(0)), string(v(0)), v(5)) |> ignore
      put(lookup(prop(plan, "returnLeg"), v(0)), string(v(0)), v(8)) |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        cells, before,
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        prop(
          invoke(prop(prop(api_bindings, "dependency_2"), "planRouteReturn"), [
            sequence([sequence([v(1), v(1)]), sequence([v(1), v(1)])]),
            v(20),
          ]),
          "route",
        ),
        sequence([
          sequence([v(1), v(1)]),
          sequence([v(1), v(1)]),
          sequence([v(1), v(1)]),
        ]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(
          prop(
            invoke(
              prop(prop(api_bindings, "dependency_2"), "planRouteReturn"),
              [
                sequence([sequence([v(1), v(1)]), sequence([v(1), v(1)])]),
                v(20),
              ],
            ),
            "distanceM",
          ),
          "total",
        ),
        v(0),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v("return enforces the existing bound and rejects malformed coordinates"),
    v(() => {
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(
          prop(
            invoke(
              prop(prop(api_bindings, "dependency_2"), "planRouteReturn"),
              [
                call(global_value("Array"), "from", [
                  obj([("length", v(128))]),
                  v((__value : V, i : V) => sequence([v(0), i])),
                ]),
                v(1),
              ],
            ),
            "route",
          ),
          "length",
        ),
        v(255),
      ])
      |> ignore
      for length in entries(sequence([v(129), v(256)])) {
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "planRouteReturn"),
              [
                call(global_value("Array"), "from", [
                  obj([("length", length)]),
                  v((__value : V, i : V) => sequence([v(0), i])),
                ]),
                v(1),
              ],
            )
          }),
          make(global_value("RegExp"), [v("256-occurrence"), v("")]),
        ])
        |> ignore
      }
      for
        cells in entries(
          sequence([
            absent,
            sequence([]),
            sequence([sequence([v(0), v(0)])]),
            sequence([sequence([v(0), v(0)]), sequence([v(1)])]),
            sequence([sequence([v(0), v(0)]), sequence([v(-1.0), v(0)])]),
            sequence([sequence([v(0), v(0)]), sequence([v(0.1), v(1)])]),
            sequence([
              sequence([v(0), v(0)]),
              sequence([global_value("Infinity"), v(0)]),
            ]),
            sequence([sequence([v(0), v(0)]), sequence([v(1000001), v(0)])]),
          ]),
        ) {
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "planRouteReturn"),
              [cells, v(1)],
            )
          }),
          make(global_value("RegExp"), [v("Correct"), v("")]),
        ])
        |> ignore
      }
      undef()
    }),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v(
      "unavailable or overflowing distances never manufacture a finite estimate or block exact authoring",
    ),
    v(() => {
      for
        size in entries(
          sequence([
            undef(),
            absent,
            v(0),
            v(-1.0),
            global_value("NaN"),
            global_value("Infinity"),
            v("20"),
            prop(global_value("Number"), "MAX_VALUE"),
          ]),
        ) {
        let plan = invoke(
          prop(prop(api_bindings, "dependency_2"), "planRouteReturn"),
          [sequence([sequence([v(0), v(0)]), sequence([v(1), v(1)])]), size],
        )
        call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
          prop(plan, "distanceM"),
          absent,
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
          prop(prop(plan, "route"), "length"),
          v(3),
        ])
        |> ignore
      }
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        call(
          prop(
            invoke(
              prop(prop(api_bindings, "dependency_2"), "planRouteReturn"),
              [
                sequence([
                  sequence([v(1000000), v(0)]),
                  sequence([v(0), v(1000000)]),
                ]),
                v(1),
              ],
            ),
            "route",
          ),
          "at",
          [v(-1.0)],
        ),
        sequence([v(1000000), v(0)]),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  obj([])
}
