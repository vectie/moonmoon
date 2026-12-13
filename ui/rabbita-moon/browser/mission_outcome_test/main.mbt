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
  combine,
  obj,
  merge,
  sequence,
  entries,
  coalesce,
  optional_invoke,
  wait,
  promise,
  scalar,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let source : Ref[V] = Ref(undef())

///|
let study : Ref[V] = Ref(undef())

///|
let selected : Ref[V] = Ref(undef())

///|
let review : Ref[V] = Ref(undef())

///|
let fields : Ref[V] = Ref(undef())

///|
let pack : Ref[V] = Ref(undef())

///|
let payload : Ref[V] = Ref(undef())

///|
let receipt : Ref[V] = Ref(undef())

///|
#export_name("base__Node__Object__0")
pub fn node_init(receiver : V) -> V {
  put(receiver, "value", v("")) |> ignore
  put(receiver, "dataset", obj([])) |> ignore
  put(receiver, "textContent", v("")) |> ignore
  put(receiver, "events", make(global_value("Map"), [])) |> ignore
  put(receiver, "files", sequence([])) |> ignore
  put(receiver, "children", sequence([])) |> ignore
  undef()
}

///|
#export_name("method__Node__appendChild__1")
pub fn node_append_child(receiver : V, child : V) -> V {
  call(prop(receiver, "children"), "push", [child]) |> ignore
  undef()
}

///|
#export_name("method__Node__replaceChildren__rest")
pub fn node_replace_children(receiver : V, children : V) -> V {
  put(receiver, "children", children) |> ignore
  undef()
}

///|
#export_name("method__Node__addEventListener__2")
pub fn node_add_event_listener(receiver : V, key : V, fn_value : V) -> V {
  call(prop(receiver, "events"), "set", [key, fn_value]) |> ignore
  undef()
}

///|
#export_name("method__Node__fire__1")
pub fn node_fire(receiver : V, key : V) -> V {
  promise(() => {
    return @host.checked(() => {
      optional_invoke(call(prop(receiver, "events"), "get", [key]), [])
    })
  })
}

///|
#export_name("method__Node__click__0")
pub fn node_click(receiver : V) -> V {
  put(receiver, "clicked", v(true)) |> ignore
  undef()
}

///|
fn surface() -> V {
  let nodes = make(global_value("Map"), [])
  let downloads = sequence([])
  let document = obj([
    (
      "getElementById",
      v((id : V) => {
        if truthy(v(!truthy(call(nodes, "has", [id])))) {
          call(nodes, "set", [id, make(prop(api_bindings, "Node"), [])])
          |> ignore
        }
        return call(nodes, "get", [id])
      }),
    ),
    (
      "createElement",
      v(() => {
        let node = make(prop(api_bindings, "Node"), [])
        put(node, "click", v(() => call(downloads, "push", [node]))) |> ignore
        return node
      }),
    ),
  ])
  let get_value = v((id : V) => {
    call(document, "getElementById", [combine(v("study-outcome-"), id)])
  })
  return obj([
    ("document", document),
    ("get", get_value),
    ("downloads", downloads),
  ])
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  promise(() => {
    if truthy(v(!truthy(prop(global_value("globalThis"), "crypto")))) {
      put(
        global_value("globalThis"),
        "crypto",
        prop(prop(api_bindings, "dependency_3"), "webcrypto"),
      )
      |> ignore
    }
    source.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
        make(global_value("URL"), [
          v("./fixtures/mission-authored-robot.json"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ])
    })
    study.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_4"), "readStudy"), [source.val])
    })
    selected.val = lookup(prop(study.val, "alternatives"), v(1))
    review.val = obj([
      ("authority", v("digital-only")),
      ("dossierDigest", prop(prop(study.val, "envelope"), "dossier_digest")),
      ("reviewer", v("Fixture digital reviewer")),
      ("choice", prop(selected.val, "session_id")),
      (
        "rationale",
        v(
          "Inspect the actual deterministic result and retain its synthetic terrain and unqualified calibration limits. Fixture review only.",
        ),
      ),
    ])
    fields.val = v(() => {
      obj([
        ("session_id", prop(selected.val, "session_id")),
        ("observed_at", v(1791302400.0)),
        (
          "outcome_summary",
          v(
            "Fixture interpretation: the authored digital mission completed with the recorded simulator decision. This says nothing about physical robot performance, customer acceptance or cash.",
          ),
        ),
        (
          "gaps",
          obj([
            (
              "information",
              obj([
                ("severity", v(0)),
                (
                  "summary",
                  v(
                    "No additional information gap is asserted within this bounded digital fixture. Retained synthetic terrain and unqualified calibration remain explicit limits.",
                  ),
                ),
              ]),
            ),
            (
              "recognition",
              obj([
                ("severity", v(0)),
                (
                  "summary",
                  v(
                    "No additional recognition gap asserted: the fixture reviewer explicitly notes that the result is digital-only.",
                  ),
                ),
              ]),
            ),
            (
              "decisiveness",
              obj([
                ("severity", v(0)),
                (
                  "summary",
                  v(
                    "No capability action is requested by this fixture. Book must independently decide whether to retain the interpretation.",
                  ),
                ),
              ]),
            ),
          ]),
        ),
      ])
    })
    pack.val = call(global_value("JSON"), "parse", [
      wait(() => {
        invoke(prop(prop(api_bindings, "dependency_5"), "exportOutcome"), [
          source.val,
          review.val,
          invoke(fields.val, []),
        ])
      }),
    ])
    payload.val = call(global_value("JSON"), "parse", [
      prop(pack.val, "payload_json"),
    ])
    receipt.val = v((state : V) => {
      obj([
        ("contract_version", v("moonbook.product-outcome-readback.v1")),
        ("package_digest", prop(pack.val, "package_digest")),
        ("package", pack.val),
        (
          "progress",
          obj([
            ("submission", prop(prop(payload.val, "submission"), "submission")),
            (
              "title",
              prop(prop(payload.val, "submission"), "deliverable_title"),
            ),
            ("state", state),
          ]),
        ),
        ("reviews", sequence([])),
        ("activation_authorized", v(false)),
        ("external_side_effects_applied", v(false)),
      ])
    })
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "actual completed R8 robot mission exports original context and explicit operator statements deterministically",
      ),
      v(() => {
        promise(() => {
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            wait(() => {
              invoke(
                prop(prop(api_bindings, "dependency_5"), "exportOutcome"),
                [source.val, review.val, invoke(fields.val, [])],
              )
            }),
            combine(
              call(global_value("JSON"), "stringify", [pack.val, absent, v(2)]),
              v("\n"),
            ),
          ])
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(lookup(prop(payload.val, "artifacts"), v(0)), "text"),
              source.val,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(lookup(prop(payload.val, "artifacts"), v(1)), "text"),
              prop(selected.val, "resultText"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(payload.val, "submission"), "capability_id"),
              undef(),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(payload.val, "submission"), "source_product"),
              v("moonmoon"),
            ])
          })
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(
              prop(prop(payload.val, "submission"), "submission"),
              "record_digest",
            ),
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_4"), "sha256"), [
                prop(lookup(prop(payload.val, "artifacts"), v(2)), "text"),
              ])
            }),
          ])
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                prop(prop(payload.val, "submission"), "evidence_refs"),
                "length",
              ),
              v(3),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(prop(payload.val, "submission"), "deliverable_summary"),
              make(global_value("RegExp"), [v("digital simulation"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(prop(payload.val, "submission"), "deliverable_summary"),
              make(global_value("RegExp"), [v("No real-world"), v("")]),
            ])
          })
          |> ignore
          let changed = @host.checked(() => invoke(fields.val, []))
          @host.checked(() => {
            put(
              changed,
              "outcome_summary",
              combine(
                prop(changed, "outcome_summary"),
                v(" A separate interpretation revision."),
              ),
            )
          })
          |> ignore
          call(
            prop(prop(api_bindings, "dependency_0"), "default"),
            "notEqual",
            [
              prop(
                prop(
                  prop(
                    call(global_value("JSON"), "parse", [
                      prop(
                        call(global_value("JSON"), "parse", [
                          wait(() => {
                            invoke(
                              prop(
                                prop(api_bindings, "dependency_5"),
                                "exportOutcome",
                              ),
                              [source.val, review.val, changed],
                            )
                          }),
                        ]),
                        "payload_json",
                      ),
                    ]),
                    "submission",
                  ),
                  "submission",
                ),
                "record_id",
              ),
              prop(
                prop(prop(payload.val, "submission"), "submission"),
                "record_id",
              ),
            ],
          )
          |> ignore
          let reformatted_source = @host.checked(() => {
            call(global_value("JSON"), "stringify", [
              call(global_value("JSON"), "parse", [source.val]),
            ])
          })
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(
              prop(
                wait(() => {
                  invoke(
                    prop(prop(api_bindings, "dependency_4"), "readStudy"),
                    [reformatted_source],
                  )
                }),
                "envelope",
              ),
              "dossier_digest",
            ),
            prop(prop(study.val, "envelope"), "dossier_digest"),
          ])
          |> ignore
          let changed_source = call(global_value("JSON"), "parse", [
            prop(
              call(global_value("JSON"), "parse", [
                wait(() => {
                  invoke(
                    prop(prop(api_bindings, "dependency_5"), "exportOutcome"),
                    [reformatted_source, review.val, invoke(fields.val, [])],
                  )
                }),
              ]),
              "payload_json",
            ),
          ])
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "notEqual",
              [
                prop(
                  prop(prop(changed_source, "submission"), "submission"),
                  "record_id",
                ),
                prop(
                  prop(prop(payload.val, "submission"), "submission"),
                  "record_id",
                ),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(lookup(prop(changed_source, "artifacts"), v(0)), "text"),
              reformatted_source,
            ])
          })
          |> ignore
          if truthy(
              prop(
                prop(global_value("process"), "env"),
                "MOON_OUTCOME_PACKAGE_OUTPUT",
              ),
            ) {
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
                prop(
                  prop(global_value("process"), "env"),
                  "MOON_OUTCOME_PACKAGE_OUTPUT",
                ),
                combine(
                  call(global_value("JSON"), "stringify", [
                    pack.val,
                    absent,
                    v(2),
                  ]),
                  v("\n"),
                ),
              ])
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
        "missing interpretations, source review, gap classification or proposal fail without inferring success",
      ),
      v(() => {
        promise(() => {
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(
                  prop(prop(api_bindings, "dependency_5"), "exportOutcome"),
                  [source.val, absent, invoke(fields.val, [])],
                ),
                make(global_value("RegExp"), [v("named digital review"), v("")]),
              ],
            )
          })
          |> ignore
          let empty = @host.checked(() => invoke(fields.val, []))
          @host.checked(() => put(empty, "outcome_summary", v(""))) |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(
                  prop(prop(api_bindings, "dependency_5"), "exportOutcome"),
                  [source.val, review.val, empty],
                ),
                make(global_value("RegExp"), [v("interpretation"), v("")]),
              ],
            )
          })
          |> ignore
          let invalid = @host.checked(() => invoke(fields.val, []))
          @host.checked(() => {
            put(prop(prop(invalid, "gaps"), "information"), "severity", v(-1.0))
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(
                  prop(prop(api_bindings, "dependency_5"), "exportOutcome"),
                  [source.val, review.val, invalid],
                ),
                make(global_value("RegExp"), [v("severity"), v("")]),
              ],
            )
          })
          |> ignore
          let gap = @host.checked(() => invoke(fields.val, []))
          @host.checked(() => {
            put(prop(prop(gap, "gaps"), "information"), "severity", v(2))
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(
                  prop(prop(api_bindings, "dependency_5"), "exportOutcome"),
                  [source.val, review.val, gap],
                ),
                make(global_value("RegExp"), [v("capability ID"), v("")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              gap,
              "capability",
              obj([
                ("id", v("fixture.source-validation")),
                ("version", v("1")),
                (
                  "summary",
                  v(
                    "Fixture proposal to qualify terrain separately before any future non-digital claim",
                  ),
                ),
              ]),
            )
          })
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(
              prop(
                call(global_value("JSON"), "parse", [
                  prop(
                    call(global_value("JSON"), "parse", [
                      wait(() => {
                        invoke(
                          prop(
                            prop(api_bindings, "dependency_5"),
                            "exportOutcome",
                          ),
                          [source.val, review.val, gap],
                        )
                      }),
                    ]),
                    "payload_json",
                  ),
                ]),
                "submission",
              ),
              "capability_id",
            ),
            prop(prop(gap, "capability"), "id"),
          ])
          |> ignore
          let wrong = @host.checked(() => {
            merge([
              obj([]),
              review.val,
              obj([
                (
                  "dossierDigest",
                  combine(v("sha256:"), call(v("0"), "repeat", [v(64)])),
                ),
              ]),
            ])
          })
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(
                  prop(prop(api_bindings, "dependency_5"), "exportOutcome"),
                  [source.val, wrong, invoke(fields.val, [])],
                ),
                make(global_value("RegExp"), [v("exact dossier"), v("")]),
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
        "received pending, rejected and assessment dispositions reopen the same original result",
      ),
      v(() => {
        promise(() => {
          for
            state in entries(
              sequence([
                v("deliverable_review_required"),
                v("deliverable_rejected"),
                v("continue_required"),
                v("assessment_review_required"),
                v("assessment_rejected"),
                v("reviewed_source_available"),
              ]),
            ) {
            let loaded = wait(() => {
              invoke(
                prop(prop(api_bindings, "dependency_5"), "readOutcomeReceipt"),
                [
                  call(global_value("JSON"), "stringify", [
                    invoke(receipt.val, [state]),
                  ]),
                ],
              )
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(prop(loaded, "study"), "text"), source.val],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(loaded, "resultText"), prop(selected.val, "resultText")],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [prop(prop(loaded, "statement"), "digital_review"), review.val],
              )
            })
            |> ignore
          }
          let bad = @host.checked(() => {
            invoke(receipt.val, [v("continue_required")])
          })
          @host.checked(() => {
            put(
              prop(bad, "progress"),
              "submission",
              merge([
                obj([]),
                prop(prop(bad, "progress"), "submission"),
                obj([("record_version", v("different"))]),
              ]),
            )
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(
                  prop(prop(api_bindings, "dependency_5"), "readOutcomeReceipt"),
                  [call(global_value("JSON"), "stringify", [bad])],
                ),
                make(global_value("RegExp"), [v("another submission"), v("")]),
              ],
            )
          })
          |> ignore
          let altered = @host.checked(() => {
            invoke(receipt.val, [v("deliverable_rejected")])
          })
          @host.checked(() => {
            put(
              altered,
              "package",
              merge([
                obj([]),
                pack.val,
                obj([
                  (
                    "payload_json",
                    combine(prop(pack.val, "payload_json"), v(" ")),
                  ),
                ]),
              ]),
            )
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(
                  prop(prop(api_bindings, "dependency_5"), "readOutcomeReceipt"),
                  [call(global_value("JSON"), "stringify", [altered])],
                ),
                make(global_value("RegExp"), [v("changed source"), v("")]),
              ],
            )
          })
          |> ignore
          let activating = @host.checked(() => {
            invoke(receipt.val, [v("continue_required")])
          })
          @host.checked(() => put(activating, "activation_authorized", v(true)))
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(
                  prop(prop(api_bindings, "dependency_5"), "readOutcomeReceipt"),
                  [call(global_value("JSON"), "stringify", [activating])],
                ),
                make(global_value("RegExp"), [v("authority"), v("")]),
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
        "real authoring controls export only after confirmation, retain drafts, and ignore duplicate pending clicks",
      ),
      v(() => {
        promise(() => {
          let ui = @host.checked(() => surface())
          let value = @host.checked(() => invoke(fields.val, []))
          let pending = sequence([])
          let mut confirmations = v(0)
          let confirmed = obj([
            ("study", study.val),
            ("review", review.val),
            ("observed", v("confirmed saved fixture")),
          ])
          ({
            let arguments : FixedArray[V] = [
              prop(ui, "document"),
              v(() => {
                promise(() => {
                  ({
                    let prior = confirmations
                    ({
                      confirmations = combine(confirmations, v(1))
                      confirmations
                    })
                    |> ignore
                    prior
                  })
                  |> ignore
                  if truthy(prop(pending, "length")) {
                    wait(() => call(pending, "shift", [])) |> ignore
                  }
                  return confirmed
                })
              }),
            ]
            @host.checked(() => {
              invoke(
                prop(prop(api_bindings, "dependency_5"), "bindMissionOutcome"),
                arguments,
              )
            })
          })
          |> ignore
          @host.checked(() => {
            put(
              call(ui, "get", [v("session")]),
              "value",
              prop(value, "session_id"),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              call(ui, "get", [v("observed")]),
              "value",
              call(
                make(global_value("Date"), [
                  v(number(prop(value, "observed_at")) * 1000.0),
                ]),
                "toISOString",
                [],
              ),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              call(ui, "get", [v("summary")]),
              "value",
              prop(value, "outcome_summary"),
            )
          })
          |> ignore
          for
            key in entries(
              call(global_value("Object"), "keys", [prop(value, "gaps")]),
            ) {
            @host.checked(() => {
              put(
                call(ui, "get", [combine(key, v("-severity"))]),
                "value",
                v("0"),
              )
            })
            |> ignore
            @host.checked(() => {
              put(
                call(ui, "get", [combine(key, v("-summary"))]),
                "value",
                prop(lookup(prop(value, "gaps"), key), "summary"),
              )
            })
            |> ignore
          }
          let mut release = undef()
          @host.checked(() => {
            call(pending, "push", [
              make(global_value("Promise"), [
                v((resolve : V) => {
                  ({
                    release = resolve
                    release
                  })
                  |> ignore
                  undef()
                }),
              ]),
            ])
          })
          |> ignore
          let first = @host.checked(() => {
            call(call(ui, "get", [v("export")]), "fire", [v("click")])
          })
          wait(() => call(call(ui, "get", [v("export")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => invoke(release, [])) |> ignore
          wait(() => first) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              confirmations,
              v(2),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(ui, "downloads"), "length"),
              v(1),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(ui, "get", [v("status")]), "textContent"),
              make(global_value("RegExp"), [
                v("Book acceptance is still pending"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(ui, "get", [v("summary")]), "value", v(""))
          })
          |> ignore
          wait(() => call(call(ui, "get", [v("export")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(ui, "downloads"), "length"),
              v(1),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(ui, "get", [v("session")]), "value"),
              prop(value, "session_id"),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(ui, "get", [v("receipt")]),
              "files",
              sequence([
                obj([
                  ("size", v(1000)),
                  (
                    "text",
                    v(() => {
                      promise(() => {
                        call(global_value("JSON"), "stringify", [
                          invoke(receipt.val, [v("deliverable_rejected")]),
                        ])
                      })
                    }),
                  ),
                ]),
              ]),
            )
          })
          |> ignore
          wait(() => {
            call(call(ui, "get", [v("receipt")]), "fire", [v("change")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(ui, "get", [v("readback")]), "textContent"),
              make(global_value("RegExp"), [v("deliverable_rejected"), v("")]),
            ])
          })
          |> ignore
          wait(() => call(call(ui, "get", [v("reopen")]), "fire", [v("click")]))
          |> ignore
          wait(() => call(call(ui, "get", [v("result")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(ui, "downloads"), "length"),
              v(3),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(ui, "get", [v("receipt")]),
              "files",
              sequence([
                obj([("size", v(10)), ("text", v(() => promise(() => v("{}"))))]),
              ]),
            )
          })
          |> ignore
          wait(() => {
            call(call(ui, "get", [v("receipt")]), "fire", [v("change")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(ui, "get", [v("readback")]), "textContent"),
              make(global_value("RegExp"), [v("deliverable_rejected"), v("")]),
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
        "actual Book CLI receipt is validated against the original R8 producer result when supplied",
      ),
      obj([
        (
          "skip",
          v(
            !truthy(
              prop(
                prop(global_value("process"), "env"),
                "MOON_OUTCOME_BOOK_RECEIPT",
              ),
            ),
          ),
        ),
      ]),
      v(() => {
        promise(() => {
          let loaded = {
            let pending_item = invoke(
              prop(prop(api_bindings, "dependency_5"), "readOutcomeReceipt"),
              [
                wait(() => {
                  invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
                    prop(
                      prop(global_value("process"), "env"),
                      "MOON_OUTCOME_BOOK_RECEIPT",
                    ),
                    v("utf8"),
                  ])
                }),
              ],
            )
            wait(() => pending_item)
          }
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(loaded, "study"), "text"),
              source.val,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(loaded, "resultText"),
              prop(selected.val, "resultText"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(prop(loaded, "receipt"), "progress"), "state"),
              v("reviewed_source_available"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              v(
                scalar(prop(prop(loaded, "receipt"), "reviews"), "length") >=
                2.0,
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
        "received original study reopens through real study controls preserving independent review and guarding pending or unsaved work",
      ),
      v(() => {
        promise(() => {
          let ui = @host.checked(() => surface())
          let data = @host.checked(() => make(global_value("Map"), []))
          let storage = @host.checked(() => {
            obj([
              (
                "getItem",
                v((key : V) => coalesce(call(data, "get", [key]), () => absent)),
              ),
              (
                "setItem",
                v((key : V, value : V) => call(data, "set", [key, value])),
              ),
              ("removeItem", v((key : V) => call(data, "delete", [key]))),
            ])
          })
          let independent = merge([
            obj([]),
            review.val,
            obj([
              ("reviewer", v("Separately saved digital reviewer")),
              (
                "rationale",
                v(
                  "This local review remains independent of the returned Book receipt",
                ),
              ),
            ]),
          ])
          wait(() => {
            call(
              make(prop(prop(api_bindings, "dependency_4"), "StudyStore"), [
                storage,
              ]),
              "save",
              [study.val, independent, absent],
            )
          })
          |> ignore
          let study_node = v((name : V) => {
            call(prop(ui, "document"), "getElementById", [
              combine(v("study-"), name),
            ])
          })
          @host.checked(() => {
            invoke(
              prop(prop(api_bindings, "dependency_4"), "bindMissionStudy"),
              [prop(ui, "document"), v(() => { return storage })],
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              call(ui, "get", [v("receipt")]),
              "files",
              sequence([
                obj([
                  ("size", v(1000)),
                  (
                    "text",
                    v(() => {
                      promise(() => {
                        call(global_value("JSON"), "stringify", [
                          invoke(receipt.val, [v("deliverable_rejected")]),
                        ])
                      })
                    }),
                  ),
                ]),
              ]),
            )
          })
          |> ignore
          wait(() => {
            call(call(ui, "get", [v("receipt")]), "fire", [v("change")])
          })
          |> ignore
          let key = v(
            "moonmoon.study.v1/" +
            string(prop(prop(study.val, "dossier"), "study_id")) +
            "/" +
            string(prop(prop(study.val, "dossier"), "revision")),
          )
          @host.checked(() => {
            call(storage, "setItem", [
              combine(key, v("/pending")),
              v("interrupted fixture"),
            ])
          })
          |> ignore
          wait(() => call(call(ui, "get", [v("reopen")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(ui, "get", [v("status")]), "textContent"),
              make(global_value("RegExp"), [v("interrupted save"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(invoke(study_node, [v("id")]), "value"),
              v(""),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(storage, "removeItem", [combine(key, v("/pending"))])
          })
          |> ignore
          wait(() => call(call(ui, "get", [v("reopen")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(invoke(study_node, [v("id")]), "value"),
              prop(prop(study.val, "dossier"), "study_id"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(invoke(study_node, [v("reviewer")]), "value"),
              prop(independent, "reviewer"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(invoke(study_node, [v("comparison")]), "textContent"),
              make(global_value("RegExp"), [
                v("Separately saved digital reviewer"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(ui, "get", [v("readback")]), "textContent"),
              make(global_value("RegExp"), [v("deliverable_rejected"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              invoke(study_node, [v("reviewer")]),
              "value",
              v("Unsaved reviewer"),
            )
          })
          |> ignore
          wait(() => {
            call(invoke(study_node, [v("reviewer")]), "fire", [v("input")])
          })
          |> ignore
          wait(() => call(call(ui, "get", [v("reopen")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(ui, "get", [v("status")]), "textContent"),
              make(global_value("RegExp"), [
                v("Save or explicitly discard"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(invoke(study_node, [v("reviewer")]), "value"),
              v("Unsaved reviewer"),
            ])
          })
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(
              prop(
                wait(() => {
                  call(
                    make(
                      prop(prop(api_bindings, "dependency_4"), "StudyStore"),
                      [storage],
                    ),
                    "open",
                    [
                      prop(prop(study.val, "dossier"), "study_id"),
                      prop(prop(study.val, "dossier"), "revision"),
                    ],
                  )
                }),
                "review",
              ),
              "reviewer",
            ),
            prop(independent, "reviewer"),
          ])
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    obj([])
  })
}
