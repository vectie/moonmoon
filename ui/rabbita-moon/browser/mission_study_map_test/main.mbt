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
  same,
  combine,
  obj,
  merge,
  sequence,
  entries,
  spread,
  fallback,
  coalesce,
  then_value,
  default_value,
  optional_method,
  optional_invoke,
  wait,
  promise,
  scalar,
  throw_value,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let fixture_text : Ref[V] = Ref(undef())

///|
let revised_text : Ref[V] = Ref(undef())

///|
let fixture : Ref[V] = Ref(undef())

///|
let clone : Ref[V] = Ref(undef())

///|
let terrain : Ref[V] = Ref(undef())

///|
#export_name("base__Element__Object__1")
pub fn element_init(receiver : V, input_0 : V) -> V {
  let tag = default_value(input_0, () => v("div"))
  put(receiver, "tag", tag) |> ignore
  put(receiver, "dataset", obj([])) |> ignore
  put(receiver, "value", v("")) |> ignore
  put(receiver, "checked", v(false)) |> ignore
  put(receiver, "textContent", v("")) |> ignore
  put(receiver, "events", make(global_value("Map"), [])) |> ignore
  put(receiver, "files", sequence([])) |> ignore
  put(receiver, "children", sequence([])) |> ignore
  put(receiver, "attrs", obj([])) |> ignore
  undef()
}

///|
#export_name("method__Element__replaceChildren__rest")
pub fn element_replace_children(receiver : V, children : V) -> V {
  put(receiver, "children", children) |> ignore
  undef()
}

///|
#export_name("method__Element__appendChild__1")
pub fn element_append_child(receiver : V, child : V) -> V {
  call(prop(receiver, "children"), "push", [child]) |> ignore
  return child
}

///|
#export_name("method__Element__setAttribute__2")
pub fn element_set_attribute(receiver : V, key : V, value : V) -> V {
  put(prop(receiver, "attrs"), string(key), value) |> ignore
  undef()
}

///|
#export_name("method__Element__addEventListener__2")
pub fn element_add_event_listener(receiver : V, name : V, fn_value : V) -> V {
  call(prop(receiver, "events"), "set", [name, fn_value]) |> ignore
  undef()
}

///|
#export_name("method__Element__fire__2")
pub fn element_fire(receiver : V, name : V, input_1 : V) -> V {
  promise(() => {
    let event = default_value(input_1, () => obj([]))
    return @host.checked(() => {
      optional_invoke(call(prop(receiver, "events"), "get", [name]), [
        merge([obj([("preventDefault", v(() => undef()))]), event, obj([])]),
      ])
    })
  })
}

///|
#export_name("method__Storage__getItem__1")
pub fn storage_get_item(receiver : V, key : V) -> V {
  return coalesce(call(prop(receiver, "values"), "get", [key]), () => absent)
}

///|
#export_name("method__Storage__setItem__2")
pub fn storage_set_item(receiver : V, key : V, value : V) -> V {
  call(prop(receiver, "values"), "set", [key, value]) |> ignore
  undef()
}

///|
#export_name("method__Storage__removeItem__1")
pub fn storage_remove_item(receiver : V, key : V) -> V {
  call(prop(receiver, "values"), "delete", [key]) |> ignore
  undef()
}

///|
#export_name("base__Storage__Object__0")
pub fn storage_init(receiver : V) -> V {
  ignore(put(receiver, "values", make(global_value("Map"), [])))
  undef()
}

///|
let descendants : Ref[V] = Ref(undef())

///|
let text_of : Ref[V] = Ref(undef())

///|
fn ui(arg_0 : V) -> V {
  let storage = default_value(arg_0, () => {
    make(prop(api_bindings, "Storage"), [])
  })
  let ids = make(global_value("Map"), [
    call(
      sequence(
        spread([
          sequence([v("mission-study-panel")]),
          v(
            call(global_value("Array"), "from", [
              call(
                sequence([
                  v("file"),
                  v("status"),
                  v("comparison"),
                  v("sensitivity-matrix"),
                  v("route-map"),
                  v("id"),
                  v("revision"),
                  v("reviewer"),
                  v("choice"),
                  v("rationale"),
                  v("reopen"),
                  v("discard"),
                  v("save"),
                  v("reconcile"),
                  v("export"),
                  v("export-session"),
                ]),
                "map",
                [v((id : V) => combine(v("study-"), id))],
              ),
            ]),
          ),
        ]).cast(),
      ),
      "map",
      [v((id : V) => sequence([id, make(prop(api_bindings, "Element"), [])]))],
    ),
  ])
  let downloads = sequence([])
  let calls = sequence([])
  let document = obj([
    (
      "getElementById",
      v((id : V) => {
        fallback(call(ids, "get", [id]), () => {
          call(
            call(
              sequence(
                spread([
                  v(
                    call(global_value("Array"), "from", [
                      call(ids, "values", []),
                    ]),
                  ),
                ]).cast(),
              ),
              "flatMap",
              [descendants.val],
            ),
            "find",
            [v((node : V) => v(same(prop(node, "id"), id)))],
          )
        })
      }),
    ),
    (
      "createElement",
      v((tag : V) => {
        call(global_value("Object"), "assign", [
          make(prop(api_bindings, "Element"), [tag]),
          obj([
            (
              "click",
              invoke(prop(api_bindings, "method"), [
                v((receiver : V) => {
                  call(downloads, "push", [receiver]) |> ignore
                  undef()
                }),
              ]),
            ),
          ]),
        ])
      }),
    ),
    (
      "createElementNS",
      v((_namespace : V, tag : V) => make(prop(api_bindings, "Element"), [tag])),
    ),
  ])
  invoke(prop(prop(api_bindings, "dependency_4"), "bindMissionStudy"), [
    document,
    v(() => { return storage }),
    make(global_value("Proxy"), [
      obj([]),
      obj([
        (
          "get",
          v((__value : V, method_value : V) => {
            v(() => {
              call(calls, "push", [method_value]) |> ignore
              return throw_value(
                make(global_value("Error"), [v("Map invoked execution")]),
              )
            })
          }),
        ),
      ]),
    ]),
  ])
  |> ignore
  let get_value = v((id : V) => {
    call(document, "getElementById", [combine(v("study-"), id)])
  })
  let import_text = v((text : V) => {
    promise(() => {
      @host.checked(() => {
        put(
          invoke(get_value, [v("file")]),
          "files",
          sequence([
            obj([
              ("size", call(global_value("Buffer"), "byteLength", [text])),
              ("text", v(() => promise(() => { return text }))),
            ]),
          ]),
        )
      })
      |> ignore
      wait(() => call(invoke(get_value, [v("file")]), "fire", [v("change")]))
      |> ignore
      undef()
    })
  })
  return obj([
    ("storage", storage),
    ("get", get_value),
    ("downloads", downloads),
    ("importText", import_text),
    ("document", document),
    ("calls", calls),
  ])
}

///|
fn unsupported_terrain_envelope() -> V {
  promise(() => {
    let envelope = @host.checked(() => {
      call(global_value("JSON"), "parse", [fixture_text.val])
    })
    let dossier = @host.checked(() => {
      call(global_value("JSON"), "parse", [prop(envelope, "dossier_json")])
    })
    let source = @host.checked(() => {
      call(prop(dossier, "sources"), "find", [
        v((source : V) => {
          v(same(prop(source, "artifact_ref"), v("terrain/route.csv")))
        }),
      ])
    })
    @host.checked(() => {
      put(
        source,
        "text",
        call(prop(source, "text"), "replace", [
          v("tile_id"),
          v("unsupported_header"),
        ]),
      )
    })
    |> ignore
    put(
      source,
      "digest",
      wait(() => {
        invoke(prop(prop(api_bindings, "dependency_4"), "sha256"), [
          prop(source, "text"),
        ])
      }),
    )
    |> ignore
    for item in entries(prop(dossier, "alternatives")) {
      let baseline = @host.checked(() => {
        call(global_value("JSON"), "parse", [prop(item, "baseline_json")])
      })
      @host.checked(() => {
        put(baseline, "terrain_digest", prop(source, "digest"))
      })
      |> ignore
      @host.checked(() => {
        put(
          item,
          "baseline_json",
          call(global_value("JSON"), "stringify", [baseline]),
        )
      })
      |> ignore
      put(
        item,
        "baseline_digest",
        wait(() => {
          invoke(prop(prop(api_bindings, "dependency_4"), "sha256"), [
            prop(item, "baseline_json"),
          ])
        }),
      )
      |> ignore
      let provenance_source = @host.checked(() => {
        call(prop(dossier, "sources"), "find", [
          v((source : V) => {
            v(same(prop(source, "artifact_ref"), prop(item, "provenance_ref")))
          }),
        ])
      })
      let provenance = @host.checked(() => {
        call(global_value("JSON"), "parse", [prop(provenance_source, "text")])
      })
      @host.checked(() => {
        put(
          prop(provenance, "source_digests"),
          string(v(2)),
          prop(source, "digest"),
        )
      })
      |> ignore
      @host.checked(() => {
        put(
          provenance_source,
          "text",
          call(global_value("JSON"), "stringify", [provenance]),
        )
      })
      |> ignore
      put(
        provenance_source,
        "digest",
        wait(() => {
          invoke(prop(prop(api_bindings, "dependency_4"), "sha256"), [
            prop(provenance_source, "text"),
          ])
        }),
      )
      |> ignore
    }
    @host.checked(() => {
      put(
        envelope,
        "dossier_json",
        call(global_value("JSON"), "stringify", [dossier]),
      )
    })
    |> ignore
    put(
      envelope,
      "dossier_digest",
      wait(() => {
        invoke(prop(prop(api_bindings, "dependency_4"), "sha256"), [
          prop(envelope, "dossier_json"),
        ])
      }),
    )
    |> ignore
    return @host.checked(() => {
      call(global_value("JSON"), "stringify", [envelope])
    })
  })
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  promise(() => {
    if truthy(v(!truthy(prop(global_value("globalThis"), "crypto")))) {
      put(
        global_value("globalThis"),
        "crypto",
        prop(prop(api_bindings, "dependency_3"), "webcrypto"),
      )
      |> ignore
    }
    fixture_text.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
        make(global_value("URL"), [
          v("./fixtures/mission-study-local.json"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ])
    })
    revised_text.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
        make(global_value("URL"), [
          v("./fixtures/mission-study-revised.json"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ])
    })
    fixture.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [
        fixture_text.val,
      ])
    })
    clone.val = v(() => invoke(global_value("structuredClone"), [fixture.val]))
    terrain.val = v((study : V) => {
      call(prop(prop(study, "dossier"), "sources"), "find", [
        v((source : V) => {
          v(
            same(
              prop(source, "artifact_ref"),
              prop(
                prop(
                  prop(lookup(prop(study, "alternatives"), v(0)), "design"),
                  "environment",
                ),
                "terrain_source_path",
              ),
            ),
          )
        }),
      ])
    })
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "exact frozen source, [row,column] axes, spacing and unknown endpoint extension",
      ),
      v(() => {
        let map_value = invoke(
          prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
          [fixture.val],
        )
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(map_value, "available"),
          v(true),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(prop(map_value, "samples"), "length"),
          v(16),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(map_value, "sourceRef"),
          v("terrain/route.csv"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(map_value, "sourceDigest"),
          prop(invoke(terrain.val, [fixture.val]), "digest"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(map_value, "frame"),
          v("local-test-grid row/column"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(map_value, "cellSize"),
          v(20),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "deepEqual", [
          prop(map_value, "bounds"),
          obj([
            ("minRow", v(0)),
            ("maxRow", v(4)),
            ("minCol", v(0)),
            ("maxCol", v(3)),
          ]),
        ])
        |> ignore
        let origin = invoke(
          prop(prop(api_bindings, "dependency_5"), "projectStudyCell"),
          [map_value, obj([("row", v(0)), ("col", v(0))])],
        )
        let row = invoke(
          prop(prop(api_bindings, "dependency_5"), "projectStudyCell"),
          [map_value, obj([("row", v(1)), ("col", v(0))])],
        )
        let col = invoke(
          prop(prop(api_bindings, "dependency_5"), "projectStudyCell"),
          [map_value, obj([("row", v(0)), ("col", v(1))])],
        )
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(row, "x"),
          prop(origin, "x"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
          v(scalar(row, "y") > scalar(origin, "y")),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(col, "y"),
          prop(origin, "y"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
          v(scalar(col, "x") > scalar(origin, "x")),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          v(scalar(row, "y") - scalar(origin, "y")),
          v(scalar(col, "x") - scalar(origin, "x")),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            call(
              prop(lookup(prop(map_value, "routes"), v(1)), "points"),
              "at",
              [v(-1.0)],
            ),
            "row",
          ),
          v(4),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            call(
              prop(lookup(prop(map_value, "routes"), v(1)), "points"),
              "at",
              [v(-1.0)],
            ),
            "sample",
          ),
          absent,
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            call(
              prop(lookup(prop(map_value, "routes"), v(1)), "segments"),
              "at",
              [v(-1.0)],
            ),
            "status",
          ),
          v("unknown"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            call(
              prop(lookup(prop(map_value, "routes"), v(1)), "segments"),
              "at",
              [v(-1.0)],
            ),
            "evidence",
          ),
          absent,
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
          v(
            scalar(
              invoke(
                prop(prop(api_bindings, "dependency_5"), "projectStudyCell"),
                [
                  map_value,
                  call(
                    prop(lookup(prop(map_value, "routes"), v(1)), "points"),
                    "at",
                    [v(-1.0)],
                  ),
                ],
              ),
              "y",
            ) >
            scalar(
              invoke(
                prop(prop(api_bindings, "dependency_5"), "projectStudyCell"),
                [
                  map_value,
                  call(
                    prop(lookup(prop(map_value, "routes"), v(1)), "points"),
                    "at",
                    [v(-2.0)],
                  ),
                ],
              ),
              "y",
            ),
          ),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "native segment values and acceptance are retained without recomputation",
      ),
      v(() => {
        let study = invoke(clone.val, [])
        let native = lookup(
          prop(
            prop(lookup(prop(study, "alternatives"), v(0)), "result"),
            "segment_evidence",
          ),
          v(0),
        )
        put(native, "accepted", v(false)) |> ignore
        put(native, "slope_deg", v(123.456)) |> ignore
        put(native, "distance_m", v(901)) |> ignore
        put(native, "elevation_delta_m", v(-9.0)) |> ignore
        let before = call(global_value("JSON"), "stringify", [study])
        let map_value = invoke(
          prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
          [study],
        )
        call(prop(prop(api_bindings, "dependency_0"), "default"), "deepEqual", [
          prop(
            lookup(
              prop(lookup(prop(map_value, "routes"), v(0)), "segments"),
              v(0),
            ),
            "evidence",
          ),
          native,
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            lookup(
              prop(lookup(prop(map_value, "routes"), v(0)), "segments"),
              v(0),
            ),
            "status",
          ),
          v("rejected"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          call(global_value("JSON"), "stringify", [study]),
          before,
        ])
        |> ignore
        put(
          prop(
            lookup(
              prop(lookup(prop(map_value, "routes"), v(0)), "segments"),
              v(0),
            ),
            "evidence",
          ),
          "accepted",
          v(true),
        )
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(native, "accepted"),
          v(false),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "missing native edges never shift evidence by index or reverse directed edges",
      ),
      v(() => {
        let study = invoke(clone.val, [])
        let entries_value = prop(
          prop(lookup(prop(study, "alternatives"), v(0)), "result"),
          "segment_evidence",
        )
        call(entries_value, "splice", [v(0), v(1)]) |> ignore
        let map_value = invoke(
          prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
          [study],
        )
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            lookup(
              prop(lookup(prop(map_value, "routes"), v(0)), "segments"),
              v(0),
            ),
            "status",
          ),
          v("unknown"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "deepEqual", [
          prop(
            lookup(
              prop(lookup(prop(map_value, "routes"), v(0)), "segments"),
              v(1),
            ),
            "evidence",
          ),
          lookup(entries_value, v(0)),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "deepEqual", [
          prop(
            lookup(
              prop(lookup(prop(map_value, "routes"), v(0)), "segments"),
              v(2),
            ),
            "evidence",
          ),
          lookup(entries_value, v(1)),
        ])
        |> ignore
        let entry = lookup(entries_value, v(0))
        ({
          let assigned = sequence([
            prop(entry, "to_row"),
            prop(entry, "from_row"),
          ])
          put(entry, "from_row", prop(assigned, "0")) |> ignore
          put(entry, "to_row", prop(assigned, "1")) |> ignore
          assigned
        })
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            lookup(
              prop(
                lookup(
                  prop(
                    invoke(
                      prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
                      [study],
                    ),
                    "routes",
                  ),
                  v(0),
                ),
                "segments",
              ),
              v(1),
            ),
            "status",
          ),
          v("unknown"),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "repeated route occurrences and alternative overlaps are kept at exact coordinates",
      ),
      v(() => {
        let study = invoke(clone.val, [])
        let item = lookup(prop(study, "alternatives"), v(0))
        let native = lookup(
          prop(prop(item, "result"), "segment_evidence"),
          v(0),
        )
        put(
          prop(prop(item, "design"), "environment"),
          "path_cells",
          sequence([
            sequence([v(0), v(3)]),
            sequence([v(1), v(3)]),
            sequence([v(0), v(3)]),
            sequence([v(1), v(3)]),
          ]),
        )
        |> ignore
        put(
          prop(item, "result"),
          "segment_evidence",
          sequence([
            merge([obj([]), native, obj([])]),
            merge([obj([]), native, obj([("from_row", v(1)), ("to_row", v(0))])]),
            merge([obj([]), native, obj([("accepted", v(false))])]),
          ]),
        )
        |> ignore
        let map_value = invoke(
          prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
          [study],
        )
        let route = lookup(prop(map_value, "routes"), v(0))
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(prop(route, "points"), "length"),
          v(4),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(prop(route, "segments"), "length"),
          v(3),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(lookup(prop(route, "segments"), v(0)), "status"),
          v("accepted"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(lookup(prop(route, "segments"), v(2)), "status"),
          v("rejected"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "deepEqual", [
          invoke(prop(prop(api_bindings, "dependency_5"), "projectStudyCell"), [
            map_value,
            lookup(prop(route, "points"), v(0)),
          ]),
          invoke(prop(prop(api_bindings, "dependency_5"), "projectStudyCell"), [
            map_value,
            lookup(prop(route, "points"), v(2)),
          ]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "deepEqual", [
          invoke(prop(prop(api_bindings, "dependency_5"), "projectStudyCell"), [
            map_value,
            lookup(prop(route, "points"), v(0)),
          ]),
          invoke(prop(prop(api_bindings, "dependency_5"), "projectStudyCell"), [
            map_value,
            lookup(
              prop(lookup(prop(map_value, "routes"), v(1)), "points"),
              v(0),
            ),
          ]),
        ])
        |> ignore
        call(prop(prop(item, "result"), "segment_evidence"), "pop", [])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            lookup(
              prop(
                lookup(
                  prop(
                    invoke(
                      prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
                      [study],
                    ),
                    "routes",
                  ),
                  v(0),
                ),
                "segments",
              ),
              v(0),
            ),
            "status",
          ),
          v("unknown"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            lookup(
              prop(
                lookup(
                  prop(
                    invoke(
                      prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
                      [study],
                    ),
                    "routes",
                  ),
                  v(0),
                ),
                "segments",
              ),
              v(2),
            ),
            "status",
          ),
          v("unknown"),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "sparse negative and extreme integer coordinates require no dense grid allocation",
      ),
      v(() => {
        let study = invoke(clone.val, [])
        put(
          invoke(terrain.val, [study]),
          "text",
          v(
            "tile_id,row,col,elevation_m\na,-2147483648,-2147483648,-2.5\nb,2147483647,2147483647,3.5\n",
          ),
        )
        |> ignore
        for item in entries(prop(study, "alternatives")) {
          put(
            prop(prop(item, "design"), "environment"),
            "path_cells",
            sequence([
              sequence([v(-2147483648.0), v(-2147483648.0)]),
              sequence([v(2147483647.0), v(2147483647.0)]),
            ]),
          )
          |> ignore
        }
        let map_value = invoke(
          prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
          [study],
        )
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(map_value, "available"),
          v(true),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(prop(map_value, "samples"), "length"),
          v(2),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            prop(lookup(prop(map_value, "routes"), v(0)), "points"),
            "length",
          ),
          v(2),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            lookup(
              prop(lookup(prop(map_value, "routes"), v(0)), "segments"),
              v(0),
            ),
            "status",
          ),
          v("unknown"),
        ])
        |> ignore
        for
          point in entries(
            prop(lookup(prop(map_value, "routes"), v(0)), "points"),
          ) {
          call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
            call(
              call(global_value("Object"), "values", [
                invoke(
                  prop(prop(api_bindings, "dependency_5"), "projectStudyCell"),
                  [map_value, point],
                ),
              ]),
              "every",
              [prop(global_value("Number"), "isFinite")],
            ),
          ])
          |> ignore
        }
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "malformed, duplicate, unsupported and nonfinite CSV disable only the map",
      ),
      v(() => {
        let cases = sequence([
          sequence([
            v("wrong,row,col,elevation_m\na,0,0,1"),
            make(global_value("RegExp"), [v("header"), v("")]),
          ]),
          sequence([
            v("tile_id,row,col,elevation_m\na,0,0,1\nb,0,0,1"),
            make(global_value("RegExp"), [v("duplicate"), v("")]),
          ]),
          sequence([
            v("tile_id,row,col,elevation_m\na,0,0,NaN"),
            make(global_value("RegExp"), [v("nonfinite"), v("")]),
          ]),
          sequence([
            v("tile_id,row,col,elevation_m\na,0,0,Infinity"),
            make(global_value("RegExp"), [v("nonfinite"), v("")]),
          ]),
          sequence([
            v("tile_id,row,col,elevation_m\na,0,0,1e999"),
            make(global_value("RegExp"), [v("nonfinite"), v("")]),
          ]),
          sequence([
            v("tile_id,row,col,elevation_m\na,0,0,"),
            make(global_value("RegExp"), [v("nonfinite"), v("")]),
          ]),
          sequence([
            v("tile_id,row,col,elevation_m\na,0.5,0,2"),
            make(global_value("RegExp"), [v("Malformed"), v("")]),
          ]),
          sequence([
            v("tile_id,row,col,elevation_m\na,2147483648,0,2"),
            make(global_value("RegExp"), [v("Malformed"), v("")]),
          ]),
          sequence([
            v("tile_id,row,col,elevation_m\n\"a\",0,0,2"),
            make(global_value("RegExp"), [v("Unsupported"), v("")]),
          ]),
          sequence([
            v("tile_id,row,col,elevation_m\na,0,0,2,extra"),
            make(global_value("RegExp"), [v("Unsupported"), v("")]),
          ]),
          sequence([
            v("tile_id,row,col,elevation_m\n"),
            make(global_value("RegExp"), [v("no samples"), v("")]),
          ]),
        ])
        for element_5789 in entries(cases) {
          let group_5789 = element_5789
          let text = opt(group_5789, "0")
          let message = opt(group_5789, "1")
          let study = invoke(clone.val, [])
          put(invoke(terrain.val, [study]), "text", text) |> ignore
          let map_value = invoke(
            prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
            [study],
          )
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(map_value, "available"),
            v(false),
          ])
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
            prop(map_value, "reason"),
            message,
          ])
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(
              prop(lookup(prop(study, "alternatives"), v(0)), "result"),
              "result",
            ),
            v("accepted"),
          ])
          |> ignore
        }
        let study = invoke(clone.val, [])
        put(
          invoke(terrain.val, [study]),
          "text",
          v("tile_id,row,col,elevation_m\r\na, -1, +2, -1.5e2\r\n"),
        )
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            lookup(
              prop(
                invoke(
                  prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
                  [study],
                ),
                "samples",
              ),
              v(0),
            ),
            "elevation",
          ),
          v(-150.0),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "all map boundaries are inclusive and oversized inputs are never truncated",
      ),
      v(() => {
        let study = invoke(clone.val, [])
        put(
          invoke(terrain.val, [study]),
          "text",
          combine(
            v("tile_id,row,col,elevation_m\n"),
            call(
              call(global_value("Array"), "from", [
                obj([("length", v(4096))]),
                v((__value : V, n : V) => {
                  v("t," + string(n) + ",0," + string(n))
                }),
              ]),
              "join",
              [v("\n")],
            ),
          ),
        )
        |> ignore
        for item in entries(prop(study, "alternatives")) {
          put(
            prop(prop(item, "design"), "environment"),
            "path_cells",
            call(global_value("Array"), "from", [
              obj([("length", v(256))]),
              v((__value : V, n : V) => sequence([n, v(0)])),
            ]),
          )
          |> ignore
        }
        while truthy(v(scalar(prop(study, "alternatives"), "length") < 8.0)) {
          call(prop(study, "alternatives"), "push", [
            merge([
              obj([]),
              invoke(global_value("structuredClone"), [
                lookup(prop(study, "alternatives"), v(0)),
              ]),
              obj([
                (
                  "session_id",
                  combine(
                    v("extra-"),
                    prop(prop(study, "alternatives"), "length"),
                  ),
                ),
              ]),
            ]),
          ])
          |> ignore
        }
        let map_value = invoke(
          prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
          [study],
        )
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(map_value, "available"),
          v(true),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(prop(map_value, "samples"), "length"),
          v(4096),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(prop(map_value, "routes"), "length"),
          v(8),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            prop(lookup(prop(map_value, "routes"), v(0)), "points"),
            "length",
          ),
          v(256),
        ])
        |> ignore
        put(
          invoke(terrain.val, [study]),
          "text",
          combine(prop(invoke(terrain.val, [study]), "text"), v("\nt,4096,0,0")),
        )
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
          prop(
            invoke(prop(prop(api_bindings, "dependency_5"), "studyRouteMap"), [
              study,
            ]),
            "reason",
          ),
          make(global_value("RegExp"), [v("4096"), v("")]),
        ])
        |> ignore
        put(
          invoke(terrain.val, [study]),
          "text",
          prop(invoke(terrain.val, [fixture.val]), "text"),
        )
        |> ignore
        call(
          prop(
            prop(
              prop(lookup(prop(study, "alternatives"), v(0)), "design"),
              "environment",
            ),
            "path_cells",
          ),
          "push",
          [sequence([v(256), v(0)])],
        )
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
          prop(
            invoke(prop(prop(api_bindings, "dependency_5"), "studyRouteMap"), [
              study,
            ]),
            "reason",
          ),
          make(global_value("RegExp"), [v("2–256"), v("")]),
        ])
        |> ignore
        call(
          prop(
            prop(
              prop(lookup(prop(study, "alternatives"), v(0)), "design"),
              "environment",
            ),
            "path_cells",
          ),
          "pop",
          [],
        )
        |> ignore
        call(prop(study, "alternatives"), "push", [
          lookup(prop(study, "alternatives"), v(0)),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
          prop(
            invoke(prop(prop(api_bindings, "dependency_5"), "studyRouteMap"), [
              study,
            ]),
            "reason",
          ),
          make(global_value("RegExp"), [v("8 alternatives"), v("")]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "deepEqual", [
          prop(prop(api_bindings, "dependency_5"), "STUDY_MAP_LIMITS"),
          obj([
            ("samples", v(4096)),
            ("routeCells", v(256)),
            ("alternatives", v(8)),
          ]),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "malformed route, missing exact source, incompatible spacing and coordinate overflow fail closed",
      ),
      v(() => {
        for
          value in entries(
            sequence([
              absent,
              sequence([]),
              sequence([sequence([v(0), v(0)])]),
              sequence([sequence([v(0), v(0), v(1)]), sequence([v(1), v(0)])]),
              sequence([sequence([v(0), v("0")]), sequence([v(1), v(0)])]),
              sequence([
                sequence([global_value("NaN"), v(0)]),
                sequence([v(1), v(0)]),
              ]),
              sequence([
                sequence([global_value("Infinity"), v(0)]),
                sequence([v(1), v(0)]),
              ]),
            ]),
          ) {
          let study = invoke(clone.val, [])
          put(
            prop(
              prop(lookup(prop(study, "alternatives"), v(0)), "design"),
              "environment",
            ),
            "path_cells",
            value,
          )
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(
              invoke(
                prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
                [study],
              ),
              "available",
            ),
            v(false),
          ])
          |> ignore
        }
        for
          value in entries(
            sequence([
              v(0),
              v(-1.0),
              global_value("NaN"),
              global_value("Infinity"),
              v("20"),
              v(1.0e+308),
            ]),
          ) {
          let study = invoke(clone.val, [])
          for item in entries(prop(study, "alternatives")) {
            put(prop(prop(item, "design"), "environment"), "cell_size_m", value)
            |> ignore
          }
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(
              invoke(
                prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
                [study],
              ),
              "available",
            ),
            v(false),
          ])
          |> ignore
        }
        let study = invoke(clone.val, [])
        put(
          prop(
            prop(lookup(prop(study, "alternatives"), v(0)), "design"),
            "environment",
          ),
          "terrain_source_path",
          v("missing.csv"),
        )
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
          prop(
            invoke(prop(prop(api_bindings, "dependency_5"), "studyRouteMap"), [
              study,
            ]),
            "reason",
          ),
          make(global_value("RegExp"), [v("Exact frozen"), v("")]),
        ])
        |> ignore
        let mismatch = invoke(clone.val, [])
        put(
          prop(
            prop(lookup(prop(mismatch, "alternatives"), v(1)), "design"),
            "environment",
          ),
          "cell_size_m",
          v(21),
        )
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
          prop(
            invoke(prop(prop(api_bindings, "dependency_5"), "studyRouteMap"), [
              mismatch,
            ]),
            "reason",
          ),
          make(global_value("RegExp"), [v("share the exact"), v("")]),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "missing, duplicate, malformed and nonfinite segment evidence remains unknown",
      ),
      v(() => {
        for
          value in entries(
            sequence([
              absent,
              sequence([]),
              sequence([absent]),
              call(invoke(global_value("Array"), [v(256)]), "fill", [obj([])]),
            ]),
          ) {
          let study = invoke(clone.val, [])
          put(
            prop(lookup(prop(study, "alternatives"), v(0)), "result"),
            "segment_evidence",
            value,
          )
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(
              lookup(
                prop(
                  lookup(
                    prop(
                      invoke(
                        prop(
                          prop(api_bindings, "dependency_5"),
                          "studyRouteMap",
                        ),
                        [study],
                      ),
                      "routes",
                    ),
                    v(0),
                  ),
                  "segments",
                ),
                v(0),
              ),
              "status",
            ),
            v("unknown"),
          ])
          |> ignore
        }
        for
          element_8738 in entries(
            sequence([
              sequence([v("accepted"), v("true")]),
              sequence([v("slope_deg"), global_value("Infinity")]),
              sequence([v("distance_m"), global_value("NaN")]),
              sequence([v("elevation_delta_m"), absent]),
              sequence([v("from_row"), v(0.1)]),
            ]),
          ) {
          let group_8738 = element_8738
          let key = opt(group_8738, "0")
          let value = opt(group_8738, "1")
          let study = invoke(clone.val, [])
          put(
            lookup(
              prop(
                prop(lookup(prop(study, "alternatives"), v(0)), "result"),
                "segment_evidence",
              ),
              v(0),
            ),
            string(key),
            value,
          )
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(
              lookup(
                prop(
                  lookup(
                    prop(
                      invoke(
                        prop(
                          prop(api_bindings, "dependency_5"),
                          "studyRouteMap",
                        ),
                        [study],
                      ),
                      "routes",
                    ),
                    v(0),
                  ),
                  "segments",
                ),
                v(0),
              ),
              "status",
            ),
            v("unknown"),
          ])
          |> ignore
        }
        let study = invoke(clone.val, [])
        call(
          prop(
            prop(lookup(prop(study, "alternatives"), v(0)), "result"),
            "segment_evidence",
          ),
          "push",
          [
            lookup(
              prop(
                prop(lookup(prop(study, "alternatives"), v(0)), "result"),
                "segment_evidence",
              ),
              v(0),
            ),
          ],
        )
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            lookup(
              prop(
                lookup(
                  prop(
                    invoke(
                      prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
                      [study],
                    ),
                    "routes",
                  ),
                  v(0),
                ),
                "segments",
              ),
              v(0),
            ),
            "status",
          ),
          v("unknown"),
        ])
        |> ignore
        let missing = invoke(clone.val, [])
        put(
          invoke(terrain.val, [missing]),
          "text",
          call(prop(invoke(terrain.val, [missing]), "text"), "replace", [
            v("tile,1,3,313.479\n"),
            v(""),
          ]),
        )
        |> ignore
        let segment = lookup(
          prop(
            lookup(
              prop(
                invoke(
                  prop(prop(api_bindings, "dependency_5"), "studyRouteMap"),
                  [missing],
                ),
                "routes",
              ),
              v(0),
            ),
            "segments",
          ),
          v(0),
        )
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(segment, "status"),
          v("unknown"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(prop(segment, "evidence"), "accepted"),
          v(true),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
          prop(segment, "reason"),
          make(global_value("RegExp"), [v("terrain cell missing"), v("")]),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    descendants.val = v((node : V) => {
      sequence(
        spread([
          sequence([node]),
          v(
            call(global_value("Array"), "from", [
              call(prop(node, "children"), "flatMap", [descendants.val]),
            ]),
          ),
        ]).cast(),
      )
    })
    text_of.val = v((node : V) => {
      call(
        call(invoke(descendants.val, [node]), "map", [
          v((node : V) => prop(node, "textContent")),
        ]),
        "join",
        [v("\n")],
      )
    })
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "actual panel selection, overlay, start/end, keyboard inspection and listing are read-only",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => ui(undef()))
          wait(() => call(f, "importText", [fixture_text.val])) |> ignore
          wait(() => call(call(f, "get", [v("save")]), "fire", [v("click")]))
          |> ignore
          let saved = @host.checked(() => {
            sequence(
              spread([
                v(
                  call(global_value("Array"), "from", [
                    prop(prop(f, "storage"), "values"),
                  ]),
                ),
              ]).cast(),
            )
          })
          let status = @host.checked(() => {
            prop(call(f, "get", [v("status")]), "textContent")
          })
          let comparison = @host.checked(() => {
            prop(call(f, "get", [v("comparison")]), "textContent")
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              invoke(text_of.val, [call(f, "get", [v("route-map")])]),
              make(global_value("RegExp"), [
                v("Declared frame: local-test-grid row\\/column"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("map-session")]), "value", v("1"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("map-session")]), "fire", [v("change")])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("map-overlay")]), "checked", v(true))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("map-overlay")]), "fire", [v("change")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("map-legend")]), "textContent"),
              make(global_value("RegExp"), [v("q11-a"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("map-legend")]), "textContent"),
              make(global_value("RegExp"), [v("q11-b \\(selected\\)"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              invoke(text_of.val, [call(f, "get", [v("map-list")])]),
              make(global_value("RegExp"), [
                v("Cell 5 END: \\[4,3\\].*UNKNOWN"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              invoke(text_of.val, [call(f, "get", [v("map-list")])]),
              make(global_value("RegExp"), [
                v("Segment 4: \\[3,3\\] → \\[4,3\\].*UNKNOWN"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("map-detail-selection")]),
              "value",
              v("cell:4"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("map-detail-selection")]), "fire", [
              v("change"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("map-detail")]), "textContent"),
              make(global_value("RegExp"), [
                v("END.*\\[4,3\\].*row offset 80 m.*UNKNOWN"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("map-detail-selection")]),
              "value",
              v("segment:3"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("map-detail-selection")]), "fire", [
              v("change"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("map-detail")]), "textContent"),
              make(global_value("RegExp"), [v("acceptance unknown"), v("")]),
            ])
          })
          |> ignore
          let nodes = @host.checked(() => {
            invoke(descendants.val, [call(f, "get", [v("route-map")])])
          })
          let endpoint = @host.checked(() => {
            call(nodes, "find", [
              v((node : V) => {
                then_value(v(same(prop(node, "tag"), v("circle"))), () => {
                  optional_method(
                    lookup(prop(node, "attrs"), v("aria-label")),
                    "includes",
                    [v("Cell 5")],
                  )
                })
              }),
            ])
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(endpoint, "attrs"), "tabindex"),
              v("0"),
            ])
          })
          |> ignore
          wait(() => {
            call(endpoint, "fire", [v("keydown"), obj([("key", v("Enter"))])])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("map-detail")]), "textContent"),
              make(global_value("RegExp"), [v("Cell 5 END"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(nodes, "some", [
                v((node : V) => {
                  then_value(v(same(prop(node, "tag"), v("text"))), () => {
                    v(same(prop(node, "textContent"), v("S2")))
                  })
                }),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(nodes, "some", [
                v((node : V) => {
                  then_value(v(same(prop(node, "tag"), v("text"))), () => {
                    v(same(prop(node, "textContent"), v("E2")))
                  })
                }),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(nodes, "some", [
                v((node : V) => {
                  then_value(v(same(prop(node, "tag"), v("line"))), () => {
                    v(
                      same(
                        lookup(prop(node, "attrs"), v("stroke-dasharray")),
                        v("7 5"),
                      ),
                    )
                  })
                }),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("map-sample-selection")]), "value", v("0"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("map-sample-selection")]), "fire", [
              v("change"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("map-detail")]), "textContent"),
              make(global_value("RegExp"), [
                v("exact elevation 341.536 m"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [
                sequence(
                  spread([
                    v(
                      call(global_value("Array"), "from", [
                        prop(prop(f, "storage"), "values"),
                      ]),
                    ),
                  ]).cast(),
                ),
                saved,
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "get", [v("status")]), "textContent"),
              status,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "get", [v("comparison")]), "textContent"),
              comparison,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(f, "calls"), sequence([])],
            )
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("export-session")]), "value", v("q11-b"))
          })
          |> ignore
          wait(() => call(call(f, "get", [v("export")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(f, "downloads"), "length"),
              v(1),
            ])
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "failed import and unsaved review keep the prior map; new revision resets all view state",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => ui(undef()))
          wait(() => call(f, "importText", [fixture_text.val])) |> ignore
          wait(() => call(call(f, "get", [v("save")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("map-session")]), "value", v("1"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("map-session")]), "fire", [v("change")])
          })
          |> ignore
          let prior = @host.checked(() => call(f, "get", [v("map-session")]))
          let old_detail = @host.checked(() => call(f, "get", [v("map-detail")]))
          let old_host = @host.checked(() => {
            invoke(text_of.val, [call(f, "get", [v("route-map")])])
          })
          wait(() => call(f, "importText", [v("{broken")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(f, "get", [v("map-session")]),
              prior,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              invoke(text_of.val, [call(f, "get", [v("route-map")])]),
              old_host,
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("reviewer")]), "value", v("Unsaved reviewer"))
          })
          |> ignore
          wait(() => call(call(f, "get", [v("reviewer")]), "fire", [v("input")]))
          |> ignore
          wait(() => call(f, "importText", [revised_text.val])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(f, "get", [v("map-session")]),
              prior,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "get", [v("reviewer")]), "value"),
              v("Unsaved reviewer"),
            ])
          })
          |> ignore
          wait(() => call(call(f, "get", [v("discard")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(f, "get", [v("map-session")]),
              prior,
            ])
          })
          |> ignore
          wait(() => call(f, "importText", [revised_text.val])) |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "notEqual",
              [call(f, "get", [v("map-session")]), prior],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "get", [v("map-session")]), "value"),
              v("0"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "get", [v("map-overlay")]), "checked"),
              v(false),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              invoke(text_of.val, [call(f, "get", [v("route-map")])]),
              make(global_value("RegExp"), [v("local-study \\/ r2"), v("")]),
            ])
          })
          |> ignore
          let revised_detail = @host.checked(() => {
            prop(call(f, "get", [v("map-detail")]), "textContent")
          })
          @host.checked(() => put(prior, "value", v("1"))) |> ignore
          wait(() => call(prior, "fire", [v("change")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "get", [v("map-detail")]), "textContent"),
              revised_detail,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(prop(old_detail, "textContent"), "includes", [v("q11-b")]),
              v(true),
            ])
          })
          |> ignore
          wait(() => call(call(f, "get", [v("save")]), "fire", [v("click")]))
          |> ignore
          let reopened = @host.checked(() => ui(prop(f, "storage")))
          @host.checked(() => {
            put(call(reopened, "get", [v("id")]), "value", v("local-study"))
          })
          |> ignore
          @host.checked(() => {
            put(call(reopened, "get", [v("revision")]), "value", v("r1"))
          })
          |> ignore
          wait(() => {
            call(call(reopened, "get", [v("reopen")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              invoke(text_of.val, [call(reopened, "get", [v("route-map")])]),
              make(global_value("RegExp"), [v("local-study \\/ r1"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(reopened, "get", [v("map-session")]), "value"),
              v("0"),
            ])
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "a delayed import cannot overwrite a newer review or carry old map selections into a revision",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => ui(undef()))
          wait(() => call(f, "importText", [fixture_text.val])) |> ignore
          wait(() => call(call(f, "get", [v("save")]), "fire", [v("click")]))
          |> ignore
          let mut release = undef()
          @host.checked(() => {
            put(
              call(f, "get", [v("file")]),
              "files",
              sequence([
                obj([
                  (
                    "size",
                    call(global_value("Buffer"), "byteLength", [
                      revised_text.val,
                    ]),
                  ),
                  (
                    "text",
                    v(() => {
                      make(global_value("Promise"), [
                        v((resolve : V) => {
                          ({
                            release = resolve
                            release
                          })
                          |> ignore
                          undef()
                        }),
                      ])
                    }),
                  ),
                ]),
              ]),
            )
          })
          |> ignore
          let pending = @host.checked(() => {
            call(call(f, "get", [v("file")]), "fire", [v("change")])
          })
          @host.checked(() => {
            put(call(f, "get", [v("map-session")]), "value", v("1"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("map-session")]), "fire", [v("change")])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("reviewer")]), "value", v("Newer review"))
          })
          |> ignore
          wait(() => call(call(f, "get", [v("reviewer")]), "fire", [v("input")]))
          |> ignore
          @host.checked(() => invoke(release, [revised_text.val])) |> ignore
          wait(() => pending) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("status")]), "textContent"),
              make(global_value("RegExp"), [
                v("edits changed during import"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              invoke(text_of.val, [call(f, "get", [v("route-map")])]),
              make(global_value("RegExp"), [v("local-study \\/ r1"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "get", [v("map-session")]), "value"),
              v("1"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "get", [v("reviewer")]), "value"),
              v("Newer review"),
            ])
          })
          |> ignore
          wait(() => call(call(f, "get", [v("discard")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("file")]),
              "files",
              sequence([
                obj([
                  (
                    "size",
                    call(global_value("Buffer"), "byteLength", [
                      revised_text.val,
                    ]),
                  ),
                  (
                    "text",
                    v(() => {
                      make(global_value("Promise"), [
                        v((resolve : V) => {
                          ({
                            release = resolve
                            release
                          })
                          |> ignore
                          undef()
                        }),
                      ])
                    }),
                  ),
                ]),
              ]),
            )
          })
          |> ignore
          let retry = @host.checked(() => {
            call(call(f, "get", [v("file")]), "fire", [v("change")])
          })
          @host.checked(() => {
            put(call(f, "get", [v("map-overlay")]), "checked", v(true))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("map-overlay")]), "fire", [v("change")])
          })
          |> ignore
          @host.checked(() => invoke(release, [revised_text.val])) |> ignore
          wait(() => retry) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              invoke(text_of.val, [call(f, "get", [v("route-map")])]),
              make(global_value("RegExp"), [v("local-study \\/ r2"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "get", [v("map-session")]), "value"),
              v("0"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "get", [v("map-overlay")]), "checked"),
              v(false),
            ])
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "unsupported map never blocks valid study import, review, save, reopen or exact export",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => ui(undef()))
          let text = wait(() => unsupported_terrain_envelope())
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(
              prop(
                wait(() => {
                  invoke(
                    prop(prop(api_bindings, "dependency_4"), "readStudy"),
                    [text],
                  )
                }),
                "alternatives",
              ),
              "length",
            ),
            v(2),
          ])
          |> ignore
          wait(() => call(f, "importText", [text])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              invoke(text_of.val, [call(f, "get", [v("route-map")])]),
              make(global_value("RegExp"), [
                v("Map unavailable: Unsupported terrain CSV header"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("comparison")]), "textContent"),
              make(global_value("RegExp"), [v("q11-b"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("reviewer")]), "value", v("Reviewer"))
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("choice")]), "value", v("none"))
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("rationale")]),
              "value",
              v("Header requires investigation"),
            )
          })
          |> ignore
          wait(() => call(call(f, "get", [v("save")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("status")]), "textContent"),
              make(global_value("RegExp"), [v("Saved and read back"), v("")]),
            ])
          })
          |> ignore
          wait(() => call(call(f, "get", [v("reopen")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("comparison")]), "textContent"),
              make(global_value("RegExp"), [v("Reviewer: none"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("export-session")]), "value", v("q11-a"))
          })
          |> ignore
          wait(() => call(call(f, "get", [v("export")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(f, "downloads"), "length"),
              v(1),
            ])
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "no SVG support still exposes full exact text and injection-shaped labels stay text",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => ui(undef()))
          let study = @host.checked(() => invoke(clone.val, []))
          @host.checked(() => {
            call(global_value("Reflect"), "deleteProperty", [
              prop(f, "document"),
              v("createElementNS"),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              prop(prop(study, "dossier"), "site"),
              "frame",
              v("<img src=x onerror=alert(1)>"),
            )
          })
          |> ignore
          let render = @host.checked(() => {
            invoke(
              prop(prop(api_bindings, "dependency_5"), "bindStudyRouteMap"),
              [prop(f, "document")],
            )
          })
          @host.checked(() => invoke(render, [study])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              invoke(text_of.val, [call(f, "get", [v("route-map")])]),
              make(global_value("RegExp"), [v("SVG unavailable"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              invoke(text_of.val, [call(f, "get", [v("route-map")])]),
              make(global_value("RegExp"), [
                v("<img src=x onerror=alert\\(1\\)>"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              v(
                !truthy(
                  call(
                    invoke(descendants.val, [call(f, "get", [v("route-map")])]),
                    "some",
                    [v((node : V) => v(same(prop(node, "tag"), v("img"))))],
                  ),
                ),
              ),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              invoke(text_of.val, [call(f, "get", [v("map-list")])]),
              make(global_value("RegExp"), [v("native accepted"), v("")]),
            ])
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "native rejected segments have explicit red evidence and loop start/end labels remain distinct",
      ),
      v(() => {
        let f = ui(undef())
        let study = invoke(clone.val, [])
        let item = lookup(prop(study, "alternatives"), v(0))
        put(
          prop(prop(item, "design"), "environment"),
          "path_cells",
          sequence([
            sequence([v(0), v(3)]),
            sequence([v(1), v(3)]),
            sequence([v(0), v(3)]),
          ]),
        )
        |> ignore
        let first = merge([
          obj([]),
          lookup(prop(prop(item, "result"), "segment_evidence"), v(0)),
          obj([("accepted", v(false))]),
        ])
        put(
          prop(item, "result"),
          "segment_evidence",
          sequence([
            first,
            merge([obj([]), first, obj([("from_row", v(1)), ("to_row", v(0))])]),
          ]),
        )
        |> ignore
        invoke(
          invoke(
            prop(prop(api_bindings, "dependency_5"), "bindStudyRouteMap"),
            [prop(f, "document")],
          ),
          [study],
        )
        |> ignore
        let nodes = invoke(descendants.val, [call(f, "get", [v("route-map")])])
        let lines = call(nodes, "filter", [
          v((node : V) => v(same(prop(node, "tag"), v("line")))),
        ])
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(lines, "length"),
          v(2),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
          call(lines, "every", [
            v((node : V) => {
              v(same(prop(prop(node, "attrs"), "stroke"), v("#f87171")))
            }),
          ]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
          invoke(text_of.val, [call(f, "get", [v("map-list")])]),
          make(global_value("RegExp"), [
            v("native rejected.*accepted false"),
            v(""),
          ]),
        ])
        |> ignore
        let start = call(nodes, "find", [
          v((node : V) => {
            then_value(v(same(prop(node, "tag"), v("text"))), () => {
              v(same(prop(node, "textContent"), v("S1")))
            })
          }),
        ])
        let end = call(nodes, "find", [
          v((node : V) => {
            then_value(v(same(prop(node, "tag"), v("text"))), () => {
              v(same(prop(node, "textContent"), v("E1")))
            })
          }),
        ])
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(prop(start, "attrs"), "x"),
          prop(prop(end, "attrs"), "x"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "notEqual", [
          prop(prop(start, "attrs"), "y"),
          prop(prop(end, "attrs"), "y"),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    obj([])
  })
}
