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
  optional_method,
  absent,
}

///|
let api_bindings : V = obj([])

///|
#export_name("base__Node__Object__1")
pub fn node_init(receiver : V, tag : V) -> V {
  put(receiver, "tag", tag) |> ignore
  put(receiver, "children", sequence([])) |> ignore
  put(receiver, "attributes", obj([])) |> ignore
  put(receiver, "listeners", obj([])) |> ignore
  put(receiver, "textContent", v("")) |> ignore
  put(receiver, "value", v("")) |> ignore
  undef()
}

///|
#export_name("method__Node__setAttribute__2")
pub fn node_set_attribute(receiver : V, key : V, value : V) -> V {
  put(prop(receiver, "attributes"), string(key), value) |> ignore
  undef()
}

///|
#export_name("method__Node__appendChild__1")
pub fn node_append_child(receiver : V, node : V) -> V {
  call(prop(receiver, "children"), "push", [node]) |> ignore
  return node
}

///|
#export_name("method__Node__replaceChildren__rest")
pub fn node_replace_children(receiver : V, nodes : V) -> V {
  put(receiver, "children", nodes) |> ignore
  undef()
}

///|
#export_name("method__Node__addEventListener__2")
pub fn node_add_event_listener(receiver : V, name : V, handler : V) -> V {
  put(prop(receiver, "listeners"), string(name), handler) |> ignore
  undef()
}

///|
#export_name("method__Node__fire__1")
pub fn node_fire(receiver : V, name : V) -> V {
  optional_method(prop(receiver, "listeners"), string(name), []) |> ignore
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
    prop(receiver, "textContent"),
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
let document : Ref[V] = Ref(undef())

///|
let bundle : Ref[V] = Ref(undef())

///|
let result_value : Ref[V] = Ref(undef())

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  document.val = obj([
    ("createElement", v((tag : V) => make(prop(api_bindings, "Node"), [tag]))),
    (
      "createElementNS",
      v((__value : V, tag : V) => make(prop(api_bindings, "Node"), [tag])),
    ),
  ])
  bundle.val = obj([
    ("rows", v(1)),
    ("cols", v(4)),
    ("horizontal_unit", v("m")),
    ("tile_id", v("fixture")),
  ])
  result_value.val = v(() => {
    obj([
      (
        "parameters",
        obj([
          ("axis", v("row")),
          ("index", v(0)),
          ("slope_threshold_deg", v(15)),
        ]),
      ),
      (
        "grid_summary",
        obj([
          ("estimated_cells", v(0)),
          ("unknown_cells", v(4)),
          ("threshold_exceeded_cells", v(0)),
        ]),
      ),
      (
        "profile_summary",
        obj([
          ("known_samples", v(3)),
          ("sample_count", v(4)),
          ("horizontal_span_m", v(30)),
          ("measured_segment_distance_m", v(10)),
          ("unknown_segments", v(2)),
          ("observed_ascent_m", v(1)),
          ("observed_descent_m", v(0)),
          ("complete_elevation_coverage", v(false)),
        ]),
      ),
      (
        "cells",
        call(sequence([v(0), v(1), v(2), v(3)]), "map", [
          v((col : V) => {
            obj([
              ("row", v(0)),
              ("col", col),
              ("estimate_status", v("boundary")),
              ("slope_deg", absent),
              ("roughness_rms_m", absent),
              ("slope_screening", v("unknown")),
            ])
          }),
        ]),
      ),
      (
        "profile",
        call(sequence([v(2), v(3), absent, v(5)]), "map", [
          v((z : V, col : V) => {
            obj([
              ("row", v(0)),
              ("col", col),
              ("distance_m", v(number(col) * 10.0)),
              ("elevation_m", z),
              (
                "segment_status",
                if truthy(v(same(col, v(0)))) {
                  v("start")
                } else if truthy(v(same(col, v(1)))) {
                  v("measured")
                } else {
                  v("unknown")
                },
              ),
              ("rise_m", if truthy(v(same(col, v(1)))) { v(1) } else { absent }),
              (
                "grade_percent",
                if truthy(v(same(col, v(1)))) {
                  v(10)
                } else {
                  absent
                },
              ),
              (
                "grade_deg",
                if truthy(v(same(col, v(1)))) {
                  v(5.710593137499643)
                } else {
                  absent
                },
              ),
            ])
          }),
        ]),
      ),
      ("analysis_digest", v("sha256:fixture")),
      ("profile_csv", v("profile fixture")),
      ("cells_csv", v("cell fixture")),
      ("report_markdown", v("readable fixture")),
    ])
  })
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v("profile plot preserves isolated values and never connects a gap"),
    v(() => {
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        call(
          invoke(prop(prop(api_bindings, "dependency_2"), "profileRuns"), [
            prop(invoke(result_value.val, []), "profile"),
          ]),
          "map",
          [
            v((run : V) => {
              call(run, "map", [v((p : V) => prop(p, "elevation_m"))])
            }),
          ],
        ),
        sequence([sequence([v(2), v(3)]), sequence([v(5)])]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        invoke(prop(prop(api_bindings, "dependency_2"), "profileRuns"), [
          sequence([obj([("elevation_m", absent)])]),
        ]),
        sequence([]),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v(
      "input validation precedes the shared numerical callback and does not change retained results",
    ),
    v(() => {
      let state = invoke(
        prop(prop(api_bindings, "dependency_2"), "analysisState"),
        [],
      )
      let mut called = v(0)
      let analyze = invoke(prop(api_bindings, "collectArgs"), [
        v((args : V) => {
          ({
            let prior = called
            ({
              called = combine(called, v(1))
              called
            })
            |> ignore
            prior
          })
          |> ignore
          call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
            lookup(args, v(1)),
            v("row"),
          ])
          |> ignore
          call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
            lookup(args, v(2)),
            v(0),
          ])
          |> ignore
          return call(global_value("JSON"), "stringify", [
            obj([("ok", v(true)), ("analysis", invoke(result_value.val, []))]),
          ])
        }),
      ])
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(
          prop(
            invoke(
              prop(prop(api_bindings, "dependency_2"), "calculateAnalysis"),
              [bundle.val, state, analyze],
            ),
            "profile",
          ),
          "length",
        ),
        v(4),
      ])
      |> ignore
      for
        element_2717 in entries(
          sequence([
            sequence([v("index"), v("0.5")]),
            sequence([v("index"), v("")]),
            sequence([v("index"), v("2")]),
            sequence([v("threshold"), v("90")]),
            sequence([v("threshold"), v("NaN")]),
          ]),
        ) {
        let group_2717 = element_2717
        let key = opt(group_2717, "0")
        let bad = opt(group_2717, "1")
        let changed = merge([obj([]), state, obj([(string(key), bad)])])
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_2"), "calculateAnalysis"),
              [bundle.val, changed, analyze],
            )
          }),
        ])
        |> ignore
      }
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        called,
        v(1),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
        v(() => {
          invoke(
            prop(prop(api_bindings, "dependency_2"), "calculateAnalysis"),
            [
              bundle.val,
              state,
              v(() => {
                call(global_value("JSON"), "stringify", [
                  obj([("ok", v(false)), ("error", v("Metric frame required"))]),
                ])
              }),
            ],
          )
        }),
        make(global_value("RegExp"), [v("Metric frame required"), v("")]),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v(
      "calculate edit recalculate export and stale controls keep exact source result",
    ),
    v(() => {
      let output = make(prop(api_bindings, "Node"), [v("div")])
      let state = invoke(
        prop(prop(api_bindings, "dependency_2"), "analysisState"),
        [],
      )
      let downloads = sequence([])
      let selections = sequence([])
      let mut active = v(true)
      let mut called = v(0)
      let analyze = v((text : V, axis : V, index : V, threshold : V) => {
        ({
          let prior = called
          ({
            called = combine(called, v(1))
            called
          })
          |> ignore
          prior
        })
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
          call(global_value("JSON"), "parse", [text]),
          bundle.val,
        ])
        |> ignore
        let value = invoke(result_value.val, [])
        put(
          value,
          "parameters",
          obj([
            ("axis", axis),
            ("index", index),
            ("slope_threshold_deg", threshold),
          ]),
        )
        |> ignore
        return call(global_value("JSON"), "stringify", [
          obj([("ok", v(true)), ("analysis", value)]),
        ])
      })
      invoke(
        prop(prop(api_bindings, "dependency_2"), "renderTerrainAnalysis"),
        [
          obj([
            ("document", document.val),
            ("output", output),
            ("bundle", bundle.val),
            ("analyze", analyze),
            ("state", state),
            (
              "download",
              invoke(prop(api_bindings, "collectArgs"), [
                v((args : V) => call(downloads, "push", [args])),
              ]),
            ),
            ("active", v(() => { return active })),
            ("selectCell", v((i : V) => call(selections, "push", [i]))),
            ("selected", v(0)),
          ]),
        ],
      )
      |> ignore
      call(call(output, "find", [v("terrain-analysis-calculate")]), "fire", [
        v("click"),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        called,
        v(1),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
        call(output, "text", []),
        make(global_value("RegExp"), [v("partial coverage"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
        call(output, "text", []),
        make(global_value("RegExp"), [
          v("Selected cell \\[0,0\\]: boundary"),
          v(""),
        ]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(call(output, "all", [v("polyline")]), "length"),
        v(2),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(call(output, "all", [v("circle")]), "length"),
        v(3),
      ])
      |> ignore
      call(lookup(call(output, "all", [v("rect")]), v(2)), "fire", [v("click")])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
        selections,
        sequence([v(2)]),
      ])
      |> ignore
      let old_export = call(output, "find", [v("terrain-analysis-profile-csv")])
      call(old_export, "fire", [v("click")]) |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        lookup(lookup(downloads, v(0)), v(0)),
        v("profile fixture"),
      ])
      |> ignore
      let threshold = call(output, "find", [v("terrain-analysis-threshold")])
      put(threshold, "value", v("30")) |> ignore
      call(threshold, "fire", [v("input")]) |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
        call(call(output, "find", [v("terrain-analysis-status")]), "text", []),
        make(global_value("RegExp"), [v("last calculation"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(prop(prop(state, "result"), "parameters"), "slope_threshold_deg"),
        v(15),
      ])
      |> ignore
      call(call(output, "find", [v("terrain-analysis-calculate")]), "fire", [
        v("click"),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(prop(prop(state, "result"), "parameters"), "slope_threshold_deg"),
        v(30),
      ])
      |> ignore
      call(old_export, "fire", [v("click")]) |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(downloads, "length"),
        v(1),
      ])
      |> ignore
      put(threshold, "value", v("90")) |> ignore
      call(threshold, "fire", [v("input")]) |> ignore
      call(call(output, "find", [v("terrain-analysis-calculate")]), "fire", [
        v("click"),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
        call(call(output, "find", [v("terrain-analysis-status")]), "text", []),
        make(global_value("RegExp"), [v("Previous calculation remains"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(prop(prop(state, "result"), "parameters"), "slope_threshold_deg"),
        v(30),
      ])
      |> ignore
      ({
        active = v(false)
        active
      })
      |> ignore
      call(call(output, "find", [v("terrain-analysis-evidence")]), "fire", [
        v("click"),
      ])
      |> ignore
      call(call(output, "find", [v("terrain-analysis-calculate")]), "fire", [
        v("click"),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        prop(downloads, "length"),
        v(1),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        called,
        v(2),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
    v(
      "degree input keeps exploration available without presenting metric controls",
    ),
    v(() => {
      let output = make(prop(api_bindings, "Node"), [v("div")])
      invoke(
        prop(prop(api_bindings, "dependency_2"), "renderTerrainAnalysis"),
        [
          obj([
            ("document", document.val),
            ("output", output),
            (
              "bundle",
              merge([
                obj([]),
                bundle.val,
                obj([("horizontal_unit", v("degrees"))]),
              ]),
            ),
          ]),
        ],
      )
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
        call(output, "text", []),
        make(global_value("RegExp"), [v("Reproject externally"), v("")]),
      ])
      |> ignore
      call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
        call(output, "find", [v("terrain-analysis-calculate")]),
        undef(),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  obj([])
}
