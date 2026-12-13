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
  wait,
  promise,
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
let review : Ref[V] = Ref(undef())

///|
let make_value : Ref[V] = Ref(undef())

///|
let inspect : Ref[V] = Ref(undef())

///|
#export_name("get__Storage__length__0")
pub fn storage_get_length(receiver : V) -> V {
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
  if truthy(v(same(prop(receiver, "mode"), v("read-denied")))) {
    return throw_value(
      invoke(global_value("Error"), [v("Storage read denied")]),
    )
  }
  optional_method(receiver, "onRead", [key]) |> ignore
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
    return throw_value(invoke(global_value("Error"), [v("Quota exceeded")]))
  }
  call(prop(receiver, "writes"), "push", [sequence([v("set"), key, value])])
  |> ignore
  call(prop(receiver, "values"), "set", [key, value]) |> ignore
  if truthy(
      then_value(v(same(prop(receiver, "mode"), v("after-record"))), () => {
        v(!truthy(call(key, "endsWith", [v("/pending")])))
      }),
    ) {
    return throw_value(
      invoke(global_value("Error"), [v("Acknowledgement lost")]),
    )
  }
  undef()
}

///|
#export_name("method__Storage__removeItem__1")
pub fn storage_remove_item(receiver : V, key : V) -> V {
  if truthy(v(same(prop(receiver, "mode"), v("cleanup-denied")))) {
    return throw_value(invoke(global_value("Error"), [v("Cleanup denied")]))
  }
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
  ignore(put(receiver, "mode", v("")))
  ignore(put(receiver, "onRead", absent))
  undef()
}

///|
fn archived() -> V {
  promise(() => {
    let storage = @host.checked(() => make(prop(api_bindings, "Storage"), []))
    let store = @host.checked(() => {
      make(prop(prop(api_bindings, "dependency_3"), "StudyStore"), [storage])
    })
    let mut raw_value = wait(() => {
      call(store, "save", [fixture.val, review.val, absent])
    })
    ({
      raw_value = wait(() => {
        call(store, "save", [
          fixture.val,
          merge([
            obj([]),
            review.val,
            obj([
              (
                "rationale",
                v(
                  "Second review retains both alternatives and their uncertainty.",
                ),
              ),
            ]),
          ]),
          raw_value,
        ])
      })
      raw_value
    })
    |> ignore
    return obj([
      ("storage", storage),
      ("store", store),
      ("raw", raw_value),
      ("text", wait(() => invoke(make_value.val, [raw_value]))),
    ])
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
#export_name("method__Element__click__0")
pub fn element_click(receiver : V) -> V {
  optional_method(receiver, "clicked", [receiver]) |> ignore
  undef()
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
  let downloads = sequence([])
  let calls = sequence([])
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
      v((tag : V) => {
        let node = make(prop(api_bindings, "Element"), [tag])
        put(
          node,
          "clicked",
          v((link : V) => {
            call(downloads, "push", [
              obj([
                ("href", prop(link, "href")),
                ("filename", prop(link, "download")),
              ]),
            ])
          }),
        )
        |> ignore
        return node
      }),
    ),
  ])
  let client = make(global_value("Proxy"), [
    obj([]),
    obj([
      (
        "get",
        v((__value : V, name : V) => {
          v(() => {
            call(calls, "push", [name]) |> ignore
            return throw_value(
              invoke(global_value("Error"), [
                v("No mission execution permitted"),
              ]),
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
  return obj([
    ("panel", panel),
    ("document", document),
    ("get", get_value),
    ("bind", bind),
    ("downloads", downloads),
    ("calls", calls),
    (
      "stage",
      v((text : V) => {
        promise(() => {
          @host.checked(() => {
            put(
              invoke(get_value, [v("archive-file")]),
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
          wait(() => {
            call(invoke(get_value, [v("archive-file")]), "fire", [v("change")])
          })
          |> ignore
          undef()
        })
      }),
    ),
    (
      "open",
      v((arg_0 : V) => {
        promise(() => {
          let revision = default_value(arg_0, () => v("r1"))
          @host.checked(() => {
            put(invoke(get_value, [v("id")]), "value", v("local-study"))
          })
          |> ignore
          @host.checked(() => {
            put(invoke(get_value, [v("revision")]), "value", revision)
          })
          |> ignore
          wait(() => {
            call(invoke(get_value, [v("reopen")]), "fire", [v("click")])
          })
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
    review.val = obj([
      ("dossierDigest", prop(prop(fixture.val, "envelope"), "dossier_digest")),
      ("reviewer", v("A reviewer <script>test</script>")),
      ("choice", v("none")),
      ("rationale", v("Keep the negative energy blocker; do not dispatch.")),
      ("authority", v("digital-only")),
    ])
    make_value.val = v((raw_value : V) => {
      invoke(prop(prop(api_bindings, "dependency_4"), "createStudyArchive"), [
        raw_value,
        prop(prop(api_bindings, "dependency_3"), "readStudyRecord"),
        prop(prop(api_bindings, "dependency_3"), "sha256"),
      ])
    })
    inspect.val = v((text : V) => {
      invoke(prop(prop(api_bindings, "dependency_4"), "readStudyArchive"), [
        text,
        prop(prop(api_bindings, "dependency_3"), "readStudyRecord"),
        prop(prop(api_bindings, "dependency_3"), "sha256"),
      ])
    })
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
        "archive moves exact frozen evidence, review and ordered history into fresh storage and survives a new store",
      ),
      v(() => {
        promise(() => {
          let source = wait(() => archived())
          let destination = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          let store = @host.checked(() => {
            make(prop(prop(api_bindings, "dependency_3"), "StudyStore"), [
              destination,
            ])
          })
          let inspected = wait(() => invoke(inspect.val, [prop(source, "text")]))
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(prop(inspected, "archive"), "record_digest"),
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_3"), "sha256"), [
                prop(source, "raw"),
              ])
            }),
          ])
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(inspected, "observed"),
              prop(source, "raw"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(inspected, "archive"), "reviewer_identity"),
              v("unverified"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(inspected, "reviewHistory"), sequence([review.val])],
            )
          })
          |> ignore
          let restored = wait(() => {
            call(store, "restoreArchive", [prop(source, "text")])
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              restored,
              prop(source, "raw"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(prop(destination, "values"), "get", [key.val]),
              prop(source, "raw"),
            ])
          })
          |> ignore
          let reopened = wait(() => {
            call(
              make(prop(prop(api_bindings, "dependency_3"), "StudyStore"), [
                destination,
              ]),
              "open",
              [v("local-study"), v("r1")],
            )
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(reopened, "study"), "text"),
              fixture_text.val,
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
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              v(
                number(
                  prop(
                    prop(
                      prop(
                        lookup(
                          prop(prop(reopened, "study"), "alternatives"),
                          v(1),
                        ),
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
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(reopened, "reviewHistory"), sequence([review.val])],
            )
          })
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            wait(() => invoke(make_value.val, [restored])),
            prop(source, "text"),
            v("unchanged record reexports byte-identically"),
          ])
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(prop(prop(source, "storage"), "values"), "get", [key.val]),
              prop(source, "raw"),
            ])
          })
          |> ignore
          wait(() => {
            call(store, "save", [
              prop(reopened, "study"),
              merge([
                obj([]),
                review.val,
                obj([("rationale", v("A new local review after transfer"))]),
              ]),
              restored,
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
              sequence([review.val, prop(reopened, "review")]),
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
        "unreviewed study archive retains null review without inventing a recommendation",
      ),
      v(() => {
        promise(() => {
          let storage = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          let raw_value = wait(() => {
            call(
              make(prop(prop(api_bindings, "dependency_3"), "StudyStore"), [
                storage,
              ]),
              "save",
              [fixture.val, absent, absent],
            )
          })
          let result_value = {
            let pending_item = invoke(inspect.val, [
              wait(() => invoke(make_value.val, [raw_value])),
            ])
            wait(() => pending_item)
          }
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(result_value, "review"),
              absent,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(result_value, "reviewHistory"), sequence([])],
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
        "archive checks byte integrity, exact identity, history and digital-only authority before any writes",
      ),
      v(() => {
        promise(() => {
          let group_6016 = wait(() => archived())
          let text = prop(group_6016, "text")
          let changes = sequence([
            v((archive : V) => {
              put(
                archive,
                "record_text",
                combine(prop(archive, "record_text"), v(" ")),
              )
              |> ignore
              undef()
            }),
            v((archive : V) => {
              put(archive, "study_id", v("other-study")) |> ignore
              undef()
            }),
            v((archive : V) => {
              put(archive, "revision", v("r2")) |> ignore
              undef()
            }),
            v((archive : V) => {
              put(
                archive,
                "dossier_digest",
                combine(v("sha256:"), call(v("0"), "repeat", [v(64)])),
              )
              |> ignore
              undef()
            }),
            v((archive : V) => {
              put(archive, "authority", v("physical")) |> ignore
              undef()
            }),
            v((archive : V) => {
              put(archive, "physical_readiness", v(true)) |> ignore
              undef()
            }),
            v((archive : V) => {
              put(archive, "reviewer_identity", v("authenticated")) |> ignore
              undef()
            }),
            v((archive : V) => {
              promise(() => {
                let record = @host.checked(() => {
                  call(global_value("JSON"), "parse", [
                    prop(archive, "record_text"),
                  ])
                })
                @host.checked(() => {
                  put(
                    lookup(prop(record, "reviewHistory"), v(0)),
                    "choice",
                    v("missing-session"),
                  )
                })
                |> ignore
                @host.checked(() => {
                  put(
                    archive,
                    "record_text",
                    call(global_value("JSON"), "stringify", [record]),
                  )
                })
                |> ignore
                put(
                  archive,
                  "record_digest",
                  wait(() => {
                    invoke(prop(prop(api_bindings, "dependency_3"), "sha256"), [
                      prop(archive, "record_text"),
                    ])
                  }),
                )
                |> ignore
                undef()
              })
            }),
            v((archive : V) => {
              promise(() => {
                let record = @host.checked(() => {
                  call(global_value("JSON"), "parse", [
                    prop(archive, "record_text"),
                  ])
                })
                @host.checked(() => {
                  put(prop(record, "review"), "dossierDigest", v("wrong"))
                })
                |> ignore
                @host.checked(() => {
                  put(
                    archive,
                    "record_text",
                    call(global_value("JSON"), "stringify", [record]),
                  )
                })
                |> ignore
                put(
                  archive,
                  "record_digest",
                  wait(() => {
                    invoke(prop(prop(api_bindings, "dependency_3"), "sha256"), [
                      prop(archive, "record_text"),
                    ])
                  }),
                )
                |> ignore
                undef()
              })
            }),
            v((archive : V) => {
              promise(() => {
                let record = @host.checked(() => {
                  call(global_value("JSON"), "parse", [
                    prop(archive, "record_text"),
                  ])
                })
                let dossier = @host.checked(() => {
                  call(global_value("JSON"), "parse", [
                    prop(record, "envelopeText"),
                  ])
                })
                @host.checked(() => {
                  put(
                    dossier,
                    "dossier_json",
                    combine(prop(dossier, "dossier_json"), v(" ")),
                  )
                })
                |> ignore
                @host.checked(() => {
                  put(
                    record,
                    "envelopeText",
                    call(global_value("JSON"), "stringify", [dossier]),
                  )
                })
                |> ignore
                @host.checked(() => {
                  put(
                    archive,
                    "record_text",
                    call(global_value("JSON"), "stringify", [record]),
                  )
                })
                |> ignore
                put(
                  archive,
                  "record_digest",
                  wait(() => {
                    invoke(prop(prop(api_bindings, "dependency_3"), "sha256"), [
                      prop(archive, "record_text"),
                    ])
                  }),
                )
                |> ignore
                undef()
              })
            }),
          ])
          for change in entries(changes) {
            let archive = @host.checked(() => {
              call(global_value("JSON"), "parse", [text])
            })
            wait(() => invoke(change, [archive])) |> ignore
            let storage = @host.checked(() => {
              make(prop(api_bindings, "Storage"), [])
            })
            wait(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "rejects",
                [
                  call(
                    make(
                      prop(prop(api_bindings, "dependency_3"), "StudyStore"),
                      [storage],
                    ),
                    "restoreArchive",
                    [call(global_value("JSON"), "stringify", [archive])],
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
          }
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "existing same or different saved bytes and empty pending journals are never merged or replaced",
      ),
      v(() => {
        promise(() => {
          let group_7595 = wait(() => archived())
          let text = prop(group_7595, "text")
          let raw_value = prop(group_7595, "raw")
          for present in entries(sequence([raw_value, v("{different}"), v("")])) {
            let storage = @host.checked(() => {
              make(prop(api_bindings, "Storage"), [])
            })
            @host.checked(() => {
              call(prop(storage, "values"), "set", [key.val, present])
            })
            |> ignore
            wait(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "rejects",
                [
                  call(
                    make(
                      prop(prop(api_bindings, "dependency_3"), "StudyStore"),
                      [storage],
                    ),
                    "restoreArchive",
                    [text],
                  ),
                  make(global_value("RegExp"), [v("already exists"), v("")]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [call(prop(storage, "values"), "get", [key.val]), present],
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
          let storage = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          @host.checked(() => {
            call(prop(storage, "values"), "set", [
              combine(key.val, v("/pending")),
              v(""),
            ])
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                call(
                  make(prop(prop(api_bindings, "dependency_3"), "StudyStore"), [
                    storage,
                  ]),
                  "restoreArchive",
                  [text],
                ),
                make(global_value("RegExp"), [v("unresolved save"), v("")]),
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
      v("a target created during asynchronous prepare is preserved"),
      v(() => {
        promise(() => {
          let group_8223 = wait(() => archived())
          let text = prop(group_8223, "text")
          let storage = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          let mut once = v(false)
          @host.checked(() => {
            put(
              storage,
              "onRead",
              v((target : V) => {
                if truthy(
                    then_value(v(same(target, key.val)), () => v(!truthy(once))),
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
                        v("other tab"),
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
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                call(
                  make(prop(prop(api_bindings, "dependency_3"), "StudyStore"), [
                    storage,
                  ]),
                  "restoreArchive",
                  [text],
                ),
                make(global_value("RegExp"), [
                  v("changed while preparing"),
                  v(""),
                ]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(prop(storage, "values"), "get", [key.val]),
              v("other tab"),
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
        "interrupted restore uses the existing journal and explicit reconcile without losing review history",
      ),
      v(() => {
        promise(() => {
          let group_8753 = wait(() => archived())
          let text = prop(group_8753, "text")
          let raw_value = prop(group_8753, "raw")
          for
            mode in entries(
              sequence([
                v("before-record"),
                v("after-record"),
                v("cleanup-denied"),
              ]),
            ) {
            let storage = @host.checked(() => {
              make(prop(api_bindings, "Storage"), [])
            })
            let store = @host.checked(() => {
              make(prop(prop(api_bindings, "dependency_3"), "StudyStore"), [
                storage,
              ])
            })
            @host.checked(() => put(storage, "mode", mode)) |> ignore
            wait(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "rejects",
                [call(store, "restoreArchive", [text])],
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
            @host.checked(() => put(storage, "mode", v(""))) |> ignore
            let verdict = wait(() => {
              call(store, "reconcile", [v("local-study"), v("r1")])
            })
            if truthy(v(same(mode, v("before-record")))) {
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "match",
                  [
                    verdict,
                    make(global_value("RegExp"), [v("not applied"), v("")]),
                  ],
                )
              })
              |> ignore
              wait(() => call(store, "restoreArchive", [text])) |> ignore
            } else {
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "match",
                  [
                    verdict,
                    make(global_value("RegExp"), [
                      v("Exact save confirmed"),
                      v(""),
                    ]),
                  ],
                )
              })
              |> ignore
            }
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => call(store, "open", [v("local-study"), v("r1")])),
                "observed",
              ),
              raw_value,
            ])
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  call(prop(storage, "values"), "has", [
                    combine(key.val, v("/pending")),
                  ]),
                  v(false),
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
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "read denial and pre-journal quota errors do not claim successful persistence",
      ),
      v(() => {
        promise(() => {
          let group_9553 = wait(() => archived())
          let text = prop(group_9553, "text")
          for mode in entries(sequence([v("read-denied"), v("quota")])) {
            let storage = @host.checked(() => {
              make(prop(api_bindings, "Storage"), [])
            })
            @host.checked(() => put(storage, "mode", mode)) |> ignore
            wait(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "rejects",
                [
                  call(
                    make(
                      prop(prop(api_bindings, "dependency_3"), "StudyStore"),
                      [storage],
                    ),
                    "restoreArchive",
                    [text],
                  ),
                ],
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
                  sequence([]),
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
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v("transfer and record size budgets reject files without persistence"),
      v(() => {
        promise(() => {
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(inspect.val, [
                  call(v(" "), "repeat", [
                    combine(
                      prop(
                        prop(api_bindings, "dependency_4"),
                        "STUDY_ARCHIVE_LIMIT_BYTES",
                      ),
                      v(1),
                    ),
                  ]),
                ]),
                make(global_value("RegExp"), [v("32 MiB"), v("")]),
              ],
            )
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(make_value.val, [
                  call(v(" "), "repeat", [
                    combine(v(24.0 * 1024.0 * 1024.0), v(1)),
                  ]),
                ]),
                make(global_value("RegExp"), [v("24 MiB"), v("")]),
              ],
            )
          })
          |> ignore
          let archive = call(global_value("JSON"), "parse", [
            prop(wait(() => archived()), "text"),
          ])
          @host.checked(() => {
            put(
              archive,
              "record_text",
              call(v("x"), "repeat", [combine(v(24.0 * 1024.0 * 1024.0), v(1))]),
            )
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(inspect.val, [
                  call(global_value("JSON"), "stringify", [archive]),
                ]),
                make(global_value("RegExp"), [v("24 MiB"), v("")]),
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
        "production handlers preview then restore, leave the open revision untouched and reopen through the existing library",
      ),
      v(() => {
        promise(() => {
          let group_10383 = wait(() => archived())
          let text = prop(group_10383, "text")
          let raw_value = prop(group_10383, "raw")
          let destination = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          wait(() => {
            call(
              make(prop(prop(api_bindings, "dependency_3"), "StudyStore"), [
                destination,
              ]),
              "save",
              [revised.val, absent, absent],
            )
          })
          |> ignore
          let screen = @host.checked(() => ui(destination))
          @host.checked(() => call(screen, "bind", [])) |> ignore
          wait(() => call(screen, "open", [v("r2")])) |> ignore
          let before = @host.checked(() => {
            prop(call(screen, "get", [v("comparison")]), "textContent")
          })
          @host.checked(() => put(destination, "writes", sequence([])))
          |> ignore
          wait(() => call(screen, "stage", [text])) |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(destination, "writes"), sequence([])],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("archive-restore")]), "disabled"),
              v(false),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("archive-preview")]), "textContent"),
              make(global_value("RegExp"), [
                v("A reviewer <script>test<\\/script>"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("archive-preview")]), "textContent"),
              make(global_value("RegExp"), [v("energy margin -"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("archive-preview")]), "textContent"),
              make(global_value("RegExp"), [v("identity is unverified"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(
                invoke(descendants.val, [
                  call(screen, "get", [v("archive-panel")]),
                ]),
                "every",
                [v((node : V) => v(same(prop(node, "innerHTML"), undef())))],
              ),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                call(
                  invoke(descendants.val, [prop(screen, "panel")]),
                  "filter",
                  [
                    v((node : V) => {
                      v(same(prop(node, "id"), v("study-archive-panel")))
                    }),
                  ],
                ),
                "length",
              ),
              v(1),
            ])
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("archive-restore")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(prop(destination, "values"), "get", [key.val]),
              raw_value,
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
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("archive-status")]), "textContent"),
              make(global_value("RegExp"), [
                v("Restored and read back local-study \\/ r1"),
                v(""),
              ]),
            ])
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("library-refresh")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          let buttons = @host.checked(() => {
            call(
              invoke(descendants.val, [call(screen, "get", [v("library-rows")])]),
              "filter",
              [v((node : V) => v(same(prop(node, "tag"), v("button"))))],
            )
          })
          wait(() => call(lookup(buttons, v(0)), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("reviewer")]), "value"),
              prop(review.val, "reviewer"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("comparison")]), "textContent"),
              make(global_value("RegExp"), [
                v("unauthenticated digital claims"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("archive-restore")]), "disabled"),
              v(true),
            ])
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
        "actual download contains the verified saved record, history and stable filename",
      ),
      v(() => {
        promise(() => {
          let group_12051 = wait(() => archived())
          let storage = prop(group_12051, "storage")
          let raw_value = prop(group_12051, "raw")
          let screen = @host.checked(() => ui(storage))
          wait(() => call(screen, "open", [])) |> ignore
          let mut blob = undef()
          let mut revoked = undef()
          let create = prop(global_value("URL"), "createObjectURL")
          let revoke = prop(global_value("URL"), "revokeObjectURL")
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
                return v("blob:archive-download")
              }),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              global_value("URL"),
              "revokeObjectURL",
              v((value : V) => {
                ({
                  revoked = value
                  revoked
                })
                |> ignore
                undef()
              }),
            )
          })
          |> ignore
          let attempted = wrap_async(() => {
            wait(() => {
              call(call(screen, "get", [v("archive-download")]), "fire", [
                v("click"),
              ])
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                {
                  let pending_item = invoke(inspect.val, [
                    wait(() => call(blob, "text", [])),
                  ])
                  wait(() => pending_item)
                },
                "observed",
              ),
              raw_value,
            ])
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [
                  prop(screen, "downloads"),
                  sequence([
                    obj([
                      ("href", v("blob:archive-download")),
                      ("filename", v("local-study-r1-reviewed-study.json")),
                    ]),
                  ]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [revoked, v("blob:archive-download")],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(
                    call(screen, "get", [v("archive-status")]),
                    "textContent",
                  ),
                  make(global_value("RegExp"), [v("private review text"), v("")]),
                ],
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
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "unsaved review and concurrently changed saved bytes block export without silently exporting the earlier review",
      ),
      v(() => {
        promise(() => {
          let group_12998 = wait(() => archived())
          let storage = prop(group_12998, "storage")
          let screen = @host.checked(() => ui(storage))
          wait(() => call(screen, "open", [])) |> ignore
          @host.checked(() => {
            put(
              call(screen, "get", [v("rationale")]),
              "value",
              v("Unsaved changes"),
            )
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("rationale")]), "fire", [v("input")])
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("archive-download")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("archive-status")]), "textContent"),
              make(global_value("RegExp"), [v("Save and confirm"), v("")]),
            ])
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("discard")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(storage, "values"), "set", [
              key.val,
              combine(call(prop(storage, "values"), "get", [key.val]), v(" ")),
            ])
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("archive-download")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("archive-status")]), "textContent"),
              make(global_value("RegExp"), [v("changed since discovery"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(screen, "downloads"), sequence([])],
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
        "review edits during export validation prevent download and remain visible",
      ),
      v(() => {
        promise(() => {
          let group_13686 = wait(() => archived())
          let storage = prop(group_13686, "storage")
          let screen = @host.checked(() => ui(storage))
          wait(() => call(screen, "open", [])) |> ignore
          let mut once = v(false)
          @host.checked(() => {
            put(
              storage,
              "onRead",
              v((target : V) => {
                if truthy(
                    then_value(v(same(target, key.val)), () => v(!truthy(once))),
                  ) {
                  ({
                    once = v(true)
                    once
                  })
                  |> ignore
                  invoke(global_value("queueMicrotask"), [
                    v(() => {
                      put(
                        call(screen, "get", [v("rationale")]),
                        "value",
                        v("Newer edits"),
                      )
                      |> ignore
                      call(call(screen, "get", [v("rationale")]), "fire", [
                        v("input"),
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
          wait(() => {
            call(call(screen, "get", [v("archive-download")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("archive-status")]), "textContent"),
              make(global_value("RegExp"), [
                v("edits changed during export"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("rationale")]), "value"),
              v("Newer edits"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(screen, "downloads"), sequence([])],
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
        "clear, replacement file and invalid input invalidate an earlier asynchronous preview",
      ),
      v(() => {
        promise(() => {
          let group_14330 = wait(() => archived())
          let text = prop(group_14330, "text")
          let storage = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          let screen = @host.checked(() => ui(storage))
          let mut resolve = undef()
          @host.checked(() => {
            put(
              call(screen, "get", [v("archive-file")]),
              "files",
              sequence([
                obj([
                  ("size", prop(text, "length")),
                  (
                    "text",
                    v(() => {
                      make(global_value("Promise"), [
                        v((done : V) => {
                          ({
                            resolve = done
                            resolve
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
            call(call(screen, "get", [v("archive-file")]), "fire", [v("change")])
          })
          wait(() => {
            call(call(screen, "get", [v("archive-clear")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => invoke(resolve, [text])) |> ignore
          wait(() => pending) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("archive-preview")]), "textContent"),
              v(""),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("archive-restore")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          wait(() => call(screen, "stage", [text])) |> ignore
          wait(() => call(screen, "stage", [v("{invalid")])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("archive-restore")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("archive-preview")]), "textContent"),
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
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "restore refuses unsaved current edits while retaining the staged archive and all input text",
      ),
      v(() => {
        promise(() => {
          let group_15142 = wait(() => archived())
          let text = prop(group_15142, "text")
          let storage = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          wait(() => {
            call(
              make(prop(prop(api_bindings, "dependency_3"), "StudyStore"), [
                storage,
              ]),
              "save",
              [revised.val, absent, absent],
            )
          })
          |> ignore
          let screen = @host.checked(() => ui(storage))
          wait(() => call(screen, "open", [v("r2")])) |> ignore
          wait(() => call(screen, "stage", [text])) |> ignore
          @host.checked(() => put(storage, "writes", sequence([]))) |> ignore
          @host.checked(() => {
            put(call(screen, "get", [v("reviewer")]), "value", v("Unsaved"))
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("reviewer")]), "fire", [v("input")])
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("archive-restore")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("archive-status")]), "textContent"),
              make(global_value("RegExp"), [
                v("Save or explicitly discard"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("reviewer")]), "value"),
              v("Unsaved"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("archive-restore")]), "disabled"),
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
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "repeat restore clicks produce one journal and collision failure leaves archived source untouched",
      ),
      v(() => {
        promise(() => {
          let group_15866 = wait(() => archived())
          let text = prop(group_15866, "text")
          let storage = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          let screen = @host.checked(() => ui(storage))
          wait(() => call(screen, "stage", [text])) |> ignore
          wait(() => {
            call(global_value("Promise"), "all", [
              sequence([
                call(call(screen, "get", [v("archive-restore")]), "fire", [
                  v("click"),
                ]),
                call(call(screen, "get", [v("archive-restore")]), "fire", [
                  v("click"),
                ]),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                call(prop(storage, "writes"), "filter", [
                  v((arg_0 : V) => {
                    let group_16118 = arg_0
                    let op = opt(group_16118, "0")
                    let target = opt(group_16118, "1")
                    then_value(v(same(op, v("set"))), () => {
                      v(same(target, key.val))
                    })
                  }),
                ]),
                "length",
              ),
              v(1),
            ])
          })
          |> ignore
          let saved = @host.checked(() => {
            call(prop(storage, "values"), "get", [key.val])
          })
          wait(() => call(screen, "stage", [text])) |> ignore
          wait(() => {
            call(call(screen, "get", [v("archive-restore")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("archive-status")]), "textContent"),
              make(global_value("RegExp"), [v("already exists"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(prop(storage, "values"), "get", [key.val]),
              saved,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("archive-restore")]), "disabled"),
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
        "production interrupted restore returns through existing exact-ID reconciliation and reopen controls",
      ),
      v(() => {
        promise(() => {
          let group_16615 = wait(() => archived())
          let text = prop(group_16615, "text")
          let raw_value = prop(group_16615, "raw")
          let storage = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          let screen = @host.checked(() => ui(storage))
          wait(() => call(screen, "stage", [text])) |> ignore
          @host.checked(() => put(storage, "mode", v("after-record"))) |> ignore
          wait(() => {
            call(call(screen, "get", [v("archive-restore")]), "fire", [
              v("click"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("archive-status")]), "textContent"),
              make(global_value("RegExp"), [v("restore not confirmed"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(prop(storage, "values"), "get", [key.val]),
              raw_value,
            ])
          })
          |> ignore
          @host.checked(() => put(storage, "mode", v(""))) |> ignore
          @host.checked(() => {
            put(call(screen, "get", [v("id")]), "value", v("local-study"))
          })
          |> ignore
          @host.checked(() => {
            put(call(screen, "get", [v("revision")]), "value", v("r1"))
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("reconcile")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("status")]), "textContent"),
              make(global_value("RegExp"), [v("Exact save confirmed"), v("")]),
            ])
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("reopen")]), "fire", [v("click")])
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
              call(prop(storage, "values"), "has", [
                combine(key.val, v("/pending")),
              ]),
              v(false),
            ])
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
    obj([])
  })
}
