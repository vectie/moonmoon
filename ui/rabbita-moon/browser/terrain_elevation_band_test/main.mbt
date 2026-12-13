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
fn ui(arg_0 : V) -> V {
  let data = default_value(arg_0, () => bundle.val)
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
        invoke(global_value("Error"), [
          v("No analysis needed for elevation selection"),
        ]),
      )
    }),
  ])
  |> ignore
  return obj([("root", root), ("get", v((id : V) => call(root, "find", [id])))])
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  promise(() => {
    bundle.val = obj([
      ("tile_id", v("band-fixture")),
      ("rows", v(2)),
      ("cols", v(3)),
      ("horizontal_unit", v("m")),
      ("coordinate_frame", v("Synthetic local frame")),
      ("source_digest", v("sha256:synthetic")),
      ("sample_count", v(5)),
      ("nodata_count", v(1)),
      ("minimum_elevation_m", v(-2.0)),
      ("maximum_elevation_m", v(5)),
      ("origin_kind", v("corner")),
      ("origin_x", v(0)),
      ("origin_y", v(0)),
      ("cell_size", v(1)),
      ("nodata_value", v(-9999.0)),
      ("nodata_declared", v(true)),
      ("source_note", v("Synthetic elevations; no mission authority")),
      ("terrain_csv", v("fixture")),
      (
        "samples",
        call(sequence([v(-2.0), v(0), absent, v(1), v(5), v(5)]), "map", [
          v((z : V, index : V) => {
            obj([
              (
                "row",
                call(global_value("Math"), "floor", [v(number(index) / 3.0)]),
              ),
              ("col", v(number(index).mod(3.0))),
              ("x", combine(v(number(index).mod(3.0)), v(0.5))),
              (
                "y",
                v(
                  1.5 -
                  number(
                    call(global_value("Math"), "floor", [v(number(index) / 3.0)]),
                  ),
                ),
              ),
              ("elevation_m", z),
            ])
          }),
        ]),
      ),
    ])
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v("inclusive zero, negative and open bounds; unknown stays excluded"),
      v(() => {
        call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
          prop(
            invoke(prop(prop(api_bindings, "dependency_2"), "elevationBand"), [
              bundle.val,
              invoke(
                prop(prop(api_bindings, "dependency_2"), "elevationBandState"),
                [],
              ),
            ]),
            "indices",
          ),
          sequence([v(0), v(1), v(3), v(4), v(5)]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
          prop(
            invoke(prop(prop(api_bindings, "dependency_2"), "elevationBand"), [
              bundle.val,
              obj([("minimum", v("0")), ("maximum", v("1"))]),
            ]),
            "indices",
          ),
          sequence([v(1), v(3)]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
          prop(
            invoke(prop(prop(api_bindings, "dependency_2"), "elevationBand"), [
              bundle.val,
              obj([("minimum", v("5")), ("maximum", v("5"))]),
            ]),
            "indices",
          ),
          sequence([v(4), v(5)]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
          prop(
            invoke(prop(prop(api_bindings, "dependency_2"), "elevationBand"), [
              bundle.val,
              obj([("minimum", v("")), ("maximum", v("-1"))]),
            ]),
            "indices",
          ),
          sequence([v(0)]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
          prop(
            invoke(prop(prop(api_bindings, "dependency_2"), "elevationBand"), [
              bundle.val,
              obj([("minimum", v("8")), ("maximum", v(""))]),
            ]),
            "indices",
          ),
          sequence([]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
          prop(
            invoke(prop(prop(api_bindings, "dependency_2"), "elevationBand"), [
              bundle.val,
              invoke(
                prop(prop(api_bindings, "dependency_2"), "elevationBandState"),
                [],
              ),
            ]),
            "unknown",
          ),
          sequence([v(2)]),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v("invalid bounds do not silently choose cells"),
      v(() => {
        for
          state in entries(
            sequence([
              obj([("minimum", v("2")), ("maximum", v("1"))]),
              obj([("minimum", v("NaN")), ("maximum", v(""))]),
              obj([("minimum", v("")), ("maximum", v("Infinity"))]),
            ]),
          ) {
          call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
            v(() => {
              invoke(
                prop(prop(api_bindings, "dependency_2"), "elevationBand"),
                [bundle.val, state],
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
        "mounted import UI highlights band, navigates and keeps selected exact values and bounds",
      ),
      v(() => {
        promise(() => {
          let a = @host.checked(() => ui(undef()))
          wait(() => {
            call(call(a, "get", [v("terrain-import-sample")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(a, "get", [v("terrain-band-minimum")]), "value", v("1"))
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-band-minimum")]), "fire", [
              v("input"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(a, "get", [v("terrain-band-status")]), "textContent"),
              make(global_value("RegExp"), [
                v("3 of 5 known cells match; 1 unknown"),
                v(""),
              ]),
            ])
          })
          |> ignore
          let rects = @host.checked(() => {
            call(call(a, "get", [v("terrain-import-results")]), "all", [
              v("rect"),
            ])
          })
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_1"), "default"),
              "deepEqual",
              [
                call(rects, "map", [
                  v((n : V) => prop(prop(n, "attributes"), "opacity")),
                ]),
                sequence([v("0.3"), v("0.3"), v("0.3"), v("1"), v("1"), v("1")]),
              ],
            )
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-band-next")]), "fire", [v("click")])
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
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(a, "get", [v("terrain-band-minimum")]), "value"),
              v("1"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(a, "get", [v("terrain-band-previous")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-band-next")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(a, "get", [v("terrain-import-detail")]), "textContent"),
              make(global_value("RegExp"), [v("\\[1,1\\]"), v("")]),
            ])
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-band-previous")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(a, "get", [v("terrain-import-detail")]), "textContent"),
              make(global_value("RegExp"), [v("\\[1,0\\]"), v("")]),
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
        "invalid band removes highlight and disables navigation; clear and new import reset state",
      ),
      v(() => {
        promise(() => {
          let a = @host.checked(() => ui(undef()))
          wait(() => {
            call(call(a, "get", [v("terrain-import-sample")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          let old = @host.checked(() => call(a, "get", [v("terrain-band-next")]))
          @host.checked(() => {
            put(call(a, "get", [v("terrain-band-minimum")]), "value", v("9"))
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-band-minimum")]), "fire", [
              v("input"),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(a, "get", [v("terrain-band-maximum")]), "value", v("2"))
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-band-maximum")]), "fire", [
              v("input"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(a, "get", [v("terrain-band-status")]), "textContent"),
              make(global_value("RegExp"), [v("must not exceed"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(a, "get", [v("terrain-band-next")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          wait(() => {
            call(call(a, "get", [v("terrain-import-clear")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => call(old, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(
                prop(call(a, "get", [v("terrain-import-results")]), "children"),
                "length",
              ),
              v(0),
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
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(a, "get", [v("terrain-band-minimum")]), "value"),
              v(""),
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
        "all unknown and degree grids remain exploratory without metric hazard computation",
      ),
      v(() => {
        promise(() => {
          for
            data in entries(
              sequence([
                merge([
                  obj([]),
                  bundle.val,
                  obj([
                    (
                      "samples",
                      call(prop(bundle.val, "samples"), "map", [
                        v((c : V) => {
                          merge([obj([]), c, obj([("elevation_m", absent)])])
                        }),
                      ]),
                    ),
                    ("sample_count", v(0)),
                    ("nodata_count", v(6)),
                  ]),
                ]),
                merge([
                  obj([]),
                  bundle.val,
                  obj([("horizontal_unit", v("degree"))]),
                ]),
              ]),
            ) {
            let a = @host.checked(() => ui(data))
            wait(() => {
              call(call(a, "get", [v("terrain-import-sample")]), "fire", [
                v("click"),
              ])
            })
            |> ignore
            @host.checked(() => {
              invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
                call(a, "get", [v("terrain-band-status")]),
              ])
            })
            |> ignore
            if truthy(v(same(prop(data, "sample_count"), v(0)))) {
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_1"), "default"),
                  "match",
                  [
                    prop(
                      call(a, "get", [v("terrain-band-status")]),
                      "textContent",
                    ),
                    make(global_value("RegExp"), [
                      v("0 of 0 known cells match; 6 unknown"),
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
                    prop(call(a, "get", [v("terrain-band-next")]), "disabled"),
                    v(true),
                  ],
                )
              })
              |> ignore
            }
          }
          undef()
        })
      }),
    ])
    |> ignore
    obj([])
  })
}
