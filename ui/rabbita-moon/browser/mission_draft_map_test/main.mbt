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
  coalesce,
  then_value,
  default_value,
  optional_invoke,
  wait,
  promise,
  wrap_async,
  fallthrough,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let parent_text : Ref[V] = Ref(undef())

///|
let parent : Ref[V] = Ref(undef())

///|
#export_name("base__Element__Object__1")
pub fn element_init(receiver : V, input_0 : V) -> V {
  let tag = default_value(input_0, () => v(""))
  put(receiver, "tagName", tag) |> ignore
  put(receiver, "dataset", obj([])) |> ignore
  put(receiver, "value", v("")) |> ignore
  put(receiver, "children", sequence([])) |> ignore
  put(receiver, "events", make(global_value("Map"), [])) |> ignore
  put(receiver, "files", sequence([])) |> ignore
  put(receiver, "attributes", obj([])) |> ignore
  put(receiver, "textContent", v("")) |> ignore
  put(receiver, "isConnected", v(true)) |> ignore
  undef()
}

///|
#export_name("method__Element__setAttribute__2")
pub fn element_set_attribute(receiver : V, k : V, v_value : V) -> V {
  put(
    prop(receiver, "attributes"),
    string(k),
    invoke(global_value("String"), [v_value]),
  )
  |> ignore
  undef()
}

///|
#export_name("method__Element__appendChild__1")
pub fn element_append_child(receiver : V, child : V) -> V {
  call(prop(receiver, "children"), "push", [child]) |> ignore
  return child
}

///|
#export_name("method__Element__replaceChildren__rest")
pub fn element_replace_children(receiver : V, children : V) -> V {
  put(receiver, "children", children) |> ignore
  undef()
}

///|
#export_name("method__Element__addEventListener__2")
pub fn element_add_event_listener(receiver : V, k : V, fn_value : V) -> V {
  call(prop(receiver, "events"), "set", [k, fn_value]) |> ignore
  undef()
}

///|
#export_name("method__Element__fire__2")
pub fn element_fire(receiver : V, k : V, input_1 : V) -> V {
  promise(() => {
    let extra = default_value(input_1, () => obj([]))
    return @host.checked(() => {
      optional_invoke(call(prop(receiver, "events"), "get", [k]), [
        merge([obj([("preventDefault", v(() => undef()))]), extra, obj([])]),
      ])
    })
  })
}

///|
#export_name("method__Storage__getItem__1")
pub fn storage_get_item(receiver : V, k : V) -> V {
  return coalesce(call(prop(receiver, "values"), "get", [k]), () => absent)
}

///|
#export_name("method__Storage__setItem__2")
pub fn storage_set_item(receiver : V, k : V, v_value : V) -> V {
  call(prop(receiver, "values"), "set", [k, v_value]) |> ignore
  undef()
}

///|
#export_name("method__Storage__removeItem__1")
pub fn storage_remove_item(receiver : V, k : V) -> V {
  call(prop(receiver, "values"), "delete", [k]) |> ignore
  undef()
}

///|
#export_name("base__Storage__Object__0")
pub fn storage_init(receiver : V) -> V {
  ignore(put(receiver, "values", make(global_value("Map"), [])))
  undef()
}

///|
fn screen(client : V) -> V {
  let nodes = make(global_value("Map"), [])
  let downloads = sequence([])
  let storage = make(prop(api_bindings, "Storage"), [])
  let mut find = undef()
  find = v((node : V, id : V) => {
    if truthy(v(same(prop(node, "id"), id))) {
      node
    } else {
      call(
        call(prop(node, "children"), "map", [
          v((c : V) => invoke(find, [c, id])),
        ]),
        "find",
        [global_value("Boolean")],
      )
    }
  })
  let document = obj([
    (
      "getElementById",
      v((id : V) => {
        for node in entries(call(nodes, "values", [])) {
          let found = invoke(find, [node, id])
          if truthy(found) {
            return found
          }
        }
        if truthy(v(!truthy(call(nodes, "has", [id])))) {
          let node = make(prop(api_bindings, "Element"), [])
          put(node, "id", id) |> ignore
          call(nodes, "set", [id, node]) |> ignore
        }
        return call(nodes, "get", [id])
      }),
    ),
    (
      "createElement",
      v((tag : V) => {
        let node = make(prop(api_bindings, "Element"), [tag])
        put(node, "click", v(() => call(downloads, "push", [node]))) |> ignore
        return node
      }),
    ),
    (
      "createElementNS",
      v((__value : V, tag : V) => {
        return make(prop(api_bindings, "Element"), [tag])
      }),
    ),
  ])
  let get_value = v((n : V) => {
    call(document, "getElementById", [combine(v("study-"), n)])
  })
  invoke(prop(prop(api_bindings, "dependency_5"), "bindMissionStudy"), [
    document,
    v(() => { return storage }),
    client,
  ])
  |> ignore
  let start = v(() => {
    promise(() => {
      @host.checked(() => {
        put(
          invoke(get_value, [v("file")]),
          "files",
          sequence([
            obj([
              ("size", prop(parent_text.val, "length")),
              ("text", v(() => promise(() => { return parent_text.val }))),
            ]),
          ]),
        )
      })
      |> ignore
      wait(() => call(invoke(get_value, [v("file")]), "fire", [v("change")]))
      |> ignore
      @host.checked(() => {
        put(invoke(get_value, [v("reviewer")]), "value", v("Original reviewer"))
      })
      |> ignore
      @host.checked(() => {
        put(invoke(get_value, [v("choice")]), "value", v("none"))
      })
      |> ignore
      @host.checked(() => {
        put(
          invoke(get_value, [v("rationale")]),
          "value",
          v("Original exact parent only"),
        )
      })
      |> ignore
      wait(() => call(invoke(get_value, [v("save")]), "fire", [v("click")]))
      |> ignore
      @host.checked(() => {
        put(invoke(get_value, [v("draft-parent-session")]), "value", v("q11-a"))
      })
      |> ignore
      wait(() => {
        call(invoke(get_value, [v("draft-fork")]), "fire", [v("click")])
      })
      |> ignore
      undef()
    })
  })
  return obj([
    ("get", get_value),
    ("document", document),
    ("downloads", downloads),
    ("storage", storage),
    ("start", start),
  ])
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  promise(() => {
    parent_text.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
        make(global_value("URL"), [
          v("./fixtures/mission-study-local.json"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ])
    })
    parent.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_5"), "readStudy"), [
        parent_text.val,
      ])
    })
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v(
        "out-and-back alternative uses production duplicate, preview, cancel, apply, undo, export and reopen handlers",
      ),
      v(() => {
        promise(() => {
          let calls = sequence([])
          let f = @host.checked(() => {
            screen(
              obj([
                (
                  "start",
                  v((text : V) => {
                    promise(() => {
                      @host.checked(() => call(calls, "push", [text])) |> ignore
                      return @host.reject(
                        make(global_value("Error"), [
                          v("Injected host unavailable"),
                        ]),
                      )
                    })
                  }),
                ),
                ("get", v(() => promise(() => undef()))),
              ]),
            )
          })
          wait(() => call(f, "start", [])) |> ignore
          let original = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          let saved = @host.checked(() => {
            call(prop(f, "storage"), "getItem", [
              v("moonmoon.study.v1/local-study/r1"),
            ])
          })
          wait(() => {
            call(call(f, "get", [v("draft-variant-duplicate")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-variant")]), "value"),
              v("2"),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-variant-name")]),
              "value",
              v("Out and back"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-variant-name")]), "fire", [v("input")])
          })
          |> ignore
          let outbound = v("0,0\n0,0\n1,0\n1,1")
          let expected = combine(outbound, v("\n1,0\n0,0\n0,0"))
          @host.checked(() => {
            put(call(f, "get", [v("draft-cells")]), "value", outbound)
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-cells")]), "fire", [v("input")])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-return-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              outbound,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(f, "get", [v("draft-map-return-status")]),
                "textContent",
              ),
              make(global_value("RegExp"), [
                v("Authored straight-segment estimated distance"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(
                call(f, "get", [v("draft-map-return-preview")]),
                "textContent",
              ),
              v("5. 1,0\n6. 0,0\n7. 0,0"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-return-cancel")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-return-apply")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-return-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          let stale = @host.checked(() => {
            call(f, "get", [v("draft-map-return-apply")])
          })
          wait(() => call(stale, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              expected,
            ])
          })
          |> ignore
          wait(() => call(stale, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              expected,
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-undo")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              outbound,
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-return-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-return-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_1"), "default"),
              "deepEqual",
              [calls, sequence([])],
            )
          })
          |> ignore
          let create = prop(global_value("URL"), "createObjectURL")
          let revoke = prop(global_value("URL"), "revokeObjectURL")
          let mut blob = undef()
          @host.checked(() => {
            put(
              global_value("URL"),
              "createObjectURL",
              v((value : V) => {
                ({
                  blob = value
                  blob
                })
                |> ignore
                return v("blob:return")
              }),
            )
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", v(() => undef()))
          })
          |> ignore
          let attempted = wrap_async(() => {
            wait(() => {
              call(call(f, "get", [v("draft-export")]), "fire", [v("click")])
            })
            |> ignore
            let bytes = wait(() => call(blob, "text", []))
            let loaded = wait(() => {
              invoke(prop(prop(api_bindings, "dependency_6"), "readDraft"), [
                bytes,
              ])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "deepEqual",
                [
                  prop(
                    prop(
                      lookup(prop(prop(loaded, "draft"), "variants"), v(2)),
                      "edits",
                    ),
                    "path_cells",
                  ),
                  invoke(
                    prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                    [expected],
                  ),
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
                    lookup(prop(prop(loaded, "draft"), "variants"), v(2)),
                    "name",
                  ),
                  v("Out and back"),
                ],
              )
            })
            |> ignore
            for
              v_value in entries(
                call(prop(prop(loaded, "draft"), "variants"), "slice", [
                  v(0),
                  v(2),
                ]),
              ) {
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_1"), "default"),
                  "deepEqual",
                  [
                    prop(prop(v_value, "edits"), "path_cells"),
                    invoke(
                      prop(
                        prop(api_bindings, "dependency_7"),
                        "parseDraftCells",
                      ),
                      [original],
                    ),
                  ],
                )
              })
              |> ignore
            }
            wait(() => {
              call(call(f, "get", [v("draft-discard")]), "fire", [v("click")])
            })
            |> ignore
            @host.checked(() => {
              put(
                call(f, "get", [v("draft-file")]),
                "files",
                sequence([
                  obj([
                    ("size", prop(bytes, "length")),
                    ("text", v(() => promise(() => { return bytes }))),
                  ]),
                ]),
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-file")]), "fire", [v("change")])
            })
            |> ignore
            @host.checked(() => {
              put(call(f, "get", [v("draft-variant")]), "value", v("2"))
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-variant")]), "fire", [v("change")])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [prop(call(f, "get", [v("draft-cells")]), "value"), expected],
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-export")]), "fire", [v("click")])
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              wait(() => call(blob, "text", [])),
              bytes,
            ])
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  call(prop(f, "storage"), "getItem", [
                    v("moonmoon.study.v1/local-study/r1"),
                  ]),
                  saved,
                ],
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("run-start")]), "fire", [v("click")])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [prop(calls, "length"), v(1)],
              )
            })
            |> ignore
            call(
              prop(prop(api_bindings, "dependency_1"), "default"),
              "deepEqual",
              [
                prop(
                  prop(
                    lookup(
                      prop(
                        prop(
                          wait(() => {
                            invoke(
                              prop(
                                prop(api_bindings, "dependency_6"),
                                "readDraft",
                              ),
                              [lookup(calls, v(0))],
                            )
                          }),
                          "draft",
                        ),
                        "variants",
                      ),
                      v(2),
                    ),
                    "edits",
                  ),
                  "path_cells",
                ),
                invoke(
                  prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                  [expected],
                ),
              ],
            )
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "match",
                [
                  prop(call(f, "get", [v("run-status")]), "textContent"),
                  make(global_value("RegExp"), [
                    v("Injected host unavailable"),
                    v(""),
                  ]),
                ],
              )
            })
            |> ignore
            fallthrough
          })
          @host.checked(() => {
            put(global_value("URL"), "createObjectURL", create)
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", revoke)
          })
          |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => return @host.reject(thrown)
          }
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v(
        "return preview refuses stale variant, text, source and discard callbacks and oversized routes",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => screen(undef()))
          wait(() => call(f, "start", [])) |> ignore
          let original = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          wait(() => {
            call(call(f, "get", [v("draft-map-return-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          let variant = @host.checked(() => {
            call(f, "get", [v("draft-map-return-apply")])
          })
          @host.checked(() => {
            put(call(f, "get", [v("draft-variant")]), "value", v("1"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-variant")]), "fire", [v("change")])
          })
          |> ignore
          wait(() => call(variant, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-return-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          let edit = @host.checked(() => {
            call(f, "get", [v("draft-map-return-apply")])
          })
          @host.checked(() => {
            put(call(f, "get", [v("draft-cells")]), "value", v("unfinished"))
          })
          |> ignore
          wait(() => call(edit, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              v("unfinished"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-cells")]), "fire", [v("input")])
          })
          |> ignore
          wait(() => call(edit, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              v("unfinished"),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-cells")]),
              "value",
              call(
                call(invoke(global_value("Array"), [v(129)]), "fill", [v("0,0")]),
                "join",
                [v("\n")],
              ),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-cells")]), "fire", [v("input")])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-return-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-return-apply")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(f, "get", [v("draft-map-return-status")]),
                "textContent",
              ),
              make(global_value("RegExp"), [v("256-occurrence"), v("")]),
            ])
          })
          |> ignore
          let mut text = v("999,999\n1000,1000")
          let mut render = undef()
          @host.checked(() => {
            render = invoke(
              prop(prop(api_bindings, "dependency_7"), "bindDraftRouteMap"),
              [
                prop(f, "document"),
                obj([
                  ("readText", v(() => { return text })),
                  (
                    "writeText",
                    v((value : V) => {
                      ({
                        text = value
                        text
                      })
                      |> ignore
                      undef()
                    }),
                  ),
                ]),
              ],
            )
            render
          })
          |> ignore
          let context = obj([
            ("identity", obj([])),
            ("dossier", obj([("sources", sequence([]))])),
            ("design", obj([("environment", obj([]))])),
          ])
          @host.checked(() => invoke(render, [context])) |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-return-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(f, "get", [v("draft-map-return-status")]),
                "textContent",
              ),
              make(global_value("RegExp"), [v("distance unavailable"), v("")]),
            ])
          })
          |> ignore
          let old = @host.checked(() => {
            call(f, "get", [v("draft-map-return-apply")])
          })
          @host.checked(() => {
            invoke(render, [
              merge([obj([]), context, obj([("identity", obj([]))])]),
            ])
          })
          |> ignore
          wait(() => call(old, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              text,
              v("999,999\n1000,1000"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-return-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          let discarded = @host.checked(() => {
            call(f, "get", [v("draft-map-return-apply")])
          })
          @host.checked(() => invoke(render, [absent])) |> ignore
          wait(() => call(discarded, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              text,
              v("999,999\n1000,1000"),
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
        "decoder is bounded, sparse, non-square and rejects ambiguous or absent samples",
      ),
      v(() => {
        let design = invoke(global_value("structuredClone"), [
          prop(lookup(prop(parent.val, "alternatives"), v(0)), "design"),
        ])
        let dossier = invoke(global_value("structuredClone"), [
          prop(parent.val, "dossier"),
        ])
        let ref_value = prop(prop(design, "environment"), "terrain_source_path")
        let source = call(prop(dossier, "sources"), "find", [
          v((s : V) => v(same(prop(s, "artifact_ref"), ref_value))),
        ])
        put(
          source,
          "text",
          v("tile_id,row,col,elevation_m\nx,0,0,2\nx,1,200,3\n"),
        )
        |> ignore
        let model = invoke(
          prop(prop(api_bindings, "dependency_7"), "draftTerrain"),
          [dossier, design],
        )
        call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
          prop(prop(model, "samples"), "length"),
          v(2),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
          prop(prop(model, "bounds"), "maxRow"),
          v(1),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
          prop(prop(model, "bounds"), "maxCol"),
          v(200),
        ])
        |> ignore
        put(source, "text", combine(prop(source, "text"), v("x,0,0,4\n")))
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
          prop(
            invoke(prop(prop(api_bindings, "dependency_7"), "draftTerrain"), [
              dossier, design,
            ]),
            "reason",
          ),
          make(global_value("RegExp"), [v("Ambiguous"), v("")]),
        ])
        |> ignore
        put(source, "text", v("tile_id,row,col,elevation_m\n")) |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
          prop(
            invoke(prop(prop(api_bindings, "dependency_7"), "draftTerrain"), [
              dossier, design,
            ]),
            "available",
          ),
          v(false),
        ])
        |> ignore
        put(
          dossier,
          "sources",
          call(prop(dossier, "sources"), "filter", [
            v((s : V) => v(!same(prop(s, "artifact_ref"), ref_value))),
          ]),
        )
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
          prop(
            invoke(prop(prop(api_bindings, "dependency_7"), "draftTerrain"), [
              dossier, design,
            ]),
            "reason",
          ),
          make(global_value("RegExp"), [v("missing"), v("")]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
              [v("0,0")],
            )
          }),
          make(global_value("RegExp"), [v("2–256"), v("")]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
              [v("0,\n1,2")],
            )
          }),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
              [
                call(
                  call(invoke(global_value("Array"), [v(257)]), "fill", [
                    v("0,0"),
                  ]),
                  "join",
                  [v("\n")],
                ),
              ],
            )
          }),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_1"), "default"), "deepEqual", [
          invoke(prop(prop(api_bindings, "dependency_7"), "parseDraftCells"), [
            v("0,0\n0,0\n1,0\n0,0\n1,0"),
          ]),
          sequence([
            sequence([v(0), v(0)]),
            sequence([v(0), v(0)]),
            sequence([v(1), v(0)]),
            sequence([v(0), v(0)]),
            sequence([v(1), v(0)]),
          ]),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v(
        "real draft controls preserve ordered repeats, undo, text equivalence and stale variant callbacks",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => screen(undef()))
          wait(() => call(f, "start", [])) |> ignore
          let original = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          let old_append = @host.checked(() => {
            call(f, "get", [v("draft-map-append")])
          })
          wait(() => call(old_append, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(
                invoke(
                  prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                  [prop(call(f, "get", [v("draft-cells")]), "value")],
                ),
                "length",
              ),
              combine(
                prop(
                  invoke(
                    prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                    [original],
                  ),
                  "length",
                ),
                v(1),
              ),
            ])
          })
          |> ignore
          let appended = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          wait(() => call(old_append, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              appended,
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-undo")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-cells")]),
              "value",
              v("0,0\n0,0\n1,0\n0,0\n1,0"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-cells")]), "fire", [v("input")])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("draft-map-route")]), "value", v("2"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-earlier")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              v("0,0\n1,0\n0,0\n0,0\n1,0"),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("draft-map-route")]), "value", v("1"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-later")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              v("0,0\n0,0\n1,0\n0,0\n1,0"),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("draft-map-route")]), "value", v("1"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-remove")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              v("0,0\n1,0\n0,0\n1,0"),
            ])
          })
          |> ignore
          let stale = @host.checked(() => {
            call(f, "get", [v("draft-map-append")])
          })
          let first = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          @host.checked(() => {
            put(call(f, "get", [v("draft-variant")]), "value", v("1"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-variant")]), "fire", [v("change")])
          })
          |> ignore
          wait(() => call(stale, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("draft-variant")]), "value", v("0"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-variant")]), "fire", [v("change")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              first,
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("draft-cells")]), "value", v("0,\n1,0"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-cells")]), "fire", [v("input")])
          })
          |> ignore
          wait(() => call(stale, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              v("0,\n1,0"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-undo")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              first,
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
        "keyboard sample append and actual export/discard/reopen preserve exact v1 and v2 drafts",
      ),
      v(() => {
        promise(() => {
          let create = prop(global_value("URL"), "createObjectURL")
          let revoke = prop(global_value("URL"), "revokeObjectURL")
          let mut blob = undef()
          @host.checked(() => {
            put(
              global_value("URL"),
              "createObjectURL",
              v((b : V) => {
                ({
                  blob = b
                  blob
                })
                |> ignore
                return v("blob:draft-test")
              }),
            )
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", v(() => undef()))
          })
          |> ignore
          let attempted = wrap_async(() => {
            for version in entries(sequence([v(1), v(2)])) {
              let f = @host.checked(() => screen(undef()))
              wait(() => call(f, "start", [])) |> ignore
              let saved = @host.checked(() => {
                call(prop(f, "storage"), "getItem", [
                  v("moonmoon.study.v1/local-study/r1"),
                ])
              })
              if truthy(v(same(version, v(1)))) {
                wait(() => {
                  call(call(f, "get", [v("draft-discard")]), "fire", [
                    v("click"),
                  ])
                })
                |> ignore
                let draft = @host.checked(() => {
                  invoke(
                    prop(prop(api_bindings, "dependency_6"), "forkMission"),
                    [parent.val, v("q11-a"), obj([("version", v(1))])],
                  )
                })
                @host.checked(() => {
                  put(
                    prop(draft, "edits"),
                    "assumption_note",
                    v("Frozen route edit, digital only"),
                  )
                })
                |> ignore
                let text = wait(() => {
                  invoke(
                    prop(prop(api_bindings, "dependency_6"), "exportDraft"),
                    [draft],
                  )
                })
                @host.checked(() => {
                  put(
                    call(f, "get", [v("draft-file")]),
                    "files",
                    sequence([
                      obj([
                        ("size", prop(text, "length")),
                        ("text", v(() => promise(() => { return text }))),
                      ]),
                    ]),
                  )
                })
                |> ignore
                wait(() => {
                  call(call(f, "get", [v("draft-file")]), "fire", [v("change")])
                })
                |> ignore
              }
              let canvas = @host.checked(() => {
                call(
                  prop(call(f, "get", [v("draft-map")]), "children"),
                  "find",
                  [v((n : V) => v(same(prop(n, "tagName"), v("svg"))))],
                )
              })
              let dot = @host.checked(() => {
                call(prop(canvas, "children"), "find", [
                  v((n : V) => v(same(prop(n, "tagName"), v("circle")))),
                ])
              })
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_1"), "default"),
                  "equal",
                  [prop(prop(dot, "attributes"), "role"), v("button")],
                )
              })
              |> ignore
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_1"), "default"),
                  "equal",
                  [prop(prop(dot, "attributes"), "tabindex"), v("0")],
                )
              })
              |> ignore
              let before = @host.checked(() => {
                invoke(
                  prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                  [prop(call(f, "get", [v("draft-cells")]), "value")],
                )
              })
              wait(() => {
                call(dot, "fire", [v("keydown"), obj([("key", v("Enter"))])])
              })
              |> ignore
              let cells = @host.checked(() => {
                invoke(
                  prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                  [prop(call(f, "get", [v("draft-cells")]), "value")],
                )
              })
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_1"), "default"),
                  "equal",
                  [prop(cells, "length"), combine(prop(before, "length"), v(1))],
                )
              })
              |> ignore
              wait(() => {
                call(dot, "fire", [v("keydown"), obj([("key", v(" "))])])
              })
              |> ignore
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_1"), "default"),
                  "deepEqual",
                  [
                    invoke(
                      prop(
                        prop(api_bindings, "dependency_7"),
                        "parseDraftCells",
                      ),
                      [prop(call(f, "get", [v("draft-cells")]), "value")],
                    ),
                    cells,
                  ],
                )
              })
              |> ignore
              wait(() => {
                call(call(f, "get", [v("draft-export")]), "fire", [v("click")])
              })
              |> ignore
              let bytes = wait(() => call(blob, "text", []))
              let loaded = wait(() => {
                invoke(prop(prop(api_bindings, "dependency_6"), "readDraft"), [
                  bytes,
                ])
              })
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_1"), "default"),
                  "deepEqual",
                  [
                    if truthy(v(same(version, v(1)))) {
                      prop(prop(prop(loaded, "draft"), "edits"), "path_cells")
                    } else {
                      prop(
                        prop(
                          lookup(prop(prop(loaded, "draft"), "variants"), v(0)),
                          "edits",
                        ),
                        "path_cells",
                      )
                    },
                    cells,
                  ],
                )
              })
              |> ignore
              wait(() => {
                call(call(f, "get", [v("draft-discard")]), "fire", [v("click")])
              })
              |> ignore
              wait(() => call(dot, "fire", [v("click")])) |> ignore
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_1"), "default"),
                  "equal",
                  [prop(call(f, "get", [v("draft-cells")]), "value"), v("")],
                )
              })
              |> ignore
              @host.checked(() => {
                put(
                  call(f, "get", [v("draft-file")]),
                  "files",
                  sequence([
                    obj([
                      ("size", prop(bytes, "length")),
                      ("text", v(() => promise(() => { return bytes }))),
                    ]),
                  ]),
                )
              })
              |> ignore
              wait(() => {
                call(call(f, "get", [v("draft-file")]), "fire", [v("change")])
              })
              |> ignore
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_1"), "default"),
                  "deepEqual",
                  [
                    invoke(
                      prop(
                        prop(api_bindings, "dependency_7"),
                        "parseDraftCells",
                      ),
                      [prop(call(f, "get", [v("draft-cells")]), "value")],
                    ),
                    cells,
                  ],
                )
              })
              |> ignore
              wait(() => {
                call(call(f, "get", [v("draft-export")]), "fire", [v("click")])
              })
              |> ignore
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [wait(() => call(blob, "text", [])), bytes],
              )
              |> ignore
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_1"), "default"),
                  "equal",
                  [
                    call(prop(f, "storage"), "getItem", [
                      v("moonmoon.study.v1/local-study/r1"),
                    ]),
                    saved,
                  ],
                )
              })
              |> ignore
            }
            fallthrough
          })
          @host.checked(() => {
            put(global_value("URL"), "createObjectURL", create)
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", revoke)
          })
          |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => return @host.reject(thrown)
          }
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v(
        "text bounds, unavailable terrain and late robot imports keep authoritative edits",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => screen(undef()))
          wait(() => call(f, "start", [])) |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("draft-cells")]), "value", v("0,0\n1,0"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-cells")]), "fire", [v("input")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-remove")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-cells")]),
              "value",
              call(
                call(invoke(global_value("Array"), [v(256)]), "fill", [v("0,0")]),
                "join",
                [v("\n")],
              ),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-cells")]), "fire", [v("input")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-append")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          let full = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          wait(() => {
            call(call(f, "get", [v("draft-map-append")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              full,
            ])
          })
          |> ignore
          let robot = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
              make(global_value("URL"), [
                v("./fixtures/moonrobo-simulation-input.json"),
                prop(prop(api_bindings, "meta"), "url"),
              ]),
              v("utf8"),
            ])
          })
          let mut finish = undef()
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-robot")]),
              "files",
              sequence([
                obj([
                  ("size", prop(robot, "length")),
                  (
                    "text",
                    v(() => {
                      make(global_value("Promise"), [
                        v((resolve : V) => {
                          ({
                            finish = resolve
                            finish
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
            call(call(f, "get", [v("draft-robot")]), "fire", [v("change")])
          })
          @host.checked(() => {
            put(call(f, "get", [v("draft-cells")]), "value", v("0,0\n1,0"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-cells")]), "fire", [v("input")])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-append")]), "fire", [v("click")])
          })
          |> ignore
          let latest = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          @host.checked(() => invoke(finish, [robot])) |> ignore
          wait(() => pending) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(f, "get", [v("draft-status")]), "textContent"),
              make(global_value("RegExp"), [v("Inputs changed"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              latest,
            ])
          })
          |> ignore
          let dossier = @host.checked(() => {
            invoke(global_value("structuredClone"), [
              prop(parent.val, "dossier"),
            ])
          })
          let design = prop(
            lookup(prop(parent.val, "alternatives"), v(0)),
            "design",
          )
          @host.checked(() => {
            call(prop(dossier, "sources"), "push", [
              call(prop(dossier, "sources"), "find", [
                v((s : V) => {
                  v(
                    same(
                      prop(s, "artifact_ref"),
                      prop(prop(design, "environment"), "terrain_source_path"),
                    ),
                  )
                }),
              ]),
            ])
          })
          |> ignore
          let mut text = v("0,0\n1,0\n0,0")
          let context = obj([
            ("dossier", dossier),
            ("design", design),
            ("identity", obj([])),
          ])
          let mut render = undef()
          @host.checked(() => {
            render = invoke(
              prop(prop(api_bindings, "dependency_7"), "bindDraftRouteMap"),
              [
                prop(f, "document"),
                obj([
                  ("readText", v(() => { return text })),
                  (
                    "writeText",
                    v((value : V) => {
                      ({
                        text = value
                        text
                      })
                      |> ignore
                      invoke(render, [context]) |> ignore
                      undef()
                    }),
                  ),
                ]),
              ],
            )
            render
          })
          |> ignore
          @host.checked(() => invoke(render, [context])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "ok", [
              call(prop(call(f, "get", [v("draft-map")]), "children"), "some", [
                v((n : V) => {
                  call(
                    make(global_value("RegExp"), [
                      v("unavailable.*ambiguous"),
                      v(""),
                    ]),
                    "test",
                    [prop(n, "textContent")],
                  )
                }),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("draft-map-route")]), "value", v("1"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-remove")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              text,
              v("0,0\n0,0"),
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
        "edited route exports/reopens then explicitly runs through actual retained native host and reopens",
      ),
      obj([
        (
          "skip",
          v(
            !truthy(
              prop(prop(global_value("process"), "env"), "MOONMOON_NATIVE_CLI"),
            ),
          ),
        ),
      ]),
      v(() => {
        promise(() => {
          let directory = {
            let condition = prop(
              prop(global_value("process"), "env"),
              "MOONMOON_ROUTE_JOURNEY_DIR",
            )
            if truthy(condition) {
              condition
            } else {
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_2"), "mkdtemp"), [
                  invoke(prop(prop(api_bindings, "dependency_3"), "join"), [
                    invoke(prop(prop(api_bindings, "dependency_4"), "tmpdir"), []),
                    v("moon-route-draft-"),
                  ]),
                ])
              })
            }
          }
          wait(() => {
            invoke(prop(prop(api_bindings, "dependency_2"), "mkdir"), [
              invoke(prop(prop(api_bindings, "dependency_3"), "join"), [
                directory,
                v("static"),
              ]),
              obj([("recursive", v(true))]),
            ])
          })
          |> ignore
          wait(() => {
            invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
              invoke(prop(prop(api_bindings, "dependency_3"), "join"), [
                directory,
                v("static/index.html"),
              ]),
              v("<title>Native route fixture</title>"),
            ])
          })
          |> ignore
          let attempt = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_2"), "mkdtemp"), [
              invoke(prop(prop(api_bindings, "dependency_3"), "join"), [
                directory,
                v("attempt-"),
              ]),
            ])
          })
          let host = wait(() => {
            invoke(
              prop(prop(api_bindings, "dependency_8"), "createMissionHost"),
              [
                obj([
                  (
                    "cliPath",
                    prop(
                      prop(global_value("process"), "env"),
                      "MOONMOON_NATIVE_CLI",
                    ),
                  ),
                  (
                    "root",
                    invoke(prop(prop(api_bindings, "dependency_3"), "join"), [
                      attempt,
                      v("runs"),
                    ]),
                  ),
                  (
                    "staticRoot",
                    invoke(prop(prop(api_bindings, "dependency_3"), "join"), [
                      directory,
                      v("static"),
                    ]),
                  ),
                  ("port", v(0)),
                ]),
              ],
            )
          })
          let client = @host.checked(() => {
            make(prop(prop(api_bindings, "dependency_9"), "MissionRunClient"), [
              v((url : V, options : V) => {
                invoke(global_value("fetch"), [
                  combine(prop(host, "origin"), url),
                  options,
                ])
              }),
            ])
          })
          let f = @host.checked(() => screen(client))
          let create = prop(global_value("URL"), "createObjectURL")
          let revoke = prop(global_value("URL"), "revokeObjectURL")
          let mut blob = undef()
          @host.checked(() => {
            put(
              global_value("URL"),
              "createObjectURL",
              v((b : V) => {
                ({
                  blob = b
                  blob
                })
                |> ignore
                return v("blob:native-route")
              }),
            )
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", v(() => undef()))
          })
          |> ignore
          let attempted = wrap_async(() => {
            wait(() => call(f, "start", [])) |> ignore
            let saved = @host.checked(() => {
              call(prop(f, "storage"), "getItem", [
                v("moonmoon.study.v1/local-study/r1"),
              ])
            })
            @host.checked(() => {
              put(
                call(f, "get", [v("draft-revision")]),
                "value",
                v("route-editor-r45"),
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-revision")]), "fire", [v("input")])
            })
            |> ignore
            @host.checked(() => {
              put(call(f, "get", [v("draft-map-sample")]), "value", v("0"))
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-map-append")]), "fire", [v("click")])
            })
            |> ignore
            let cells = @host.checked(() => {
              invoke(
                prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                [prop(call(f, "get", [v("draft-cells")]), "value")],
              )
            })
            wait(() => {
              call(call(f, "get", [v("draft-export")]), "fire", [v("click")])
            })
            |> ignore
            let bytes = wait(() => call(blob, "text", []))
            wait(() => {
              call(call(f, "get", [v("draft-discard")]), "fire", [v("click")])
            })
            |> ignore
            @host.checked(() => {
              put(
                call(f, "get", [v("draft-file")]),
                "files",
                sequence([
                  obj([
                    ("size", prop(bytes, "length")),
                    ("text", v(() => promise(() => { return bytes }))),
                  ]),
                ]),
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-file")]), "fire", [v("change")])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "deepEqual",
                [
                  invoke(
                    prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                    [prop(call(f, "get", [v("draft-cells")]), "value")],
                  ),
                  cells,
                ],
              )
            })
            |> ignore
            call(
              prop(prop(api_bindings, "dependency_1"), "default"),
              "deepEqual",
              [wait(() => call(client, "list", [])), sequence([])],
            )
            |> ignore
            wait(() => {
              call(call(f, "get", [v("run-start")]), "fire", [v("click")])
            })
            |> ignore
            let end = @host.checked(() => {
              combine(call(global_value("Date"), "now", []), v(60000))
            })
            let mut run = undef()
            while truthy(
                    v(
                      number(call(global_value("Date"), "now", [])) <
                      number(end),
                    ),
                  ) {
              let runs = wait(() => call(client, "list", []))
              @host.checked(() => {
                run = lookup(runs, v(0))
                run
              })
              |> ignore
              if truthy(
                  @host.checked(() => {
                    then_value(run, () => {
                      call(
                        sequence([v("completed"), v("failed")]),
                        "includes",
                        [prop(run, "state")],
                      )
                    })
                  }),
                ) {
                break
              }
              wait(() => {
                make(global_value("Promise"), [
                  v((resolve : V) => {
                    invoke(global_value("setTimeout"), [resolve, v(25)])
                  }),
                ])
              })
              |> ignore
            }
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [prop(run, "state"), v("completed")],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [prop(run, "native_exit_observed"), v(true)],
              )
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              wait(() => call(client, "draft", [prop(run, "run_id")])),
              bytes,
            ])
            |> ignore
            let result_text = wait(() => {
              call(client, "result", [prop(run, "run_id")])
            })
            let result_value = wait(() => {
              invoke(prop(prop(api_bindings, "dependency_5"), "readStudy"), [
                result_text,
              ])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "deepEqual",
                [
                  prop(
                    prop(
                      prop(
                        lookup(prop(result_value, "alternatives"), v(1)),
                        "design",
                      ),
                      "environment",
                    ),
                    "path_cells",
                  ),
                  cells,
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
                      lookup(prop(result_value, "alternatives"), v(1)),
                      "result",
                    ),
                    "result",
                  ),
                  v("rejected"),
                ],
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("run-open")]), "fire", [v("click")])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  prop(call(f, "get", [v("revision")]), "value"),
                  v("route-editor-r45"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  call(prop(f, "storage"), "getItem", [
                    v("moonmoon.study.v1/local-study/r1"),
                  ]),
                  saved,
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [prop(call(f, "get", [v("reviewer")]), "value"), v("")],
              )
            })
            |> ignore
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
                invoke(prop(prop(api_bindings, "dependency_3"), "join"), [
                  directory,
                  v("edited-export.json"),
                ]),
                bytes,
              ])
            })
            |> ignore
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
                invoke(prop(prop(api_bindings, "dependency_3"), "join"), [
                  directory,
                  v("native-result.json"),
                ]),
                result_text,
              ])
            })
            |> ignore
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
                invoke(prop(prop(api_bindings, "dependency_3"), "join"), [
                  directory,
                  v("PROOF.json"),
                ]),
                call(global_value("JSON"), "stringify", [
                  obj([
                    ("actual_route_controls", v(true)),
                    ("exact_export_reopen", v(true)),
                    ("explicit_native_host_run", v(true)),
                    ("parent_review_preserved", v(true)),
                    ("result_reopened", v(true)),
                    ("native_rejected_disconnected_route", v(true)),
                    ("run_id", prop(run, "run_id")),
                    (
                      "draft_digest",
                      prop(
                        call(global_value("JSON"), "parse", [bytes]),
                        "draft_digest",
                      ),
                    ),
                    (
                      "dossier_digest",
                      prop(prop(result_value, "envelope"), "dossier_digest"),
                    ),
                    ("cells", cells),
                  ]),
                  absent,
                  v(2),
                ]),
              ])
            })
            |> ignore
            fallthrough
          })
          @host.checked(() => {
            put(global_value("URL"), "createObjectURL", create)
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", revoke)
          })
          |> ignore
          wait(() => call(host, "close", [])) |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => return @host.reject(thrown)
          }
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v(
        "route CSV stages review, replaces/appends ordered occurrences, undoes, and round trips the real draft",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => screen(undef()))
          wait(() => call(f, "start", [])) |> ignore
          let original = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          let saved = @host.checked(() => {
            call(prop(f, "storage"), "getItem", [
              v("moonmoon.study.v1/local-study/r1"),
            ])
          })
          let csv = v("﻿row,column\r\n0,0\r\n1,0\r\n0,0\r\n999,999\r\n")
          let stage = v((value : V) => {
            promise(() => {
              @host.checked(() => {
                put(
                  call(f, "get", [v("draft-map-csv-file")]),
                  "files",
                  sequence([
                    obj([
                      ("size", prop(value, "length")),
                      ("text", v(() => promise(() => { return value }))),
                    ]),
                  ]),
                )
              })
              |> ignore
              wait(() => {
                call(call(f, "get", [v("draft-map-csv-file")]), "fire", [
                  v("change"),
                ])
              })
              |> ignore
              undef()
            })
          })
          wait(() => invoke(stage, [csv])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(f, "get", [v("draft-map-csv-status")]), "textContent"),
              make(global_value("RegExp"), [v("4 imported occurrences"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(f, "get", [v("draft-map-csv-status")]), "textContent"),
              make(global_value("RegExp"), [
                v("lack an exact frozen terrain sample"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(f, "get", [v("draft-map-csv-preview")]), "textContent"),
              make(global_value("RegExp"), [v("4\\. 999,999"), v("")]),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-csv-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          let replacement = v("0,0\n1,0\n0,0\n999,999")
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              replacement,
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-undo")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
            ])
          })
          |> ignore
          wait(() => invoke(stage, [csv])) |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("draft-map-csv-mode")]), "value", v("append"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-csv-mode")]), "fire", [
              v("change"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-csv-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              combine(combine(original, v("\n")), replacement),
            ])
          })
          |> ignore
          let combined = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          let create = prop(global_value("URL"), "createObjectURL")
          let revoke = prop(global_value("URL"), "revokeObjectURL")
          let mut blob = undef()
          @host.checked(() => {
            put(
              global_value("URL"),
              "createObjectURL",
              v((value : V) => {
                ({
                  blob = value
                  blob
                })
                |> ignore
                return v("blob:route-csv")
              }),
            )
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", v(() => undef()))
          })
          |> ignore
          let attempted = wrap_async(() => {
            wait(() => {
              call(call(f, "get", [v("draft-map-csv-export")]), "fire", [
                v("click"),
              ])
            })
            |> ignore
            let exported = wait(() => call(blob, "text", []))
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  exported,
                  combine(combine(v("row,column\n"), combined), v("\n")),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  prop(call(prop(f, "downloads"), "at", [v(-1.0)]), "download"),
                  v("moonmoon-draft-route.csv"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              put(call(f, "get", [v("draft-variant")]), "value", v("1"))
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-variant")]), "fire", [v("change")])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [prop(call(f, "get", [v("draft-cells")]), "value"), original],
              )
            })
            |> ignore
            wait(() => invoke(stage, [exported])) |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-map-csv-apply")]), "fire", [
                v("click"),
              ])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [prop(call(f, "get", [v("draft-cells")]), "value"), combined],
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-export")]), "fire", [v("click")])
            })
            |> ignore
            let full = wait(() => call(blob, "text", []))
            let loaded = wait(() => {
              invoke(prop(prop(api_bindings, "dependency_6"), "readDraft"), [
                full,
              ])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "deepEqual",
                [
                  prop(
                    prop(
                      lookup(prop(prop(loaded, "draft"), "variants"), v(0)),
                      "edits",
                    ),
                    "path_cells",
                  ),
                  invoke(
                    prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                    [combined],
                  ),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "deepEqual",
                [
                  prop(
                    prop(
                      lookup(prop(prop(loaded, "draft"), "variants"), v(1)),
                      "edits",
                    ),
                    "path_cells",
                  ),
                  invoke(
                    prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                    [combined],
                  ),
                ],
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-discard")]), "fire", [v("click")])
            })
            |> ignore
            @host.checked(() => {
              put(
                call(f, "get", [v("draft-file")]),
                "files",
                sequence([
                  obj([
                    ("size", prop(full, "length")),
                    ("text", v(() => promise(() => { return full }))),
                  ]),
                ]),
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-file")]), "fire", [v("change")])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [prop(call(f, "get", [v("draft-cells")]), "value"), combined],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  call(prop(f, "storage"), "getItem", [
                    v("moonmoon.study.v1/local-study/r1"),
                  ]),
                  saved,
                ],
              )
            })
            |> ignore
            fallthrough
          })
          @host.checked(() => {
            put(global_value("URL"), "createObjectURL", create)
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", revoke)
          })
          |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => return @host.reject(thrown)
          }
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v(
        "route CSV handles append limits, invalid current text repair, stale selection and competing reads",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => screen(undef()))
          wait(() => call(f, "start", [])) |> ignore
          let stage = v((value : V) => {
            promise(() => {
              @host.checked(() => {
                put(
                  call(f, "get", [v("draft-map-csv-file")]),
                  "files",
                  sequence([
                    obj([
                      ("size", prop(value, "length")),
                      ("text", v(() => promise(() => { return value }))),
                    ]),
                  ]),
                )
              })
              |> ignore
              wait(() => {
                call(call(f, "get", [v("draft-map-csv-file")]), "fire", [
                  v("change"),
                ])
              })
              |> ignore
              undef()
            })
          })
          let csv = v("row,column\n0,0\n0,0\n")
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-cells")]),
              "value",
              call(
                call(invoke(global_value("Array"), [v(256)]), "fill", [v("0,0")]),
                "join",
                [v("\n")],
              ),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-cells")]), "fire", [v("input")])
          })
          |> ignore
          wait(() => invoke(stage, [csv])) |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("draft-map-csv-mode")]), "value", v("append"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-csv-mode")]), "fire", [
              v("change"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-csv-apply")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-csv-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(
                invoke(
                  prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                  [prop(call(f, "get", [v("draft-cells")]), "value")],
                ),
                "length",
              ),
              v(256),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("draft-cells")]), "value", v("unfinished"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-cells")]), "fire", [v("input")])
          })
          |> ignore
          wait(() => invoke(stage, [csv])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-csv-export")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("draft-map-csv-mode")]), "value", v("append"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-csv-mode")]), "fire", [
              v("change"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-csv-apply")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-csv-mode")]),
              "value",
              v("replace"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-csv-mode")]), "fire", [
              v("change"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-csv-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              v("0,0\n0,0"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-undo")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              v("unfinished"),
            ])
          })
          |> ignore
          wait(() => invoke(stage, [csv])) |> ignore
          let stale_apply = @host.checked(() => {
            call(f, "get", [v("draft-map-csv-apply")])
          })
          @host.checked(() => {
            put(call(f, "get", [v("draft-variant")]), "value", v("1"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-variant")]), "fire", [v("change")])
          })
          |> ignore
          let original = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          wait(() => call(stale_apply, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
            ])
          })
          |> ignore
          let mut finish = undef()
          let input = @host.checked(() => {
            call(f, "get", [v("draft-map-csv-file")])
          })
          @host.checked(() => {
            put(
              input,
              "files",
              sequence([
                obj([
                  ("size", v(20)),
                  (
                    "text",
                    v(() => {
                      make(global_value("Promise"), [
                        v((resolve : V) => {
                          ({
                            finish = resolve
                            finish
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
          let pending = @host.checked(() => call(input, "fire", [v("change")]))
          wait(() => invoke(stage, [csv])) |> ignore
          @host.checked(() => invoke(finish, [v("row,column\n2,2\n3,3")]))
          |> ignore
          wait(() => pending) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(f, "get", [v("draft-map-csv-preview")]), "textContent"),
              make(global_value("RegExp"), [v("1\\. 0,0"), v("")]),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-csv-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              v("0,0\n0,0"),
            ])
          })
          |> ignore
          let later = @host.checked(() => {
            call(f, "get", [v("draft-map-csv-file")])
          })
          @host.checked(() => {
            put(
              later,
              "files",
              sequence([
                obj([
                  ("size", v(20)),
                  (
                    "text",
                    v(() => {
                      make(global_value("Promise"), [
                        v((resolve : V) => {
                          ({
                            finish = resolve
                            finish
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
          let delayed = @host.checked(() => call(later, "fire", [v("change")]))
          @host.checked(() => {
            put(call(f, "get", [v("draft-cells")]), "value", v("4,4\n5,5"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-cells")]), "fire", [v("input")])
          })
          |> ignore
          @host.checked(() => invoke(finish, [csv])) |> ignore
          wait(() => delayed) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              v("4,4\n5,5"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-csv-apply")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          for
            bad in entries(
              sequence([
                v("column,row\n0,0\n1,1"),
                v("row,column\n-1,0\n1,1"),
                v("row,column\n0,0,2\n1,1"),
                v("row,column\n0,0"),
                v("row,column\n0,0\n1000001,0"),
              ]),
            ) {
            wait(() => invoke(stage, [bad])) |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  prop(call(f, "get", [v("draft-map-csv-apply")]), "disabled"),
                  v(true),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "match",
                [
                  prop(
                    call(f, "get", [v("draft-map-csv-status")]),
                    "textContent",
                  ),
                  make(global_value("RegExp"), [v("CSV not staged"), v("")]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  prop(call(f, "get", [v("draft-cells")]), "value"),
                  v("4,4\n5,5"),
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
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v(
        "route CSV works with v1 drafts and stages unknown coverage without manufacturing samples",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => screen(undef()))
          wait(() => call(f, "start", [])) |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-discard")]), "fire", [v("click")])
          })
          |> ignore
          let draft = @host.checked(() => {
            invoke(prop(prop(api_bindings, "dependency_6"), "forkMission"), [
              parent.val,
              v("q11-a"),
              obj([("version", v(1))]),
            ])
          })
          @host.checked(() => {
            put(
              prop(draft, "edits"),
              "assumption_note",
              v("CSV index exchange only"),
            )
          })
          |> ignore
          let bytes = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_6"), "exportDraft"), [
              draft,
            ])
          })
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-file")]),
              "files",
              sequence([
                obj([
                  ("size", prop(bytes, "length")),
                  ("text", v(() => promise(() => { return bytes }))),
                ]),
              ]),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-file")]), "fire", [v("change")])
          })
          |> ignore
          let csv = v("row,column\n1000000,0\n0,1000000\n")
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-csv-file")]),
              "files",
              sequence([
                obj([
                  ("size", prop(csv, "length")),
                  ("text", v(() => promise(() => { return csv }))),
                ]),
              ]),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-csv-file")]), "fire", [
              v("change"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(f, "get", [v("draft-map-csv-status")]), "textContent"),
              make(global_value("RegExp"), [
                v("2 imported occurrences lack"),
                v(""),
              ]),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-csv-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              v("1000000,0\n0,1000000"),
            ])
          })
          |> ignore
          let create = prop(global_value("URL"), "createObjectURL")
          let revoke = prop(global_value("URL"), "revokeObjectURL")
          let mut blob = undef()
          @host.checked(() => {
            put(
              global_value("URL"),
              "createObjectURL",
              v((b : V) => {
                ({
                  blob = b
                  blob
                })
                |> ignore
                return v("blob:csv-v1")
              }),
            )
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", v(() => undef()))
          })
          |> ignore
          let attempted = wrap_async(() => {
            wait(() => {
              call(call(f, "get", [v("draft-export")]), "fire", [v("click")])
            })
            |> ignore
            let result_value = {
              let pending_item = invoke(
                prop(prop(api_bindings, "dependency_6"), "readDraft"),
                [wait(() => call(blob, "text", []))],
              )
              wait(() => pending_item)
            }
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "deepEqual",
                [
                  prop(prop(prop(result_value, "draft"), "edits"), "path_cells"),
                  sequence([
                    sequence([v(1000000), v(0)]),
                    sequence([v(0), v(1000000)]),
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
                  prop(prop(result_value, "draft"), "contract_id"),
                  v("moonmoon.mission-draft.v1"),
                ],
              )
            })
            |> ignore
            fallthrough
          })
          @host.checked(() => {
            put(global_value("URL"), "createObjectURL", create)
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", revoke)
          })
          |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => return @host.reject(thrown)
          }
          let mut text = v("0,0\n1,0")
          let mut render = undef()
          let context = obj([
            ("identity", obj([])),
            ("dossier", obj([("sources", sequence([]))])),
            (
              "design",
              prop(lookup(prop(parent.val, "alternatives"), v(0)), "design"),
            ),
          ])
          @host.checked(() => {
            render = invoke(
              prop(prop(api_bindings, "dependency_7"), "bindDraftRouteMap"),
              [
                prop(f, "document"),
                obj([
                  ("readText", v(() => { return text })),
                  (
                    "writeText",
                    v((value : V) => {
                      ({
                        text = value
                        text
                      })
                      |> ignore
                      invoke(render, [context]) |> ignore
                      undef()
                    }),
                  ),
                ]),
              ],
            )
            render
          })
          |> ignore
          @host.checked(() => invoke(render, [context])) |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-csv-file")]),
              "files",
              sequence([
                obj([
                  ("size", prop(csv, "length")),
                  ("text", v(() => promise(() => { return csv }))),
                ]),
              ]),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-csv-file")]), "fire", [
              v("change"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(f, "get", [v("draft-map-csv-status")]), "textContent"),
              make(global_value("RegExp"), [v("coverage unknown"), v("")]),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-csv-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              text,
              v("1000000,0\n0,1000000"),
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
        "detour stages, cancels, applies, undoes and exports through the real mission authoring controls",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => screen(undef()))
          wait(() => call(f, "start", [])) |> ignore
          let original = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          let saved = @host.checked(() => {
            call(prop(f, "storage"), "getItem", [
              v("moonmoon.study.v1/local-study/r1"),
            ])
          })
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-detour-avoid")]),
              "value",
              v("1,3"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(f, "get", [v("draft-map-detour-preview")]),
                "textContent",
              ),
              make(global_value("RegExp"), [v("0,2"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(f, "get", [v("draft-map-detour-status")]),
                "textContent",
              ),
              make(global_value("RegExp"), [v("unvalidated geometric"), v("")]),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-cancel")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-detour-apply")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          let old_apply = @host.checked(() => {
            call(f, "get", [v("draft-map-detour-apply")])
          })
          wait(() => call(old_apply, "fire", [v("click")])) |> ignore
          let detour = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_1"), "default"),
              "notEqual",
              [detour, original],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "ok", [
              v(
                !truthy(
                  call(call(detour, "split", [v("\n")]), "includes", [v("1,3")]),
                ),
              ),
            ])
          })
          |> ignore
          wait(() => call(old_apply, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              detour,
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-undo")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-detour-avoid")]),
              "value",
              v("1,3"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          let create = prop(global_value("URL"), "createObjectURL")
          let revoke = prop(global_value("URL"), "revokeObjectURL")
          let mut blob = undef()
          @host.checked(() => {
            put(
              global_value("URL"),
              "createObjectURL",
              v((value : V) => {
                ({
                  blob = value
                  blob
                })
                |> ignore
                return v("blob:detour")
              }),
            )
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", v(() => undef()))
          })
          |> ignore
          let attempted = wrap_async(() => {
            wait(() => {
              call(call(f, "get", [v("draft-export")]), "fire", [v("click")])
            })
            |> ignore
            let bytes = wait(() => call(blob, "text", []))
            let loaded = wait(() => {
              invoke(prop(prop(api_bindings, "dependency_6"), "readDraft"), [
                bytes,
              ])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "deepEqual",
                [
                  prop(
                    prop(
                      lookup(prop(prop(loaded, "draft"), "variants"), v(0)),
                      "edits",
                    ),
                    "path_cells",
                  ),
                  invoke(
                    prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                    [detour],
                  ),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "deepEqual",
                [
                  prop(
                    prop(
                      lookup(prop(prop(loaded, "draft"), "variants"), v(1)),
                      "edits",
                    ),
                    "path_cells",
                  ),
                  invoke(
                    prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                    [original],
                  ),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  prop(prop(loaded, "draft"), "physical_execution_allowed"),
                  v(false),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [prop(prop(loaded, "draft"), "review_required"), v(true)],
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-discard")]), "fire", [v("click")])
            })
            |> ignore
            @host.checked(() => {
              put(
                call(f, "get", [v("draft-file")]),
                "files",
                sequence([
                  obj([
                    ("size", prop(bytes, "length")),
                    ("text", v(() => promise(() => { return bytes }))),
                  ]),
                ]),
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-file")]), "fire", [v("change")])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [prop(call(f, "get", [v("draft-cells")]), "value"), detour],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  call(prop(f, "storage"), "getItem", [
                    v("moonmoon.study.v1/local-study/r1"),
                  ]),
                  saved,
                ],
              )
            })
            |> ignore
            fallthrough
          })
          @host.checked(() => {
            put(global_value("URL"), "createObjectURL", create)
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", revoke)
          })
          |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => return @host.reject(thrown)
          }
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v(
        "detour refuses stale previews after inputs, variant, route and source context change",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => screen(undef()))
          wait(() => call(f, "start", [])) |> ignore
          let original = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          let stage = v(() => {
            promise(() => {
              @host.checked(() => {
                put(
                  call(f, "get", [v("draft-map-detour-avoid")]),
                  "value",
                  v("1,3"),
                )
              })
              |> ignore
              wait(() => {
                call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
                  v("click"),
                ])
              })
              |> ignore
              undef()
            })
          })
          wait(() => invoke(stage, [])) |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-detour-avoid")]),
              "value",
              v("2,3"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(f, "get", [v("draft-map-detour-status")]),
                "textContent",
              ),
              make(global_value("RegExp"), [v("preview again"), v("")]),
            ])
          })
          |> ignore
          wait(() => invoke(stage, [])) |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("draft-map-detour-from")]), "value", v("2"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-from")]), "fire", [
              v("change"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-detour-apply")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("draft-map-detour-from")]), "value", v("0"))
          })
          |> ignore
          wait(() => invoke(stage, [])) |> ignore
          let stale_variant = @host.checked(() => {
            call(f, "get", [v("draft-map-detour-apply")])
          })
          @host.checked(() => {
            put(call(f, "get", [v("draft-variant")]), "value", v("1"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-variant")]), "fire", [v("change")])
          })
          |> ignore
          wait(() => call(stale_variant, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
            ])
          })
          |> ignore
          wait(() => invoke(stage, [])) |> ignore
          let stale_route = @host.checked(() => {
            call(f, "get", [v("draft-map-detour-apply")])
          })
          @host.checked(() => {
            put(call(f, "get", [v("draft-cells")]), "value", v("0,0\n0,1"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-cells")]), "fire", [v("input")])
          })
          |> ignore
          wait(() => call(stale_route, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              v("0,0\n0,1"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-detour-apply")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          let mut text = original
          let mut render = undef()
          @host.checked(() => {
            render = invoke(
              prop(prop(api_bindings, "dependency_7"), "bindDraftRouteMap"),
              [
                prop(f, "document"),
                obj([
                  ("readText", v(() => { return text })),
                  (
                    "writeText",
                    v((value : V) => {
                      ({
                        text = value
                        text
                      })
                      |> ignore
                      undef()
                    }),
                  ),
                ]),
              ],
            )
            render
          })
          |> ignore
          let context = obj([
            ("dossier", prop(parent.val, "dossier")),
            (
              "design",
              prop(lookup(prop(parent.val, "alternatives"), v(0)), "design"),
            ),
            ("identity", obj([])),
          ])
          @host.checked(() => invoke(render, [context])) |> ignore
          wait(() => invoke(stage, [])) |> ignore
          let old_source = @host.checked(() => {
            call(f, "get", [v("draft-map-detour-apply")])
          })
          @host.checked(() => {
            invoke(render, [
              merge([
                obj([]),
                context,
                obj([
                  (
                    "dossier",
                    merge([
                      obj([]),
                      prop(parent.val, "dossier"),
                      obj([("sources", sequence([]))]),
                    ]),
                  ),
                  ("identity", obj([])),
                ]),
              ]),
            ])
          })
          |> ignore
          wait(() => call(old_source, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              text, original,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-detour-plan")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(f, "get", [v("draft-map-detour-status")]),
                "textContent",
              ),
              make(global_value("RegExp"), [v("unavailable"), v("")]),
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
        "detour error states leave original route untouched and clear older successful previews",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => screen(undef()))
          wait(() => call(f, "start", [])) |> ignore
          let original = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-detour-avoid")]),
              "value",
              v("1,3"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-detour-apply")]), "disabled"),
              v(false),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-detour-avoid")]),
              "value",
              v("1,0\n1,1\n1,2\n1,3"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-detour-apply")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(
                call(f, "get", [v("draft-map-detour-preview")]),
                "textContent",
              ),
              v(""),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(f, "get", [v("draft-map-detour-status")]),
                "textContent",
              ),
              make(global_value("RegExp"), [v("No four-neighbor"), v("")]),
            ])
          })
          |> ignore
          for cells in entries(sequence([v("0,3\n0,3"), v("0,3\n999,999")])) {
            @host.checked(() => {
              put(call(f, "get", [v("draft-cells")]), "value", cells)
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-cells")]), "fire", [v("input")])
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
                v("click"),
              ])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  prop(
                    call(f, "get", [v("draft-map-detour-apply")]),
                    "disabled",
                  ),
                  v(true),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [prop(call(f, "get", [v("draft-cells")]), "value"), cells],
              )
            })
            |> ignore
          }
          @host.checked(() => {
            put(call(f, "get", [v("draft-cells")]), "value", original)
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-cells")]), "fire", [v("input")])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-detour-avoid")]),
              "value",
              v("-1,0"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-detour-apply")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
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
        "legacy v1 drafts can adopt detours without schema promotion or inherited results",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => screen(undef()))
          wait(() => call(f, "start", [])) |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-discard")]), "fire", [v("click")])
          })
          |> ignore
          let draft = @host.checked(() => {
            invoke(prop(prop(api_bindings, "dependency_6"), "forkMission"), [
              parent.val,
              v("q11-a"),
              obj([("version", v(1))]),
            ])
          })
          @host.checked(() => {
            put(
              prop(draft, "edits"),
              "assumption_note",
              v("Known-cell detour, pending native assessment"),
            )
          })
          |> ignore
          let bytes = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_6"), "exportDraft"), [
              draft,
            ])
          })
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-file")]),
              "files",
              sequence([
                obj([
                  ("size", prop(bytes, "length")),
                  ("text", v(() => promise(() => { return bytes }))),
                ]),
              ]),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-file")]), "fire", [v("change")])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-detour-avoid")]),
              "value",
              v("1,3"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          let route = @host.checked(() => {
            invoke(
              prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
              [prop(call(f, "get", [v("draft-cells")]), "value")],
            )
          })
          let create = prop(global_value("URL"), "createObjectURL")
          let revoke = prop(global_value("URL"), "revokeObjectURL")
          let mut blob = undef()
          @host.checked(() => {
            put(
              global_value("URL"),
              "createObjectURL",
              v((value : V) => {
                ({
                  blob = value
                  blob
                })
                |> ignore
                return v("blob:v1-detour")
              }),
            )
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", v(() => undef()))
          })
          |> ignore
          let attempted = wrap_async(() => {
            wait(() => {
              call(call(f, "get", [v("draft-export")]), "fire", [v("click")])
            })
            |> ignore
            let loaded = {
              let pending_item = invoke(
                prop(prop(api_bindings, "dependency_6"), "readDraft"),
                [wait(() => call(blob, "text", []))],
              )
              wait(() => pending_item)
            }
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  prop(prop(loaded, "draft"), "contract_id"),
                  v("moonmoon.mission-draft.v1"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "deepEqual",
                [
                  prop(prop(prop(loaded, "draft"), "edits"), "path_cells"),
                  route,
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  prop(prop(loaded, "draft"), "parent_digest"),
                  prop(prop(parent.val, "envelope"), "dossier_digest"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  prop(prop(loaded, "draft"), "physical_execution_allowed"),
                  v(false),
                ],
              )
            })
            |> ignore
            fallthrough
          })
          @host.checked(() => {
            put(global_value("URL"), "createObjectURL", create)
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", revoke)
          })
          |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => return @host.reject(thrown)
          }
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v(
        "explicit grade-limited preview applies, undoes, exports and reopens an exact route without results",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => screen(undef()))
          wait(() => call(f, "start", [])) |> ignore
          let original = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          let saved = @host.checked(() => {
            call(prop(f, "storage"), "getItem", [
              v("moonmoon.study.v1/local-study/r1"),
            ])
          })
          let stage = v(() => {
            promise(() => {
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_1"), "default"),
                  "equal",
                  [
                    prop(call(f, "get", [v("draft-map-detour-mode")]), "value"),
                    v("unrestricted"),
                  ],
                )
              })
              |> ignore
              @host.checked(() => {
                put(
                  call(f, "get", [v("draft-map-detour-mode")]),
                  "value",
                  v("grade-limited"),
                )
              })
              |> ignore
              wait(() => {
                call(call(f, "get", [v("draft-map-detour-mode")]), "fire", [
                  v("change"),
                ])
              })
              |> ignore
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_1"), "default"),
                  "equal",
                  [
                    prop(
                      call(f, "get", [v("draft-map-detour-grade")]),
                      "disabled",
                    ),
                    v(false),
                  ],
                )
              })
              |> ignore
              @host.checked(() => {
                put(
                  call(f, "get", [v("draft-map-detour-grade")]),
                  "value",
                  v("0.5"),
                )
              })
              |> ignore
              @host.checked(() => {
                put(
                  call(f, "get", [v("draft-map-detour-avoid")]),
                  "value",
                  v("1,3"),
                )
              })
              |> ignore
              wait(() => {
                call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
                  v("click"),
                ])
              })
              |> ignore
              undef()
            })
          })
          wait(() => invoke(stage, [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(f, "get", [v("draft-map-detour-status")]),
                "textContent",
              ),
              make(global_value("RegExp"), [
                v("maximum absolute sampled edge grade ≤ 0.5 m\\/m"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(f, "get", [v("draft-map-detour-status")]),
                "textContent",
              ),
              make(global_value("RegExp"), [v("frozen cell size 20 m"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(f, "get", [v("draft-map-detour-status")]),
                "textContent",
              ),
              make(global_value("RegExp"), [v("Replacement span only"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-detour-apply")]), "disabled"),
              v(false),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          let applied = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_1"), "default"),
              "notEqual",
              [applied, original],
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-undo")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
            ])
          })
          |> ignore
          wait(() => invoke(stage, [])) |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          let create = prop(global_value("URL"), "createObjectURL")
          let revoke = prop(global_value("URL"), "revokeObjectURL")
          let mut blob = undef()
          @host.checked(() => {
            put(
              global_value("URL"),
              "createObjectURL",
              v((value : V) => {
                ({
                  blob = value
                  blob
                })
                |> ignore
                return v("blob:grade-detour")
              }),
            )
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", v(() => undef()))
          })
          |> ignore
          let attempted = wrap_async(() => {
            wait(() => {
              call(call(f, "get", [v("draft-export")]), "fire", [v("click")])
            })
            |> ignore
            let bytes = wait(() => call(blob, "text", []))
            let loaded = wait(() => {
              invoke(prop(prop(api_bindings, "dependency_6"), "readDraft"), [
                bytes,
              ])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "deepEqual",
                [
                  prop(
                    prop(
                      lookup(prop(prop(loaded, "draft"), "variants"), v(0)),
                      "edits",
                    ),
                    "path_cells",
                  ),
                  invoke(
                    prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                    [applied],
                  ),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "deepEqual",
                [
                  prop(
                    prop(
                      lookup(prop(prop(loaded, "draft"), "variants"), v(1)),
                      "edits",
                    ),
                    "path_cells",
                  ),
                  invoke(
                    prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
                    [original],
                  ),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  prop(prop(loaded, "draft"), "physical_execution_allowed"),
                  v(false),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [prop(prop(loaded, "draft"), "review_required"), v(true)],
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-discard")]), "fire", [v("click")])
            })
            |> ignore
            @host.checked(() => {
              put(
                call(f, "get", [v("draft-file")]),
                "files",
                sequence([
                  obj([
                    ("size", prop(bytes, "length")),
                    ("text", v(() => promise(() => { return bytes }))),
                  ]),
                ]),
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-file")]), "fire", [v("change")])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [prop(call(f, "get", [v("draft-cells")]), "value"), applied],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  prop(call(f, "get", [v("draft-map-detour-mode")]), "value"),
                  v("unrestricted"),
                ],
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-export")]), "fire", [v("click")])
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              wait(() => call(blob, "text", [])),
              bytes,
            ])
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  call(prop(f, "storage"), "getItem", [
                    v("moonmoon.study.v1/local-study/r1"),
                  ]),
                  saved,
                ],
              )
            })
            |> ignore
            fallthrough
          })
          @host.checked(() => {
            put(global_value("URL"), "createObjectURL", create)
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", revoke)
          })
          |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => return @host.reject(thrown)
          }
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_0"), "default"), [
      v(
        "grade controls require a bound, clear invalid previews, and guard cancel, mode and value staleness",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => screen(undef()))
          wait(() => call(f, "start", [])) |> ignore
          let original = @host.checked(() => {
            prop(call(f, "get", [v("draft-cells")]), "value")
          })
          let stage = v(() => {
            promise(() => {
              @host.checked(() => {
                put(
                  call(f, "get", [v("draft-map-detour-mode")]),
                  "value",
                  v("grade-limited"),
                )
              })
              |> ignore
              @host.checked(() => {
                put(
                  call(f, "get", [v("draft-map-detour-grade")]),
                  "value",
                  v("0.5"),
                )
              })
              |> ignore
              @host.checked(() => {
                put(
                  call(f, "get", [v("draft-map-detour-avoid")]),
                  "value",
                  v("1,3"),
                )
              })
              |> ignore
              wait(() => {
                call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
                  v("click"),
                ])
              })
              |> ignore
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_1"), "default"),
                  "equal",
                  [
                    prop(
                      call(f, "get", [v("draft-map-detour-apply")]),
                      "disabled",
                    ),
                    v(false),
                  ],
                )
              })
              |> ignore
              undef()
            })
          })
          wait(() => invoke(stage, [])) |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-detour-grade")]),
              "value",
              v("0.6"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(f, "get", [v("draft-map-detour-status")]),
                "textContent",
              ),
              make(global_value("RegExp"), [v("preview again"), v("")]),
            ])
          })
          |> ignore
          wait(() => invoke(stage, [])) |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-detour-mode")]),
              "value",
              v("unrestricted"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(f, "get", [v("draft-map-detour-status")]),
                "textContent",
              ),
              make(global_value("RegExp"), [v("preview again"), v("")]),
            ])
          })
          |> ignore
          wait(() => invoke(stage, [])) |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-grade")]), "fire", [
              v("input"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-detour-apply")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          wait(() => invoke(stage, [])) |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-cancel")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(
                call(f, "get", [v("draft-map-detour-preview")]),
                "textContent",
              ),
              v(""),
            ])
          })
          |> ignore
          for
            bound in entries(
              sequence([
                v(""),
                v(" "),
                v("-1"),
                v("Infinity"),
                v("NaN"),
                v("1e309"),
                v("0x10"),
                v("0"),
              ]),
            ) {
            wait(() => invoke(stage, [])) |> ignore
            @host.checked(() => {
              put(call(f, "get", [v("draft-map-detour-grade")]), "value", bound)
            })
            |> ignore
            wait(() => {
              call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
                v("click"),
              ])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "equal",
                [
                  prop(
                    call(f, "get", [v("draft-map-detour-apply")]),
                    "disabled",
                  ),
                  v(true),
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
                    call(f, "get", [v("draft-map-detour-preview")]),
                    "textContent",
                  ),
                  v(""),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_1"), "default"),
                "match",
                [
                  prop(
                    call(f, "get", [v("draft-map-detour-status")]),
                    "textContent",
                  ),
                  make(global_value("RegExp"), [v("No detour staged"), v("")]),
                ],
              )
            })
            |> ignore
          }
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-detour-mode")]),
              "value",
              v("unrestricted"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-mode")]), "fire", [
              v("change"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-detour-grade")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-map-detour-apply")]), "disabled"),
              v(false),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(
                call(f, "get", [v("draft-map-detour-status")]),
                "textContent",
              ),
              make(global_value("RegExp"), [
                v("Unrestricted sampled edge grade"),
                v(""),
              ]),
            ])
          })
          |> ignore
          wait(() => invoke(stage, [])) |> ignore
          let stale = @host.checked(() => {
            call(f, "get", [v("draft-map-detour-apply")])
          })
          @host.checked(() => {
            put(call(f, "get", [v("draft-variant")]), "value", v("1"))
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-variant")]), "fire", [v("change")])
          })
          |> ignore
          wait(() => call(stale, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("draft-cells")]), "value"),
              original,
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
        "grade-limited authoring calls the injected host seam only on explicit Run and preserves its failure",
      ),
      v(() => {
        promise(() => {
          let submitted = sequence([])
          let receipt = @host.checked(() => {
            obj([
              ("state", v("failed")),
              (
                "message",
                v("Injected test host refused; no native assessment performed"),
              ),
              ("run_id", combine(v("run-"), call(v("a"), "repeat", [v(64)]))),
              ("study_id", v("local-study")),
              ("revision", v("r619-seam")),
              ("draft_digest", v("test-only")),
            ])
          })
          let f = @host.checked(() => {
            screen(
              obj([
                (
                  "start",
                  v((text : V) => {
                    promise(() => {
                      @host.checked(() => call(submitted, "push", [text]))
                      |> ignore
                      return receipt
                    })
                  }),
                ),
                ("get", v(() => promise(() => { return receipt }))),
              ]),
            )
          })
          wait(() => call(f, "start", [])) |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-detour-mode")]),
              "value",
              v("grade-limited"),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-detour-grade")]),
              "value",
              v("0.5"),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("draft-map-detour-avoid")]),
              "value",
              v("1,3"),
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-plan")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("draft-map-detour-apply")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          let route = @host.checked(() => {
            invoke(
              prop(prop(api_bindings, "dependency_7"), "parseDraftCells"),
              [prop(call(f, "get", [v("draft-cells")]), "value")],
            )
          })
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_1"), "default"),
              "deepEqual",
              [submitted, sequence([])],
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "get", [v("run-start")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(submitted, "length"),
              v(1),
            ])
          })
          |> ignore
          let draft = prop(
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_6"), "readDraft"), [
                lookup(submitted, v(0)),
              ])
            }),
            "draft",
          )
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_1"), "default"),
              "deepEqual",
              [
                prop(
                  prop(lookup(prop(draft, "variants"), v(0)), "edits"),
                  "path_cells",
                ),
                route,
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(draft, "physical_execution_allowed"),
              v(false),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(draft, "review_required"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(draft, "result"),
              undef(),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "match", [
              prop(call(f, "get", [v("run-status")]), "textContent"),
              make(global_value("RegExp"), [
                v("Injected test host refused"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_1"), "default"), "equal", [
              prop(call(f, "get", [v("run-open")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    obj([])
  })
}
