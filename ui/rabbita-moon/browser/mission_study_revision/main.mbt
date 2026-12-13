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
  sequence,
  entries,
  spread,
  fallback,
  then_value,
  optional_lookup,
  type_name,
  wait,
  promise,
  throw_value,
  wrap_exception,
  wrap_async,
  fallthrough,
  absent,
}

///|
let stable : V = v((value : V) => {
  call(global_value("JSON"), "stringify", [
    value,
    v((_key : V, item : V) => {
      if truthy(
          then_value(
            then_value(item, () => {
              v(!truthy(call(global_value("Array"), "isArray", [item])))
            }),
            () => v(same(v(type_name(item)), v("object"))),
          ),
        ) {
        call(global_value("Object"), "fromEntries", [
          call(
            call(call(global_value("Object"), "keys", [item]), "sort", []),
            "map",
            [v((key : V) => sequence([key, lookup(item, key)]))],
          ),
        ])
      } else {
        item
      }
    }),
  ])
})

///|
let need : V = v((ok : V, message : V) => {
  if truthy(v(!truthy(ok))) {
    return throw_value(invoke(global_value("Error"), [message]))
  }
  undef()
})

///|
let display : V = v((value : V) => {
  if truthy(v(same(value, undef()))) {
    v("(absent)")
  } else {
    call(global_value("JSON"), "stringify", [value, absent, v(2)])
  }
})

///|
let changed_sections : V = v((before : V, after : V) => {
  call(
    call(
      call(
        sequence(
          spread([
            v(
              call(global_value("Array"), "from", [
                make(global_value("Set"), [
                  sequence(
                    spread([
                      v(
                        call(global_value("Array"), "from", [
                          call(global_value("Object"), "keys", [before]),
                        ]),
                      ),
                      v(
                        call(global_value("Array"), "from", [
                          call(global_value("Object"), "keys", [after]),
                        ]),
                      ),
                    ]).cast(),
                  ),
                ]),
              ]),
            ),
          ]).cast(),
        ),
        "sort",
        [],
      ),
      "filter",
      [
        v((key : V) => {
          v(
            !same(
              invoke(stable, [lookup(before, key)]),
              invoke(stable, [lookup(after, key)]),
            ),
          )
        }),
      ],
    ),
    "map",
    [
      v((key : V) => {
        obj([
          ("key", key),
          ("before", lookup(before, key)),
          ("after", lookup(after, key)),
        ])
      }),
    ],
  )
})

///|
fn supporting_sources(study : V) -> V {
  let excluded = make(global_value("Set"), [])
  for alternative in entries(prop(study, "alternatives")) {
    for
      field in entries(
        sequence([
          v("design_ref"),
          v("result_ref"),
          v("provenance_ref"),
          v("replay_ref"),
          v("evaluation_ref"),
        ]),
      ) {
      call(excluded, "add", [lookup(alternative, field)]) |> ignore
    }
    let replay = call(prop(prop(study, "dossier"), "sources"), "find", [
      v((source : V) => {
        v(same(prop(source, "artifact_ref"), prop(alternative, "replay_ref")))
      }),
    ])
    call(excluded, "add", [
      prop(
        call(global_value("JSON"), "parse", [prop(replay, "text")]),
        "replay_result_ref",
      ),
    ])
    |> ignore
  }
  return call(global_value("Object"), "fromEntries", [
    call(
      call(prop(prop(study, "dossier"), "sources"), "filter", [
        v((source : V) => {
          v(!truthy(call(excluded, "has", [prop(source, "artifact_ref")])))
        }),
      ]),
      "map",
      [
        v((source : V) => {
          sequence([prop(source, "artifact_ref"), prop(source, "digest")])
        }),
      ],
    ),
  ])
}

///|
let identity : V = v((study : V) => {
  obj([
    ("study", prop(prop(study, "dossier"), "study_id")),
    ("revision", prop(prop(study, "dossier"), "revision")),
    ("digest", prop(prop(study, "envelope"), "dossier_digest")),
  ])
})

///|
let evidence : V = v((study : V, item : V) => {
  call(global_value("Object"), "fromEntries", [
    call(
      sequence([
        v("design_ref"),
        v("result_ref"),
        v("provenance_ref"),
        v("replay_ref"),
        v("evaluation_ref"),
      ]),
      "map",
      [
        v((field : V) => {
          let source = call(prop(prop(study, "dossier"), "sources"), "find", [
            v((source : V) => {
              v(same(prop(source, "artifact_ref"), lookup(item, field)))
            }),
          ])
          return sequence([
            field,
            obj([
              ("path", prop(source, "artifact_ref")),
              ("digest", prop(source, "digest")),
            ]),
          ])
        }),
      ],
    ),
  ])
})

///|
fn compare_study_revision(
  previous : V,
  current : V,
  previous_session : V,
  current_session : V,
) -> V {
  let before = call(prop(previous, "alternatives"), "find", [
    v((item : V) => v(same(prop(item, "session_id"), previous_session))),
  ])
  let after = call(prop(current, "alternatives"), "find", [
    v((item : V) => v(same(prop(item, "session_id"), current_session))),
  ])
  invoke(need, [
    then_value(before, () => after),
    v(
      "Choose an exact previous session and current session; sessions are never paired automatically",
    ),
  ])
  |> ignore
  let baseline_changes = invoke(changed_sections, [
    call(global_value("JSON"), "parse", [prop(before, "baseline_json")]),
    call(global_value("JSON"), "parse", [prop(after, "baseline_json")]),
  ])
  let source_changes = invoke(changed_sections, [
    supporting_sources(previous),
    supporting_sources(current),
  ])
  let identity_conflict = then_value(
    then_value(
      v(
        same(
          prop(prop(previous, "dossier"), "study_id"),
          prop(prop(current, "dossier"), "study_id"),
        ),
      ),
      () => {
        v(
          same(
            prop(prop(previous, "dossier"), "revision"),
            prop(prop(current, "dossier"), "revision"),
          ),
        )
      },
    ),
    () => {
      v(
        !same(
          prop(prop(previous, "envelope"), "dossier_digest"),
          prop(prop(current, "envelope"), "dossier_digest"),
        ),
      )
    },
  )
  let comparable = then_value(
    then_value(v(!truthy(identity_conflict)), () => {
      v(!truthy(prop(baseline_changes, "length")))
    }),
    () => v(!truthy(prop(source_changes, "length"))),
  )
  let metric = v((label : V, unit : V, before : V, after : V) => {
    obj([
      ("label", label),
      ("unit", unit),
      ("before", before),
      ("after", after),
      (
        "delta",
        if truthy(
            then_value(comparable, () => {
              call(global_value("Number"), "isFinite", [
                v(number(after) - number(before)),
              ])
            }),
          ) {
          v(number(after) - number(before))
        } else {
          absent
        },
      ),
    ])
  })
  return obj([
    ("previous", invoke(identity, [previous])),
    ("current", invoke(identity, [current])),
    ("previousSession", previous_session),
    ("currentSession", current_session),
    (
      "sameDossier",
      v(
        same(
          prop(prop(previous, "envelope"), "dossier_digest"),
          prop(prop(current, "envelope"), "dossier_digest"),
        ),
      ),
    ),
    (
      "directParent",
      v(
        same(
          prop(prop(current, "dossier"), "parent_digest"),
          prop(prop(previous, "envelope"), "dossier_digest"),
        ),
      ),
    ),
    ("identityConflict", identity_conflict),
    ("comparable", comparable),
    ("baselineChanges", baseline_changes),
    ("sourceChanges", source_changes),
    (
      "inputChanges",
      invoke(changed_sections, [prop(before, "design"), prop(after, "design")]),
    ),
    (
      "evidence",
      obj([
        ("previous", invoke(evidence, [previous, before])),
        ("current", invoke(evidence, [current, after])),
      ]),
    ),
    (
      "metrics",
      sequence([
        invoke(metric, [
          v("Distance"),
          v("m"),
          prop(prop(before, "result"), "distance_m"),
          prop(prop(after, "result"), "distance_m"),
        ]),
        invoke(metric, [
          v("Duration"),
          v("s"),
          prop(prop(before, "result"), "duration_s"),
          prop(prop(after, "result"), "duration_s"),
        ]),
        invoke(metric, [
          v("Maximum measured segment slope"),
          v("degrees"),
          prop(prop(before, "result"), "maximum_measured_segment_slope_deg"),
          prop(prop(after, "result"), "maximum_measured_segment_slope_deg"),
        ]),
        invoke(metric, [
          v("Energy margin"),
          v("Wh"),
          prop(prop(prop(before, "result"), "energy"), "margin_wh"),
          prop(prop(prop(after, "result"), "energy"), "margin_wh"),
        ]),
      ]),
    ),
    (
      "retained",
      call(sequence([previous, current]), "map", [
        v((study : V, index : V) => {
          let item = if truthy(index) { after } else { before }
          return obj([
            ("decision", prop(prop(item, "result"), "result")),
            ("blockers", prop(prop(item, "result"), "blockers")),
            ("uncertainty", prop(prop(item, "evaluation"), "uncertainty")),
            (
              "limitations",
              obj([
                ("study", prop(prop(study, "dossier"), "limitations")),
                ("result", prop(prop(item, "result"), "limitations")),
              ]),
            ),
          ])
        }),
      ]),
    ),
  ])
}

///|
fn bind_study_revision_comparison(document : V, panel : V, arg_2 : V) -> V {
  let group_4319 = arg_2
  let get_current = prop(group_4319, "getCurrent")
  let read_study = prop(group_4319, "readStudy")
  let element = v((tag : V, text : V, suffix : V) => {
    let node = call(document, "createElement", [tag])
    if truthy(v(!same(text, undef()))) {
      put(node, "textContent", text) |> ignore
    }
    if truthy(suffix) {
      put(node, "id", combine(v("study-revision-"), suffix)) |> ignore
    }
    return node
  })
  let host = invoke(element, [v("section"), undef(), v("comparison")])
  call(host, "appendChild", [
    invoke(element, [v("h3"), v("Inspect changes from a previous dossier")]),
  ])
  |> ignore
  call(host, "appendChild", [
    invoke(element, [
      v("p"),
      v(
        "Import a previous frozen dossier, then explicitly choose the two sessions to inspect. Your open study and review edits are kept. Comparison is page-local and read-only.",
      ),
    ]),
  ])
  |> ignore
  let file_label = invoke(element, [
    v("label"),
    v("Previous dossier JSON (up to 8 MiB)"),
  ])
  let file = invoke(element, [v("input"), undef(), v("file")])
  put(file, "type", v("file")) |> ignore
  put(file, "accept", v(".json,application/json")) |> ignore
  call(file_label, "appendChild", [file]) |> ignore
  call(host, "appendChild", [file_label]) |> ignore
  let previous_select = invoke(element, [
    v("select"),
    undef(),
    v("previous-session"),
  ])
  let current_select = invoke(element, [
    v("select"),
    undef(),
    v("current-session"),
  ])
  for
    element_5299 in entries(
      sequence([
        sequence([v("Previous session"), previous_select]),
        sequence([v("Current session"), current_select]),
      ]),
    ) {
    let group_5299 = element_5299
    let label = opt(group_5299, "0")
    let select_value = opt(group_5299, "1")
    let holder = invoke(element, [v("label"), label])
    call(holder, "appendChild", [select_value]) |> ignore
    call(host, "appendChild", [holder]) |> ignore
  }
  let clear = invoke(element, [v("button"), v("Clear comparison"), v("clear")])
  put(clear, "type", v("button")) |> ignore
  call(host, "appendChild", [clear]) |> ignore
  let status = invoke(element, [
    v("p"),
    v("Open a current study first, then choose a previous dossier."),
    v("status"),
  ])
  put(status, "role", v("status")) |> ignore
  put(status, "ariaLive", v("polite")) |> ignore
  call(host, "appendChild", [status]) |> ignore
  let output = invoke(element, [v("div"), undef(), v("output")])
  call(host, "appendChild", [output]) |> ignore
  call(panel, "appendChild", [host]) |> ignore
  let mut previous = absent
  let mut active_digest = undef()
  let mut generation = v(0)
  let options = v((select_value : V, study : V) => {
    let placeholder = invoke(element, [v("option"), v("Choose a session")])
    put(placeholder, "value", v("")) |> ignore
    call(select_value, "replaceChildren", [placeholder]) |> ignore
    for
      item in entries(fallback(opt(study, "alternatives"), () => sequence([]))) {
      let option = invoke(element, [v("option"), prop(item, "session_id")])
      put(option, "value", prop(item, "session_id")) |> ignore
      call(select_value, "appendChild", [option]) |> ignore
    }
    put(select_value, "value", v("")) |> ignore
    put(select_value, "disabled", v(!truthy(study))) |> ignore
    undef()
  })
  let details = v((title : V, value : V) => {
    let node = invoke(element, [v("details")])
    call(node, "appendChild", [invoke(element, [v("summary"), title])])
    |> ignore
    call(node, "appendChild", [
      invoke(element, [v("pre"), invoke(display, [value])]),
    ])
    |> ignore
    call(output, "appendChild", [node]) |> ignore
    undef()
  })
  let changes = v((title : V, rows : V) => {
    invoke(details, [
      v(string(title) + ": " + string(prop(rows, "length"))),
      call(rows, "map", [
        v((row : V) => {
          obj([
            ("field", prop(row, "key")),
            (
              "previous",
              if truthy(v(same(prop(row, "before"), undef()))) {
                v("(absent)")
              } else {
                prop(row, "before")
              },
            ),
            (
              "current",
              if truthy(v(same(prop(row, "after"), undef()))) {
                v("(absent)")
              } else {
                prop(row, "after")
              },
            ),
          ])
        }),
      ]),
    ])
  })
  let draw = v(() => {
    call(output, "replaceChildren", []) |> ignore
    let current = invoke(get_current, [])
    if truthy(fallback(v(!truthy(previous)), () => v(!truthy(current)))) {
      return undef()
    }
    call(output, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          "Previous: " +
          string(prop(prop(previous, "dossier"), "study_id")) +
          " / " +
          string(prop(prop(previous, "dossier"), "revision")) +
          " · " +
          string(prop(prop(previous, "envelope"), "dossier_digest")) +
          "\nCurrent: " +
          string(prop(prop(current, "dossier"), "study_id")) +
          " / " +
          string(prop(prop(current, "dossier"), "revision")) +
          " · " +
          string(prop(prop(current, "envelope"), "dossier_digest")),
        ),
      ]),
    ])
    |> ignore
    if truthy(
        fallback(v(!truthy(prop(previous_select, "value"))), () => {
          v(!truthy(prop(current_select, "value")))
        }),
      ) {
      call(output, "appendChild", [
        invoke(element, [
          v("p"),
          v(
            "Choose both sessions explicitly. Matching names or list positions do not establish a pair.",
          ),
        ]),
      ])
      |> ignore
      return undef()
    }
    let attempted = wrap_exception(() => {
      let comparison = compare_study_revision(
        previous,
        current,
        prop(previous_select, "value"),
        prop(current_select, "value"),
      )
      call(output, "appendChild", [
        invoke(element, [
          v("p"),
          if truthy(prop(comparison, "identityConflict")) {
            v(
              "Incomparable: different evidence uses the same study/revision identity. Preserve both files and resolve the conflict.",
            )
          } else if truthy(prop(comparison, "comparable")) {
            v(
              "Common baseline and supporting source identities match. Deltas are current minus previous; they do not rank or approve a route.",
            )
          } else {
            v(
              "Incomparable: common baseline or supporting source identities changed. Values remain separate retained observations; numeric deltas are withheld.",
            )
          },
        ]),
      ])
      |> ignore
      call(output, "appendChild", [
        invoke(element, [
          v("p"),
          if truthy(prop(comparison, "sameDossier")) {
            v("Both selections use the same exact dossier.")
          } else if truthy(prop(comparison, "directParent")) {
            v(
              "The current dossier explicitly names the previous digest as its direct parent.",
            )
          } else {
            v(
              "No direct parent relationship is asserted by the current dossier.",
            )
          },
        ]),
      ])
      |> ignore
      let table = invoke(element, [v("table")])
      put(table, "className", v("study-sensitivity-matrix")) |> ignore
      let caption = invoke(element, [
        v("caption"),
        v(
          string(prop(comparison, "previousSession")) +
          " → " +
          string(prop(comparison, "currentSession")) +
          " · retained digital results",
        ),
      ])
      call(table, "appendChild", [caption]) |> ignore
      let head = invoke(element, [v("tr")])
      for
        title in entries(
          sequence([v("Measure"), v("Previous"), v("Current"), v("Delta")]),
        ) {
        let cell = invoke(element, [v("th"), title])
        put(cell, "scope", v("col")) |> ignore
        call(head, "appendChild", [cell]) |> ignore
      }
      call(table, "appendChild", [head]) |> ignore
      for row in entries(prop(comparison, "metrics")) {
        let tr = invoke(element, [v("tr")])
        let label = invoke(element, [v("th"), prop(row, "label")])
        put(label, "scope", v("row")) |> ignore
        call(tr, "appendChild", [label]) |> ignore
        for
          value in entries(
            sequence([
              v(string(prop(row, "before")) + " " + string(prop(row, "unit"))),
              v(string(prop(row, "after")) + " " + string(prop(row, "unit"))),
              if truthy(v(same(prop(row, "delta"), absent))) {
                v("Unavailable")
              } else {
                v(
                  string(
                    if truthy(v(number(prop(row, "delta")) > 0.0)) {
                      v("+")
                    } else {
                      v("")
                    },
                  ) +
                  string(
                    invoke(global_value("Number"), [
                      call(prop(row, "delta"), "toPrecision", [v(12)]),
                    ]),
                  ) +
                  " " +
                  string(prop(row, "unit")),
                )
              },
            ]),
          ) {
          call(tr, "appendChild", [invoke(element, [v("td"), value])]) |> ignore
        }
        call(table, "appendChild", [tr]) |> ignore
      }
      call(output, "appendChild", [table]) |> ignore
      for
        element_9275 in entries(
          call(prop(comparison, "retained"), "entries", []),
        ) {
        let group_9275 = element_9275
        let index = opt(group_9275, "0")
        let retained = opt(group_9275, "1")
        call(output, "appendChild", [
          invoke(element, [
            v("h4"),
            if truthy(index) {
              v("Current retained decision and limits")
            } else {
              v("Previous retained decision and limits")
            },
          ]),
        ])
        |> ignore
        call(output, "appendChild", [
          invoke(element, [v("pre"), invoke(display, [retained])]),
        ])
        |> ignore
      }
      invoke(changes, [
        v("Changed common baseline fields"),
        prop(comparison, "baselineChanges"),
      ])
      |> ignore
      invoke(changes, [
        v("Changed supporting source identities"),
        prop(comparison, "sourceChanges"),
      ])
      |> ignore
      invoke(changes, [
        v("Changed mission input sections"),
        prop(comparison, "inputChanges"),
      ])
      |> ignore
      invoke(details, [
        v("Exact design, result, provenance, replay and evaluation identities"),
        prop(comparison, "evidence"),
      ])
      |> ignore
      call(output, "appendChild", [
        invoke(element, [
          v("p"),
          v(
            "Integrity-checked dossier snapshots only. No new native replay, scientific validation, review adoption, ranking or physical authority. A new recommendation requires its own named digital review.",
          ),
        ]),
      ])
      |> ignore
      fallthrough
    })
    match attempted {
      Ok(value) => if !same(value, fallthrough) { return value }
      Err(thrown) => {
        let error_value = thrown
        call(output, "appendChild", [
          invoke(element, [
            v("p"),
            v("Comparison unavailable: " + string(prop(error_value, "message"))),
          ]),
        ])
        |> ignore
      }
    }
    undef()
  })
  let reset = v(() => {
    ({
      previous = absent
      previous
    })
    |> ignore
    invoke(options, [previous_select, absent]) |> ignore
    invoke(options, [current_select, invoke(get_current, [])]) |> ignore
    call(output, "replaceChildren", []) |> ignore
    put(file, "value", v("")) |> ignore
    undef()
  })
  call(previous_select, "addEventListener", [v("change"), draw]) |> ignore
  call(current_select, "addEventListener", [v("change"), draw]) |> ignore
  call(clear, "addEventListener", [
    v("click"),
    v(() => {
      ({
        let prior = generation
        ({
          generation = combine(generation, v(1))
          generation
        })
        |> ignore
        prior
      })
      |> ignore
      invoke(reset, []) |> ignore
      put(
        status,
        "textContent",
        v("Comparison cleared. Open study and review edits are unchanged."),
      )
      |> ignore
      undef()
    }),
  ])
  |> ignore
  call(file, "addEventListener", [
    v("change"),
    v(() => {
      promise(() => {
        let token = {
          generation = combine(generation, v(1))
          generation
        }
        let selected = @host.checked(() => invoke(get_current, []))
        let chosen = optional_lookup(prop(file, "files"), v(0))
        let attempted = wrap_async(() => {
          @host.checked(() => {
            invoke(need, [
              selected,
              v("Open a current study before choosing a previous dossier"),
            ])
          })
          |> ignore
          @host.checked(() => {
            invoke(need, [
              then_value(chosen, () => {
                v(number(prop(chosen, "size")) <= 8388608.0)
              }),
              v("Choose a local dossier JSON file of at most 8 MiB"),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              status,
              "textContent",
              v(
                "Checking the previous dossier and exact frozen source identities…",
              ),
            )
          })
          |> ignore
          let checked = {
            let pending_item = invoke(read_study, [
              wait(() => call(chosen, "text", [])),
            ])
            wait(() => pending_item)
          }
          if truthy(
              @host.checked(() => {
                fallback(v(!same(token, generation)), () => {
                  v(
                    !same(
                      prop(prop(selected, "envelope"), "dossier_digest"),
                      opt(
                        opt(invoke(get_current, []), "envelope"),
                        "dossier_digest",
                      ),
                    ),
                  )
                })
              }),
            ) {
            return undef()
          }
          @host.checked(() => {
            previous = checked
            previous
          })
          |> ignore
          @host.checked(() => invoke(options, [previous_select, previous]))
          |> ignore
          @host.checked(() => invoke(options, [current_select, selected]))
          |> ignore
          @host.checked(() => invoke(draw, [])) |> ignore
          @host.checked(() => {
            put(
              status,
              "textContent",
              v(
                "Previous dossier verified for inspection. Choose both sessions; no review or stored evidence was changed.",
              ),
            )
          })
          |> ignore
          fallthrough
        })
        {
          defer (if truthy(v(same(token, generation))) {
            @host.checked(() => put(file, "value", v(""))) |> ignore
          })
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => {
              let error_value = thrown
              if truthy(v(same(token, generation))) {
                @host.checked(() => {
                  put(
                    status,
                    "textContent",
                    v(
                      "Previous dossier unavailable: " +
                      string(prop(error_value, "message")) +
                      ". Existing comparison, open study and review edits were kept.",
                    ),
                  )
                })
                |> ignore
              }
            }
          }
        }
        undef()
      })
    }),
  ])
  |> ignore
  return v((current : V) => {
    let digest = fallback(opt(opt(current, "envelope"), "dossier_digest"), () =>
      absent)
    if truthy(v(!same(active_digest, digest))) {
      ({
        let prior = generation
        ({
          generation = combine(generation, v(1))
          generation
        })
        |> ignore
        prior
      })
      |> ignore
      ({
        active_digest = digest
        active_digest
      })
      |> ignore
      invoke(reset, []) |> ignore
      put(
        status,
        "textContent",
        if truthy(current) {
          v(
            "Current dossier changed. Choose a previous dossier for this exact revision.",
          )
        } else {
          v("Open a current study first, then choose a previous dossier.")
        },
      )
      |> ignore
    }
    put(file, "disabled", v(!truthy(current))) |> ignore
    undef()
  })
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  @host.set_thrower(prop(bindings, "throwValue"))
  obj([
    ("compareStudyRevision", v(compare_study_revision)),
    ("bindStudyRevisionComparison", v(bind_study_revision_comparison)),
  ])
}
