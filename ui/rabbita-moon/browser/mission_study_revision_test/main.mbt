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
  wait,
  promise,
  throw_value,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let previous_text : Ref[V] = Ref(undef())

///|
let current_text : Ref[V] = Ref(undef())

///|
let previous : Ref[V] = Ref(undef())

///|
let current : Ref[V] = Ref(undef())

///|
let pair : Ref[V] = Ref(undef())

///|
fn changed(text : V, change : V) -> V {
  promise(() => {
    let envelope = @host.checked(() => {
      call(global_value("JSON"), "parse", [text])
    })
    let dossier = @host.checked(() => {
      call(global_value("JSON"), "parse", [prop(envelope, "dossier_json")])
    })
    wait(() => invoke(change, [dossier])) |> ignore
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
        invoke(prop(prop(api_bindings, "dependency_3"), "sha256"), [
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
#export_name("method__Storage__getItem__1")
pub fn storage_get_item(receiver : V, key : V) -> V {
  return coalesce(call(prop(receiver, "values"), "get", [key]), () => absent)
}

///|
#export_name("method__Storage__setItem__2")
pub fn storage_set_item(receiver : V, key : V, value : V) -> V {
  call(prop(receiver, "writes"), "push", [key]) |> ignore
  call(prop(receiver, "values"), "set", [key, value]) |> ignore
  undef()
}

///|
#export_name("method__Storage__removeItem__1")
pub fn storage_remove_item(receiver : V, key : V) -> V {
  call(prop(receiver, "writes"), "push", [key]) |> ignore
  call(prop(receiver, "values"), "delete", [key]) |> ignore
  undef()
}

///|
#export_name("base__Storage__Object__0")
pub fn storage_init(receiver : V) -> V {
  ignore(put(receiver, "values", make(global_value("Map"), [])))
  ignore(put(receiver, "writes", sequence([])))
  undef()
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
    if truthy(prop(receiver, "disabled")) {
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
let walk : Ref[V] = Ref(undef())

///|
fn ui(arg_0 : V) -> V {
  let storage = default_value(arg_0, () => {
    make(prop(api_bindings, "Storage"), [])
  })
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
        call(invoke(walk.val, [panel]), "find", [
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
  let client = make(global_value("Proxy"), [
    obj([]),
    obj([
      (
        "get",
        v((__value : V, name : V) => {
          v(() => {
            call(calls, "push", [name]) |> ignore
            return throw_value(
              invoke(global_value("Error"), [v("Execution not expected")]),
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
      client,
    ])
  })
  invoke(bind, []) |> ignore
  let get_value = v((id : V) => {
    call(document, "getElementById", [combine(v("study-"), id)])
  })
  let upload = v((id : V, text : V, arg_2 : V) => {
    promise(() => {
      let reader = default_value(arg_2, () => {
        v(() => promise(() => { return text }))
      })
      @host.checked(() => {
        put(
          invoke(get_value, [id]),
          "files",
          sequence([
            obj([
              ("size", call(global_value("Buffer"), "byteLength", [text])),
              ("text", reader),
            ]),
          ]),
        )
      })
      |> ignore
      wait(() => call(invoke(get_value, [id]), "fire", [v("change")])) |> ignore
      undef()
    })
  })
  let select_value = v((arg_0 : V, arg_1 : V) => {
    promise(() => {
      let a = default_value(arg_0, () => v("q11-b"))
      let b = default_value(arg_1, () => v("q11-c"))
      @host.checked(() => {
        put(invoke(get_value, [v("revision-previous-session")]), "value", a)
      })
      |> ignore
      wait(() => {
        call(invoke(get_value, [v("revision-previous-session")]), "fire", [
          v("change"),
        ])
      })
      |> ignore
      @host.checked(() => {
        put(invoke(get_value, [v("revision-current-session")]), "value", b)
      })
      |> ignore
      wait(() => {
        call(invoke(get_value, [v("revision-current-session")]), "fire", [
          v("change"),
        ])
      })
      |> ignore
      undef()
    })
  })
  return obj([
    ("panel", panel),
    ("document", document),
    ("get", get_value),
    ("storage", storage),
    ("calls", calls),
    ("bind", bind),
    ("select", select_value),
    ("upload", upload),
    (
      "text",
      v(() => {
        call(
          call(
            invoke(walk.val, [invoke(get_value, [v("revision-output")])]),
            "map",
            [v((node : V) => prop(node, "textContent"))],
          ),
          "join",
          [v("\n")],
        )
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
    previous_text.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
        make(global_value("URL"), [
          v("./fixtures/mission-study-local.json"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ])
    })
    current_text.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
        make(global_value("URL"), [
          v("./fixtures/mission-study-revised.json"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ])
    })
    previous.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_3"), "readStudy"), [
        previous_text.val,
      ])
    })
    current.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_3"), "readStudy"), [
        current_text.val,
      ])
    })
    pair.val = v((arg_0 : V, arg_1 : V) => {
      let old = default_value(arg_0, () => previous.val)
      let now = default_value(arg_1, () => current.val)
      invoke(prop(prop(api_bindings, "dependency_4"), "compareStudyRevision"), [
        old,
        now,
        v("q11-b"),
        v("q11-c"),
      ])
    })
    walk.val = v((node : V) => {
      sequence(
        spread([
          sequence([node]),
          v(
            call(global_value("Array"), "from", [
              call(prop(node, "children"), "flatMap", [walk.val]),
            ]),
          ),
        ]).cast(),
      )
    })
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "native-producer revisions expose exact paired inputs, evidence and retained one-Wh change without ranking",
      ),
      v(() => {
        let before = call(global_value("JSON"), "stringify", [
          sequence([previous.val, current.val]),
        ])
        let comparison = invoke(pair.val, [])
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(comparison, "comparable"),
          v(true),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "deepEqual", [
          call(prop(comparison, "metrics"), "find", [
            v((row : V) => v(same(prop(row, "label"), v("Energy margin")))),
          ]),
          obj([
            ("label", v("Energy margin")),
            ("unit", v("Wh")),
            ("before", v(-622.3333333333334)),
            ("after", v(-621.3333333333334)),
            ("delta", v(1)),
          ]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "deepEqual", [
          prop(comparison, "baselineChanges"),
          sequence([]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "deepEqual", [
          prop(comparison, "sourceChanges"),
          sequence([]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
          call(prop(comparison, "inputChanges"), "some", [
            v((row : V) => {
              then_value(
                then_value(v(same(prop(row, "key"), v("environment"))), () => {
                  v(
                    same(
                      prop(prop(prop(row, "before"), "path_cells"), "length"),
                      v(5),
                    ),
                  )
                }),
                () => {
                  v(
                    same(
                      prop(prop(prop(row, "after"), "path_cells"), "length"),
                      v(4),
                    ),
                  )
                },
              )
            }),
          ]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
          call(
            prop(lookup(prop(comparison, "retained"), v(0)), "blockers"),
            "includes",
            [v("path cell 4,3 is absent from terrain source")],
          ),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
          call(prop(comparison, "retained"), "every", [
            v((row : V) => {
              then_value(v(same(prop(row, "decision"), v("rejected"))), () => {
                call(prop(row, "blockers"), "some", [
                  v((b : V) => call(b, "includes", [v("energy margin")])),
                ])
              })
            }),
          ]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            prop(prop(prop(comparison, "evidence"), "current"), "result_ref"),
            "digest",
          ),
          prop(lookup(prop(current.val, "alternatives"), v(1)), "result_digest"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          call(global_value("JSON"), "stringify", [
            sequence([previous.val, current.val]),
          ]),
          before,
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "session pairing is explicit even when the same ID exists in both dossiers",
      ),
      v(() => {
        call(prop(prop(api_bindings, "dependency_0"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_4"), "compareStudyRevision"),
              [previous.val, current.val],
            )
          }),
          make(global_value("RegExp"), [v("Choose an exact"), v("")]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "throws", [
          v(() => {
            invoke(
              prop(prop(api_bindings, "dependency_4"), "compareStudyRevision"),
              [previous.val, current.val, v("q11-a"), v("q11-b")],
            )
          }),
          make(global_value("RegExp"), [v("Choose an exact"), v("")]),
        ])
        |> ignore
        let reference = invoke(
          prop(prop(api_bindings, "dependency_4"), "compareStudyRevision"),
          [previous.val, current.val, v("q11-a"), v("q11-a")],
        )
        call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
          call(prop(reference, "metrics"), "every", [
            v((row : V) => v(same(prop(row, "delta"), v(0)))),
          ]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "deepEqual", [
          prop(reference, "inputChanges"),
          sequence([]),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "changed source-bound site revision with valid hashes withholds all cross-revision deltas",
      ),
      v(() => {
        promise(() => {
          let text = {
            let pending_item = changed(
              current_text.val,
              v((dossier : V) => {
                promise(() => {
                  @host.checked(() => {
                    put(prop(dossier, "site"), "revision", v("survey-r2"))
                  })
                  |> ignore
                  @host.checked(() => {
                    put(
                      prop(dossier, "site"),
                      "uncertainty",
                      v("New coverage requires independent review"),
                    )
                  })
                  |> ignore
                  for alternative in entries(prop(dossier, "alternatives")) {
                    let baseline = @host.checked(() => {
                      call(global_value("JSON"), "parse", [
                        prop(alternative, "baseline_json"),
                      ])
                    })
                    @host.checked(() => {
                      put(baseline, "site", prop(dossier, "site"))
                    })
                    |> ignore
                    @host.checked(() => {
                      put(
                        alternative,
                        "baseline_json",
                        call(global_value("JSON"), "stringify", [baseline]),
                      )
                    })
                    |> ignore
                    put(
                      alternative,
                      "baseline_digest",
                      wait(() => {
                        invoke(
                          prop(prop(api_bindings, "dependency_3"), "sha256"),
                          [prop(alternative, "baseline_json")],
                        )
                      }),
                    )
                    |> ignore
                  }
                  undef()
                })
              }),
            )
            wait(() => pending_item)
          }
          let comparison = {
            let arguments : FixedArray[V] = [
              previous.val,
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_3"), "readStudy"), [
                  text,
                ])
              }),
            ]
            @host.checked(() => invoke(pair.val, arguments))
          }
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(comparison, "comparable"),
              v(false),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [
                call(prop(comparison, "baselineChanges"), "map", [
                  v((row : V) => prop(row, "key")),
                ]),
                sequence([v("site")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(prop(comparison, "metrics"), "every", [
                v((row : V) => v(same(prop(row, "delta"), absent))),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(lookup(prop(comparison, "metrics"), v(3)), "after"),
              prop(
                prop(
                  prop(
                    lookup(prop(current.val, "alternatives"), v(1)),
                    "result",
                  ),
                  "energy",
                ),
                "margin_wh",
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
        "supporting evidence additions and changed bytes prevent misleading common-baseline comparisons",
      ),
      v(() => {
        promise(() => {
          let with_source = v((text : V) => {
            promise(() => {
              changed(
                text,
                v((dossier : V) => {
                  promise(() => {
                    call(prop(dossier, "sources"), "push", [
                      obj([
                        ("artifact_ref", v("evidence/dataset-note.txt")),
                        ("text", v("Updated source limits")),
                        (
                          "digest",
                          wait(() => {
                            invoke(
                              prop(prop(api_bindings, "dependency_3"), "sha256"),
                              [v("Updated source limits")],
                            )
                          }),
                        ),
                      ]),
                    ])
                    |> ignore
                    undef()
                  })
                }),
              )
            })
          })
          let with_added = {
            let pending_item = invoke(
              prop(prop(api_bindings, "dependency_3"), "readStudy"),
              [wait(() => invoke(with_source, [current_text.val]))],
            )
            wait(() => pending_item)
          }
          let addition = @host.checked(() => {
            invoke(pair.val, [previous.val, with_added])
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(addition, "comparable"),
              v(false),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [
                call(prop(addition, "sourceChanges"), "map", [
                  v((row : V) => prop(row, "key")),
                ]),
                sequence([v("evidence/dataset-note.txt")]),
              ],
            )
          })
          |> ignore
          let old = {
            let pending_item = invoke(
              prop(prop(api_bindings, "dependency_3"), "readStudy"),
              [wait(() => invoke(with_source, [previous_text.val]))],
            )
            wait(() => pending_item)
          }
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(invoke(pair.val, [old, with_added]), "comparable"),
              v(true),
            ])
          })
          |> ignore
          let updated = {
            let pending_item = invoke(
              prop(prop(api_bindings, "dependency_3"), "readStudy"),
              [
                {
                  let pending_item = changed(
                    prop(with_added, "text"),
                    v((dossier : V) => {
                      promise(() => {
                        let source = @host.checked(() => {
                          call(prop(dossier, "sources"), "find", [
                            v((row : V) => {
                              v(
                                same(
                                  prop(row, "artifact_ref"),
                                  v("evidence/dataset-note.txt"),
                                ),
                              )
                            }),
                          ])
                        })
                        @host.checked(() => {
                          put(source, "text", v("More uncertain coverage"))
                        })
                        |> ignore
                        put(
                          source,
                          "digest",
                          wait(() => {
                            invoke(
                              prop(prop(api_bindings, "dependency_3"), "sha256"),
                              [prop(source, "text")],
                            )
                          }),
                        )
                        |> ignore
                        undef()
                      })
                    }),
                  )
                  wait(() => pending_item)
                },
              ],
            )
            wait(() => pending_item)
          }
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(invoke(pair.val, [old, updated]), "comparable"),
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
        "revision lineage is reported only by exact parent digest and conflicting same-identity evidence is incomparable",
      ),
      v(() => {
        promise(() => {
          let linked = {
            let pending_item = invoke(
              prop(prop(api_bindings, "dependency_3"), "readStudy"),
              [
                wait(() => {
                  changed(
                    current_text.val,
                    v((dossier : V) => {
                      put(
                        dossier,
                        "parent_digest",
                        prop(prop(previous.val, "envelope"), "dossier_digest"),
                      )
                      |> ignore
                      undef()
                    }),
                  )
                }),
              ],
            )
            wait(() => pending_item)
          }
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(invoke(pair.val, [previous.val, linked]), "directParent"),
              v(true),
            ])
          })
          |> ignore
          let conflict = {
            let pending_item = invoke(
              prop(prop(api_bindings, "dependency_3"), "readStudy"),
              [
                wait(() => {
                  changed(
                    current_text.val,
                    v((dossier : V) => {
                      put(dossier, "revision", v("r1")) |> ignore
                      undef()
                    }),
                  )
                }),
              ],
            )
            wait(() => pending_item)
          }
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                invoke(pair.val, [previous.val, conflict]),
                "identityConflict",
              ),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(
                prop(invoke(pair.val, [previous.val, conflict]), "metrics"),
                "every",
                [v((row : V) => v(same(prop(row, "delta"), absent)))],
              ),
            ])
          })
          |> ignore
          let same_value = @host.checked(() => {
            invoke(
              prop(prop(api_bindings, "dependency_4"), "compareStudyRevision"),
              [previous.val, previous.val, v("q11-a"), v("q11-b")],
            )
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(same_value, "sameDossier"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(same_value, "directParent"),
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
        "actual study-panel handlers compare while review edits remain unsaved and never write or execute",
      ),
      v(() => {
        promise(() => {
          let screen = @host.checked(() => ui(undef()))
          @host.checked(() => call(screen, "bind", [])) |> ignore
          @host.checked(() => call(screen, "bind", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                call(invoke(walk.val, [prop(screen, "panel")]), "filter", [
                  v((node : V) => {
                    v(same(prop(node, "id"), v("study-revision-comparison")))
                  }),
                ]),
                "length",
              ),
              v(1),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("revision-file")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          wait(() => call(screen, "upload", [v("file"), current_text.val]))
          |> ignore
          @host.checked(() => {
            put(
              call(screen, "get", [v("reviewer")]),
              "value",
              v("Pending reviewer"),
            )
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("reviewer")]), "fire", [v("input")])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(screen, "get", [v("rationale")]),
              "value",
              v("Keep both energy blockers"),
            )
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("rationale")]), "fire", [v("input")])
          })
          |> ignore
          let before = @host.checked(() => {
            prop(call(screen, "get", [v("comparison")]), "textContent")
          })
          wait(() => {
            call(screen, "upload", [v("revision-file"), previous_text.val])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [
                v("Choose both sessions explicitly"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                call(screen, "get", [v("revision-previous-session")]),
                "value",
              ),
              v(""),
            ])
          })
          |> ignore
          wait(() => call(screen, "select", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [v("\\+1 Wh"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [v("path cell 4,3 is absent"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [v("-621.3333333333334 Wh"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [v("No new native replay"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("comparison")]), "textContent"),
              before,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("reviewer")]), "value"),
              v("Pending reviewer"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("rationale")]), "value"),
              v("Keep both energy blockers"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(prop(screen, "storage"), "writes"), sequence([])],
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
          wait(() => {
            call(call(screen, "get", [v("revision-clear")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(screen, "text", []),
              v(""),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("reviewer")]), "value"),
              v("Pending reviewer"),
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
        "failed and oversized prior imports preserve the existing pair and reject before file reads where possible",
      ),
      v(() => {
        promise(() => {
          let screen = @host.checked(() => ui(undef()))
          wait(() => call(screen, "upload", [v("file"), current_text.val]))
          |> ignore
          wait(() => {
            call(screen, "upload", [v("revision-file"), previous_text.val])
          })
          |> ignore
          wait(() => call(screen, "select", [])) |> ignore
          let before = @host.checked(() => call(screen, "text", []))
          wait(() => call(screen, "upload", [v("revision-file"), v("{broken")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(screen, "text", []),
              before,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("revision-status")]), "textContent"),
              make(global_value("RegExp"), [v("unavailable"), v("")]),
            ])
          })
          |> ignore
          let mut reads = v(0)
          @host.checked(() => {
            put(
              call(screen, "get", [v("revision-file")]),
              "files",
              sequence([
                obj([
                  ("size", v(8388609)),
                  (
                    "text",
                    v(() => {
                      promise(() => {
                        ({
                          let prior = reads
                          ({
                            reads = combine(reads, v(1))
                            reads
                          })
                          |> ignore
                          prior
                        })
                        |> ignore
                        return previous_text.val
                      })
                    }),
                  ),
                ]),
              ]),
            )
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("revision-file")]), "fire", [
              v("change"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              reads,
              v(0),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(screen, "text", []),
              before,
            ])
          })
          |> ignore
          let tampered = @host.checked(() => {
            call(global_value("JSON"), "parse", [previous_text.val])
          })
          @host.checked(() => {
            put(
              tampered,
              "dossier_json",
              combine(prop(tampered, "dossier_json"), v(" ")),
            )
          })
          |> ignore
          wait(() => {
            call(screen, "upload", [
              v("revision-file"),
              call(global_value("JSON"), "stringify", [tampered]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("revision-status")]), "textContent"),
              make(global_value("RegExp"), [v("digest changed"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(screen, "text", []),
              before,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(prop(screen, "storage"), "writes"), sequence([])],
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
        "clear and newer file selections supersede pending reads without reopening stale comparisons",
      ),
      v(() => {
        promise(() => {
          let screen = @host.checked(() => ui(undef()))
          wait(() => call(screen, "upload", [v("file"), current_text.val]))
          |> ignore
          let mut release = undef()
          let pending = @host.checked(() => {
            call(screen, "upload", [
              v("revision-file"),
              previous_text.val,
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
            ])
          })
          wait(() => {
            call(call(screen, "get", [v("revision-clear")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => invoke(release, [previous_text.val])) |> ignore
          wait(() => pending) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(screen, "text", []),
              v(""),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("revision-status")]), "textContent"),
              make(global_value("RegExp"), [v("cleared"), v("")]),
            ])
          })
          |> ignore
          let mut old_release = undef()
          let old = @host.checked(() => {
            call(screen, "upload", [
              v("revision-file"),
              previous_text.val,
              v(() => {
                make(global_value("Promise"), [
                  v((resolve : V) => {
                    ({
                      old_release = resolve
                      old_release
                    })
                    |> ignore
                    undef()
                  }),
                ])
              }),
            ])
          })
          wait(() => {
            call(screen, "upload", [v("revision-file"), current_text.val])
          })
          |> ignore
          @host.checked(() => invoke(old_release, [previous_text.val]))
          |> ignore
          wait(() => old) |> ignore
          wait(() => call(screen, "select", [v("q11-a"), v("q11-c")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [
                v("Both selections use the same exact dossier"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(
                prop(
                  call(screen, "get", [v("revision-previous-session")]),
                  "children",
                ),
                "some",
                [v((node : V) => v(same(prop(node, "value"), v("q11-b"))))],
              ),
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
        "opening another current revision resets pair choices and prevents delayed prior reads attaching to it",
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
          wait(() => call(store, "save", [previous.val, absent, absent]))
          |> ignore
          wait(() => call(store, "save", [current.val, absent, absent]))
          |> ignore
          @host.checked(() => put(storage, "writes", sequence([]))) |> ignore
          let screen = @host.checked(() => ui(storage))
          let open_value = v((revision : V) => {
            promise(() => {
              @host.checked(() => {
                put(call(screen, "get", [v("id")]), "value", v("local-study"))
              })
              |> ignore
              @host.checked(() => {
                put(call(screen, "get", [v("revision")]), "value", revision)
              })
              |> ignore
              wait(() => {
                call(call(screen, "get", [v("reopen")]), "fire", [v("click")])
              })
              |> ignore
              undef()
            })
          })
          wait(() => invoke(open_value, [v("r2")])) |> ignore
          wait(() => {
            call(screen, "upload", [v("revision-file"), previous_text.val])
          })
          |> ignore
          wait(() => call(screen, "select", [])) |> ignore
          let mut release = undef()
          let pending = @host.checked(() => {
            call(screen, "upload", [
              v("revision-file"),
              previous_text.val,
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
            ])
          })
          wait(() => invoke(open_value, [v("r1")])) |> ignore
          @host.checked(() => invoke(release, [previous_text.val])) |> ignore
          wait(() => pending) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(screen, "text", []),
              v(""),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                call(screen, "get", [v("revision-previous-session")]),
                "value",
              ),
              v(""),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("revision-status")]), "textContent"),
              make(global_value("RegExp"), [v("Current dossier changed"), v("")]),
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
        "untrusted study limits render as inert text and rejected current imports preserve comparison",
      ),
      v(() => {
        promise(() => {
          let hostile = wait(() => {
            changed(
              previous_text.val,
              v((dossier : V) => {
                call(prop(dossier, "limitations"), "push", [
                  v("<img src=x onerror=alert(1)>"),
                ])
                |> ignore
                undef()
              }),
            )
          })
          let screen = @host.checked(() => ui(undef()))
          wait(() => call(screen, "upload", [v("file"), current_text.val]))
          |> ignore
          wait(() => call(screen, "upload", [v("revision-file"), hostile]))
          |> ignore
          wait(() => call(screen, "select", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [
                v("<img src=x onerror=alert\\(1\\)>"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(
                invoke(walk.val, [call(screen, "get", [v("revision-output")])]),
                "every",
                [v((node : V) => v(same(prop(node, "innerHTML"), undef())))],
              ),
            ])
          })
          |> ignore
          let before = @host.checked(() => call(screen, "text", []))
          wait(() => call(screen, "upload", [v("file"), v("{broken")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(screen, "text", []),
              before,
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
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "incomparable prior sources show separate retained observations and saving still binds only the current review",
      ),
      v(() => {
        promise(() => {
          let different = {
            let pending_item = changed(
              previous_text.val,
              v((dossier : V) => {
                promise(() => {
                  call(prop(dossier, "sources"), "push", [
                    obj([
                      ("artifact_ref", v("evidence/old-coverage.txt")),
                      ("text", v("Prior uncertainty")),
                      (
                        "digest",
                        wait(() => {
                          invoke(
                            prop(prop(api_bindings, "dependency_3"), "sha256"),
                            [v("Prior uncertainty")],
                          )
                        }),
                      ),
                    ]),
                  ])
                  |> ignore
                  undef()
                })
              }),
            )
            wait(() => pending_item)
          }
          let screen = @host.checked(() => ui(undef()))
          wait(() => call(screen, "upload", [v("file"), current_text.val]))
          |> ignore
          wait(() => call(screen, "upload", [v("revision-file"), different]))
          |> ignore
          wait(() => call(screen, "select", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [
                v(
                  "Incomparable: common baseline or supporting source identities changed",
                ),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [
                v("numeric deltas are withheld"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "doesNotMatch",
              [
                call(screen, "text", []),
                make(global_value("RegExp"), [v("\\+1 Wh"), v("")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [v("-622.3333333333334 Wh"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [v("-621.3333333333334 Wh"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(screen, "get", [v("reviewer")]),
              "value",
              v("Current reviewer"),
            )
          })
          |> ignore
          @host.checked(() => {
            put(call(screen, "get", [v("choice")]), "value", v("none"))
          })
          |> ignore
          @host.checked(() => {
            put(
              call(screen, "get", [v("rationale")]),
              "value",
              v("Both runs remain rejected"),
            )
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("save")]), "fire", [v("click")])
          })
          |> ignore
          let loaded = wait(() => {
            call(
              make(prop(prop(api_bindings, "dependency_3"), "StudyStore"), [
                prop(screen, "storage"),
              ]),
              "open",
              [v("local-study"), v("r2")],
            )
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(loaded, "review"), "dossierDigest"),
              prop(prop(current.val, "envelope"), "dossier_digest"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(loaded, "review"), "reviewer"),
              v("Current reviewer"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(prop(prop(screen, "storage"), "values"), "has", [
                v("moonmoon.study.v1/local-study/r1"),
              ]),
              v(false),
            ])
          })
          |> ignore
          let comparison = @host.checked(() => call(screen, "text", []))
          wait(() => {
            call(call(screen, "get", [v("reopen")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(screen, "text", []),
              comparison,
              v("same exact current evidence keeps the inspected pair"),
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
