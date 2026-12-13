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
  optional_invoke,
  wait,
  promise,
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
let key : Ref[V] = Ref(undef())

///|
let local_review : Ref[V] = Ref(undef())

///|
#export_name("base__Storage__Object__0")
pub fn storage_init(receiver : V) -> V {
  put(receiver, "values", make(global_value("Map"), [])) |> ignore
  put(receiver, "mode", v("")) |> ignore
  put(receiver, "once", v(false)) |> ignore
  undef()
}

///|
#export_name("method__Storage__getItem__1")
pub fn storage_get_item(receiver : V, key : V) -> V {
  if truthy(v(same(prop(receiver, "mode"), v("read-blocked")))) {
    return throw_value(make(global_value("Error"), [v("SecurityError")]))
  }
  return coalesce(call(prop(receiver, "values"), "get", [key]), () => absent)
}

///|
#export_name("method__Storage__setItem__2")
pub fn storage_set_item(receiver : V, key : V, value : V) -> V {
  if truthy(
      fallback(v(same(prop(receiver, "mode"), v("quota"))), () => {
        then_value(v(same(prop(receiver, "mode"), v("before-record"))), () => {
          v(!truthy(call(key, "endsWith", [v("/pending")])))
        })
      }),
    ) {
    return throw_value(make(global_value("Error"), [v("QuotaExceededError")]))
  }
  call(prop(receiver, "values"), "set", [key, value]) |> ignore
  if truthy(
      then_value(v(same(prop(receiver, "mode"), v("after-record"))), () => {
        v(!truthy(call(key, "endsWith", [v("/pending")])))
      }),
    ) {
    return throw_value(make(global_value("Error"), [v("Acknowledgement lost")]))
  }
  undef()
}

///|
#export_name("method__Storage__removeItem__1")
pub fn storage_remove_item(receiver : V, key : V) -> V {
  if truthy(v(same(prop(receiver, "mode"), v("cleanup-blocked")))) {
    return throw_value(make(global_value("Error"), [v("Cleanup unavailable")]))
  }
  call(prop(receiver, "values"), "delete", [key]) |> ignore
  undef()
}

///|
fn revise(change : V) -> V {
  promise(() => {
    let envelope = @host.checked(() => {
      call(global_value("JSON"), "parse", [fixture_text.val])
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
#export_name("base__Element__Object__0")
pub fn element_init(receiver : V) -> V {
  put(receiver, "dataset", obj([])) |> ignore
  put(receiver, "value", v("")) |> ignore
  put(receiver, "textContent", v("")) |> ignore
  put(receiver, "events", make(global_value("Map"), [])) |> ignore
  put(receiver, "files", sequence([])) |> ignore
  put(receiver, "children", sequence([])) |> ignore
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
  undef()
}

///|
#export_name("method__Element__addEventListener__2")
pub fn element_add_event_listener(receiver : V, name : V, fn_value : V) -> V {
  call(prop(receiver, "events"), "set", [name, fn_value]) |> ignore
  undef()
}

///|
#export_name("method__Element__fire__1")
pub fn element_fire(receiver : V, name : V) -> V {
  promise(() => {
    return @host.checked(() => {
      optional_invoke(call(prop(receiver, "events"), "get", [name]), [
        obj([("preventDefault", v(() => undef()))]),
      ])
    })
  })
}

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
  let document = obj([
    ("getElementById", v((id : V) => call(ids, "get", [id]))),
    (
      "createElement",
      v((tag : V) => {
        call(global_value("Object"), "assign", [
          make(prop(api_bindings, "Element"), []),
          obj([
            ("tag", tag),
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
  ])
  invoke(prop(prop(api_bindings, "dependency_4"), "bindMissionStudy"), [
    document,
    v(() => { return storage }),
  ])
  |> ignore
  let mut get_value = undef()
  get_value = v((id : V) => call(ids, "get", [combine(v("study-"), id)]))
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
  ])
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
    key.val = v("moonmoon.study.v1/local-study/r1")
    local_review.val = obj([
      ("dossierDigest", prop(prop(fixture.val, "envelope"), "dossier_digest")),
      ("reviewer", v("Local reviewer")),
      ("choice", v("none")),
      ("rationale", v("Digital evidence only")),
      ("authority", v("digital-only")),
    ])
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "native-produced frozen dossier compares same baseline and retains negative energy",
      ),
      v(() => {
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(prop(fixture.val, "alternatives"), "length"),
          v(2),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            lookup(prop(fixture.val, "alternatives"), v(0)),
            "baseline_digest",
          ),
          prop(
            lookup(prop(fixture.val, "alternatives"), v(1)),
            "baseline_digest",
          ),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
          v(
            number(
              prop(
                prop(
                  prop(
                    lookup(prop(fixture.val, "alternatives"), v(1)),
                    "result",
                  ),
                  "energy",
                ),
                "margin_wh",
              ),
            ) <
            0.0,
          ),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            prop(lookup(prop(fixture.val, "alternatives"), v(1)), "result"),
            "result",
          ),
          v("rejected"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
          call(
            prop(
              prop(lookup(prop(fixture.val, "alternatives"), v(1)), "result"),
              "blockers",
            ),
            "some",
            [
              v((blocker : V) => {
                call(blocker, "includes", [v("absent from terrain source")])
              }),
            ],
          ),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(prop(fixture.val, "dossier"), "physical_readiness"),
          v(false),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            prop(
              prop(
                prop(lookup(prop(fixture.val, "alternatives"), v(0)), "design"),
                "environment",
              ),
              "calibration",
            ),
            "qualified",
          ),
          v(false),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "native result text survives browser persistence and fresh store exactly",
      ),
      v(() => {
        promise(() => {
          let storage = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          let store = @host.checked(() => {
            make(prop(prop(api_bindings, "dependency_4"), "StudyStore"), [
              storage,
            ])
          })
          let review = obj([
            (
              "dossierDigest",
              prop(prop(fixture.val, "envelope"), "dossier_digest"),
            ),
            ("reviewer", v("Local reviewer")),
            ("choice", v("none")),
            ("rationale", v("Negative energy remains blocked")),
            ("authority", v("digital-only")),
          ])
          let raw_value = wait(() => {
            call(store, "save", [fixture.val, review, absent])
          })
          let reopened = wait(() => {
            call(
              make(prop(prop(api_bindings, "dependency_4"), "StudyStore"), [
                storage,
              ]),
              "open",
              [v("local-study"), v("r1")],
            )
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(reopened, "observed"),
              raw_value,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                lookup(prop(prop(reopened, "study"), "alternatives"), v(1)),
                "resultText",
              ),
              prop(
                lookup(prop(fixture.val, "alternatives"), v(1)),
                "resultText",
              ),
            ])
          })
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_4"), "sha256"), [
                prop(
                  lookup(prop(prop(reopened, "study"), "alternatives"), v(1)),
                  "resultText",
                ),
              ])
            }),
            prop(
              lookup(prop(prop(reopened, "study"), "alternatives"), v(1)),
              "result_digest",
            ),
          ])
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(reopened, "review"), review],
            )
          })
          |> ignore
          wait(() => {
            call(store, "save", [
              fixture.val,
              merge([
                obj([]),
                review,
                obj([("rationale", v("Retain both digital alternatives"))]),
              ]),
              raw_value,
            ])
          })
          |> ignore
          call(
            prop(prop(api_bindings, "dependency_0"), "default"),
            "deepEqual",
            [
              prop(
                wait(() => call(store, "open", [v("local-study"), v("r1")])),
                "reviewHistory",
              ),
              sequence([review]),
            ],
          )
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "unknown post-write outcome blocks reopen and replacement until exact reconciliation",
      ),
      v(() => {
        promise(() => {
          let storage = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          let store = @host.checked(() => {
            make(prop(prop(api_bindings, "dependency_4"), "StudyStore"), [
              storage,
            ])
          })
          @host.checked(() => put(storage, "mode", v("after-record"))) |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                call(store, "save", [fixture.val, absent, absent]),
                make(global_value("RegExp"), [v("Acknowledgement lost"), v("")]),
              ],
            )
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                call(store, "open", [v("local-study"), v("r1")]),
                make(global_value("RegExp"), [v("outcome unknown"), v("")]),
              ],
            )
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                call(store, "save", [fixture.val, absent, absent]),
                make(global_value("RegExp"), [v("outcome unknown"), v("")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => put(storage, "mode", v(""))) |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
            wait(() => call(store, "reconcile", [v("local-study"), v("r1")])),
            make(global_value("RegExp"), [v("Exact save confirmed"), v("")]),
          ])
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(
              prop(
                prop(
                  wait(() => call(store, "open", [v("local-study"), v("r1")])),
                  "study",
                ),
                "envelope",
              ),
              "dossier_digest",
            ),
            prop(prop(fixture.val, "envelope"), "dossier_digest"),
          ])
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "pre-write failure retains last confirmed bytes and allows explicit retry after reconcile",
      ),
      v(() => {
        promise(() => {
          let storage = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          let store = @host.checked(() => {
            make(prop(prop(api_bindings, "dependency_4"), "StudyStore"), [
              storage,
            ])
          })
          let previous = wait(() => {
            call(store, "save", [fixture.val, absent, absent])
          })
          @host.checked(() => put(storage, "mode", v("before-record")))
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                call(store, "save", [fixture.val, local_review.val, previous]),
                make(global_value("RegExp"), [v("QuotaExceeded"), v("")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(prop(storage, "values"), "get", [key.val]),
              previous,
            ])
          })
          |> ignore
          @host.checked(() => put(storage, "mode", v(""))) |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
            wait(() => call(store, "reconcile", [v("local-study"), v("r1")])),
            make(global_value("RegExp"), [v("not applied"), v("")]),
          ])
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(
              wait(() => call(store, "open", [v("local-study"), v("r1")])),
              "observed",
            ),
            previous,
          ])
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "conflicting stored bytes and stale writers are never silently replaced",
      ),
      v(() => {
        promise(() => {
          let storage = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          let store = @host.checked(() => {
            make(prop(prop(api_bindings, "dependency_4"), "StudyStore"), [
              storage,
            ])
          })
          let raw_value = wait(() => {
            call(store, "save", [fixture.val, absent, absent])
          })
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                call(store, "save", [fixture.val, absent, absent]),
                make(global_value("RegExp"), [
                  v("another tab|already saved"),
                  v(""),
                ]),
              ],
            )
          })
          |> ignore
          @host.checked(() => put(storage, "mode", v("after-record"))) |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [call(store, "save", [fixture.val, local_review.val, raw_value])],
            )
          })
          |> ignore
          @host.checked(() => put(storage, "mode", v(""))) |> ignore
          @host.checked(() => {
            call(prop(storage, "values"), "set", [
              key.val,
              v("unexpected bytes"),
            ])
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                call(store, "reconcile", [v("local-study"), v("r1")]),
                make(global_value("RegExp"), [v("Conflicting"), v("")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(prop(storage, "values"), "has", [
                combine(key.val, v("/pending")),
              ]),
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
        "tampering, unsafe sources, physical claims and incomparable baselines are rejected",
      ),
      v(() => {
        promise(() => {
          let envelope = @host.checked(() => {
            call(global_value("JSON"), "parse", [fixture_text.val])
          })
          @host.checked(() => {
            put(
              envelope,
              "dossier_json",
              combine(prop(envelope, "dossier_json"), v(" ")),
            )
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [
                  call(global_value("JSON"), "stringify", [envelope]),
                ]),
                make(global_value("RegExp"), [v("digest changed"), v("")]),
              ],
            )
          })
          |> ignore
          ({
            let pending_item = call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [
                  wait(() => {
                    revise(
                      v((dossier : V) => {
                        put(dossier, "physical_readiness", v(true)) |> ignore
                        undef()
                      }),
                    )
                  }),
                ]),
                make(global_value("RegExp"), [v("digital-only"), v("")]),
              ],
            )
            wait(() => pending_item)
          })
          |> ignore
          ({
            let pending_item = call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [
                  wait(() => {
                    revise(
                      v((dossier : V) => {
                        put(
                          lookup(prop(dossier, "sources"), v(0)),
                          "artifact_ref",
                          v("https://example.com/x"),
                        )
                        |> ignore
                        undef()
                      }),
                    )
                  }),
                ]),
                make(global_value("RegExp"), [v("local source"), v("")]),
              ],
            )
            wait(() => pending_item)
          })
          |> ignore
          ({
            let pending_item = call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [
                  wait(() => {
                    revise(
                      v((dossier : V) => {
                        put(
                          lookup(prop(dossier, "sources"), v(0)),
                          "text",
                          combine(
                            prop(lookup(prop(dossier, "sources"), v(0)), "text"),
                            v("changed"),
                          ),
                        )
                        |> ignore
                        undef()
                      }),
                    )
                  }),
                ]),
                make(global_value("RegExp"), [v("digest changed"), v("")]),
              ],
            )
            wait(() => pending_item)
          })
          |> ignore
          ({
            let pending_item = call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [
                  wait(() => {
                    revise(
                      v((dossier : V) => {
                        put(
                          lookup(prop(dossier, "alternatives"), v(1)),
                          "baseline_digest",
                          combine(v("sha256:"), call(v("0"), "repeat", [v(64)])),
                        )
                        |> ignore
                        undef()
                      }),
                    )
                  }),
                ]),
                make(global_value("RegExp"), [
                  v("baseline digest changed"),
                  v(""),
                ]),
              ],
            )
            wait(() => pending_item)
          })
          |> ignore
          ({
            let pending_item = call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [
                  wait(() => {
                    revise(
                      v((dossier : V) => {
                        put(
                          prop(dossier, "site"),
                          "elevation_unit",
                          v("unknown"),
                        )
                        |> ignore
                        undef()
                      }),
                    )
                  }),
                ]),
                make(global_value("RegExp"), [v("units"), v("")]),
              ],
            )
            wait(() => pending_item)
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v("rehashed stale evaluation and baseline metadata are rejected"),
      v(() => {
        promise(() => {
          ({
            let pending_item = call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [
                  wait(() => {
                    revise(
                      v((dossier : V) => {
                        put(
                          prop(dossier, "site"),
                          "frame",
                          v("unrelated-frame"),
                        )
                        |> ignore
                        undef()
                      }),
                    )
                  }),
                ]),
                make(global_value("RegExp"), [
                  v("baseline does not match"),
                  v(""),
                ]),
              ],
            )
            wait(() => pending_item)
          })
          |> ignore
          let stale = {
            let pending_item = revise(
              v((dossier : V) => {
                promise(() => {
                  let source = @host.checked(() => {
                    call(prop(dossier, "sources"), "find", [
                      v((item : V) => {
                        v(
                          same(
                            prop(item, "artifact_ref"),
                            prop(
                              lookup(prop(dossier, "alternatives"), v(1)),
                              "evaluation_ref",
                            ),
                          ),
                        )
                      }),
                    ])
                  })
                  let evaluation = @host.checked(() => {
                    call(global_value("JSON"), "parse", [prop(source, "text")])
                  })
                  @host.checked(() => {
                    put(
                      prop(evaluation, "uncertainty"),
                      "route_coverage",
                      v("fully-measured-no-gaps"),
                    )
                  })
                  |> ignore
                  @host.checked(() => {
                    put(
                      source,
                      "text",
                      call(global_value("JSON"), "stringify", [evaluation]),
                    )
                  })
                  |> ignore
                  put(
                    source,
                    "digest",
                    wait(() => {
                      invoke(
                        prop(prop(api_bindings, "dependency_4"), "sha256"),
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
          }
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [
                  stale,
                ]),
                make(global_value("RegExp"), [
                  v("Evaluation does not match"),
                  v(""),
                ]),
              ],
            )
          })
          |> ignore
          let wrong_seed = {
            let pending_item = revise(
              v((dossier : V) => {
                promise(() => {
                  let source = @host.checked(() => {
                    call(prop(dossier, "sources"), "find", [
                      v((item : V) => {
                        v(
                          same(
                            prop(item, "artifact_ref"),
                            prop(
                              lookup(prop(dossier, "alternatives"), v(0)),
                              "result_ref",
                            ),
                          ),
                        )
                      }),
                    ])
                  })
                  let result_value = @host.checked(() => {
                    call(global_value("JSON"), "parse", [prop(source, "text")])
                  })
                  @host.checked(() => {
                    put(
                      result_value,
                      "seed",
                      combine(prop(result_value, "seed"), v(1)),
                    )
                  })
                  |> ignore
                  @host.checked(() => {
                    put(
                      source,
                      "text",
                      call(global_value("JSON"), "stringify", [result_value]),
                    )
                  })
                  |> ignore
                  put(
                    source,
                    "digest",
                    wait(() => {
                      invoke(
                        prop(prop(api_bindings, "dependency_4"), "sha256"),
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
          }
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [
                  wrong_seed,
                ]),
                make(global_value("RegExp"), [
                  v("Design\\/result identity mismatch"),
                  v(""),
                ]),
              ],
            )
          })
          |> ignore
          let wrong_grid = {
            let pending_item = revise(
              v((dossier : V) => {
                promise(() => {
                  let source = @host.checked(() => {
                    call(prop(dossier, "sources"), "find", [
                      v((item : V) => {
                        v(
                          same(
                            prop(item, "artifact_ref"),
                            prop(
                              lookup(prop(dossier, "alternatives"), v(0)),
                              "result_ref",
                            ),
                          ),
                        )
                      }),
                    ])
                  })
                  let result_value = @host.checked(() => {
                    call(global_value("JSON"), "parse", [prop(source, "text")])
                  })
                  @host.checked(() => {
                    put(result_value, "whole_grid_status", v("verified"))
                  })
                  |> ignore
                  @host.checked(() => {
                    put(
                      source,
                      "text",
                      call(global_value("JSON"), "stringify", [result_value]),
                    )
                  })
                  |> ignore
                  put(
                    source,
                    "digest",
                    wait(() => {
                      invoke(
                        prop(prop(api_bindings, "dependency_4"), "sha256"),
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
          }
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [
                  wrong_grid,
                ]),
                make(global_value("RegExp"), [
                  v("grid or scenario binding mismatch"),
                  v(""),
                ]),
              ],
            )
          })
          |> ignore
          let lowered_replays = {
            let pending_item = revise(
              v((dossier : V) => {
                promise(() => {
                  let source = @host.checked(() => {
                    call(prop(dossier, "sources"), "find", [
                      v((item : V) => {
                        v(
                          same(
                            prop(item, "artifact_ref"),
                            prop(
                              lookup(prop(dossier, "alternatives"), v(0)),
                              "replay_ref",
                            ),
                          ),
                        )
                      }),
                    ])
                  })
                  let replay = @host.checked(() => {
                    call(global_value("JSON"), "parse", [prop(source, "text")])
                  })
                  @host.checked(() => put(replay, "required_replays", v(1)))
                  |> ignore
                  @host.checked(() => {
                    put(
                      source,
                      "text",
                      call(global_value("JSON"), "stringify", [replay]),
                    )
                  })
                  |> ignore
                  put(
                    source,
                    "digest",
                    wait(() => {
                      invoke(
                        prop(prop(api_bindings, "dependency_4"), "sha256"),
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
          }
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [
                  lowered_replays,
                ]),
                make(global_value("RegExp"), [
                  v("Replay count does not match"),
                  v(""),
                ]),
              ],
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
        "rehashed refused or physical integration receipt and misleading bridge are rejected",
      ),
      v(() => {
        promise(() => {
          let physical = {
            let pending_item = revise(
              v((dossier : V) => {
                promise(() => {
                  let integration_ref = @host.checked(() => {
                    prop(
                      call(global_value("JSON"), "parse", [
                        prop(
                          call(prop(dossier, "sources"), "find", [
                            v((item : V) => {
                              v(
                                same(
                                  prop(item, "artifact_ref"),
                                  prop(
                                    lookup(prop(dossier, "alternatives"), v(0)),
                                    "provenance_ref",
                                  ),
                                ),
                              )
                            }),
                          ]),
                          "text",
                        ),
                      ]),
                      "moonrobo_integration_receipt_ref",
                    )
                  })
                  let integration_source = @host.checked(() => {
                    call(prop(dossier, "sources"), "find", [
                      v((item : V) => {
                        v(same(prop(item, "artifact_ref"), integration_ref))
                      }),
                    ])
                  })
                  let receipt = @host.checked(() => {
                    call(global_value("JSON"), "parse", [
                      prop(integration_source, "text"),
                    ])
                  })
                  @host.checked(() => {
                    put(receipt, "physical_execution_performed", v(true))
                  })
                  |> ignore
                  @host.checked(() => {
                    put(
                      integration_source,
                      "text",
                      call(global_value("JSON"), "stringify", [receipt]),
                    )
                  })
                  |> ignore
                  put(
                    integration_source,
                    "digest",
                    wait(() => {
                      invoke(
                        prop(prop(api_bindings, "dependency_4"), "sha256"),
                        [prop(integration_source, "text")],
                      )
                    }),
                  )
                  |> ignore
                  for alternative in entries(prop(dossier, "alternatives")) {
                    let source = @host.checked(() => {
                      call(prop(dossier, "sources"), "find", [
                        v((item : V) => {
                          v(
                            same(
                              prop(item, "artifact_ref"),
                              prop(alternative, "provenance_ref"),
                            ),
                          )
                        }),
                      ])
                    })
                    let provenance = @host.checked(() => {
                      call(global_value("JSON"), "parse", [prop(source, "text")])
                    })
                    @host.checked(() => {
                      put(
                        prop(provenance, "source_digests"),
                        string(v(0)),
                        prop(integration_source, "digest"),
                      )
                    })
                    |> ignore
                    @host.checked(() => {
                      put(
                        source,
                        "text",
                        call(global_value("JSON"), "stringify", [provenance]),
                      )
                    })
                    |> ignore
                    put(
                      source,
                      "digest",
                      wait(() => {
                        invoke(
                          prop(prop(api_bindings, "dependency_4"), "sha256"),
                          [prop(source, "text")],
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
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [
                  physical,
                ]),
                make(global_value("RegExp"), [
                  v("integration receipt is incompatible"),
                  v(""),
                ]),
              ],
            )
          })
          |> ignore
          let misleading = {
            let pending_item = revise(
              v((dossier : V) => {
                promise(() => {
                  let source = @host.checked(() => {
                    call(prop(dossier, "sources"), "find", [
                      v((item : V) => {
                        call(prop(item, "artifact_ref"), "endsWith", [
                          v("/bridge/bridge.json"),
                        ])
                      }),
                    ])
                  })
                  @host.checked(() => {
                    put(
                      source,
                      "text",
                      call(global_value("JSON"), "stringify", [
                        obj([
                          ("mode", v("physical")),
                          ("physical_transport_enabled", v(true)),
                          ("design_id", v("test-rover")),
                          (
                            "prior",
                            obj([
                              ("mode", v("simulation-only")),
                              ("physical_transport_enabled", v(false)),
                            ]),
                          ),
                        ]),
                      ]),
                    )
                  })
                  |> ignore
                  put(
                    source,
                    "digest",
                    wait(() => {
                      invoke(
                        prop(prop(api_bindings, "dependency_4"), "sha256"),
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
          }
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [
                  misleading,
                ]),
                make(global_value("RegExp"), [
                  v("bridge is not simulation-only"),
                  v(""),
                ]),
              ],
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
        "actual control handlers import, save, reopen, review and export without physical authority",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => ui(undef()))
          wait(() => call(f, "importText", [fixture_text.val])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("comparison")]), "textContent"),
              make(global_value("RegExp"), [v("energy margin -"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("comparison")]), "textContent"),
              make(global_value("RegExp"), [v("No physical authority"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("reviewer")]), "value", v("Local reviewer"))
          })
          |> ignore
          wait(() => call(call(f, "get", [v("reviewer")]), "fire", [v("input")]))
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("choice")]), "value", v("none"))
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("rationale")]),
              "value",
              v("Energy blocker remains"),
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
          let restarted = @host.checked(() => ui(prop(f, "storage")))
          @host.checked(() => {
            put(call(restarted, "get", [v("id")]), "value", v("local-study"))
          })
          |> ignore
          @host.checked(() => {
            put(call(restarted, "get", [v("revision")]), "value", v("r1"))
          })
          |> ignore
          wait(() => {
            call(call(restarted, "get", [v("reopen")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(restarted, "get", [v("comparison")]), "textContent"),
              make(global_value("RegExp"), [v("Local reviewer: none"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(restarted, "get", [v("export-session")]),
              "value",
              v("q11-b"),
            )
          })
          |> ignore
          wait(() => {
            call(call(restarted, "get", [v("export")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(restarted, "downloads"), "length"),
              v(1),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(restarted, "get", [v("status")]), "textContent"),
              make(global_value("RegExp"), [
                v("acknowledgement remain pending"),
                v(""),
              ]),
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
        "sensitivity matrix renders actual native values deltas assumptions blockers and accessible headers",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => ui(undef()))
          wait(() => call(f, "importText", [fixture_text.val])) |> ignore
          let rows = @host.checked(() => {
            invoke(
              prop(prop(api_bindings, "dependency_4"), "sensitivityRows"),
              [fixture.val],
            )
          })
          let reference = prop(
            lookup(prop(fixture.val, "alternatives"), v(0)),
            "result",
          )
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(lookup(rows, v(0)), "name"),
              v("Reference"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(lookup(rows, v(0)), "delta"), "energy_margin_wh"),
              v(0),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(lookup(rows, v(1)), "delta"), "energy_margin_wh"),
              v(
                number(
                  prop(
                    prop(
                      prop(
                        lookup(prop(fixture.val, "alternatives"), v(1)),
                        "result",
                      ),
                      "energy",
                    ),
                    "margin_wh",
                  ),
                ) -
                number(prop(prop(reference, "energy"), "margin_wh")),
              ),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(lookup(rows, v(1)), "delta"), "duration_s"),
              v(
                number(
                  prop(
                    prop(
                      lookup(prop(fixture.val, "alternatives"), v(1)),
                      "result",
                    ),
                    "duration_s",
                  ),
                ) -
                number(prop(reference, "duration_s")),
              ),
            ])
          })
          |> ignore
          let table = @host.checked(() => {
            lookup(
              prop(call(f, "get", [v("sensitivity-matrix")]), "children"),
              v(0),
            )
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(table, "tag"),
              v("table"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(lookup(prop(table, "children"), v(0)), "textContent"),
              make(global_value("RegExp"), [
                v("Native sensitivity results"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                prop(
                  lookup(
                    prop(lookup(prop(table, "children"), v(1)), "children"),
                    v(0),
                  ),
                  "children",
                ),
                "length",
              ),
              v(8),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(
                prop(
                  lookup(
                    prop(lookup(prop(table, "children"), v(1)), "children"),
                    v(0),
                  ),
                  "children",
                ),
                "every",
                [v((cell : V) => v(same(prop(cell, "scope"), v("col"))))],
              ),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                prop(lookup(prop(table, "children"), v(2)), "children"),
                "length",
              ),
              v(2),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                lookup(
                  prop(
                    lookup(
                      prop(lookup(prop(table, "children"), v(2)), "children"),
                      v(0),
                    ),
                    "children",
                  ),
                  v(0),
                ),
                "scope",
              ),
              v("row"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(
                lookup(
                  prop(
                    lookup(
                      prop(lookup(prop(table, "children"), v(2)), "children"),
                      v(1),
                    ),
                    "children",
                  ),
                  v(5),
                ),
                "textContent",
              ),
              make(global_value("RegExp"), [v("Δ"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(
                lookup(
                  prop(
                    lookup(
                      prop(lookup(prop(table, "children"), v(2)), "children"),
                      v(1),
                    ),
                    "children",
                  ),
                  v(7),
                ),
                "textContent",
              ),
              make(global_value("RegExp"), [
                v("absent from terrain source"),
                v(""),
              ]),
            ])
          })
          |> ignore
          let authored = {
            let pending_item = invoke(
              prop(prop(api_bindings, "dependency_4"), "readStudy"),
              [
                wait(() => {
                  invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
                    make(global_value("URL"), [
                      v("./fixtures/mission-authored-local.json"),
                      prop(prop(api_bindings, "meta"), "url"),
                    ]),
                    v("utf8"),
                  ])
                }),
              ],
            )
            wait(() => pending_item)
          }
          @host.checked(() => {
            call(prop(prop(authored, "dossier"), "limitations"), "push", [
              combine(
                v("Authored variant: "),
                call(global_value("JSON"), "stringify", [
                  obj([
                    ("variant_id", v("alternative")),
                    ("name", v("<script>Low energy</script>")),
                    (
                      "assumption_note",
                      v("Bounded available energy assumption"),
                    ),
                  ]),
                ]),
              ),
            ])
          })
          |> ignore
          let named = @host.checked(() => {
            lookup(
              invoke(
                prop(prop(api_bindings, "dependency_4"), "sensitivityRows"),
                [authored],
              ),
              v(1),
            )
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(named, "name"),
              v("<script>Low energy</script>"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(named, "assumption"),
              v("Bounded available energy assumption"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(named, "result"),
              prop(lookup(prop(authored, "alternatives"), v(1)), "result"),
            ])
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v("unsaved review survives failed import, reopen and storage denial"),
      v(() => {
        promise(() => {
          let f = @host.checked(() => ui(undef()))
          wait(() => call(f, "importText", [fixture_text.val])) |> ignore
          wait(() => call(call(f, "get", [v("save")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("reviewer")]), "value", v("Unsaved reviewer"))
          })
          |> ignore
          wait(() => call(call(f, "get", [v("reviewer")]), "fire", [v("input")]))
          |> ignore
          ({
            let pending_item = call(f, "importText", [
              wait(() => {
                revise(
                  v((dossier : V) => {
                    put(dossier, "revision", v("r2")) |> ignore
                    undef()
                  }),
                )
              }),
            ])
            wait(() => pending_item)
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("status")]), "textContent"),
              make(global_value("RegExp"), [v("current edits"), v("")]),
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
          wait(() => call(call(f, "get", [v("reopen")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("status")]), "textContent"),
              make(global_value("RegExp"), [v("Save edits first"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("choice")]), "value", v("none"))
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("rationale")]), "value", v("Keep draft"))
          })
          |> ignore
          @host.checked(() => put(prop(f, "storage"), "mode", v("quota")))
          |> ignore
          wait(() => call(call(f, "get", [v("save")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("status")]), "textContent"),
              make(global_value("RegExp"), [v("draft is still open"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "get", [v("rationale")]), "value"),
              v("Keep draft"),
            ])
          })
          |> ignore
          @host.checked(() => put(prop(f, "storage"), "mode", v(""))) |> ignore
          wait(() => {
            call(call(f, "get", [v("reconcile")]), "fire", [v("click")])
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
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v("new revision resets review and preserves previous revision"),
      v(() => {
        promise(() => {
          let f = @host.checked(() => ui(undef()))
          wait(() => call(f, "importText", [fixture_text.val])) |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("reviewer")]), "value", v("Reviewer"))
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("choice")]), "value", v("none"))
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("rationale")]), "value", v("r1 only"))
          })
          |> ignore
          wait(() => call(call(f, "get", [v("save")]), "fire", [v("click")]))
          |> ignore
          wait(() => call(f, "importText", [revised_text.val])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "get", [v("reviewer")]), "value"),
              v(""),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("comparison")]), "textContent"),
              make(global_value("RegExp"), [
                v("Required for this exact revision"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("comparison")]), "textContent"),
              make(global_value("RegExp"), [
                v("revised-energy-assumption"),
                v(""),
              ]),
            ])
          })
          |> ignore
          wait(() => call(call(f, "get", [v("save")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(prop(prop(f, "storage"), "values"), "has", [key.val]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(prop(prop(f, "storage"), "values"), "has", [
                v("moonmoon.study.v1/local-study/r2"),
              ]),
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
        "corrupted current review, history and reconciliation review cannot become reviewed context",
      ),
      v(() => {
        promise(() => {
          let storage = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          let store = @host.checked(() => {
            make(prop(prop(api_bindings, "dependency_4"), "StudyStore"), [
              storage,
            ])
          })
          let raw_value = wait(() => {
            call(store, "save", [fixture.val, local_review.val, absent])
          })
          for
            change in entries(
              sequence([
                v((record : V) => {
                  put(prop(record, "review"), "authority", v("physical"))
                  |> ignore
                  undef()
                }),
                v((record : V) => {
                  put(prop(record, "review"), "choice", v("not-a-session"))
                  |> ignore
                  undef()
                }),
                v((record : V) => {
                  put(prop(record, "review"), "reviewer", v(" ")) |> ignore
                  undef()
                }),
                v((record : V) => {
                  put(
                    record,
                    "reviewHistory",
                    sequence([
                      merge([
                        obj([]),
                        local_review.val,
                        obj([("authority", v("physical"))]),
                      ]),
                    ]),
                  )
                  |> ignore
                  undef()
                }),
                v((record : V) => {
                  put(record, "reviewHistory", v("corrupt")) |> ignore
                  undef()
                }),
              ]),
            ) {
            let record = @host.checked(() => {
              call(global_value("JSON"), "parse", [raw_value])
            })
            @host.checked(() => invoke(change, [record])) |> ignore
            @host.checked(() => {
              call(prop(storage, "values"), "set", [
                key.val,
                call(global_value("JSON"), "stringify", [record]),
              ])
            })
            |> ignore
            wait(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "rejects",
                [
                  call(store, "open", [v("local-study"), v("r1")]),
                  make(global_value("RegExp"), [
                    v("Saved review|review history"),
                    v(""),
                  ]),
                ],
              )
            })
            |> ignore
          }
          @host.checked(() => {
            call(prop(storage, "values"), "set", [key.val, raw_value])
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                call(store, "save", [
                  fixture.val,
                  merge([
                    obj([]),
                    local_review.val,
                    obj([("authority", v("physical"))]),
                  ]),
                  raw_value,
                ]),
                make(global_value("RegExp"), [v("Saved review"), v("")]),
              ],
            )
          })
          |> ignore
          let bad = @host.checked(() => {
            call(global_value("JSON"), "stringify", [
              obj([
                ("envelopeText", fixture_text.val),
                (
                  "review",
                  merge([
                    obj([]),
                    local_review.val,
                    obj([("authority", v("physical"))]),
                  ]),
                ),
                ("reviewHistory", sequence([])),
              ]),
            ])
          })
          call(prop(storage, "values"), "set", [
            combine(key.val, v("/pending")),
            call(global_value("JSON"), "stringify", [
              obj([
                ("previous", raw_value),
                ("next", bad),
                (
                  "digest",
                  wait(() => {
                    invoke(prop(prop(api_bindings, "dependency_4"), "sha256"), [
                      bad,
                    ])
                  }),
                ),
              ]),
            ]),
          ])
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                call(store, "reconcile", [v("local-study"), v("r1")]),
                make(global_value("RegExp"), [v("Saved review"), v("")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(prop(storage, "values"), "get", [key.val]),
              raw_value,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(prop(storage, "values"), "has", [
                combine(key.val, v("/pending")),
              ]),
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
