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
  type_name,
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
let make_value : Ref[V] = Ref(undef())

///|
let inspect : Ref[V] = Ref(undef())

///|
let criteria : Ref[V] = Ref(undef())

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
  let downloads = sequence([])
  let calls = sequence([])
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
              invoke(global_value("Error"), [v("No mission execution expected")]),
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
  let set = v((key : V, value : V) => {
    promise(() => {
      let input = @host.checked(() => {
        invoke(get_value, [combine(v("screen-"), key)])
      })
      if truthy(v(same(v(type_name(value)), v("boolean")))) {
        @host.checked(() => put(input, "checked", value)) |> ignore
      } else {
        @host.checked(() => put(input, "value", value)) |> ignore
      }
      wait(() => {
        call(input, "fire", [
          if truthy(v(same(v(type_name(value)), v("boolean")))) {
            v("change")
          } else {
            v("input")
          },
        ])
      })
      |> ignore
      undef()
    })
  })
  let apply_value = v((values : V) => {
    promise(() => {
      for
        element_3331 in entries(
          call(global_value("Object"), "entries", [values]),
        ) {
        let group_3331 = element_3331
        let key = opt(group_3331, "0")
        let value = opt(group_3331, "1")
        wait(() => invoke(set, [key, value])) |> ignore
      }
      wait(() => {
        call(invoke(get_value, [v("screen-apply")]), "fire", [v("click")])
      })
      |> ignore
      undef()
    })
  })
  return obj([
    ("panel", panel),
    ("get", get_value),
    ("storage", storage),
    ("calls", calls),
    ("bind", bind),
    ("downloads", downloads),
    ("upload", upload),
    ("set", set),
    ("apply", apply_value),
    (
      "text",
      v(() => {
        call(
          call(
            invoke(walk.val, [invoke(get_value, [v("screen-output")])]),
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
    make_value.val = v((criteria : V, arg_1 : V) => {
      let text = default_value(arg_1, () => fixture_text.val)
      invoke(
        prop(prop(api_bindings, "dependency_4"), "createAlternativeScreen"),
        [
          text,
          criteria,
          prop(prop(api_bindings, "dependency_3"), "readStudy"),
          prop(prop(api_bindings, "dependency_3"), "sha256"),
        ],
      )
    })
    inspect.val = v((text : V, arg_1 : V) => {
      let dossier = default_value(arg_1, () => fixture_text.val)
      invoke(
        prop(prop(api_bindings, "dependency_4"), "readAlternativeScreen"),
        [
          text,
          dossier,
          prop(prop(api_bindings, "dependency_3"), "readStudy"),
          prop(prop(api_bindings, "dependency_3"), "sha256"),
        ],
      )
    })
    criteria.val = obj([
      ("min_energy_margin_wh", v(100)),
      ("max_duration_s", v(600)),
      ("max_segment_slope_deg", v(15)),
      ("note", v("Bounded route review; broader terrain remains uncertain.")),
    ])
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
        "reviewer screens actual native-produced alternatives together, preserving excluded energy and coverage evidence",
      ),
      v(() => {
        let before = call(global_value("JSON"), "stringify", [fixture.val])
        let report = invoke(
          prop(prop(api_bindings, "dependency_4"), "screenAlternatives"),
          [fixture.val, criteria.val],
        )
        call(prop(prop(api_bindings, "dependency_0"), "default"), "deepEqual", [
          prop(report, "summary"),
          obj([
            ("matches-review-criteria", v(1)),
            ("excluded", v(1)),
            ("needs-evidence", v(0)),
          ]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "deepEqual", [
          call(prop(report, "alternatives"), "map", [
            v((row : V) => prop(row, "session_id")),
          ]),
          sequence([v("q11-a"), v("q11-b")]),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            lookup(
              prop(lookup(prop(report, "alternatives"), v(0)), "checks"),
              v(1),
            ),
            "status",
          ),
          v("pass"),
          v("600-second equality passes"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            lookup(
              prop(lookup(prop(report, "alternatives"), v(1)), "checks"),
              v(0),
            ),
            "observed",
          ),
          v(-622.3333333333334),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
          call(
            prop(lookup(prop(report, "alternatives"), v(1)), "blockers"),
            "includes",
            [v("path cell 4,3 is absent from terrain source")],
          ),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            prop(lookup(prop(report, "alternatives"), v(0)), "uncertainty"),
            "route_coverage",
          ),
          v("enumerated-path-only"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            prop(
              prop(lookup(prop(report, "alternatives"), v(0)), "evidence"),
              "result_ref",
            ),
            "digest",
          ),
          prop(lookup(prop(fixture.val, "alternatives"), v(0)), "result_digest"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(report, "dossier_digest"),
          prop(prop(fixture.val, "envelope"), "dossier_digest"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(report, "selection_performed"),
          v(false),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(report, "review_required"),
          v(true),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(report, "physical_readiness"),
          v(false),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          call(global_value("JSON"), "stringify", [fixture.val]),
          before,
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "changing criteria explains why no route matches without hiding alternatives or treating blanks as zero",
      ),
      v(() => {
        let tight = invoke(
          prop(prop(api_bindings, "dependency_4"), "screenAlternatives"),
          [
            fixture.val,
            merge([obj([]), criteria.val, obj([("max_duration_s", v(599))])]),
          ],
        )
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(prop(tight, "summary"), "excluded"),
          v(2),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            lookup(
              prop(lookup(prop(tight, "alternatives"), v(0)), "checks"),
              v(1),
            ),
            "status",
          ),
          v("fail"),
        ])
        |> ignore
        let duration_only = invoke(
          prop(prop(api_bindings, "dependency_4"), "screenAlternatives"),
          [fixture.val, obj([("max_duration_s", v(600))])],
        )
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            lookup(
              prop(lookup(prop(duration_only, "alternatives"), v(0)), "checks"),
              v(0),
            ),
            "status",
          ),
          v("not-selected"),
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(lookup(prop(duration_only, "alternatives"), v(1)), "status"),
          v("excluded"),
          v("a disabled energy criterion cannot remove a native energy blocker"),
        ])
        |> ignore
        let equality = invoke(
          prop(prop(api_bindings, "dependency_4"), "screenAlternatives"),
          [
            fixture.val,
            obj([
              (
                "min_energy_margin_wh",
                prop(
                  prop(
                    prop(
                      lookup(prop(fixture.val, "alternatives"), v(0)),
                      "result",
                    ),
                    "energy",
                  ),
                  "margin_wh",
                ),
              ),
              (
                "max_segment_slope_deg",
                prop(
                  prop(
                    lookup(prop(fixture.val, "alternatives"), v(0)),
                    "result",
                  ),
                  "maximum_measured_segment_slope_deg",
                ),
              ),
            ]),
          ],
        )
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(lookup(prop(equality, "alternatives"), v(0)), "status"),
          v("matches-review-criteria"),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "required coverage remains missing evidence, rather than fabricated failure or a pass",
      ),
      v(() => {
        for
          key in entries(
            sequence([v("require_declared_grid"), v("require_declared_dataset")]),
          ) {
          let report = invoke(
            prop(prop(api_bindings, "dependency_4"), "screenAlternatives"),
            [fixture.val, obj([(string(key), v(true))])],
          )
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(lookup(prop(report, "alternatives"), v(0)), "status"),
            v("needs-evidence"),
          ])
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(
              call(
                prop(lookup(prop(report, "alternatives"), v(0)), "checks"),
                "find",
                [v((check : V) => v(same(prop(check, "criterion"), key)))],
              ),
              "status",
            ),
            v("unknown"),
          ])
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(lookup(prop(report, "alternatives"), v(1)), "status"),
            v("excluded"),
          ])
          |> ignore
        }
        let missing = invoke(global_value("structuredClone"), [fixture.val])
        put(
          prop(lookup(prop(missing, "alternatives"), v(0)), "result"),
          "duration_s",
          absent,
        )
        |> ignore
        let report = invoke(
          prop(prop(api_bindings, "dependency_4"), "screenAlternatives"),
          [missing, obj([("max_duration_s", v(600))])],
        )
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(
            lookup(
              prop(lookup(prop(report, "alternatives"), v(0)), "checks"),
              v(1),
            ),
            "observed",
          ),
          absent,
        ])
        |> ignore
        call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
          prop(lookup(prop(report, "alternatives"), v(0)), "status"),
          v("needs-evidence"),
        ])
        |> ignore
        undef()
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "report round trip recomputes exact criteria and source identities, and changed criteria have a distinct digest",
      ),
      v(() => {
        promise(() => {
          let first = wait(() => invoke(make_value.val, [criteria.val]))
          let again = wait(() => invoke(make_value.val, [criteria.val]))
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(first, "text"),
              prop(again, "text"),
            ])
          })
          |> ignore
          let loaded = wait(() => invoke(inspect.val, [prop(first, "text")]))
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(loaded, "report"), prop(first, "report")],
            )
          })
          |> ignore
          call(
            prop(prop(api_bindings, "dependency_0"), "default"),
            "notEqual",
            [
              prop(
                call(global_value("JSON"), "parse", [
                  prop(
                    wait(() => {
                      invoke(make_value.val, [
                        merge([
                          obj([]),
                          criteria.val,
                          obj([("max_duration_s", v(599))]),
                        ]),
                      ])
                    }),
                    "text",
                  ),
                ]),
                "report_digest",
              ),
              prop(
                call(global_value("JSON"), "parse", [prop(first, "text")]),
                "report_digest",
              ),
            ],
          )
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(inspect.val, [prop(first, "text"), revised_text.val]),
                make(global_value("RegExp"), [
                  v("different exact dossier"),
                  v(""),
                ]),
              ],
            )
          })
          |> ignore
          let forged = @host.checked(() => {
            call(global_value("JSON"), "parse", [prop(first, "text")])
          })
          let report = @host.checked(() => {
            call(global_value("JSON"), "parse", [prop(forged, "report_json")])
          })
          @host.checked(() => {
            put(
              lookup(prop(report, "alternatives"), v(1)),
              "status",
              v("matches-review-criteria"),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              lookup(prop(report, "alternatives"), v(1)),
              "blockers",
              sequence([]),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              forged,
              "report_json",
              call(global_value("JSON"), "stringify", [report]),
            )
          })
          |> ignore
          put(
            forged,
            "report_digest",
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_3"), "sha256"), [
                prop(forged, "report_json"),
              ])
            }),
          )
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(inspect.val, [
                  call(global_value("JSON"), "stringify", [forged]),
                ]),
                make(global_value("RegExp"), [v("recomputed criteria"), v("")]),
              ],
            )
          })
          |> ignore
          let altered = @host.checked(() => {
            call(global_value("JSON"), "parse", [prop(first, "text")])
          })
          @host.checked(() => {
            put(
              altered,
              "report_json",
              combine(prop(altered, "report_json"), v(" ")),
            )
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(inspect.val, [
                  call(global_value("JSON"), "stringify", [altered]),
                ]),
                make(global_value("RegExp"), [v("digest changed"), v("")]),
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
        "invalid requested limits fail with actionable messages before producing a report",
      ),
      v(() => {
        promise(() => {
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "throws",
              [
                v(() => {
                  invoke(
                    prop(
                      prop(api_bindings, "dependency_4"),
                      "normalizeScreenCriteria",
                    ),
                    [obj([])],
                  )
                }),
                make(global_value("RegExp"), [v("at least one"), v("")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "throws",
              [
                v(() => {
                  invoke(
                    prop(
                      prop(api_bindings, "dependency_4"),
                      "normalizeScreenCriteria",
                    ),
                    [obj([("max_duration_s", v("600"))])],
                  )
                }),
                make(global_value("RegExp"), [v("finite nonnegative"), v("")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "throws",
              [
                v(() => {
                  invoke(
                    prop(
                      prop(api_bindings, "dependency_4"),
                      "normalizeScreenCriteria",
                    ),
                    [obj([("min_energy_margin_wh", v(-10.0))])],
                  )
                }),
                make(global_value("RegExp"), [v("finite nonnegative"), v("")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "throws",
              [
                v(() => {
                  invoke(
                    prop(
                      prop(api_bindings, "dependency_4"),
                      "normalizeScreenCriteria",
                    ),
                    [obj([("max_duration_s", global_value("Infinity"))])],
                  )
                }),
                make(global_value("RegExp"), [v("finite nonnegative"), v("")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "throws",
              [
                v(() => {
                  invoke(
                    prop(
                      prop(api_bindings, "dependency_4"),
                      "normalizeScreenCriteria",
                    ),
                    [obj([("max_segment_slope_deg", v(91))])],
                  )
                }),
                make(global_value("RegExp"), [v("at most 90"), v("")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "throws",
              [
                v(() => {
                  invoke(
                    prop(
                      prop(api_bindings, "dependency_4"),
                      "normalizeScreenCriteria",
                    ),
                    [
                      obj([
                        ("max_duration_s", v(600)),
                        ("automatic_approval", v(true)),
                      ]),
                    ],
                  )
                }),
                make(global_value("RegExp"), [v("supported"), v("")]),
              ],
            )
          })
          |> ignore
          let tampered = @host.checked(() => {
            call(global_value("JSON"), "parse", [fixture_text.val])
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
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(make_value.val, [
                  criteria.val,
                  call(global_value("JSON"), "stringify", [tampered]),
                ]),
                make(global_value("RegExp"), [v("digest changed"), v("")]),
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
        "production study panel applies criteria while preserving unsaved review edits and making no writes or execution calls",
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
                    v(same(prop(node, "id"), v("study-screen-panel")))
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
              prop(call(screen, "get", [v("screen-apply")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("screen-download")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          wait(() => call(screen, "upload", [v("file"), fixture_text.val]))
          |> ignore
          @host.checked(() => {
            put(
              call(screen, "get", [v("reviewer")]),
              "value",
              v("Named reviewer"),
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
              v("My review is still a draft"),
            )
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("rationale")]), "fire", [v("input")])
          })
          |> ignore
          wait(() => {
            call(screen, "apply", [
              obj([
                ("min_energy_margin_wh", v("100")),
                ("max_duration_s", v("600")),
                ("max_segment_slope_deg", v("15")),
                ("note", v("<img src=x> review criteria")),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [
                v("1 match review criteria; 1 excluded"),
                v(""),
              ]),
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
              make(global_value("RegExp"), [v("-622.3333333333334 Wh"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [
                v("conditional-not-declared"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [v("<img src=x>"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(
                invoke(walk.val, [call(screen, "get", [v("screen-output")])]),
                "every",
                [v((node : V) => v(same(prop(node, "innerHTML"), undef())))],
              ),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("choice")]), "value"),
              v(""),
              v("screening never selects a review choice"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("reviewer")]), "value"),
              v("Named reviewer"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("rationale")]), "value"),
              v("My review is still a draft"),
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
          wait(() => call(screen, "set", [v("max_duration_s"), v("599")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("screen-download")]), "disabled"),
              v(true),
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
          wait(() => {
            call(call(screen, "get", [v("screen-apply")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [
                v("0 match review criteria; 2 excluded"),
                v(""),
              ]),
            ])
          })
          |> ignore
          wait(() => {
            call(screen, "set", [v("require_declared_dataset"), v(true)])
          })
          |> ignore
          wait(() => call(screen, "set", [v("max_duration_s"), v("600")]))
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("screen-apply")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [v("1 need evidence"), v("")]),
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
        "actual downloaded Blob reopens into a fresh panel and reconstructs criteria, rows and original exclusions",
      ),
      v(() => {
        promise(() => {
          let source = @host.checked(() => ui(undef()))
          wait(() => call(source, "upload", [v("file"), fixture_text.val]))
          |> ignore
          wait(() => {
            call(source, "apply", [
              obj([
                ("min_energy_margin_wh", v("100")),
                ("max_duration_s", v("600")),
              ]),
            ])
          })
          |> ignore
          let mut blob = undef()
          let create = prop(global_value("URL"), "createObjectURL")
          let revoke = prop(global_value("URL"), "revokeObjectURL")
          let revoked = sequence([])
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
                return v("blob:screen-download")
              }),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              global_value("URL"),
              "revokeObjectURL",
              v((value : V) => call(revoked, "push", [value])),
            )
          })
          |> ignore
          let attempted = wrap_async(() => {
            wait(() => {
              call(call(source, "get", [v("screen-download")]), "fire", [
                v("click"),
              ])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(lookup(prop(source, "downloads"), v(0)), "filename"),
                  v("local-study-r1-screening.json"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [revoked, sequence([v("blob:screen-download")])],
              )
            })
            |> ignore
            let text = wait(() => call(blob, "text", []))
            let imported = wait(() => invoke(inspect.val, [text]))
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(
                    lookup(prop(prop(imported, "report"), "alternatives"), v(1)),
                    "status",
                  ),
                  v("excluded"),
                ],
              )
            })
            |> ignore
            let destination = @host.checked(() => ui(undef()))
            wait(() => {
              call(destination, "upload", [v("file"), fixture_text.val])
            })
            |> ignore
            wait(() => call(destination, "upload", [v("screen-file"), text]))
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(
                    call(destination, "get", [v("screen-min_energy_margin_wh")]),
                    "value",
                  ),
                  v("100"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(
                    call(destination, "get", [v("screen-max_duration_s")]),
                    "value",
                  ),
                  v("600"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [call(destination, "text", []), call(source, "text", [])],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [prop(prop(destination, "storage"), "writes"), sequence([])],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(
                    call(destination, "get", [v("screen-status")]),
                    "textContent",
                  ),
                  make(global_value("RegExp"), [
                    v("Reopened and recomputed"),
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
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "invalid or wrong-dossier report keeps current screening; edits, clear and replacement supersede pending imports",
      ),
      v(() => {
        promise(() => {
          let text = prop(
            wait(() => invoke(make_value.val, [criteria.val])),
            "text",
          )
          let screen = @host.checked(() => ui(undef()))
          wait(() => call(screen, "upload", [v("file"), fixture_text.val]))
          |> ignore
          wait(() => call(screen, "upload", [v("screen-file"), text])) |> ignore
          let before = @host.checked(() => call(screen, "text", []))
          wait(() => call(screen, "upload", [v("screen-file"), v("{broken")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(screen, "text", []),
              before,
            ])
          })
          |> ignore
          ({
            let pending_item = call(screen, "upload", [
              v("screen-file"),
              prop(
                wait(() => {
                  invoke(make_value.val, [criteria.val, revised_text.val])
                }),
                "text",
              ),
            ])
            wait(() => pending_item)
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(screen, "text", []),
              before,
            ])
          })
          |> ignore
          let mut reads = v(0)
          @host.checked(() => {
            put(
              call(screen, "get", [v("screen-file")]),
              "files",
              sequence([
                obj([
                  (
                    "size",
                    combine(
                      prop(
                        prop(api_bindings, "dependency_4"),
                        "SCREEN_LIMIT_BYTES",
                      ),
                      v(1),
                    ),
                  ),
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
                        return text
                      })
                    }),
                  ),
                ]),
              ]),
            )
          })
          |> ignore
          wait(() => {
            call(call(screen, "get", [v("screen-file")]), "fire", [v("change")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              reads,
              v(0),
            ])
          })
          |> ignore
          let mut release = undef()
          let pending = @host.checked(() => {
            call(screen, "upload", [
              v("screen-file"),
              text,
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
          wait(() => call(screen, "set", [v("max_duration_s"), v("599")]))
          |> ignore
          @host.checked(() => invoke(release, [text])) |> ignore
          wait(() => pending) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("screen-max_duration_s")]), "value"),
              v("599"),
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
          let mut next = undef()
          let cleared = @host.checked(() => {
            call(screen, "upload", [
              v("screen-file"),
              text,
              v(() => {
                make(global_value("Promise"), [
                  v((resolve : V) => {
                    ({
                      next = resolve
                      next
                    })
                    |> ignore
                    undef()
                  }),
                ])
              }),
            ])
          })
          wait(() => {
            call(call(screen, "get", [v("screen-clear")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => invoke(next, [text])) |> ignore
          wait(() => cleared) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(screen, "text", []),
              v(""),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("screen-max_duration_s")]), "value"),
              v(""),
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
        "opening another revision resets criteria and prevents an old pending report from attaching; same dossier saves preserve screening",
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
          wait(() => call(store, "save", [fixture.val, absent, absent]))
          |> ignore
          wait(() => call(store, "save", [revised.val, absent, absent]))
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
          wait(() => invoke(open_value, [v("r1")])) |> ignore
          wait(() => {
            call(screen, "apply", [obj([("max_duration_s", v("600"))])])
          })
          |> ignore
          let before = @host.checked(() => call(screen, "text", []))
          wait(() => {
            call(call(screen, "get", [v("save")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(screen, "text", []),
              before,
            ])
          })
          |> ignore
          let text = prop(
            wait(() => invoke(make_value.val, [criteria.val])),
            "text",
          )
          let mut release = undef()
          let pending = @host.checked(() => {
            call(screen, "upload", [
              v("screen-file"),
              text,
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
          wait(() => invoke(open_value, [v("r2")])) |> ignore
          @host.checked(() => invoke(release, [text])) |> ignore
          wait(() => pending) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("screen-max_duration_s")]), "value"),
              v(""),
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
              prop(call(screen, "get", [v("screen-download")]), "disabled"),
              v(true),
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
        "criteria edits while asynchronous export verifies the dossier suppress the outdated download",
      ),
      v(() => {
        promise(() => {
          let screen = @host.checked(() => ui(undef()))
          wait(() => call(screen, "upload", [v("file"), fixture_text.val]))
          |> ignore
          wait(() => {
            call(screen, "apply", [obj([("max_duration_s", v("600"))])])
          })
          |> ignore
          let exporting = @host.checked(() => {
            call(call(screen, "get", [v("screen-download")]), "fire", [
              v("click"),
            ])
          })
          wait(() => call(screen, "set", [v("max_duration_s"), v("599")]))
          |> ignore
          wait(() => exporting) |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(screen, "downloads"), sequence([])],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("screen-max_duration_s")]), "value"),
              v("599"),
            ])
          })
          |> ignore
          wait(() => {
            call(screen, "apply", [obj([("max_duration_s", v("bad"))])])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("screen-status")]), "textContent"),
              make(global_value("RegExp"), [v("nonnegative decimal"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(screen, "get", [v("screen-download")]), "disabled"),
              v(true),
            ])
          })
          |> ignore
          wait(() => call(screen, "apply", [obj([("max_duration_s", v("0"))])]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              call(screen, "text", []),
              make(global_value("RegExp"), [
                v("0 match review criteria; 2 excluded"),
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
    obj([])
  })
}
