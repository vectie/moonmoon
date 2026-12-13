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
  fallback,
  then_value,
  default_value,
  optional_lookup,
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
let need : V = v((ok : V, text : V) => {
  if truthy(v(!truthy(ok))) {
    return throw_value(make(global_value("Error"), [text]))
  }
  undef()
})

///|
let text : V = v((value : V, name : V) => {
  invoke(need, [
    then_value(
      then_value(v(same(v(type_name(value)), v("string"))), () => {
        call(value, "trim", [])
      }),
      () => v(scalar(value, "length") <= 4000.0),
    ),
    v("Enter " + string(name) + " (up to 4000 characters)"),
  ])
  |> ignore
  return call(value, "trim", [])
})

///|
let encoder : V = make(global_value("TextEncoder"), [])

///|
let same_value : V = v((a : V, b : V) => {
  v(
    same(
      call(global_value("JSON"), "stringify", [a]),
      call(global_value("JSON"), "stringify", [b]),
    ),
  )
})

///|
fn export_outcome(study_text : V, review : V, fields : V) -> V {
  promise(() => {
    let study = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_0"), "readStudy"), [study_text])
    })
    let selected = @host.checked(() => {
      call(prop(study, "alternatives"), "find", [
        v((item : V) => {
          v(same(prop(item, "session_id"), prop(fields, "session_id")))
        }),
      ])
    })
    @host.checked(() => {
      invoke(need, [selected, v("Choose an exact completed simulation session")])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        call(sequence([v("accepted"), v("rejected")]), "includes", [
          prop(prop(selected, "result"), "result"),
        ]),
        v("The session has no completed simulation result"),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(
            then_value(
              then_value(
                then_value(
                  then_value(
                    v(same(opt(review, "authority"), v("digital-only"))),
                    () => {
                      v(
                        same(
                          prop(review, "dossierDigest"),
                          prop(prop(study, "envelope"), "dossier_digest"),
                        ),
                      )
                    },
                  ),
                  () => {
                    v(same(v(type_name(prop(review, "reviewer"))), v("string")))
                  },
                ),
                () => call(prop(review, "reviewer"), "trim", []),
              ),
              () => {
                v(same(v(type_name(prop(review, "rationale"))), v("string")))
              },
            ),
            () => call(prop(review, "rationale"), "trim", []),
          ),
          () => {
            fallback(v(same(prop(review, "choice"), v("none"))), () => {
              call(prop(study, "alternatives"), "some", [
                v((item : V) => {
                  v(same(prop(item, "session_id"), prop(review, "choice")))
                }),
              ])
            })
          },
        ),
        v(
          "Save a named digital review of this exact dossier first; Book will make its own decision",
        ),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(
            call(global_value("Number"), "isSafeInteger", [
              prop(fields, "observed_at"),
            ]),
            () => v(number(prop(fields, "observed_at")) >= 0.0),
          ),
          () => v(number(prop(fields, "observed_at")) <= 2147483647.0),
        ),
        v("Enter the observation time as UTC epoch seconds"),
      ])
    })
    |> ignore
    let statement = obj([
      ("contract_version", v("moonmoon.digital-outcome-statement.v1")),
      ("session_id", prop(selected, "session_id")),
      ("dossier_digest", prop(prop(study, "envelope"), "dossier_digest")),
      (
        "dossier_artifact_digest",
        wait(() => {
          invoke(prop(prop(api_bindings, "dependency_0"), "sha256"), [
            prop(study, "text"),
          ])
        }),
      ),
      ("result_digest", prop(selected, "result_digest")),
      ("digital_review", review),
      (
        "outcome_summary",
        @host.checked(() => {
          invoke(text, [
            prop(fields, "outcome_summary"),
            v("your digital outcome interpretation and limits"),
          ])
        }),
      ),
      ("observed_at", prop(fields, "observed_at")),
      ("gaps", obj([])),
    ])
    for
      key in entries(
        sequence([v("information"), v("recognition"), v("decisiveness")]),
      ) {
      let gap = optional_lookup(prop(fields, "gaps"), key)
      @host.checked(() => {
        invoke(need, [
          then_value(
            then_value(
              call(global_value("Number"), "isSafeInteger", [
                opt(gap, "severity"),
              ]),
              () => v(number(prop(gap, "severity")) >= 0.0),
            ),
            () => v(number(prop(gap, "severity")) <= 5.0),
          ),
          v("Choose " + string(key) + " gap severity 0–5 explicitly"),
        ])
      })
      |> ignore
      @host.checked(() => {
        put(
          prop(statement, "gaps"),
          string(key),
          obj([
            ("present", v(number(prop(gap, "severity")) > 0.0)),
            ("severity", prop(gap, "severity")),
            (
              "summary",
              invoke(text, [
                prop(gap, "summary"),
                v(
                  string(key) +
                  " gap explanation, including an explicit reason when absent",
                ),
              ]),
            ),
          ]),
        )
      })
      |> ignore
    }
    let has_gap = @host.checked(() => {
      call(
        call(global_value("Object"), "values", [prop(statement, "gaps")]),
        "some",
        [v((gap : V) => prop(gap, "present"))],
      )
    })
    if truthy(
        fallback(
          fallback(
            fallback(has_gap, () => opt(prop(fields, "capability"), "id")),
            () => opt(prop(fields, "capability"), "version"),
          ),
          () => opt(prop(fields, "capability"), "summary"),
        ),
      ) {
      @host.checked(() => {
        put(
          statement,
          "capability",
          obj([
            (
              "id",
              invoke(text, [
                opt(prop(fields, "capability"), "id"),
                v("proposed capability ID"),
              ]),
            ),
            (
              "version",
              invoke(text, [
                opt(prop(fields, "capability"), "version"),
                v("proposed capability version"),
              ]),
            ),
            (
              "summary",
              invoke(text, [
                opt(prop(fields, "capability"), "summary"),
                v("proposed capability change"),
              ]),
            ),
          ]),
        )
      })
      |> ignore
    }
    let statement_text = @host.checked(() => {
      combine(
        call(global_value("JSON"), "stringify", [statement, absent, v(2)]),
        v("\n"),
      )
    })
    let make_value = v((id : V, bytes : V, provenance : V) => {
      promise(() => {
        obj([
          (
            "reference",
            obj([
              ("reference_id", id),
              ("reference_version", v("1")),
              (
                "digest",
                wait(() => {
                  invoke(prop(prop(api_bindings, "dependency_0"), "sha256"), [
                    bytes,
                  ])
                }),
              ),
              ("provenance_ref", provenance),
            ]),
          ),
          ("text", bytes),
          ("media_type", v("application/json")),
        ])
      })
    })
    let prefix = v(
      "moonmoon-" +
      string(prop(prop(study, "dossier"), "study_id")) +
      "-" +
      string(prop(prop(study, "dossier"), "revision")) +
      "-" +
      string(prop(selected, "session_id")),
    )
    let artifacts = sequence([
      wait(() => {
        invoke(make_value, [
          combine(prefix, v("-dossier")),
          prop(study, "text"),
          combine(
            combine(
              combine(
                v("moonmoon://digital-study/"),
                prop(prop(study, "dossier"), "study_id"),
              ),
              v("/"),
            ),
            prop(prop(study, "dossier"), "revision"),
          ),
        ])
      }),
      wait(() => {
        invoke(make_value, [
          combine(prefix, v("-result")),
          prop(selected, "resultText"),
          combine(v("moonmoon://digital-result/"), prop(selected, "session_id")),
        ])
      }),
      wait(() => {
        invoke(make_value, [
          combine(prefix, v("-interpretation")),
          statement_text,
          v("moonmoon://operator-authored-digital-outcome"),
        ])
      }),
    ])
    let identity = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_0"), "sha256"), [
        statement_text,
      ])
    })
    let submission = @host.checked(() => {
      obj([
        (
          "contract_version",
          v("moonbook.bookkeeper.product_outcome_submission.v1"),
        ),
        (
          "submission",
          obj([
            (
              "record_id",
              combine(
                combine(prefix, v("-outcome-")),
                call(identity, "slice", [v(7)]),
              ),
            ),
            ("record_version", v("1")),
            ("record_digest", identity),
          ]),
        ),
        ("source_product", v("moonmoon")),
        (
          "deliverable_title",
          v(
            "Digital simulation · " +
            string(prop(prop(study, "dossier"), "study_id")) +
            " · " +
            string(prop(selected, "session_id")),
          ),
        ),
        (
          "deliverable_summary",
          v(
            "Completed deterministic digital simulation: " +
            string(prop(prop(selected, "result"), "result")) +
            ". Retained robot, terrain, inputs, replay and source assumptions. No real-world performance or physical readiness claim.",
          ),
        ),
        ("outcome_summary", prop(statement, "outcome_summary")),
        (
          "owner_route",
          prop(prop(lookup(artifacts, v(0)), "reference"), "provenance_ref"),
        ),
        (
          "evidence_refs",
          call(artifacts, "map", [v((item : V) => prop(item, "reference"))]),
        ),
        (
          "decision_evidence_id",
          prop(prop(lookup(artifacts, v(2)), "reference"), "reference_id"),
        ),
        ("observed_at", prop(fields, "observed_at")),
        ("recorded_at", prop(fields, "observed_at")),
      ])
    })
    for
      key in entries(
        sequence([v("information"), v("recognition"), v("decisiveness")]),
      ) {
      @host.checked(() => {
        put(
          submission,
          string(combine(key, v("_gap"))),
          merge([
            obj([]),
            lookup(prop(statement, "gaps"), key),
            obj([
              (
                "evidence_refs",
                call(artifacts, "map", [
                  v((item : V) => prop(prop(item, "reference"), "reference_id")),
                ]),
              ),
            ]),
          ]),
        )
      })
      |> ignore
    }
    if truthy(prop(statement, "capability")) {
      call(global_value("Object"), "assign", [
        submission,
        obj([
          ("capability_id", prop(prop(statement, "capability"), "id")),
          ("capability_version", prop(prop(statement, "capability"), "version")),
          (
            "capability_change_digest",
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_0"), "sha256"), [
                call(global_value("JSON"), "stringify", [
                  prop(statement, "capability"),
                ]),
              ])
            }),
          ),
          ("capability_summary", prop(prop(statement, "capability"), "summary")),
        ]),
      ])
      |> ignore
    }
    let payload_json = @host.checked(() => {
      combine(
        call(global_value("JSON"), "stringify", [
          obj([("submission", submission), ("artifacts", artifacts)]),
          absent,
          v(2),
        ]),
        v("\n"),
      )
    })
    @host.checked(() => {
      invoke(need, [
        v(
          scalar(call(encoder, "encode", [payload_json]), "length") <= 8388608.0,
        ),
        v("Retained outcome package exceeds 8 MiB"),
      ])
    })
    |> ignore
    return combine(
      call(global_value("JSON"), "stringify", [
        obj([
          ("contract_version", v("moonbook.product-outcome-package.v1")),
          (
            "package_digest",
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_0"), "sha256"), [
                payload_json,
              ])
            }),
          ),
          ("payload_json", payload_json),
        ]),
        absent,
        v(2),
      ]),
      v("\n"),
    )
  })
}

///|
fn read_outcome_receipt(raw_value : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [
        then_value(v(same(v(type_name(raw_value)), v("string"))), () => {
          v(
            scalar(call(encoder, "encode", [raw_value]), "length") <= 16777216.0,
          )
        }),
        v("Choose a Book receipt up to 16 MiB"),
      ])
    })
    |> ignore
    let receipt = @host.checked(() => {
      call(global_value("JSON"), "parse", [raw_value])
    })
    let pack = prop(receipt, "package")
    ({
      let arguments : FixedArray[V] = [
        then_value(
          {
            let condition = then_value(
              then_value(
                then_value(
                  then_value(
                    v(
                      same(
                        prop(receipt, "contract_version"),
                        v("moonbook.product-outcome-readback.v1"),
                      ),
                    ),
                    () => {
                      v(same(prop(receipt, "activation_authorized"), v(false)))
                    },
                  ),
                  () => {
                    v(
                      same(
                        prop(receipt, "external_side_effects_applied"),
                        v(false),
                      ),
                    )
                  },
                ),
                () => {
                  v(
                    same(
                      opt(pack, "contract_version"),
                      v("moonbook.product-outcome-package.v1"),
                    ),
                  )
                },
              ),
              () => {
                v(same(v(type_name(prop(pack, "payload_json"))), v("string")))
              },
            )
            if truthy(condition) {
              v(
                same(
                  wait(() => {
                    invoke(prop(prop(api_bindings, "dependency_0"), "sha256"), [
                      prop(pack, "payload_json"),
                    ])
                  }),
                  prop(pack, "package_digest"),
                ),
              )
            } else {
              condition
            }
          },
          () => {
            v(
              same(
                prop(receipt, "package_digest"),
                prop(pack, "package_digest"),
              ),
            )
          },
        ),
        v("Book receipt has changed source bytes or unsupported authority"),
      ]
      @host.checked(() => invoke(need, arguments))
    })
    |> ignore
    let payload = @host.checked(() => {
      call(global_value("JSON"), "parse", [prop(pack, "payload_json")])
    })
    let submission = prop(payload, "submission")
    @host.checked(() => {
      invoke(need, [
        then_value(v(same(opt(submission, "source_product"), v("moonmoon"))), () => {
          invoke(same_value, [
            opt(prop(receipt, "progress"), "submission"),
            prop(submission, "submission"),
          ])
        }),
        v("Receipt belongs to another submission"),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(
            call(global_value("Array"), "isArray", [prop(payload, "artifacts")]),
            () => v(same(prop(prop(payload, "artifacts"), "length"), v(3))),
          ),
          () => {
            call(prop(payload, "artifacts"), "every", [
              v((item : V) => {
                v(same(opt(item, "media_type"), v("application/json")))
              }),
            ])
          },
        ),
        v("Receipt is missing retained MoonMoon evidence"),
      ])
    })
    |> ignore
    for artifact in entries(prop(payload, "artifacts")) {
      ({
        let arguments : FixedArray[V] = [
          then_value(
            v(
              same(
                wait(() => {
                  invoke(prop(prop(api_bindings, "dependency_0"), "sha256"), [
                    prop(artifact, "text"),
                  ])
                }),
                prop(prop(artifact, "reference"), "digest"),
              ),
            ),
            () => {
              call(prop(submission, "evidence_refs"), "some", [
                v((reference : V) => {
                  invoke(same_value, [reference, prop(artifact, "reference")])
                }),
              ])
            },
          ),
          v("Retained evidence bytes changed"),
        ]
        @host.checked(() => invoke(need, arguments))
      })
      |> ignore
    }
    let group_6598 = prop(payload, "artifacts")
    let dossier = opt(group_6598, "0")
    let result_value = opt(group_6598, "1")
    let interpretation = opt(group_6598, "2")
    let study = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_0"), "readStudy"), [
        prop(dossier, "text"),
      ])
    })
    let statement = @host.checked(() => {
      call(global_value("JSON"), "parse", [prop(interpretation, "text")])
    })
    let fields = obj([
      ("session_id", prop(statement, "session_id")),
      ("outcome_summary", prop(statement, "outcome_summary")),
      ("observed_at", prop(statement, "observed_at")),
      ("gaps", prop(statement, "gaps")),
      ("capability", prop(statement, "capability")),
    ])
    let reconstructed = call(global_value("JSON"), "parse", [
      wait(() => {
        export_outcome(
          prop(study, "text"),
          prop(statement, "digital_review"),
          fields,
        )
      }),
    ])
    @host.checked(() => {
      invoke(need, [
        then_value(invoke(same_value, [reconstructed, pack]), () => {
          call(prop(study, "alternatives"), "some", [
            v((item : V) => {
              then_value(
                v(same(prop(item, "session_id"), prop(statement, "session_id"))),
                () => {
                  v(same(prop(item, "resultText"), prop(result_value, "text")))
                },
              )
            }),
          ])
        }),
        v("Receipt source and authored outcome do not match"),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        then_value(
          call(
            sequence([
              v("deliverable_review_required"),
              v("deliverable_rejected"),
              v("continue_required"),
              v("assessment_review_required"),
              v("assessment_rejected"),
              v("reviewed_source_available"),
            ]),
            "includes",
            [prop(prop(receipt, "progress"), "state")],
          ),
          () => {
            call(global_value("Array"), "isArray", [prop(receipt, "reviews")])
          },
        ),
        v("Unsupported Book review progress"),
      ])
    })
    |> ignore
    return obj([
      ("receipt", receipt),
      ("study", study),
      ("statement", statement),
      ("resultText", prop(result_value, "text")),
      ("raw", raw_value),
    ])
  })
}

///|
fn bind_mission_outcome(document : V, get_confirmed : V, arg_2 : V) -> V {
  let open_received = default_value(arg_2, () => absent)
  let node = v((id : V) => {
    call(document, "getElementById", [combine(v("study-outcome-"), id)])
  })
  if truthy(
      fallback(v(!truthy(invoke(node, [v("export")]))), () => {
        prop(prop(invoke(node, [v("export")]), "dataset"), "bound")
      }),
    ) {
    return undef()
  }
  put(prop(invoke(node, [v("export")]), "dataset"), "bound", v("true"))
  |> ignore
  let mut busy = v(false)
  let mut version = v(0)
  let mut loaded = absent
  let status = v((value : V) => {
    put(invoke(node, [v("status")]), "textContent", value) |> ignore
    undef()
  })
  let mut download = undef()
  download = v((value : V, name : V) => {
    let url = call(global_value("URL"), "createObjectURL", [
      make(global_value("Blob"), [
        sequence([value]),
        obj([("type", v("application/json"))]),
      ]),
    ])
    let link = call(document, "createElement", [v("a")])
    put(link, "href", url) |> ignore
    put(link, "download", name) |> ignore
    call(link, "click", []) |> ignore
    call(global_value("URL"), "revokeObjectURL", [url]) |> ignore
    undef()
  })
  let run = v((fn_value : V) => {
    v(() => {
      promise(() => {
        if truthy(busy) {
          return undef()
        }
        @host.checked(() => {
          busy = v(true)
          busy
        })
        |> ignore
        let attempted = wrap_async(() => {
          wait(() => invoke(fn_value, [])) |> ignore
          fallthrough
        })
        {
          defer @host.checked(() => {
              busy = v(false)
              busy
            })
            |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => {
              let error_value = thrown
              @host.checked(() => {
                invoke(status, [
                  combine(
                    prop(error_value, "message"),
                    v(
                      " · Current fields and previously loaded receipt were kept",
                    ),
                  ),
                ])
              })
              |> ignore
            }
          }
        }
        undef()
      })
    })
  })
  let keys = sequence([
    v("session"),
    v("summary"),
    v("observed"),
    v("information-severity"),
    v("information-summary"),
    v("recognition-severity"),
    v("recognition-summary"),
    v("decisiveness-severity"),
    v("decisiveness-summary"),
    v("capability-id"),
    v("capability-version"),
    v("capability-summary"),
  ])
  call(keys, "forEach", [
    v((key : V) => {
      call(invoke(node, [key]), "addEventListener", [
        v("input"),
        v(() => {
          ({
            let prior = version
            ({
              version = combine(version, v(1))
              version
            })
            |> ignore
            prior
          })
          |> ignore
          undef()
        }),
      ])
    }),
  ])
  |> ignore
  call(invoke(node, [v("export")]), "addEventListener", [
    v("click"),
    invoke(run, [
      v(() => {
        promise(() => {
          let stamp = version
          let current = wait(() => invoke(get_confirmed, []))
          let number_value = v((key : V) => {
            invoke(need, [
              call(prop(invoke(node, [key]), "value"), "trim", []),
              combine(v("Enter "), key),
            ])
            |> ignore
            return invoke(global_value("Number"), [
              prop(invoke(node, [key]), "value"),
            ])
          })
          let gaps = @host.checked(() => {
            call(global_value("Object"), "fromEntries", [
              call(
                sequence([v("information"), v("recognition"), v("decisiveness")]),
                "map",
                [
                  v((key : V) => {
                    sequence([
                      key,
                      obj([
                        (
                          "severity",
                          invoke(number_value, [combine(key, v("-severity"))]),
                        ),
                        (
                          "summary",
                          prop(
                            invoke(node, [combine(key, v("-summary"))]),
                            "value",
                          ),
                        ),
                      ]),
                    ])
                  }),
                ],
              ),
            ])
          })
          let observed = @host.checked(() => {
            call(prop(invoke(node, [v("observed")]), "value"), "trim", [])
          })
          @host.checked(() => {
            invoke(need, [
              then_value(
                call(
                  make(global_value("RegExp"), [
                    v(
                      "^\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2}(\\.\\d{3})?Z$",
                    ),
                    v(""),
                  ]),
                  "test",
                  [observed],
                ),
                () => {
                  call(global_value("Number"), "isFinite", [
                    call(global_value("Date"), "parse", [observed]),
                  ])
                },
              ),
              v(
                "Enter observation time in UTC, for example 2026-10-06T12:00:00Z",
              ),
            ])
          })
          |> ignore
          let value = wait(() => {
            export_outcome(
              prop(prop(current, "study"), "text"),
              prop(current, "review"),
              obj([
                (
                  "session_id",
                  call(prop(invoke(node, [v("session")]), "value"), "trim", []),
                ),
                ("outcome_summary", prop(invoke(node, [v("summary")]), "value")),
                (
                  "observed_at",
                  v(
                    number(call(global_value("Date"), "parse", [observed])) /
                    1000.0,
                  ),
                ),
                ("gaps", gaps),
                (
                  "capability",
                  obj([
                    ("id", prop(invoke(node, [v("capability-id")]), "value")),
                    (
                      "version",
                      prop(invoke(node, [v("capability-version")]), "value"),
                    ),
                    (
                      "summary",
                      prop(invoke(node, [v("capability-summary")]), "value"),
                    ),
                  ]),
                ),
              ]),
            )
          })
          let latest = wait(() => invoke(get_confirmed, []))
          @host.checked(() => {
            invoke(need, [
              then_value(
                then_value(v(same(stamp, version)), () => {
                  v(same(prop(latest, "observed"), prop(current, "observed")))
                }),
                () => {
                  v(
                    same(
                      prop(prop(latest, "study"), "text"),
                      prop(prop(current, "study"), "text"),
                    ),
                  )
                },
              ),
              v(
                "Study or interpretation changed during export; retry after saving",
              ),
            ])
          })
          |> ignore
          @host.checked(() => {
            invoke(download, [value, v("moonmoon-digital-outcome.json")])
          })
          |> ignore
          @host.checked(() => {
            invoke(status, [
              v(
                "Exported retained digital result and your interpretation. Import this file in Book → Product outcomes. Book acceptance is still pending",
              ),
            ])
          })
          |> ignore
          undef()
        })
      }),
    ]),
  ])
  |> ignore
  call(invoke(node, [v("receipt")]), "addEventListener", [
    v("change"),
    invoke(run, [
      v(() => {
        promise(() => {
          let file = @host.checked(() => {
            optional_lookup(prop(invoke(node, [v("receipt")]), "files"), v(0))
          })
          @host.checked(() => {
            invoke(need, [
              then_value(file, () => v(number(prop(file, "size")) <= 16777216.0)),
              v("Choose a Book receipt up to 16 MiB"),
            ])
          })
          |> ignore
          let candidate = {
            let pending_item = read_outcome_receipt(
              wait(() => call(file, "text", [])),
            )
            wait(() => pending_item)
          }
          @host.checked(() => {
            loaded = candidate
            loaded
          })
          |> ignore
          @host.checked(() => {
            put(
              invoke(node, [v("readback")]),
              "textContent",
              v(
                "Historical Book observation: " +
                string(
                  prop(prop(prop(candidate, "receipt"), "progress"), "state"),
                ) +
                "\n" +
                string(
                  prop(prop(prop(candidate, "receipt"), "progress"), "title"),
                ) +
                "\n" +
                string(prop(prop(candidate, "statement"), "outcome_summary")) +
                "\nBook reviews: " +
                string(
                  fallback(
                    call(
                      call(prop(prop(candidate, "receipt"), "reviews"), "map", [
                        v((review : V) => {
                          v(
                            string(
                              fallback(
                                opt(prop(review, "reviewer"), "reviewer_id"),
                                () => v("unknown"),
                              ),
                            ) +
                            ": " +
                            string(prop(review, "disposition")) +
                            " · " +
                            string(prop(review, "summary")),
                          )
                        }),
                      ]),
                      "join",
                      [v("\n")],
                    ),
                    () => v("No completed Book decision in this receipt"),
                  ),
                ) +
                "\nThe receipt is an unsigned local observation. Reopen Book and refresh for current status. Source review and Book authority remain separate.",
              ),
            )
          })
          |> ignore
          @host.checked(() => {
            invoke(status, [
              v(
                "Opened the received outcome and its original simulation. Choose Reopen original study below to inspect all source context; current edits are kept until that explicit action",
              ),
            ])
          })
          |> ignore
          undef()
        })
      }),
    ]),
  ])
  |> ignore
  call(invoke(node, [v("reopen")]), "addEventListener", [
    v("click"),
    invoke(run, [
      v(() => {
        promise(() => {
          @host.checked(() => {
            invoke(need, [loaded, v("Import a Book receipt first")])
          })
          |> ignore
          if truthy(open_received) {
            wait(() => invoke(open_received, [prop(loaded, "study")])) |> ignore
            @host.checked(() => {
              invoke(status, [
                v(
                  "Reopened the original study from this receipt. Book disposition remains in the receipt; existing digital reviews are preserved independently",
                ),
              ])
            })
            |> ignore
          } else {
            @host.checked(() => {
              invoke(download, [
                prop(prop(loaded, "study"), "text"),
                v("moonmoon-received-original-dossier.json"),
              ])
            })
            |> ignore
            @host.checked(() => {
              invoke(status, [
                v(
                  "Downloaded the original dossier; import it using Local dossier JSON to reopen",
                ),
              ])
            })
            |> ignore
          }
          undef()
        })
      }),
    ]),
  ])
  |> ignore
  call(invoke(node, [v("result")]), "addEventListener", [
    v("click"),
    v(() => {
      if truthy(v(!truthy(loaded))) {
        return invoke(status, [v("Import a Book receipt first")])
      }
      invoke(download, [
        prop(loaded, "resultText"),
        v("moonmoon-received-original-result.json"),
      ])
      |> ignore
      invoke(status, [
        v(
          "Downloaded the exact original digital result from this received outcome",
        ),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  undef()
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  obj([
    ("exportOutcome", v(export_outcome)),
    ("readOutcomeReceipt", v(read_outcome_receipt)),
    ("bindMissionOutcome", v(bind_mission_outcome)),
  ])
}
