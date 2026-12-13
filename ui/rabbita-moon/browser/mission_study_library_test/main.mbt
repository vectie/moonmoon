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
  fallback,
  coalesce,
  then_value,
  default_value,
  optional_method,
  type_name,
  wait,
  promise,
  scalar,
  throw_value,
  wrap_async,
  fallthrough,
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
let revised : Ref[V] = Ref(undef())

///|
let key : Ref[V] = Ref(undef())

///|
let second_key : Ref[V] = Ref(undef())

///|
let review : Ref[V] = Ref(undef())

///|
#export_name("get__Storage__length__0")
pub fn storage_get_length(receiver : V) -> V {
  if truthy(v(same(prop(receiver, "mode"), v("enumeration-denied")))) {
    return throw_value(invoke(global_value("Error"), [v("Storage denied")]))
  }
  return prop(prop(receiver, "values"), "size")
}

///|
#export_name("method__Storage__key__1")
pub fn storage_key(receiver : V, index : V) -> V {
  return coalesce(
    lookup(
      sequence(
        spread([
          v(
            call(global_value("Array"), "from", [
              call(prop(receiver, "values"), "keys", []),
            ]),
          ),
        ]).cast(),
      ),
      index,
    ),
    () => absent,
  )
}

///|
#export_name("method__Storage__getItem__1")
pub fn storage_get_item(receiver : V, key : V) -> V {
  call(prop(receiver, "reads"), "push", [key]) |> ignore
  optional_method(receiver, "onRead", [key]) |> ignore
  if truthy(v(same(prop(receiver, "mode"), v("read-denied")))) {
    return throw_value(
      invoke(global_value("Error"), [v("Storage read denied")]),
    )
  }
  return coalesce(call(prop(receiver, "values"), "get", [key]), () => absent)
}

///|
#export_name("method__Storage__setItem__2")
pub fn storage_set_item(receiver : V, key : V, value : V) -> V {
  if truthy(v(same(prop(receiver, "mode"), v("quota")))) {
    return throw_value(invoke(global_value("Error"), [v("Quota exceeded")]))
  }
  call(prop(receiver, "writes"), "push", [sequence([v("set"), key])]) |> ignore
  call(prop(receiver, "values"), "set", [key, value]) |> ignore
  undef()
}

///|
#export_name("method__Storage__removeItem__1")
pub fn storage_remove_item(receiver : V, key : V) -> V {
  call(prop(receiver, "writes"), "push", [sequence([v("remove"), key])])
  |> ignore
  call(prop(receiver, "values"), "delete", [key]) |> ignore
  undef()
}

///|
#export_name("base__Storage__Object__0")
pub fn storage_init(receiver : V) -> V {
  ignore(put(receiver, "values", make(global_value("Map"), [])))
  ignore(put(receiver, "writes", sequence([])))
  ignore(put(receiver, "reads", sequence([])))
  ignore(put(receiver, "mode", v("")))
  ignore(put(receiver, "onRead", absent))
  undef()
}

///|
fn saved() -> V {
  promise(() => {
    let storage = @host.checked(() => make(prop(api_bindings, "Storage"), []))
    let store = @host.checked(() => {
      make(prop(prop(api_bindings, "dependency_3"), "StudyStore"), [storage])
    })
    wait(() => call(store, "save", [revised.val, absent, absent])) |> ignore
    wait(() => call(store, "save", [fixture.val, review.val, absent])) |> ignore
    @host.checked(() => put(storage, "writes", sequence([]))) |> ignore
    @host.checked(() => put(storage, "reads", sequence([]))) |> ignore
    return obj([("storage", storage), ("store", store)])
  })
}

///|
#export_name("base__Element__Object__1")
pub fn element_init(receiver : V, input_0 : V) -> V {
  let tag = default_value(input_0, () => v("div"))
  put(receiver, "tag", tag) |> ignore
  put(receiver, "id", v("")) |> ignore
  put(receiver, "dataset", obj([])) |> ignore
  put(receiver, "value", v("")) |> ignore
  put(receiver, "textContent", v("")) |> ignore
  put(receiver, "events", make(global_value("Map"), [])) |> ignore
  put(receiver, "files", sequence([])) |> ignore
  put(receiver, "children", sequence([])) |> ignore
  put(receiver, "disabled", v(false)) |> ignore
  undef()
}

///|
#export_name("method__Element__appendChild__1")
pub fn element_append_child(receiver : V, child : V) -> V {
  call(prop(receiver, "children"), "push", [child]) |> ignore
  put(child, "parentNode", receiver) |> ignore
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
pub fn element_add_event_listener(receiver : V, name : V, fn_value : V) -> V {
  call(prop(receiver, "events"), "set", [
    name,
    sequence(
      spread([
        v(
          call(global_value("Array"), "from", [
            fallback(call(prop(receiver, "events"), "get", [name]), () => {
              sequence([])
            }),
          ]),
        ),
        sequence([fn_value]),
      ]).cast(),
    ),
  ])
  |> ignore
  undef()
}

///|
#export_name("method__Element__fire__1")
pub fn element_fire(receiver : V, name : V) -> V {
  promise(() => {
    if truthy(
        then_value(v(same(name, v("click"))), () => prop(receiver, "disabled")),
      ) {
      return undef()
    }
    for
      fn_value in entries(
        fallback(call(prop(receiver, "events"), "get", [name]), () => {
          sequence([])
        }),
      ) {
      wait(() => invoke(fn_value, [obj([("preventDefault", v(() => undef()))])]))
      |> ignore
    }
    undef()
  })
}

///|
let descendants : Ref[V] = Ref(undef())

///|
fn ui(storage : V) -> V {
  let panel = make(prop(api_bindings, "Element"), [])
  put(panel, "id", v("mission-study-panel")) |> ignore
  for
    id in entries(
      sequence([
        v("file"),
        v("status"),
        v("comparison"),
        v("sensitivity-matrix"),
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
    ) {
    let node = make(prop(api_bindings, "Element"), [])
    put(node, "id", combine(v("study-"), id)) |> ignore
    call(panel, "appendChild", [node]) |> ignore
  }
  let document = obj([
    (
      "getElementById",
      v((id : V) => {
        call(invoke(descendants.val, [panel]), "find", [
          v((node : V) => v(same(prop(node, "id"), id))),
        ])
      }),
    ),
    (
      "createElement",
      v((tag : V) => make(prop(api_bindings, "Element"), [tag])),
    ),
  ])
  let calls = sequence([])
  let run_client = make(global_value("Proxy"), [
    obj([]),
    obj([
      (
        "get",
        v((__value : V, name : V) => {
          v(() => {
            call(calls, "push", [name]) |> ignore
            return throw_value(
              invoke(global_value("Error"), [v("No execution permitted")]),
            )
          })
        }),
      ),
    ]),
  ])
  let bind = v(() => {
    invoke(prop(prop(api_bindings, "dependency_3"), "bindMissionStudy"), [
      document,
      v(() => { return storage }),
      run_client,
    ])
  })
  invoke(bind, []) |> ignore
  let get_value = v((id : V) => {
    call(document, "getElementById", [combine(v("study-"), id)])
  })
  return obj([
    ("document", document),
    ("panel", panel),
    ("get", get_value),
    ("bind", bind),
    ("calls", calls),
    (
      "refresh",
      v(() => {
        call(invoke(get_value, [v("library-refresh")]), "fire", [v("click")])
      }),
    ),
    (
      "buttons",
      v(() => {
        call(
          invoke(descendants.val, [invoke(get_value, [v("library-rows")])]),
          "filter",
          [v((node : V) => v(same(prop(node, "tag"), v("button"))))],
        )
      }),
    ),
    (
      "text",
      v(() => {
        call(
          call(
            invoke(descendants.val, [invoke(get_value, [v("library")])]),
            "map",
            [v((node : V) => prop(node, "textContent"))],
          ),
          "join",
          [v("\n")],
        )
      }),
    ),
    (
      "import",
      v((text : V) => {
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
      invoke(prop(prop(api_bindings, "dependency_3"), "readStudy"), [
        fixture_text.val,
      ])
    })
    revised.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_3"), "readStudy"), [
        revised_text.val,
      ])
    })
    key.val = v("moonmoon.study.v1/local-study/r1")
    second_key.val = v("moonmoon.study.v1/local-study/r2")
    review.val = obj([
      ("dossierDigest", prop(prop(fixture.val, "envelope"), "dossier_digest")),
      ("reviewer", v("<img src=x onerror=alert(1)>")),
      ("choice", v("none")),
      ("rationale", v("Keep digital evidence and negative energy visible")),
      ("authority", v("digital-only")),
    ])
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
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "catalogue discovers exact revisions in stable order without changing any stored bytes or reading unrelated values",
      ),
      v(() => {
        promise(() => {
          let group_3770 = wait(() => saved())
          let storage = prop(group_3770, "storage")
          let store = prop(group_3770, "store")
          @host.checked(() => {
            call(prop(storage, "values"), "set", [
              v("other.application.secret"),
              v("never inspect this"),
            ])
          })
          |> ignore
          let before = @host.checked(() => {
            sequence(
              spread([
                v(
                  call(global_value("Array"), "from", [prop(storage, "values")]),
                ),
              ]).cast(),
            )
          })
          let result_value = wait(() => call(store, "catalogue", []))
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [
                call(prop(result_value, "entries"), "map", [
                  v((x : V) => {
                    sequence([
                      prop(x, "id"),
                      prop(x, "revision"),
                      prop(x, "state"),
                    ])
                  }),
                ]),
                sequence([
                  sequence([v("local-study"), v("r1"), v("verified")]),
                  sequence([v("local-study"), v("r2"), v("verified")]),
                ]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(lookup(prop(result_value, "entries"), v(0)), "message"),
              make(global_value("RegExp"), [
                v("<img src=x onerror=alert\\(1\\)>"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(lookup(prop(result_value, "entries"), v(1)), "message"),
              make(global_value("RegExp"), [v("No named digital review"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(result_value, "truncated"),
              v(false),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(storage, "writes"), sequence([])],
            )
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
                        prop(storage, "values"),
                      ]),
                    ),
                  ]).cast(),
                ),
                before,
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              v(
                !truthy(
                  call(prop(storage, "reads"), "includes", [
                    v("other.application.secret"),
                  ]),
                ),
              ),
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
        "malformed evidence, mismatched identity, corrupt review and empty or orphan journals remain visible and unselectable",
      ),
      v(() => {
        promise(() => {
          let group_4587 = wait(() => saved())
          let storage = prop(group_4587, "storage")
          let store = prop(group_4587, "store")
          let raw_value = @host.checked(() => {
            call(prop(storage, "values"), "get", [key.val])
          })
          @host.checked(() => {
            call(prop(storage, "values"), "set", [
              combine(key.val, v("/pending")),
              v(""),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(storage, "values"), "set", [
              v("moonmoon.study.v1/orphan/r1/pending"),
              v("{broken"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(storage, "values"), "set", [
              v("moonmoon.study.v1/broken/r1"),
              v("{broken"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(storage, "values"), "set", [
              v("moonmoon.study.v1/mismatched/r1"),
              raw_value,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(storage, "values"), "set", [
              v("moonmoon.study.v1/<script>/r1"),
              v("untrusted key"),
            ])
          })
          |> ignore
          let bad_review = @host.checked(() => {
            call(global_value("JSON"), "parse", [
              call(prop(storage, "values"), "get", [second_key.val]),
            ])
          })
          @host.checked(() => {
            put(
              bad_review,
              "review",
              merge([obj([]), review.val, obj([("authority", v("physical"))])]),
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(storage, "values"), "set", [
              second_key.val,
              call(global_value("JSON"), "stringify", [bad_review]),
            ])
          })
          |> ignore
          let before = @host.checked(() => {
            sequence(
              spread([
                v(
                  call(global_value("Array"), "from", [prop(storage, "values")]),
                ),
              ]).cast(),
            )
          })
          let result_value = wait(() => call(store, "catalogue", []))
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(result_value, "invalidKeys"),
              v(1),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                call(prop(result_value, "entries"), "find", [
                  v((x : V) => v(same(prop(x, "id"), v("orphan")))),
                ]),
                "state",
              ),
              v("interrupted"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                call(prop(result_value, "entries"), "find", [
                  v((x : V) => {
                    then_value(v(same(prop(x, "id"), v("local-study"))), () => {
                      v(same(prop(x, "revision"), v("r1")))
                    })
                  }),
                ]),
                "state",
              ),
              v("interrupted"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                call(prop(result_value, "entries"), "filter", [
                  v((x : V) => v(same(prop(x, "state"), v("invalid")))),
                ]),
                "length",
              ),
              v(3),
            ])
          })
          |> ignore
          let screen = @host.checked(() => ui(storage))
          wait(() => call(screen, "refresh", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "buttons", []), "length"),
              v(0),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [v("interrupted"), v("")]),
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
                        prop(storage, "values"),
                      ]),
                    ),
                  ]).cast(),
                ),
                before,
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(storage, "writes"), sequence([])],
            )
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "actual library handlers restore the chosen saved review after restart and repeated binding creates no duplicate controls",
      ),
      v(() => {
        promise(() => {
          let group_5905 = wait(() => saved())
          let storage = prop(group_5905, "storage")
          let screen = @host.checked(() => ui(storage))
          @host.checked(() => call(screen, "bind", [])) |> ignore
          @host.checked(() => call(screen, "bind", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                call(
                  invoke(descendants.val, [prop(screen, "panel")]),
                  "filter",
                  [
                    v((node : V) => {
                      v(same(prop(node, "id"), v("study-library")))
                    }),
                  ],
                ),
                "length",
              ),
              v(1),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(storage, "reads"), "length"),
              v(0),
              v("discovery requires an explicit button"),
            ])
          })
          |> ignore
          wait(() => call(screen, "refresh", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "buttons", []), "length"),
              v(2),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(call(screen, "text", []), "includes", [
                prop(review.val, "reviewer"),
              ]),
              v("untrusted reviewer stays inert text"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(
                invoke(descendants.val, [call(screen, "get", [v("library")])]),
                "every",
                [v((node : V) => v(same(prop(node, "innerHTML"), undef())))],
              ),
            ])
          })
          |> ignore
          wait(() => {
            call(lookup(call(screen, "buttons", []), v(0)), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("id")]), "value"),
              v("local-study"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("revision")]), "value"),
              v("r1"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("reviewer")]), "value"),
              prop(review.val, "reviewer"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("rationale")]), "value"),
              prop(review.val, "rationale"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("comparison")]), "textContent"),
              make(global_value("RegExp"), [v("energy margin -"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("comparison")]), "textContent"),
              make(global_value("RegExp"), [v("No physical authority"), v("")]),
            ])
          })
          |> ignore
          wait(() => {
            call(lookup(call(screen, "buttons", []), v(1)), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("revision")]), "value"),
              v("r2"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("reviewer")]), "value"),
              v(""),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(storage, "writes"), sequence([])],
            )
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(screen, "calls"), sequence([])],
            )
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "stale catalogue selections cannot replace current study or a newer saved review",
      ),
      v(() => {
        promise(() => {
          let group_7167 = wait(() => saved())
          let storage = prop(group_7167, "storage")
          let screen = @host.checked(() => ui(storage))
          wait(() => call(screen, "refresh", [])) |> ignore
          wait(() => {
            call(lookup(call(screen, "buttons", []), v(1)), "fire", [v("click")])
          })
          |> ignore
          let current = @host.checked(() => {
            prop(call(screen, "get", [v("comparison")]), "textContent")
          })
          let changed = @host.checked(() => {
            call(global_value("JSON"), "parse", [
              call(prop(storage, "values"), "get", [key.val]),
            ])
          })
          @host.checked(() => {
            put(prop(changed, "review"), "reviewer", v("A newer review"))
          })
          |> ignore
          @host.checked(() => {
            call(prop(storage, "values"), "set", [
              key.val,
              call(global_value("JSON"), "stringify", [changed]),
            ])
          })
          |> ignore
          wait(() => {
            call(lookup(call(screen, "buttons", []), v(0)), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("library-status")]), "textContent"),
              make(global_value("RegExp"), [v("changed since discovery"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("comparison")]), "textContent"),
              current,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("revision")]), "value"),
              v("r2"),
            ])
          })
          |> ignore
          wait(() => call(screen, "refresh", [])) |> ignore
          wait(() => {
            call(lookup(call(screen, "buttons", []), v(0)), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("reviewer")]), "value"),
              v("A newer review"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(storage, "writes"), sequence([])],
            )
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "unsaved and unknown-outcome controls are preserved when a library entry is clicked",
      ),
      v(() => {
        promise(() => {
          let group_8011 = wait(() => saved())
          let storage = prop(group_8011, "storage")
          let screen = @host.checked(() => ui(storage))
          wait(() => call(screen, "refresh", [])) |> ignore
          wait(() => {
            call(lookup(call(screen, "buttons", []), v(0)), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(screen, "get", [v("reviewer")]),
              "value",
              v("Unsaved reviewer"),
            )
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("reviewer")]), "fire", [v("input")])
          })
          |> ignore
          wait(() => {
            call(lookup(call(screen, "buttons", []), v(1)), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("library-status")]), "textContent"),
              make(global_value("RegExp"), [v("Save edits first"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("reviewer")]), "value"),
              v("Unsaved reviewer"),
            ])
          })
          |> ignore
          @host.checked(() => put(storage, "mode", v("quota"))) |> ignore
          wait(() => {
            call(call(screen, "get", [v("save")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => put(storage, "mode", v(""))) |> ignore
          wait(() => {
            call(lookup(call(screen, "buttons", []), v(1)), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("reviewer")]), "value"),
              v("Unsaved reviewer"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("status")]), "textContent"),
              make(global_value("RegExp"), [v("draft is still open"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(storage, "writes"), sequence([])],
            )
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "storage denial and failed refresh clear old selections without claiming an empty library",
      ),
      v(() => {
        promise(() => {
          let group_8832 = wait(() => saved())
          let storage = prop(group_8832, "storage")
          let screen = @host.checked(() => ui(storage))
          wait(() => call(screen, "refresh", [])) |> ignore
          let old = @host.checked(() => {
            lookup(call(screen, "buttons", []), v(0))
          })
          @host.checked(() => put(storage, "mode", v("enumeration-denied")))
          |> ignore
          wait(() => call(screen, "refresh", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "buttons", []), "length"),
              v(0),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("library-status")]), "textContent"),
              make(global_value("RegExp"), [v("library unavailable"), v("")]),
            ])
          })
          |> ignore
          wait(() => call(old, "fire", [v("click")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("id")]), "value"),
              v(""),
            ])
          })
          |> ignore
          @host.checked(() => put(storage, "mode", v("read-denied"))) |> ignore
          wait(() => call(screen, "refresh", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "buttons", []), "length"),
              v(0),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [v("Storage read denied"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(storage, "writes"), sequence([])],
            )
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "enumeration and record limits are bounded, honest, and deterministic with unrelated keys",
      ),
      v(() => {
        promise(() => {
          let storage = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          let store = @host.checked(() => {
            make(prop(prop(api_bindings, "dependency_3"), "StudyStore"), [
              storage,
            ])
          })
          for i = v(40); truthy(v(number(i) >= 0.0)); i = v(number(i) - 1.0) {
            @host.checked(() => {
              call(prop(storage, "values"), "set", [
                v(
                  "moonmoon.study.v1/study-" +
                  string(
                    call(invoke(global_value("String"), [i]), "padStart", [
                      v(2),
                      v("0"),
                    ]),
                  ) +
                  "/r1",
                ),
                v("{}"),
              ])
            })
            |> ignore
          }
          for i = v(0); truthy(v(number(i) < 50.0)); i = v(number(i) + 1.0) {
            @host.checked(() => {
              call(prop(storage, "values"), "set", [
                v("unrelated-" + string(i)),
                v("never read"),
              ])
            })
            |> ignore
          }
          let result_value = wait(() => call(store, "catalogue", []))
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(result_value, "entries"), "length"),
              prop(
                prop(prop(api_bindings, "dependency_3"), "STUDY_LIBRARY_LIMITS"),
                "records",
              ),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(lookup(prop(result_value, "entries"), v(0)), "id"),
              v("study-00"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(prop(result_value, "entries"), "at", [v(-1.0)]), "id"),
              v("study-31"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(result_value, "truncated"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(prop(storage, "reads"), "every", [
                v((key : V) => {
                  call(key, "startsWith", [v("moonmoon.study.v1/")])
                }),
              ]),
            ])
          })
          |> ignore
          let screen = @host.checked(() => ui(storage))
          wait(() => call(screen, "refresh", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [
                v("more saved studies may exist"),
                v(""),
              ]),
            ])
          })
          |> ignore
          for i = v(0)
              truthy(
               v(
                 number(i) <=
                 number(
                   prop(
                     prop(
                       prop(api_bindings, "dependency_3"),
                       "STUDY_LIBRARY_LIMITS",
                     ),
                     "keys",
                   ),
                 ),
               ),
             )
              i = v(number(i) + 1.0) {
            @host.checked(() => {
              call(prop(storage, "values"), "set", [
                v("extra-" + string(i)),
                v(""),
              ])
            })
            |> ignore
          }
          @host.checked(() => put(storage, "reads", sequence([]))) |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                call(store, "catalogue", []),
                make(global_value("RegExp"), [v("inspection limit"), v("")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(storage, "reads"), sequence([])],
            )
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(storage, "writes"), sequence([])],
            )
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "oversized records remain untouched and do not prevent smaller revisions from being discovered",
      ),
      v(() => {
        promise(() => {
          let group_10581 = wait(() => saved())
          let storage = prop(group_10581, "storage")
          let store = prop(group_10581, "store")
          @host.checked(() => {
            call(prop(storage, "values"), "set", [
              v("moonmoon.study.v1/oversized/r1"),
              call(v("x"), "repeat", [
                combine(
                  prop(
                    prop(
                      prop(api_bindings, "dependency_3"),
                      "STUDY_LIBRARY_LIMITS",
                    ),
                    "recordBytes",
                  ),
                  v(1),
                ),
              ]),
            ])
          })
          |> ignore
          let result_value = wait(() => call(store, "catalogue", []))
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                call(prop(result_value, "entries"), "filter", [
                  v((x : V) => v(same(prop(x, "state"), v("verified")))),
                ]),
                "length",
              ),
              v(2),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                call(prop(result_value, "entries"), "find", [
                  v((x : V) => v(same(prop(x, "id"), v("oversized")))),
                ]),
                "state",
              ),
              v("limited"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(result_value, "truncated"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(storage, "writes"), sequence([])],
            )
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "a record changed during async integrity checking is never offered as verified",
      ),
      v(() => {
        promise(() => {
          let group_11108 = wait(() => saved())
          let storage = prop(group_11108, "storage")
          let store = prop(group_11108, "store")
          let mut once = v(false)
          @host.checked(() => {
            put(
              storage,
              "onRead",
              v((selected : V) => {
                if truthy(
                    then_value(v(same(selected, key.val)), () => {
                      v(!truthy(once))
                    }),
                  ) {
                  ({
                    once = v(true)
                    once
                  })
                  |> ignore
                  invoke(global_value("queueMicrotask"), [
                    v(() => {
                      call(prop(storage, "values"), "set", [
                        key.val,
                        v("{changed"),
                      ])
                    }),
                  ])
                  |> ignore
                }
                undef()
              }),
            )
          })
          |> ignore
          let result_value = wait(() => call(store, "catalogue", []))
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                call(prop(result_value, "entries"), "find", [
                  v((x : V) => v(same(prop(x, "revision"), v("r1")))),
                ]),
                "state",
              ),
              v("changed"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                call(prop(result_value, "entries"), "find", [
                  v((x : V) => v(same(prop(x, "revision"), v("r2")))),
                ]),
                "state",
              ),
              v("verified"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(prop(storage, "values"), "get", [key.val]),
              v("{changed"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(storage, "writes"), sequence([])],
            )
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "review and identity edits made while a selected revision verifies cancel that open",
      ),
      v(() => {
        promise(() => {
          for field in entries(sequence([v("reviewer"), v("id")])) {
            let group_11756 = wait(() => saved())
            let storage = prop(group_11756, "storage")
            let screen = @host.checked(() => ui(storage))
            wait(() => call(screen, "refresh", [])) |> ignore
            wait(() => {
              call(lookup(call(screen, "buttons", []), v(1)), "fire", [
                v("click"),
              ])
            })
            |> ignore
            let current = @host.checked(() => {
              prop(call(screen, "get", [v("comparison")]), "textContent")
            })
            let mut once = v(false)
            @host.checked(() => {
              put(
                storage,
                "onRead",
                v((selected : V) => {
                  if truthy(
                      then_value(v(same(selected, key.val)), () => {
                        v(!truthy(once))
                      }),
                    ) {
                    ({
                      once = v(true)
                      once
                    })
                    |> ignore
                    invoke(global_value("queueMicrotask"), [
                      v(() => {
                        put(
                          call(screen, "get", [field]),
                          "value",
                          v("New input"),
                        )
                        |> ignore
                        call(call(screen, "get", [field]), "fire", [v("input")])
                        |> ignore
                        undef()
                      }),
                    ])
                    |> ignore
                  }
                  undef()
                }),
              )
            })
            |> ignore
            wait(() => {
              call(lookup(call(screen, "buttons", []), v(0)), "fire", [
                v("click"),
              ])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(
                    call(screen, "get", [v("library-status")]),
                    "textContent",
                  ),
                  make(global_value("RegExp"), [
                    v("Edits changed during reopen"),
                    v(""),
                  ]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(call(screen, "get", [field]), "value"), v("New input")],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(call(screen, "get", [v("comparison")]), "textContent"),
                  current,
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [prop(storage, "writes"), sequence([])],
              )
            })
            |> ignore
          }
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "new empty pending journal or removed bytes after discovery block opening without changing the current view",
      ),
      v(() => {
        promise(() => {
          for
            mutate in entries(
              sequence([
                v((storage : V) => {
                  call(prop(storage, "values"), "set", [
                    combine(key.val, v("/pending")),
                    v(""),
                  ])
                }),
                v((storage : V) => {
                  call(prop(storage, "values"), "delete", [key.val])
                }),
              ]),
            ) {
            let group_12694 = wait(() => saved())
            let storage = prop(group_12694, "storage")
            let screen = @host.checked(() => ui(storage))
            wait(() => call(screen, "refresh", [])) |> ignore
            wait(() => {
              call(lookup(call(screen, "buttons", []), v(1)), "fire", [
                v("click"),
              ])
            })
            |> ignore
            let current = @host.checked(() => {
              prop(call(screen, "get", [v("comparison")]), "textContent")
            })
            @host.checked(() => invoke(mutate, [storage])) |> ignore
            wait(() => {
              call(lookup(call(screen, "buttons", []), v(0)), "fire", [
                v("click"),
              ])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(call(screen, "get", [v("comparison")]), "textContent"),
                  current,
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(call(screen, "get", [v("revision")]), "value"), v("r2")],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(
                    call(screen, "get", [v("library-status")]),
                    "textContent",
                  ),
                  make(global_value("RegExp"), [
                    v("current study and edits were kept"),
                    v(""),
                  ]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [prop(storage, "writes"), sequence([])],
              )
            })
            |> ignore
          }
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "repeated clicks cannot launch concurrent opens or a refresh while an open verifies",
      ),
      v(() => {
        promise(() => {
          let group_13308 = wait(() => saved())
          let storage = prop(group_13308, "storage")
          let screen = @host.checked(() => ui(storage))
          wait(() => call(screen, "refresh", [])) |> ignore
          let first = @host.checked(() => {
            call(lookup(call(screen, "buttons", []), v(0)), "fire", [v("click")])
          })
          let second = @host.checked(() => {
            call(lookup(call(screen, "buttons", []), v(1)), "fire", [v("click")])
          })
          let refresh = @host.checked(() => call(screen, "refresh", []))
          wait(() => {
            call(global_value("Promise"), "all", [
              sequence([first, second, refresh]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("revision")]), "value"),
              v("r1"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "buttons", []), "length"),
              v(2),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(storage, "writes"), sequence([])],
            )
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "the aggregate byte budget limits inspection without labeling skipped evidence corrupt",
      ),
      v(() => {
        promise(() => {
          let group_13818 = wait(() => saved())
          let storage = prop(group_13818, "storage")
          let store = prop(group_13818, "store")
          for selected in entries(sequence([key.val, second_key.val])) {
            let record = @host.checked(() => {
              call(global_value("JSON"), "parse", [
                call(prop(storage, "values"), "get", [selected]),
              ])
            })
            @host.checked(() => {
              put(
                record,
                "retainedExtra",
                call(v("x"), "repeat", [v(17.0 * 1024.0 * 1024.0)]),
              )
            })
            |> ignore
            @host.checked(() => {
              call(prop(storage, "values"), "set", [
                selected,
                call(global_value("JSON"), "stringify", [record]),
              ])
            })
            |> ignore
          }
          let result_value = wait(() => call(store, "catalogue", []))
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [
                call(prop(result_value, "entries"), "map", [
                  v((x : V) => prop(x, "state")),
                ]),
                sequence([v("verified"), v("limited")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(result_value, "truncated"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(storage, "writes"), sequence([])],
            )
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "a concurrently replaced oversized snapshot is never parsed during discovery or selected open",
      ),
      v(() => {
        promise(() => {
          for mode in entries(sequence([v("discovery"), v("open")])) {
            let group_14444 = wait(() => saved())
            let storage = prop(group_14444, "storage")
            let store = prop(group_14444, "store")
            let screen = @host.checked(() => ui(storage))
            if truthy(v(same(mode, v("open")))) {
              wait(() => call(screen, "refresh", [])) |> ignore
            }
            let huge = @host.checked(() => {
              combine(
                call(prop(storage, "values"), "get", [key.val]),
                call(v(" "), "repeat", [
                  combine(
                    prop(
                      prop(
                        prop(api_bindings, "dependency_3"),
                        "STUDY_LIBRARY_LIMITS",
                      ),
                      "recordBytes",
                    ),
                    v(1),
                  ),
                ]),
              )
            })
            let mut reads = v(0)
            @host.checked(() => {
              put(
                storage,
                "onRead",
                v((selected : V) => {
                  if truthy(
                      then_value(v(same(selected, key.val)), () => {
                        v(
                          same(
                            {
                              reads = combine(reads, v(1))
                              reads
                            },
                            if truthy(v(same(mode, v("discovery")))) {
                              v(2)
                            } else {
                              v(1)
                            },
                          ),
                        )
                      }),
                    ) {
                    call(prop(storage, "values"), "set", [key.val, huge])
                    |> ignore
                  }
                  undef()
                }),
              )
            })
            |> ignore
            let parse = prop(global_value("JSON"), "parse")
            let mut parsed_oversize = v(false)
            @host.checked(() => {
              put(
                global_value("JSON"),
                "parse",
                invoke(prop(api_bindings, "methodRest"), [
                  v((receiver : V, value : V, args : V) => {
                    if truthy(
                        then_value(v(same(v(type_name(value)), v("string"))), () => {
                          v(
                            scalar(value, "length") >
                            number(
                              prop(
                                prop(
                                  prop(api_bindings, "dependency_3"),
                                  "STUDY_LIBRARY_LIMITS",
                                ),
                                "recordBytes",
                              ),
                            ),
                          )
                        }),
                      ) {
                      ({
                        parsed_oversize = v(true)
                        parsed_oversize
                      })
                      |> ignore
                    }
                    return call(
                      parse,
                      "call",
                      spread([
                        sequence([receiver]),
                        sequence([value]),
                        v(call(global_value("Array"), "from", [args])),
                      ]).cast(),
                    )
                  }),
                ]),
              )
            })
            |> ignore
            let attempted = wrap_async(() => {
              if truthy(v(same(mode, v("discovery")))) {
                let result_value = wait(() => call(store, "catalogue", []))
                @host.checked(() => {
                  call(
                    prop(prop(api_bindings, "dependency_0"), "default"),
                    "equal",
                    [
                      prop(
                        call(prop(result_value, "entries"), "find", [
                          v((entry : V) => {
                            v(same(prop(entry, "revision"), v("r1")))
                          }),
                        ]),
                        "state",
                      ),
                      v("changed"),
                    ],
                  )
                })
                |> ignore
              } else {
                wait(() => {
                  call(lookup(call(screen, "buttons", []), v(0)), "fire", [
                    v("click"),
                  ])
                })
                |> ignore
                @host.checked(() => {
                  call(
                    prop(prop(api_bindings, "dependency_0"), "default"),
                    "match",
                    [
                      prop(
                        call(screen, "get", [v("library-status")]),
                        "textContent",
                      ),
                      make(global_value("RegExp"), [
                        v("changed since discovery"),
                        v(""),
                      ]),
                    ],
                  )
                })
                |> ignore
                @host.checked(() => {
                  call(
                    prop(prop(api_bindings, "dependency_0"), "default"),
                    "equal",
                    [prop(call(screen, "get", [v("id")]), "value"), v("")],
                  )
                })
                |> ignore
              }
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "equal",
                  [
                    parsed_oversize,
                    v(false),
                    v(
                      "Only the budgeted, selected immutable snapshot may be decoded",
                    ),
                  ],
                )
              })
              |> ignore
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "deepEqual",
                  [prop(storage, "writes"), sequence([])],
                )
              })
              |> ignore
              fallthrough
            })
            @host.checked(() => put(global_value("JSON"), "parse", parse))
            |> ignore
            match attempted {
              Ok(value) => if !same(value, fallthrough) { return value }
              Err(thrown) => return @host.reject(thrown)
            }
          }
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "inventory additions and same-count replacements during validation disclose an incomplete list",
      ),
      v(() => {
        promise(() => {
          for replace in entries(sequence([v(false), v(true)])) {
            let group_15814 = wait(() => saved())
            let storage = prop(group_15814, "storage")
            let store = prop(group_15814, "store")
            let mut once = v(false)
            @host.checked(() => {
              put(
                storage,
                "onRead",
                v((selected : V) => {
                  if truthy(
                      then_value(v(same(selected, key.val)), () => {
                        v(!truthy(once))
                      }),
                    ) {
                    ({
                      once = v(true)
                      once
                    })
                    |> ignore
                    invoke(global_value("queueMicrotask"), [
                      v(() => {
                        if truthy(replace) {
                          call(prop(storage, "values"), "delete", [
                            second_key.val,
                          ])
                          |> ignore
                        }
                        call(prop(storage, "values"), "set", [
                          v("moonmoon.study.v1/new-study/r9"),
                          v("{}"),
                        ])
                        |> ignore
                        undef()
                      }),
                    ])
                    |> ignore
                  }
                  undef()
                }),
              )
            })
            |> ignore
            let result_value = wait(() => call(store, "catalogue", []))
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(result_value, "inventoryChanged"), v(true)],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(result_value, "truncated"), v(true)],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [prop(storage, "writes"), sequence([])],
              )
            })
            |> ignore
          }
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "actual refresh warns when the saved inventory changes instead of presenting a complete catalogue",
      ),
      v(() => {
        promise(() => {
          let group_16426 = wait(() => saved())
          let storage = prop(group_16426, "storage")
          let screen = @host.checked(() => ui(storage))
          let mut once = v(false)
          @host.checked(() => {
            put(
              storage,
              "onRead",
              v((selected : V) => {
                if truthy(
                    then_value(v(same(selected, key.val)), () => {
                      v(!truthy(once))
                    }),
                  ) {
                  ({
                    once = v(true)
                    once
                  })
                  |> ignore
                  invoke(global_value("queueMicrotask"), [
                    v(() => {
                      call(prop(storage, "values"), "set", [
                        v("moonmoon.study.v1/new-study/r9"),
                        v("{}"),
                      ])
                    }),
                  ])
                  |> ignore
                }
                undef()
              }),
            )
          })
          |> ignore
          wait(() => call(screen, "refresh", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("library-status")]), "textContent"),
              make(global_value("RegExp"), [
                v("inventory changed.*incomplete"),
                v(""),
              ]),
            ])
          })
          |> ignore
          wait(() => call(screen, "refresh", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(call(screen, "text", []), "includes", [v("new-study / r9")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(storage, "writes"), sequence([])],
            )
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
