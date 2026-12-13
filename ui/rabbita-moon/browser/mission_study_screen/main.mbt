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
  coalesce,
  then_value,
  optional_lookup,
  type_name,
  wait,
  promise,
  scalar,
  throw_value,
  wrap_exception,
  wrap_async,
  fallthrough,
  absent,
}

///|
let need : V = v((ok : V, message : V) => {
  if truthy(v(!truthy(ok))) {
    return throw_value(invoke(global_value("Error"), [message]))
  }
  undef()
})

///|
let encoder : V = make(global_value("TextEncoder"), [])

///|
let contract : V = v("moonmoon.alternative-screen.v1")

///|
let k_screen_limit_bytes : V = v(2.0 * 1024.0 * 1024.0)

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
let numeric : V = sequence([
  sequence([
    v("min_energy_margin_wh"),
    v("Minimum retained energy margin"),
    v("Wh"),
    v("at-least"),
  ]),
  sequence([
    v("max_duration_s"),
    v("Maximum retained duration"),
    v("s"),
    v("at-most"),
  ]),
  sequence([
    v("max_segment_slope_deg"),
    v("Maximum measured segment slope"),
    v("degrees"),
    v("at-most"),
  ]),
])

///|
let coverage : V = sequence([
  sequence([
    v("require_declared_grid"),
    v("Declared whole-grid verification"),
    v("enumerated-path-with-declared-grid-verification"),
  ]),
  sequence([
    v("require_declared_dataset"),
    v("Declared available dataset evidence"),
    v("declared-available"),
  ]),
])

///|
fn normalize_screen_criteria(input : V) -> V {
  let keys = sequence(
    spread([
      v(
        call(global_value("Array"), "from", [
          call(numeric, "map", [v((row : V) => lookup(row, v(0)))]),
        ]),
      ),
      v(
        call(global_value("Array"), "from", [
          call(coverage, "map", [v((row : V) => lookup(row, v(0)))]),
        ]),
      ),
      sequence([v("note")]),
    ]).cast(),
  )
  invoke(need, [
    then_value(
      then_value(
        then_value(input, () => v(same(v(type_name(input)), v("object")))),
        () => v(!truthy(call(global_value("Array"), "isArray", [input]))),
      ),
      () => {
        call(call(global_value("Object"), "keys", [input]), "every", [
          v((key : V) => call(keys, "includes", [key])),
        ])
      },
    ),
    v("Use only the supported screening criteria"),
  ])
  |> ignore
  let result_value = obj([])
  for element_1373 in entries(numeric) {
    let group_1373 = element_1373
    let key = opt(group_1373, "0")
    let label = opt(group_1373, "1")
    let value = coalesce(lookup(input, key), () => absent)
    invoke(need, [
      fallback(v(same(value, absent)), () => {
        then_value(
          then_value(v(same(v(type_name(value)), v("number"))), () => {
            call(global_value("Number"), "isFinite", [value])
          }),
          () => v(number(value) >= 0.0),
        )
      }),
      v(string(label) + " must be a finite nonnegative number, or unselected"),
    ])
    |> ignore
    invoke(need, [
      fallback(
        fallback(v(!same(key, v("max_segment_slope_deg"))), () => {
          v(same(value, absent))
        }),
        () => v(number(value) <= 90.0),
      ),
      v("Maximum measured segment slope must be at most 90 degrees"),
    ])
    |> ignore
    put(result_value, string(key), value) |> ignore
  }
  for element_1773 in entries(coverage) {
    let group_1773 = element_1773
    let key = opt(group_1773, "0")
    invoke(need, [
      fallback(v(same(lookup(input, key), undef())), () => {
        v(same(v(type_name(lookup(input, key))), v("boolean")))
      }),
      v("Coverage requirements must be true or false"),
    ])
    |> ignore
    put(result_value, string(key), coalesce(lookup(input, key), () => v(false)))
    |> ignore
  }
  invoke(need, [
    then_value(
      v(
        same(
          v(type_name(coalesce(prop(input, "note"), () => v("")))),
          v("string"),
        ),
      ),
      () => {
        v(
          scalar(coalesce(prop(input, "note"), () => v("")), "length") <= 2000.0,
        )
      },
    ),
    v("Screening note must be at most 2000 characters"),
  ])
  |> ignore
  put(result_value, "note", coalesce(prop(input, "note"), () => v("")))
  |> ignore
  invoke(need, [
    fallback(
      call(numeric, "some", [
        v((arg_0 : V) => {
          let group_2141 = arg_0
          let key = opt(group_2141, "0")
          v(!same(lookup(result_value, key), absent))
        }),
      ]),
      () => {
        call(coverage, "some", [
          v((arg_0 : V) => {
            let group_2191 = arg_0
            let key = opt(group_2191, "0")
            lookup(result_value, key)
          }),
        ])
      },
    ),
    v("Select at least one numeric or coverage criterion"),
  ])
  |> ignore
  return result_value
}

///|
fn screen_alternatives(study : V, input : V) -> V {
  let criteria = normalize_screen_criteria(input)
  let rows = call(prop(study, "alternatives"), "map", [
    v((item : V) => {
      let values = sequence([
        opt(prop(prop(item, "result"), "energy"), "margin_wh"),
        prop(prop(item, "result"), "duration_s"),
        prop(prop(item, "result"), "maximum_measured_segment_slope_deg"),
      ])
      let checks = call(numeric, "map", [
        v((arg_0 : V, index : V) => {
          let group_2751 = arg_0
          let key = opt(group_2751, "0")
          let label = opt(group_2751, "1")
          let unit = opt(group_2751, "2")
          let relation = opt(group_2751, "3")
          let observed = if truthy(
              call(global_value("Number"), "isFinite", [lookup(values, index)]),
            ) {
            lookup(values, index)
          } else {
            absent
          }
          let threshold = lookup(criteria, key)
          let status = if truthy(v(same(threshold, absent))) {
            v("not-selected")
          } else if truthy(v(same(observed, absent))) {
            v("unknown")
          } else if truthy(
              if truthy(v(same(relation, v("at-least")))) {
                v(number(observed) >= number(threshold))
              } else {
                v(number(observed) <= number(threshold))
              },
            ) {
            v("pass")
          } else {
            v("fail")
          }
          return obj([
            ("criterion", key),
            ("label", label),
            ("observed", observed),
            ("threshold", threshold),
            ("relation", relation),
            ("unit", unit),
            ("status", status),
          ])
        }),
      ])
      let uncertainty = prop(prop(item, "evaluation"), "uncertainty")
      let declarations = sequence([
        prop(uncertainty, "route_coverage"),
        prop(uncertainty, "external_dataset_coverage"),
      ])
      for element_3339 in entries(call(coverage, "entries", [])) {
        let group_3339 = element_3339
        let index = opt(group_3339, "0")
        let group_3347 = opt(group_3339, "1")
        let key = opt(group_3347, "0")
        let label = opt(group_3347, "1")
        let required = opt(group_3347, "2")
        let observed = coalesce(lookup(declarations, index), () => absent)
        call(checks, "push", [
          obj([
            ("criterion", key),
            ("label", label),
            ("observed", observed),
            ("required", required),
            (
              "status",
              if truthy(v(!truthy(lookup(criteria, key)))) {
                v("not-selected")
              } else if truthy(v(same(observed, required))) {
                v("pass")
              } else {
                v("unknown")
              },
            ),
          ]),
        ])
        |> ignore
      }
      let blockers = sequence(
        spread([
          v(
            call(global_value("Array"), "from", [
              prop(prop(item, "result"), "blockers"),
            ]),
          ),
        ]).cast(),
      )
      if truthy(v(!same(prop(prop(item, "result"), "result"), v("accepted")))) {
        call(blockers, "unshift", [
          v(
            "Retained native decision: " +
            string(prop(prop(item, "result"), "result")),
          ),
        ])
        |> ignore
      }
      if truthy(v(number(lookup(values, v(0))) < 0.0)) {
        call(blockers, "push", [
          v(
            "Retained energy margin is negative; screening cannot remove this blocker",
          ),
        ])
        |> ignore
      }
      let status = if truthy(
          fallback(prop(blockers, "length"), () => {
            call(checks, "some", [
              v((check : V) => v(same(prop(check, "status"), v("fail")))),
            ])
          }),
        ) {
        v("excluded")
      } else if truthy(
          call(checks, "some", [
            v((check : V) => v(same(prop(check, "status"), v("unknown")))),
          ]),
        ) {
        v("needs-evidence")
      } else {
        v("matches-review-criteria")
      }
      return obj([
        ("session_id", prop(item, "session_id")),
        ("route_id", prop(prop(item, "result"), "route_id")),
        ("status", status),
        ("retained_decision", prop(prop(item, "result"), "result")),
        ("blockers", blockers),
        ("checks", checks),
        ("uncertainty", invoke(global_value("structuredClone"), [uncertainty])),
        (
          "result_limitations",
          invoke(global_value("structuredClone"), [
            prop(prop(item, "result"), "limitations"),
          ]),
        ),
        (
          "evidence",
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
                v((key : V) => {
                  let source = call(
                    prop(prop(study, "dossier"), "sources"),
                    "find",
                    [
                      v((source : V) => {
                        v(same(prop(source, "artifact_ref"), lookup(item, key)))
                      }),
                    ],
                  )
                  return sequence([
                    key,
                    obj([
                      ("path", prop(source, "artifact_ref")),
                      ("digest", prop(source, "digest")),
                    ]),
                  ])
                }),
              ],
            ),
          ]),
        ),
      ])
    }),
  ])
  return obj([
    ("contract_id", contract),
    ("method", v("retained-observation-screen-v1")),
    ("authority", v("digital-only")),
    ("physical_readiness", v(false)),
    ("review_required", v(true)),
    ("selection_performed", v(false)),
    ("study_id", prop(prop(study, "dossier"), "study_id")),
    ("revision", prop(prop(study, "dossier"), "revision")),
    ("dossier_digest", prop(prop(study, "envelope"), "dossier_digest")),
    (
      "baseline_digest",
      prop(lookup(prop(study, "alternatives"), v(0)), "baseline_digest"),
    ),
    (
      "site",
      invoke(global_value("structuredClone"), [
        prop(prop(study, "dossier"), "site"),
      ]),
    ),
    ("criteria", criteria),
    ("alternatives", rows),
    (
      "summary",
      call(global_value("Object"), "fromEntries", [
        call(
          sequence([
            v("matches-review-criteria"),
            v("excluded"),
            v("needs-evidence"),
          ]),
          "map",
          [
            v((status : V) => {
              sequence([
                status,
                prop(
                  call(rows, "filter", [
                    v((row : V) => v(same(prop(row, "status"), status))),
                  ]),
                  "length",
                ),
              ])
            }),
          ],
        ),
      ]),
    ),
    (
      "study_limitations",
      sequence(
        spread([
          v(
            call(global_value("Array"), "from", [
              prop(prop(study, "dossier"), "limitations"),
            ]),
          ),
        ]).cast(),
      ),
    ),
    (
      "limitations",
      sequence([
        v(
          "Reviewer-defined comparisons of retained observations only; thresholds are not calibrated safety limits.",
        ),
        v(
          "Matching criteria is not a recommendation, approval, new simulation, scientific replay or physical readiness.",
        ),
        v(
          "Unselected criteria are not assessed. Missing coverage remains unknown, including when it is not selected as a requirement.",
        ),
        v(
          "Slope is measured segment slope only. Unmodeled obstacles, slip, sinkage and other hazards remain unknown.",
        ),
        v(
          "Dataset and grid statuses are retained declarations, not verified source truth or authentication.",
        ),
        v(
          "Keep the exact original dossier with this report; sources and review history are not embedded.",
        ),
      ]),
    ),
  ])
}

///|
fn create_alternative_screen(
  study_text : V,
  criteria : V,
  read_study : V,
  hash : V,
) -> V {
  promise(() => {
    let report = screen_alternatives(
      wait(() => invoke(read_study, [study_text])),
      criteria,
    )
    let report_text = @host.checked(() => {
      call(global_value("JSON"), "stringify", [report])
    })
    let text = call(global_value("JSON"), "stringify", [
      obj([
        ("contract_id", v("moonmoon.alternative-screen-envelope.v1")),
        ("report_json", report_text),
        ("report_digest", wait(() => invoke(hash, [report_text]))),
      ]),
    ])
    @host.checked(() => {
      invoke(need, [
        v(
          scalar(call(encoder, "encode", [text]), "length") <=
          number(k_screen_limit_bytes),
        ),
        v("Screening report exceeds the 2 MiB limit"),
      ])
    })
    |> ignore
    return obj([("report", report), ("text", text)])
  })
}

///|
fn read_alternative_screen(
  text : V,
  study_text : V,
  read_study : V,
  hash : V,
) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [
        then_value(v(same(v(type_name(text)), v("string"))), () => {
          v(
            scalar(call(encoder, "encode", [text]), "length") <=
            number(k_screen_limit_bytes),
          )
        }),
        v("Choose a screening report of at most 2 MiB"),
      ])
    })
    |> ignore
    let envelope = @host.checked(() => {
      call(global_value("JSON"), "parse", [text])
    })
    @host.checked(() => {
      invoke(need, [
        then_value(
          v(
            same(
              opt(envelope, "contract_id"),
              v("moonmoon.alternative-screen-envelope.v1"),
            ),
          ),
          () => {
            v(same(v(type_name(prop(envelope, "report_json"))), v("string")))
          },
        ),
        v("Unsupported screening report"),
      ])
    })
    |> ignore
    ({
      let arguments : FixedArray[V] = [
        v(
          same(
            wait(() => invoke(hash, [prop(envelope, "report_json")])),
            prop(envelope, "report_digest"),
          ),
        ),
        v("Screening report digest changed"),
      ]
      @host.checked(() => invoke(need, arguments))
    })
    |> ignore
    let report = @host.checked(() => {
      call(global_value("JSON"), "parse", [prop(envelope, "report_json")])
    })
    let study = wait(() => invoke(read_study, [study_text]))
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(
            v(
              same(
                prop(report, "dossier_digest"),
                prop(prop(study, "envelope"), "dossier_digest"),
              ),
            ),
            () => {
              v(
                same(
                  prop(report, "study_id"),
                  prop(prop(study, "dossier"), "study_id"),
                ),
              )
            },
          ),
          () => {
            v(
              same(
                prop(report, "revision"),
                prop(prop(study, "dossier"), "revision"),
              ),
            )
          },
        ),
        v(
          "Screening report belongs to a different exact dossier; open its original study first",
        ),
      ])
    })
    |> ignore
    let recomputed = @host.checked(() => {
      screen_alternatives(study, prop(report, "criteria"))
    })
    @host.checked(() => {
      invoke(need, [
        v(same(invoke(stable, [recomputed]), invoke(stable, [report]))),
        v(
          "Screening report differs from recomputed criteria and retained evidence",
        ),
      ])
    })
    |> ignore
    return obj([("report", recomputed), ("text", text)])
  })
}

///|
fn bind_study_screen(document : V, panel : V, arg_2 : V) -> V {
  let group_7636 = arg_2
  let get_current = prop(group_7636, "getCurrent")
  let read_study = prop(group_7636, "readStudy")
  let hash = prop(group_7636, "hash")
  let element = v((tag : V, text : V, suffix : V) => {
    let node = call(document, "createElement", [tag])
    if truthy(v(!same(text, undef()))) {
      put(node, "textContent", text) |> ignore
    }
    if truthy(suffix) {
      put(node, "id", combine(v("study-screen-"), suffix)) |> ignore
    }
    return node
  })
  let host = invoke(element, [v("section"), undef(), v("panel")])
  call(host, "appendChild", [
    invoke(element, [v("h3"), v("Screen alternatives against review criteria")]),
  ])
  |> ignore
  call(host, "appendChild", [
    invoke(element, [
      v("p"),
      v(
        "Choose your own limits, inspect every alternative and retain why a candidate matched or was excluded. Blank numeric limits are unselected. Native blockers remain. Matching criteria never selects or approves a mission.",
      ),
    ]),
  ])
  |> ignore
  let inputs = obj([])
  for element_8304 in entries(numeric) {
    let group_8304 = element_8304
    let key = opt(group_8304, "0")
    let label = opt(group_8304, "1")
    let unit = opt(group_8304, "2")
    let holder = invoke(element, [
      v("label"),
      v(string(label) + " (" + string(unit) + ")"),
    ])
    let input = invoke(element, [v("input"), undef(), key])
    put(input, "type", v("text")) |> ignore
    put(input, "inputMode", v("decimal")) |> ignore
    put(input, "maxLength", v(64)) |> ignore
    call(holder, "appendChild", [input]) |> ignore
    call(host, "appendChild", [holder]) |> ignore
    put(inputs, string(key), input) |> ignore
  }
  for element_8603 in entries(coverage) {
    let group_8603 = element_8603
    let key = opt(group_8603, "0")
    let label = opt(group_8603, "1")
    let holder = invoke(element, [
      v("label"),
      v("Require " + string(call(label, "toLowerCase", []))),
    ])
    let input = invoke(element, [v("input"), undef(), key])
    put(input, "type", v("checkbox")) |> ignore
    put(input, "checked", v(false)) |> ignore
    call(holder, "appendChild", [input]) |> ignore
    call(host, "appendChild", [holder]) |> ignore
    put(inputs, string(key), input) |> ignore
  }
  let note_label = invoke(element, [
    v("label"),
    v("Why these review criteria? (optional, 2000 characters)"),
  ])
  let note = invoke(element, [v("textarea"), undef(), v("note")])
  put(note, "maxLength", v(2000)) |> ignore
  call(note_label, "appendChild", [note]) |> ignore
  call(host, "appendChild", [note_label]) |> ignore
  put(inputs, "note", note) |> ignore
  let apply_value = invoke(element, [
    v("button"),
    v("Apply review criteria"),
    v("apply"),
  ])
  let clear = invoke(element, [v("button"), v("Clear screening"), v("clear")])
  let download = invoke(element, [
    v("button"),
    v("Download screening report"),
    v("download"),
  ])
  for button in entries(sequence([apply_value, clear, download])) {
    put(button, "type", v("button")) |> ignore
    call(host, "appendChild", [button]) |> ignore
  }
  let file_label = invoke(element, [
    v("label"),
    v("Reopen screening report for this dossier (JSON, up to 2 MiB)"),
  ])
  let file = invoke(element, [v("input"), undef(), v("file")])
  put(file, "type", v("file")) |> ignore
  put(file, "accept", v(".json,application/json")) |> ignore
  call(file_label, "appendChild", [file]) |> ignore
  call(host, "appendChild", [file_label]) |> ignore
  let status = invoke(element, [v("p"), v(""), v("status")])
  put(status, "role", v("status")) |> ignore
  put(status, "ariaLive", v("polite")) |> ignore
  call(host, "appendChild", [status]) |> ignore
  let output = invoke(element, [v("div"), undef(), v("output")])
  call(host, "appendChild", [output]) |> ignore
  call(panel, "appendChild", [host]) |> ignore
  let mut active_digest = undef()
  let mut report = absent
  let mut generation = v(0)
  let mut busy = v(false)
  let enable = v(() => {
    put(
      apply_value,
      "disabled",
      fallback(v(!truthy(invoke(get_current, []))), () => busy),
    )
    |> ignore
    put(file, "disabled", v(!truthy(invoke(get_current, [])))) |> ignore
    put(download, "disabled", fallback(v(!truthy(report)), () => busy))
    |> ignore
    undef()
  })
  let reset = v(() => {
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
      report = absent
      report
    })
    |> ignore
    call(output, "replaceChildren", []) |> ignore
    put(file, "value", v("")) |> ignore
    for element_10226 in entries(numeric) {
      let group_10226 = element_10226
      let key = opt(group_10226, "0")
      put(lookup(inputs, key), "value", v("")) |> ignore
    }
    for element_10282 in entries(coverage) {
      let group_10282 = element_10282
      let key = opt(group_10282, "0")
      put(lookup(inputs, key), "checked", v(false)) |> ignore
    }
    put(note, "value", v("")) |> ignore
    invoke(enable, []) |> ignore
    undef()
  })
  let edit = v(() => {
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
      report = absent
      report
    })
    |> ignore
    call(output, "replaceChildren", []) |> ignore
    put(
      status,
      "textContent",
      v(
        "Criteria changed. Apply review criteria to inspect this exact dossier.",
      ),
    )
    |> ignore
    invoke(enable, []) |> ignore
    undef()
  })
  for
    element_10560 in entries(call(global_value("Object"), "entries", [inputs])) {
    let group_10560 = element_10560
    let key = opt(group_10560, "0")
    let input = opt(group_10560, "1")
    call(input, "addEventListener", [
      if truthy(call(key, "startsWith", [v("require_")])) {
        v("change")
      } else {
        v("input")
      },
      edit,
    ])
    |> ignore
  }
  let values = v(() => {
    let result_value = obj([("note", prop(note, "value"))])
    for element_10758 in entries(numeric) {
      let group_10758 = element_10758
      let key = opt(group_10758, "0")
      let label = opt(group_10758, "1")
      let text = call(prop(lookup(inputs, key), "value"), "trim", [])
      invoke(need, [
        fallback(v(!truthy(text)), () => {
          then_value(v(scalar(text, "length") <= 64.0), () => {
            call(
              make(global_value("RegExp"), [
                v("^(?:\\d+(?:\\.\\d*)?|\\.\\d+)(?:[eE][+-]?\\d+)?$"),
                v(""),
              ]),
              "test",
              [text],
            )
          })
        }),
        v(string(label) + ": enter a nonnegative decimal number or leave blank"),
      ])
      |> ignore
      let number_value = if truthy(text) {
        invoke(global_value("Number"), [text])
      } else {
        absent
      }
      invoke(need, [
        fallback(v(!same(number_value, v(0))), () => {
          v(
            !truthy(
              call(make(global_value("RegExp"), [v("[1-9]"), v("")]), "test", [
                lookup(
                  call(text, "split", [
                    make(global_value("RegExp"), [v("[eE]"), v("")]),
                  ]),
                  v(0),
                ),
              ]),
            ),
          )
        }),
        v(string(label) + " is too small to represent"),
      ])
      |> ignore
      put(result_value, string(key), number_value) |> ignore
    }
    for element_11191 in entries(coverage) {
      let group_11191 = element_11191
      let key = opt(group_11191, "0")
      put(result_value, string(key), prop(lookup(inputs, key), "checked"))
      |> ignore
    }
    return normalize_screen_criteria(result_value)
  })
  let draw = v((report : V) => {
    call(output, "replaceChildren", []) |> ignore
    call(output, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          string(prop(report, "study_id")) +
          " / " +
          string(prop(report, "revision")) +
          " · " +
          string(prop(report, "dossier_digest")) +
          "\n" +
          string(lookup(prop(report, "summary"), v("matches-review-criteria"))) +
          " match review criteria; " +
          string(prop(prop(report, "summary"), "excluded")) +
          " excluded; " +
          string(lookup(prop(report, "summary"), v("needs-evidence"))) +
          " need evidence. Every alternative is shown, in original order. No ranking or selection.",
        ),
      ]),
    ])
    |> ignore
    call(output, "appendChild", [
      invoke(element, [
        v("p"),
        v(
          "Criteria note: " +
          string(
            fallback(prop(prop(report, "criteria"), "note"), () => v("(none)")),
          ) +
          "\nSite/frame/coverage: " +
          string(
            call(global_value("JSON"), "stringify", [prop(report, "site")]),
          ),
        ),
      ]),
    ])
    |> ignore
    for row in entries(prop(report, "alternatives")) {
      let section = invoke(element, [v("section")])
      call(section, "appendChild", [
        invoke(element, [
          v("h4"),
          v(
            string(prop(row, "session_id")) + ": " + string(prop(row, "status")),
          ),
        ]),
      ])
      |> ignore
      call(section, "appendChild", [
        invoke(element, [
          v("p"),
          v(
            "Retained decision: " +
            string(prop(row, "retained_decision")) +
            "; route: " +
            string(prop(row, "route_id")) +
            "\nBlockers: " +
            string(
              fallback(call(prop(row, "blockers"), "join", [v("; ")]), () => {
                v("none in retained evidence")
              }),
            ),
          ),
        ]),
      ])
      |> ignore
      let table = invoke(element, [v("table")])
      put(table, "className", v("study-sensitivity-matrix")) |> ignore
      call(table, "appendChild", [
        invoke(element, [
          v("caption"),
          v("Selected criteria compare retained observations; equality passes"),
        ]),
      ])
      |> ignore
      let head = invoke(element, [v("tr")])
      for
        label in entries(
          sequence([v("Criterion"), v("Observed"), v("Requested"), v("Status")]),
        ) {
        let cell = invoke(element, [v("th"), label])
        put(cell, "scope", v("col")) |> ignore
        call(head, "appendChild", [cell]) |> ignore
      }
      call(table, "appendChild", [head]) |> ignore
      for check in entries(prop(row, "checks")) {
        let tr = invoke(element, [v("tr")])
        let label = invoke(element, [v("th"), prop(check, "label")])
        put(label, "scope", v("row")) |> ignore
        call(tr, "appendChild", [label]) |> ignore
        for
          value in entries(
            sequence([
              if truthy(v(same(prop(check, "observed"), absent))) {
                v("unknown")
              } else {
                v(
                  string(prop(check, "observed")) +
                  string(
                    if truthy(prop(check, "unit")) {
                      combine(v(" "), prop(check, "unit"))
                    } else {
                      v("")
                    },
                  ),
                )
              },
              if truthy(v(same(prop(check, "status"), v("not-selected")))) {
                v("not selected")
              } else if truthy(prop(check, "unit")) {
                v(
                  string(prop(check, "relation")) +
                  " " +
                  string(prop(check, "threshold")) +
                  " " +
                  string(prop(check, "unit")),
                )
              } else {
                prop(check, "required")
              },
              prop(check, "status"),
            ]),
          ) {
          call(tr, "appendChild", [invoke(element, [v("td"), value])]) |> ignore
        }
        call(table, "appendChild", [tr]) |> ignore
      }
      call(section, "appendChild", [table]) |> ignore
      call(section, "appendChild", [
        invoke(element, [
          v("pre"),
          v(
            "Uncertainty: " +
            string(
              call(global_value("JSON"), "stringify", [
                prop(row, "uncertainty"),
                absent,
                v(2),
              ]),
            ) +
            "\nRetained limits: " +
            string(
              call(global_value("JSON"), "stringify", [
                prop(row, "result_limitations"),
                absent,
                v(2),
              ]),
            ),
          ),
        ]),
      ])
      |> ignore
      call(output, "appendChild", [section]) |> ignore
    }
    call(output, "appendChild", [
      invoke(element, [
        v("pre"),
        call(
          sequence(
            spread([
              v(
                call(global_value("Array"), "from", [
                  prop(report, "study_limitations"),
                ]),
              ),
              v(
                call(global_value("Array"), "from", [
                  prop(report, "limitations"),
                ]),
              ),
            ]).cast(),
          ),
          "join",
          [v("\n")],
        ),
      ]),
    ])
    |> ignore
    undef()
  })
  call(apply_value, "addEventListener", [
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
      let attempted = wrap_exception(() => {
        invoke(need, [invoke(get_current, []), v("Open a study first")])
        |> ignore
        ({
          report = screen_alternatives(
            invoke(get_current, []),
            invoke(values, []),
          )
          report
        })
        |> ignore
        invoke(draw, [report]) |> ignore
        put(
          status,
          "textContent",
          v(
            "Review criteria applied. Inspect the retained uncertainty and blockers before writing any named digital review.",
          ),
        )
        |> ignore
        fallthrough
      })
      match attempted {
        Ok(value) => if !same(value, fallthrough) { return value }
        Err(thrown) => {
          let error_value = thrown
          ({
            report = absent
            report
          })
          |> ignore
          call(output, "replaceChildren", []) |> ignore
          put(
            status,
            "textContent",
            v("Screening unavailable: " + string(prop(error_value, "message"))),
          )
          |> ignore
        }
      }
      invoke(enable, []) |> ignore
      undef()
    }),
  ])
  |> ignore
  call(clear, "addEventListener", [
    v("click"),
    v(() => {
      invoke(reset, []) |> ignore
      put(
        status,
        "textContent",
        v("Screening cleared. The study and review edits are unchanged."),
      )
      |> ignore
      undef()
    }),
  ])
  |> ignore
  call(download, "addEventListener", [
    v("click"),
    v(() => {
      promise(() => {
        if truthy(fallback(v(!truthy(report)), () => busy)) {
          return undef()
        }
        let selected = @host.checked(() => invoke(get_current, []))
        let selected_report = report
        let token = generation
        @host.checked(() => {
          busy = v(true)
          busy
        })
        |> ignore
        @host.checked(() => invoke(enable, [])) |> ignore
        let attempted = wrap_async(() => {
          let result_value = wait(() => {
            create_alternative_screen(
              prop(selected, "text"),
              prop(selected_report, "criteria"),
              read_study,
              hash,
            )
          })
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
          let url = @host.checked(() => {
            call(global_value("URL"), "createObjectURL", [
              make(global_value("Blob"), [
                sequence([prop(result_value, "text")]),
                obj([("type", v("application/json"))]),
              ]),
            ])
          })
          let attempted = wrap_async(() => {
            let link = @host.checked(() => {
              call(document, "createElement", [v("a")])
            })
            @host.checked(() => put(link, "href", url)) |> ignore
            @host.checked(() => {
              put(
                link,
                "download",
                v(
                  string(prop(prop(result_value, "report"), "study_id")) +
                  "-" +
                  string(prop(prop(result_value, "report"), "revision")) +
                  "-screening.json",
                ),
              )
            })
            |> ignore
            @host.checked(() => call(link, "click", [])) |> ignore
            fallthrough
          })
          @host.checked(() => {
            call(global_value("URL"), "revokeObjectURL", [url])
          })
          |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => return throw_value(thrown)
          }
          @host.checked(() => {
            put(
              status,
              "textContent",
              v(
                "Prepared screening report download. Keep its exact original dossier separately. Browser file saving is not confirmed; this is no review or approval.",
              ),
            )
          })
          |> ignore
          fallthrough
        })
        {
          defer {
            @host.checked(() => {
              busy = v(false)
              busy
            })
            |> ignore
            @host.checked(() => invoke(enable, [])) |> ignore
          }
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
                      "Screening download unavailable: " +
                      string(prop(error_value, "message")),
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
              v("Open the report’s original dossier first"),
            ])
          })
          |> ignore
          @host.checked(() => {
            invoke(need, [
              then_value(chosen, () => {
                v(number(prop(chosen, "size")) <= number(k_screen_limit_bytes))
              }),
              v("Choose a screening report of at most 2 MiB"),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              status,
              "textContent",
              v("Checking report identity and recomputing its criteria…"),
            )
          })
          |> ignore
          let loaded = {
            let pending_item = read_alternative_screen(
              wait(() => call(chosen, "text", [])),
              prop(selected, "text"),
              read_study,
              hash,
            )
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
            report = prop(loaded, "report")
            report
          })
          |> ignore
          for element_15763 in entries(numeric) {
            let group_15763 = element_15763
            let key = opt(group_15763, "0")
            @host.checked(() => {
              put(
                lookup(inputs, key),
                "value",
                if truthy(
                    v(same(lookup(prop(report, "criteria"), key), absent)),
                  ) {
                  v("")
                } else {
                  invoke(global_value("String"), [
                    lookup(prop(report, "criteria"), key),
                  ])
                },
              )
            })
            |> ignore
          }
          for element_15884 in entries(coverage) {
            let group_15884 = element_15884
            let key = opt(group_15884, "0")
            @host.checked(() => {
              put(
                lookup(inputs, key),
                "checked",
                lookup(prop(report, "criteria"), key),
              )
            })
            |> ignore
          }
          @host.checked(() => {
            put(note, "value", prop(prop(report, "criteria"), "note"))
          })
          |> ignore
          @host.checked(() => invoke(draw, [report])) |> ignore
          @host.checked(() => {
            put(
              status,
              "textContent",
              v(
                "Reopened and recomputed screening for this exact dossier. Your study and named review are unchanged.",
              ),
            )
          })
          |> ignore
          fallthrough
        })
        {
          defer {
            if truthy(v(same(token, generation))) {
              @host.checked(() => put(file, "value", v(""))) |> ignore
            }
            @host.checked(() => invoke(enable, [])) |> ignore
          }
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
                      "Screening report unavailable: " +
                      string(prop(error_value, "message")) +
                      ". Current screening and review edits were kept.",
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
    let digest = coalesce(opt(opt(current, "envelope"), "dossier_digest"), () =>
      absent)
    if truthy(v(!same(active_digest, digest))) {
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
          v("Choose review criteria for this exact dossier.")
        } else {
          v("Open a frozen study to screen its alternatives.")
        },
      )
      |> ignore
    }
    invoke(enable, []) |> ignore
    undef()
  })
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  @host.set_thrower(prop(bindings, "throwValue"))
  obj([
    ("SCREEN_LIMIT_BYTES", k_screen_limit_bytes),
    ("normalizeScreenCriteria", v(normalize_screen_criteria)),
    ("screenAlternatives", v(screen_alternatives)),
    ("createAlternativeScreen", v(create_alternative_screen)),
    ("readAlternativeScreen", v(read_alternative_screen)),
    ("bindStudyScreen", v(bind_study_screen)),
  ])
}
