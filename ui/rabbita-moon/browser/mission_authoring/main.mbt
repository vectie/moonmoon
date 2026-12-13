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
  spread,
  fallback,
  then_value,
  default_value,
  optional_method,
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
let api_bindings : V = obj([])

///|
let encoder : V = make(global_value("TextEncoder"), [])

///|
let need : V = v((value : V, message : V) => {
  if truthy(v(!truthy(value))) {
    return throw_value(make(global_value("Error"), [message]))
  }
  undef()
})

///|
let component : V = v((value : V) => {
  then_value(v(same(v(type_name(value)), v("string"))), () => {
    call(
      make(global_value("RegExp"), [v("^[A-Za-z0-9_-]{1,100}$"), v("")]),
      "test",
      [value],
    )
  })
})

///|
let local_value : V = v((value : V) => {
  then_value(
    then_value(
      then_value(
        then_value(v(same(v(type_name(value)), v("string"))), () => {
          v(same(value, call(value, "trim", [])))
        }),
        () => {
          v(
            !truthy(
              call(
                make(global_value("RegExp"), [v("[\\\\:]"), v("")]),
                "test",
                [value],
              ),
            ),
          )
        },
      ),
      () => v(!truthy(call(value, "startsWith", [v("/")]))),
    ),
    () => {
      call(call(value, "split", [v("/")]), "every", [
        v((part : V) => {
          then_value(then_value(part, () => v(!same(part, v(".")))), () => {
            v(!same(part, v("..")))
          })
        }),
      ])
    },
  )
})

///|
let clone : V = v((value : V) => {
  call(global_value("JSON"), "parse", [
    call(global_value("JSON"), "stringify", [value]),
  ])
})

///|
fn read_robot_input(text : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [
        then_value(v(same(v(type_name(text)), v("string"))), () => {
          v(scalar(call(encoder, "encode", [text]), "length") <= 8388608.0)
        }),
        v("Robot input must be at most 8 MiB"),
      ])
    })
    |> ignore
    let envelope = @host.checked(() => {
      call(global_value("JSON"), "parse", [text])
    })
    ({
      let arguments : FixedArray[V] = [
        {
          let condition = then_value(
            v(
              same(
                prop(envelope, "contract_id"),
                v("moonrobo.simulation-input-envelope.v1"),
              ),
            ),
            () => {
              v(same(v(type_name(prop(envelope, "package_json"))), v("string")))
            },
          )
          if truthy(condition) {
            v(
              same(
                wait(() => {
                  invoke(prop(prop(api_bindings, "dependency_0"), "sha256"), [
                    prop(envelope, "package_json"),
                  ])
                }),
                prop(envelope, "package_digest"),
              ),
            )
          } else {
            condition
          }
        },
        v("Robot package digest mismatch"),
      ]
      @host.checked(() => invoke(need, arguments))
    })
    |> ignore
    let robot = @host.checked(() => {
      call(global_value("JSON"), "parse", [prop(envelope, "package_json")])
    })
    let binding = prop(robot, "robot_artifact")
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(
            then_value(
              then_value(
                v(
                  same(
                    prop(robot, "contract_id"),
                    v("moonrobo.simulation-input.v1"),
                  ),
                ),
                () => v(same(prop(robot, "review_required"), v(true))),
              ),
              () => v(same(prop(robot, "physical_execution_allowed"), v(false))),
            ),
            () => invoke(component, [prop(robot, "design_id")]),
          ),
          () => invoke(component, [prop(robot, "revision")]),
        ),
        v("Unsupported or physical robot input"),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(
            then_value(
              then_value(
                then_value(binding, () => {
                  v(same(prop(binding, "robot_id"), prop(robot, "design_id")))
                }),
                () => {
                  v(
                    same(
                      prop(binding, "robot_revision"),
                      prop(robot, "revision"),
                    ),
                  )
                },
              ),
              () => v(same(prop(binding, "validation_status"), v("accepted"))),
            ),
            () => v(same(prop(binding, "physical_transport_enabled"), v(false))),
          ),
          () => invoke(local_value, [prop(binding, "artifact_root")]),
        ),
        v("Robot identity or validation mismatch"),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        then_value(
          call(global_value("Array"), "isArray", [prop(robot, "sources")]),
          () => v(scalar(prop(robot, "sources"), "length") <= 64.0),
        ),
        v("Too many robot sources"),
      ])
    })
    |> ignore
    let sources = @host.checked(() => make(global_value("Map"), []))
    let mut size = v(0)
    for source in entries(prop(robot, "sources")) {
      @host.checked(() => {
        invoke(need, [
          then_value(
            then_value(invoke(local_value, [prop(source, "artifact_ref")]), () => {
              v(!truthy(call(sources, "has", [prop(source, "artifact_ref")])))
            }),
            () => v(same(v(type_name(prop(source, "text"))), v("string"))),
          ),
          v("Unsafe or duplicate robot source"),
        ])
      })
      |> ignore
      let bytes = @host.checked(() => {
        prop(call(encoder, "encode", [prop(source, "text")]), "length")
      })
      @host.checked(() => {
        size = combine(size, bytes)
        size
      })
      |> ignore
      ({
        let arguments : FixedArray[V] = [
          {
            let condition = then_value(v(number(bytes) <= 1048576.0), () => {
              v(number(size) <= 4194304.0)
            })
            if truthy(condition) {
              v(
                same(
                  wait(() => {
                    invoke(prop(prop(api_bindings, "dependency_0"), "sha256"), [
                      prop(source, "text"),
                    ])
                  }),
                  prop(source, "digest"),
                ),
              )
            } else {
              condition
            }
          },
          v("Robot source size or digest mismatch"),
        ]
        @host.checked(() => invoke(need, arguments))
      })
      |> ignore
      @host.checked(() => {
        call(sources, "set", [prop(source, "artifact_ref"), source])
      })
      |> ignore
    }
    let source = v((ref_value : V) => {
      invoke(need, [
        call(sources, "has", [ref_value]),
        combine(v("Missing robot source: "), ref_value),
      ])
      |> ignore
      return call(sources, "get", [ref_value])
    })
    @host.checked(() => invoke(source, [prop(robot, "design_ref")])) |> ignore
    for
      element_2438 in entries(
        sequence([
          sequence([
            prop(binding, "robot_json_path"),
            prop(binding, "robot_json_sha256"),
          ]),
          sequence([
            prop(binding, "robot_urdf_path"),
            prop(binding, "robot_urdf_sha256"),
          ]),
          sequence([
            prop(binding, "validation_receipt_path"),
            prop(binding, "validation_receipt_sha256"),
          ]),
        ]),
      ) {
      let group_2438 = element_2438
      let path = opt(group_2438, "0")
      let hash = opt(group_2438, "1")
      @host.checked(() => {
        invoke(need, [
          then_value(invoke(local_value, [path]), () => {
            v(
              same(
                prop(
                  invoke(source, [
                    combine(
                      combine(prop(binding, "artifact_root"), v("/")),
                      path,
                    ),
                  ]),
                  "digest",
                ),
                combine(v("sha256:"), hash),
              ),
            )
          }),
          v("Robot artifact hash mismatch"),
        ])
      })
      |> ignore
    }
    @host.checked(() => {
      invoke(need, [
        invoke(local_value, [prop(binding, "bridge_config_path")]),
        v("Unsafe robot bridge reference"),
      ])
    })
    |> ignore
    let bridge = @host.checked(() => {
      call(global_value("JSON"), "parse", [
        prop(
          invoke(source, [
            combine(
              combine(prop(binding, "artifact_root"), v("/")),
              prop(binding, "bridge_config_path"),
            ),
          ]),
          "text",
        ),
      ])
    })
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(v(same(prop(bridge, "mode"), v("simulation-only"))), () => {
            v(same(prop(bridge, "physical_transport_enabled"), v(false)))
          }),
          () => v(same(prop(bridge, "design_id"), prop(binding, "robot_id"))),
        ),
        v("Robot bridge must remain simulation-only"),
      ])
    })
    |> ignore
    let receipt = @host.checked(() => {
      call(global_value("JSON"), "parse", [
        prop(invoke(source, [prop(robot, "integration_receipt_ref")]), "text"),
      ])
    })
    let output = prop(receipt, "output")
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(
            then_value(
              then_value(
                then_value(
                  then_value(
                    then_value(
                      then_value(
                        then_value(
                          then_value(
                            then_value(
                              v(
                                same(
                                  prop(receipt, "contract_id"),
                                  v(
                                    "moonrobo.digital-model-integration-receipt.v1",
                                  ),
                                ),
                              ),
                              () => {
                                v(
                                  same(
                                    prop(receipt, "adapter_id"),
                                    v("moonrobo-local-v1"),
                                  ),
                                )
                              },
                            ),
                            () => {
                              v(
                                same(
                                  prop(receipt, "operation_id"),
                                  v("robot.integrate-digital-model"),
                                ),
                              )
                            },
                          ),
                          () => v(same(prop(receipt, "status"), v("succeeded"))),
                        ),
                        () => {
                          v(
                            same(
                              prop(receipt, "physical_execution_performed"),
                              v(false),
                            ),
                          )
                        },
                      ),
                      () => v(same(opt(output, "accepted"), v(true))),
                    ),
                    () => {
                      v(
                        same(
                          prop(output, "robobook_ref"),
                          prop(binding, "artifact_root"),
                        ),
                      )
                    },
                  ),
                  () => {
                    v(
                      same(
                        prop(output, "model_ref"),
                        combine(
                          combine(prop(binding, "artifact_root"), v("/")),
                          prop(binding, "robot_urdf_path"),
                        ),
                      ),
                    )
                  },
                ),
                () => {
                  v(
                    same(
                      prop(output, "validation_receipt_ref"),
                      combine(
                        combine(prop(binding, "artifact_root"), v("/")),
                        prop(binding, "validation_receipt_path"),
                      ),
                    ),
                  )
                },
              ),
              () => {
                call(global_value("Array"), "isArray", [
                  prop(receipt, "evidence_refs"),
                ])
              },
            ),
            () => {
              call(prop(receipt, "evidence_refs"), "includes", [
                prop(output, "model_ref"),
              ])
            },
          ),
          () => {
            call(prop(receipt, "evidence_refs"), "includes", [
              prop(output, "validation_receipt_ref"),
            ])
          },
        ),
        v("Robot integration receipt is incompatible"),
      ])
    })
    |> ignore
    @host.checked(() => {
      call(prop(receipt, "evidence_refs"), "forEach", [source])
    })
    |> ignore
    return obj([("text", text), ("envelope", envelope), ("robot", robot)])
  })
}

///|
fn draft_variants(draft : V) -> V {
  return if truthy(
      v(same(prop(draft, "contract_id"), v("moonmoon.mission-draft.v2"))),
    ) {
    prop(draft, "variants")
  } else {
    sequence([
      obj([
        ("variant_id", v("alternative")),
        ("name", v("Edited mission")),
        ("edits", prop(draft, "edits")),
      ]),
    ])
  }
}

///|
fn fork_mission(study : V, session : V, arg_2 : V) -> V {
  let group_4249 = default_value(arg_2, () => obj([]))
  let version = default_value(prop(group_4249, "version"), () => v(2))
  let base = call(prop(study, "alternatives"), "find", [
    v((item : V) => v(same(prop(item, "session_id"), session))),
  ])
  invoke(need, [base, v("Select an exact parent session to fork")]) |> ignore
  invoke(need, [
    fallback(v(same(version, v(1))), () => v(same(version, v(2)))),
    v("Unsupported draft version"),
  ])
  |> ignore
  let edits = obj([
    ("route_id", prop(prop(prop(base, "design"), "mission"), "route_id")),
    (
      "path_cells",
      invoke(clone, [
        prop(prop(prop(base, "design"), "environment"), "path_cells"),
      ]),
    ),
    (
      "terrain_available_energy_wh",
      prop(
        prop(prop(prop(base, "design"), "environment"), "illumination"),
        "terrain_available_energy_wh",
      ),
    ),
    (
      "commanded_speed_mps",
      prop(
        prop(prop(prop(base, "design"), "verification_criteria"), "path"),
        "commanded_speed_mps",
      ),
    ),
    ("seed", prop(prop(prop(base, "design"), "scenario"), "seed")),
    (
      "injected_faults",
      sequence(
        spread([
          v(
            call(global_value("Array"), "from", [
              prop(prop(prop(base, "design"), "scenario"), "injected_faults"),
            ]),
          ),
        ]).cast(),
      ),
    ),
    ("assumption_note", v("")),
  ])
  return merge([
    obj([
      ("contract_id", v("moonmoon.mission-draft.v" + string(version))),
      ("study_id", prop(prop(study, "dossier"), "study_id")),
      (
        "revision",
        combine(
          call(prop(prop(study, "dossier"), "revision"), "slice", [v(0), v(94)]),
          v("-draft"),
        ),
      ),
      ("parent_envelope_json", prop(study, "text")),
      ("parent_digest", prop(prop(study, "envelope"), "dossier_digest")),
      ("base_session_id", session),
      ("robot_envelope_json", v("")),
      ("review_required", v(true)),
      ("physical_execution_allowed", v(false)),
    ]),
    if truthy(v(same(version, v(1)))) {
      obj([("edits", edits)])
    } else {
      obj([
        (
          "variants",
          call(sequence([v(1), v(2)]), "map", [
            v((index : V) => {
              obj([
                ("variant_id", v("variant-" + string(index))),
                ("name", v("Variant " + string(index))),
                (
                  "edits",
                  merge([
                    obj([]),
                    invoke(clone, [edits]),
                    obj([
                      (
                        "assumption_note",
                        v(
                          "Unreviewed variant: verify route, energy, speed, faults and inherited limitations. No physical readiness is asserted.",
                        ),
                      ),
                    ]),
                  ]),
                ),
              ])
            }),
          ]),
        ),
      ])
    },
    obj([]),
  ])
}

///|
fn validate_draft(draft : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(
            then_value(
              then_value(
                then_value(draft, () => {
                  call(
                    sequence([
                      v("moonmoon.mission-draft.v1"),
                      v("moonmoon.mission-draft.v2"),
                    ]),
                    "includes",
                    [prop(draft, "contract_id")],
                  )
                }),
                () => invoke(component, [prop(draft, "study_id")]),
              ),
              () => invoke(component, [prop(draft, "revision")]),
            ),
            () => v(same(prop(draft, "review_required"), v(true))),
          ),
          () => v(same(prop(draft, "physical_execution_allowed"), v(false))),
        ),
        v("Unsupported or physical mission draft"),
      ])
    })
    |> ignore
    let parent = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_0"), "readStudy"), [
        prop(draft, "parent_envelope_json"),
      ])
    })
    @host.checked(() => {
      invoke(need, [
        v(
          same(
            prop(prop(parent, "envelope"), "dossier_digest"),
            prop(draft, "parent_digest"),
          ),
        ),
        v("Draft parent digest mismatch"),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        fallback(
          v(
            !same(
              prop(draft, "study_id"),
              prop(prop(parent, "dossier"), "study_id"),
            ),
          ),
          () => {
            v(
              !same(
                prop(draft, "revision"),
                prop(prop(parent, "dossier"), "revision"),
              ),
            )
          },
        ),
        v("Fork requires a new study or revision; original review is preserved"),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        call(prop(parent, "alternatives"), "some", [
          v((item : V) => {
            v(same(prop(item, "session_id"), prop(draft, "base_session_id")))
          }),
        ]),
        v("Unknown parent alternative"),
      ])
    })
    |> ignore
    if truthy(
        v(same(prop(draft, "contract_id"), v("moonmoon.mission-draft.v2"))),
      ) {
      @host.checked(() => {
        invoke(need, [
          then_value(
            then_value(
              then_value(
                v(
                  !truthy(
                    call(global_value("Object"), "hasOwn", [draft, v("edits")]),
                  ),
                ),
                () => {
                  call(global_value("Array"), "isArray", [
                    prop(draft, "variants"),
                  ])
                },
              ),
              () => v(scalar(prop(draft, "variants"), "length") >= 2.0),
            ),
            () => v(scalar(prop(draft, "variants"), "length") <= 4.0),
          ),
          v("A sensitivity study needs 2–4 variants"),
        ])
      })
      |> ignore
      let ids = @host.checked(() => make(global_value("Set"), []))
      for variant in entries(prop(draft, "variants")) {
        @host.checked(() => {
          invoke(need, [
            then_value(
              then_value(
                then_value(
                  then_value(variant, () => {
                    v(
                      same(
                        v(type_name(prop(variant, "variant_id"))),
                        v("string"),
                      ),
                    )
                  }),
                  () => {
                    call(
                      make(global_value("RegExp"), [
                        v("^[A-Za-z0-9_-]{1,64}$"),
                        v(""),
                      ]),
                      "test",
                      [prop(variant, "variant_id")],
                    )
                  },
                ),
                () => v(!same(prop(variant, "variant_id"), v("reference"))),
              ),
              () => v(!truthy(call(ids, "has", [prop(variant, "variant_id")]))),
            ),
            v(
              "Variant IDs must be unique safe names up to 64 characters and cannot be reference",
            ),
          ])
        })
        |> ignore
        @host.checked(() => call(ids, "add", [prop(variant, "variant_id")]))
        |> ignore
        @host.checked(() => {
          invoke(need, [
            then_value(
              then_value(
                v(same(v(type_name(prop(variant, "name"))), v("string"))),
                () => call(prop(variant, "name"), "trim", []),
              ),
              () => v(scalar(prop(variant, "name"), "length") <= 120.0),
            ),
            v("Give each variant a nonblank name up to 120 characters"),
          ])
        })
        |> ignore
      }
    }
    for variant in entries(draft_variants(draft)) {
      @host.checked(() => validate_edits(prop(variant, "edits"))) |> ignore
    }
    @host.checked(() => {
      invoke(need, [
        v(same(v(type_name(prop(draft, "robot_envelope_json"))), v("string"))),
        v("Missing robot-input selection"),
      ])
    })
    |> ignore
    if truthy(prop(draft, "robot_envelope_json")) {
      wait(() => read_robot_input(prop(draft, "robot_envelope_json"))) |> ignore
    }
    return obj([("draft", draft), ("parent", parent)])
  })
}

///|
fn validate_edits(e : V) -> V {
  invoke(need, [
    then_value(
      then_value(
        then_value(
          then_value(e, () => invoke(component, [prop(e, "route_id")])),
          () => v(same(v(type_name(prop(e, "assumption_note"))), v("string"))),
        ),
        () => call(prop(e, "assumption_note"), "trim", []),
      ),
      () => v(scalar(prop(e, "assumption_note"), "length") <= 2000.0),
    ),
    v("Name the route and document the changed assumptions"),
  ])
  |> ignore
  invoke(need, [
    then_value(
      then_value(
        then_value(
          call(global_value("Array"), "isArray", [prop(e, "path_cells")]),
          () => v(scalar(prop(e, "path_cells"), "length") >= 2.0),
        ),
        () => v(scalar(prop(e, "path_cells"), "length") <= 256.0),
      ),
      () => {
        call(prop(e, "path_cells"), "every", [
          v((cell : V) => {
            then_value(
              then_value(call(global_value("Array"), "isArray", [cell]), () => {
                v(same(prop(cell, "length"), v(2)))
              }),
              () => {
                call(cell, "every", [
                  v((value : V) => {
                    then_value(
                      then_value(
                        call(global_value("Number"), "isSafeInteger", [value]),
                        () => v(number(value) >= 0.0),
                      ),
                      () => v(number(value) <= 1000000.0),
                    )
                  }),
                ])
              },
            )
          }),
        ])
      },
    ),
    v("Route needs 2–256 nonnegative row/column pairs"),
  ])
  |> ignore
  invoke(need, [
    then_value(
      then_value(
        then_value(
          then_value(
            then_value(
              then_value(
                then_value(
                  then_value(
                    call(global_value("Number"), "isFinite", [
                      prop(e, "terrain_available_energy_wh"),
                    ]),
                    () => {
                      v(number(prop(e, "terrain_available_energy_wh")) >= 0.0)
                    },
                  ),
                  () => {
                    v(
                      number(prop(e, "terrain_available_energy_wh")) <=
                      1000000000.0,
                    )
                  },
                ),
                () => {
                  call(global_value("Number"), "isFinite", [
                    prop(e, "commanded_speed_mps"),
                  ])
                },
              ),
              () => v(number(prop(e, "commanded_speed_mps")) > 0.0),
            ),
            () => v(number(prop(e, "commanded_speed_mps")) <= 1000.0),
          ),
          () => call(global_value("Number"), "isSafeInteger", [prop(e, "seed")]),
        ),
        () => v(number(prop(e, "seed")) > 0.0),
      ),
      () => v(number(prop(e, "seed")) <= 2147483647.0),
    ),
    v("Invalid finite energy, speed or deterministic seed"),
  ])
  |> ignore
  invoke(need, [
    then_value(
      then_value(
        then_value(
          call(global_value("Array"), "isArray", [prop(e, "injected_faults")]),
          () => v(scalar(prop(e, "injected_faults"), "length") <= 16.0),
        ),
        () => call(prop(e, "injected_faults"), "every", [component]),
      ),
      () => {
        v(
          same(
            prop(
              make(global_value("Set"), [prop(e, "injected_faults")]),
              "size",
            ),
            prop(prop(e, "injected_faults"), "length"),
          ),
        )
      },
    ),
    v("Fault IDs must be unique safe names, at most 16"),
  ])
  |> ignore
  undef()
}

///|
fn export_draft(draft : V) -> V {
  promise(() => {
    wait(() => validate_draft(draft)) |> ignore
    let draft_json = @host.checked(() => {
      combine(
        call(global_value("JSON"), "stringify", [draft, absent, v(2)]),
        v("\n"),
      )
    })
    let text = combine(
      call(global_value("JSON"), "stringify", [
        obj([
          (
            "contract_id",
            @host.checked(() => {
              call(prop(draft, "contract_id"), "replace", [
                v("mission-draft."),
                v("mission-draft-envelope."),
              ])
            }),
          ),
          (
            "draft_digest",
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_0"), "sha256"), [
                draft_json,
              ])
            }),
          ),
          ("draft_json", draft_json),
        ]),
        absent,
        v(2),
      ]),
      v("\n"),
    )
    @host.checked(() => {
      invoke(need, [
        v(scalar(call(encoder, "encode", [text]), "length") <= 16777216.0),
        v("Draft envelope must be at most 16 MiB; reduce the frozen input set"),
      ])
    })
    |> ignore
    return text
  })
}

///|
fn read_draft(text : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [
        then_value(v(same(v(type_name(text)), v("string"))), () => {
          v(scalar(call(encoder, "encode", [text]), "length") <= 16777216.0)
        }),
        v("Draft envelope must be at most 16 MiB"),
      ])
    })
    |> ignore
    let envelope = @host.checked(() => {
      call(global_value("JSON"), "parse", [text])
    })
    ({
      let arguments : FixedArray[V] = [
        {
          let condition = then_value(
            call(
              sequence([
                v("moonmoon.mission-draft-envelope.v1"),
                v("moonmoon.mission-draft-envelope.v2"),
              ]),
              "includes",
              [prop(envelope, "contract_id")],
            ),
            () => {
              v(same(v(type_name(prop(envelope, "draft_json"))), v("string")))
            },
          )
          if truthy(condition) {
            v(
              same(
                wait(() => {
                  invoke(prop(prop(api_bindings, "dependency_0"), "sha256"), [
                    prop(envelope, "draft_json"),
                  ])
                }),
                prop(envelope, "draft_digest"),
              ),
            )
          } else {
            condition
          }
        },
        v("Draft digest mismatch"),
      ]
      @host.checked(() => invoke(need, arguments))
    })
    |> ignore
    let draft = @host.checked(() => {
      call(global_value("JSON"), "parse", [prop(envelope, "draft_json")])
    })
    @host.checked(() => {
      invoke(need, [
        v(
          same(
            prop(draft, "contract_id"),
            call(prop(envelope, "contract_id"), "replace", [
              v("mission-draft-envelope."),
              v("mission-draft."),
            ]),
          ),
        ),
        v("Draft envelope version mismatch"),
      ])
    })
    |> ignore
    return @host.checked(() => validate_draft(draft))
  })
}

///|
fn bind_mission_authoring(document : V, get_active : V, run_options : V) -> V {
  let mut input_changed : V = undef()
  let by_id = v((name : V) => {
    call(document, "getElementById", [combine(v("study-draft-"), name)])
  })
  if truthy(
      fallback(v(!truthy(invoke(by_id, [v("fork")]))), () => {
        prop(prop(invoke(by_id, [v("fork")]), "dataset"), "bound")
      }),
    ) {
    return undef()
  }
  put(prop(invoke(by_id, [v("fork")]), "dataset"), "bound", v("true")) |> ignore
  let mut draft = absent
  let mut changed = v(false)
  let mut busy = v(false)
  let mut version = v(0)
  let mut frozen_version = v(0)
  let mut selected = v(0)
  let mut variant_inputs = sequence([])
  let status = v((message : V) => {
    put(invoke(by_id, [v("status")]), "textContent", message) |> ignore
    undef()
  })
  let fields = sequence([
    v("id"),
    v("revision"),
    v("route"),
    v("cells"),
    v("energy"),
    v("speed"),
    v("seed"),
    v("faults"),
    v("note"),
  ])
  let edit_fields = sequence([
    v("route"),
    v("cells"),
    v("energy"),
    v("speed"),
    v("seed"),
    v("faults"),
    v("note"),
  ])
  let route_map = invoke(
    prop(prop(api_bindings, "dependency_2"), "bindDraftRouteMap"),
    [
      document,
      obj([
        ("readText", v(() => prop(invoke(by_id, [v("cells")]), "value"))),
        (
          "writeText",
          v((text : V) => {
            put(invoke(by_id, [v("cells")]), "value", text) |> ignore
            invoke(input_changed, [v("cells")]) |> ignore
            undef()
          }),
        ),
      ]),
    ],
  )
  let render_route = v(() => {
    if truthy(v(!truthy(draft))) {
      invoke(route_map, [absent]) |> ignore
      return undef()
    }
    let dossier = call(global_value("JSON"), "parse", [
      prop(
        call(global_value("JSON"), "parse", [
          prop(draft, "parent_envelope_json"),
        ]),
        "dossier_json",
      ),
    ])
    let source = call(prop(dossier, "alternatives"), "find", [
      v((item : V) => {
        v(same(prop(item, "session_id"), prop(draft, "base_session_id")))
      }),
    ])
    let design = call(global_value("JSON"), "parse", [
      prop(
        call(prop(dossier, "sources"), "find", [
          v((item : V) => {
            v(same(prop(item, "artifact_ref"), prop(source, "design_ref")))
          }),
        ]),
        "text",
      ),
    ])
    invoke(route_map, [
      obj([
        (
          "identity",
          if truthy(prop(draft, "variants")) {
            lookup(prop(draft, "variants"), selected)
          } else {
            draft
          },
        ),
        ("dossier", dossier),
        ("design", design),
      ]),
    ])
    |> ignore
    undef()
  })
  input_changed = v((name : V) => {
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
    if truthy(draft) {
      ({
        changed = v(true)
        changed
      })
      |> ignore
      if truthy(v(same(name, v("cells")))) {
        let attempted = wrap_exception(() => {
          put(
            prop(lookup(draft_variants(draft), selected), "edits"),
            "path_cells",
            invoke(
              prop(prop(api_bindings, "dependency_2"), "parseDraftCells"),
              [prop(invoke(by_id, [v("cells")]), "value")],
            ),
          )
          |> ignore
          fallthrough
        })
        match attempted {
          Ok(value) => if !same(value, fallthrough) { return value }
          Err(thrown) => ignore(thrown)
        }
        invoke(render_route, []) |> ignore
      }
      invoke(status, [
        v(
          "Unsaved input draft. Duplicate a variant before adding a retraced return if you want to preserve the outbound alternative. Run this digital mission using the local host, or export frozen inputs",
        ),
      ])
      |> ignore
    }
    undef()
  })
  let values_for = v((e : V) => {
    obj([
      ("route", prop(e, "route_id")),
      (
        "cells",
        call(
          call(prop(e, "path_cells"), "map", [
            v((cell : V) => call(cell, "join", [v(",")])),
          ]),
          "join",
          [v("\n")],
        ),
      ),
      ("energy", prop(e, "terrain_available_energy_wh")),
      ("speed", prop(e, "commanded_speed_mps")),
      ("seed", prop(e, "seed")),
      ("faults", call(prop(e, "injected_faults"), "join", [v("\n")])),
      ("note", prop(e, "assumption_note")),
    ])
  })
  let stash = v(() => {
    if truthy(v(!truthy(draft))) {
      return undef()
    }
    put(
      draft,
      "study_id",
      call(prop(invoke(by_id, [v("id")]), "value"), "trim", []),
    )
    |> ignore
    put(
      draft,
      "revision",
      call(prop(invoke(by_id, [v("revision")]), "value"), "trim", []),
    )
    |> ignore
    put(
      variant_inputs,
      string(selected),
      call(global_value("Object"), "fromEntries", [
        call(edit_fields, "map", [
          v((key : V) => sequence([key, prop(invoke(by_id, [key]), "value")])),
        ]),
      ]),
    )
    |> ignore
    if truthy(prop(draft, "variants")) {
      put(
        lookup(prop(draft, "variants"), selected),
        "variant_id",
        prop(invoke(by_id, [v("variant-id")]), "value"),
      )
      |> ignore
      put(
        lookup(prop(draft, "variants"), selected),
        "name",
        prop(invoke(by_id, [v("variant-name")]), "value"),
      )
      |> ignore
    }
    undef()
  })
  let render = v(() => {
    if truthy(v(!truthy(draft))) {
      return undef()
    }
    let variants = draft_variants(draft)
    let variant = lookup(variants, selected)
    for
      element_12154 in entries(
        call(global_value("Object"), "entries", [
          merge([
            obj([
              ("id", prop(draft, "study_id")),
              ("revision", prop(draft, "revision")),
            ]),
            fallback(lookup(variant_inputs, selected), () => {
              invoke(values_for, [prop(variant, "edits")])
            }),
            obj([]),
          ]),
        ]),
      ) {
      let group_12154 = element_12154
      let key = opt(group_12154, "0")
      let value = opt(group_12154, "1")
      put(
        invoke(by_id, [key]),
        "value",
        invoke(global_value("String"), [value]),
      )
      |> ignore
    }
    if truthy(invoke(by_id, [v("variant")])) {
      let select_value = invoke(by_id, [v("variant")])
      let options = call(variants, "map", [
        v((item : V, index : V) => {
          let option = call(document, "createElement", [v("option")])
          put(option, "value", invoke(global_value("String"), [index]))
          |> ignore
          put(
            option,
            "textContent",
            combine(
              combine(
                combine(prop(item, "name"), v(" (")),
                prop(item, "variant_id"),
              ),
              v(")"),
            ),
          )
          |> ignore
          return option
        }),
      ])
      if truthy(prop(select_value, "replaceChildren")) {
        call(
          select_value,
          "replaceChildren",
          spread([v(call(global_value("Array"), "from", [options]))]).cast(),
        )
        |> ignore
      }
      put(select_value, "value", invoke(global_value("String"), [selected]))
      |> ignore
      put(select_value, "disabled", v(!truthy(prop(draft, "variants"))))
      |> ignore
      put(
        invoke(by_id, [v("variant-id")]),
        "value",
        prop(variant, "variant_id"),
      )
      |> ignore
      put(invoke(by_id, [v("variant-name")]), "value", prop(variant, "name"))
      |> ignore
      put(
        invoke(by_id, [v("variant-id")]),
        "disabled",
        put(
          invoke(by_id, [v("variant-name")]),
          "disabled",
          v(!truthy(prop(draft, "variants"))),
        ),
      )
      |> ignore
      put(
        invoke(by_id, [v("variant-add")]),
        "disabled",
        put(
          invoke(by_id, [v("variant-duplicate")]),
          "disabled",
          fallback(v(!truthy(prop(draft, "variants"))), () => {
            v(scalar(variants, "length") >= 4.0)
          }),
        ),
      )
      |> ignore
      put(
        invoke(by_id, [v("variant-remove")]),
        "disabled",
        fallback(v(!truthy(prop(draft, "variants"))), () => {
          v(scalar(variants, "length") <= 2.0)
        }),
      )
      |> ignore
      put(
        invoke(by_id, [v("variants-status")]),
        "textContent",
        if truthy(prop(draft, "variants")) {
          v(
            string(prop(variants, "length")) +
            " named variants + one reference = " +
            string(combine(prop(variants, "length"), v(1))) +
            " native runs. Each variant keeps independent edits; one frozen batch shares the same source and robot baseline.",
          )
        } else {
          v(
            "Legacy v1 draft: one edited mission and one reference. Reopening and exporting preserves v1.",
          )
        },
      )
      |> ignore
    }
    let parent = call(global_value("JSON"), "parse", [
      prop(
        call(global_value("JSON"), "parse", [
          prop(draft, "parent_envelope_json"),
        ]),
        "dossier_json",
      ),
    ])
    let source = call(prop(parent, "alternatives"), "find", [
      v((item : V) => {
        v(same(prop(item, "session_id"), prop(draft, "base_session_id")))
      }),
    ])
    let design = call(global_value("JSON"), "parse", [
      prop(
        call(prop(parent, "sources"), "find", [
          v((item : V) => {
            v(same(prop(item, "artifact_ref"), prop(source, "design_ref")))
          }),
        ]),
        "text",
      ),
    ])
    put(
      invoke(by_id, [v("baseline")]),
      "textContent",
      v(
        "Parent " +
        string(prop(parent, "study_id")) +
        "/" +
        string(prop(parent, "revision")) +
        ", session " +
        string(prop(draft, "base_session_id")) +
        ". Terrain and constraints stay frozen. Route length " +
        string(prop(prop(prop(design, "constraints"), "route_length_m"), "min")) +
        "–" +
        string(prop(prop(prop(design, "constraints"), "route_length_m"), "max")) +
        " m; speed " +
        string(
          prop(prop(prop(design, "constraints"), "commanded_speed_mps"), "min"),
        ) +
        "–" +
        string(
          prop(prop(prop(design, "constraints"), "commanded_speed_mps"), "max"),
        ) +
        " m/s. Calibrated fault IDs: " +
        string(
          if truthy(prop(draft, "robot_envelope_json")) {
            v("none (new robot)")
          } else {
            fallback(
              call(
                call(
                  prop(
                    prop(prop(design, "environment"), "calibration"),
                    "fault_models",
                  ),
                  "map",
                  [v((item : V) => prop(item, "fault_id"))],
                ),
                "join",
                [v(", ")],
              ),
              () => v("none"),
            )
          },
        ) +
        ". Calibration qualified: " +
        string(
          if truthy(prop(draft, "robot_envelope_json")) {
            v(false)
          } else {
            prop(prop(prop(design, "environment"), "calibration"), "qualified")
          },
        ) +
        ". Energy is an author assumption; it does not change source truth. Unknown faults or unsupported routes are rejected by the native simulator.",
      ),
    )
    |> ignore
    put(
      invoke(by_id, [v("robot-status")]),
      "textContent",
      if truthy(prop(draft, "robot_envelope_json")) {
        v(
          "Imported robot " +
          string(
            prop(
              call(global_value("JSON"), "parse", [
                prop(
                  call(global_value("JSON"), "parse", [
                    prop(draft, "robot_envelope_json"),
                  ]),
                  "package_json",
                ),
              ]),
              "design_id",
            ),
          ) +
          ". New robot baseline: parent results are incomparable. The native runner reruns reference and every variant on this robot and clears prior calibration. Mission power assumptions remain inherited and must be reviewed.",
        )
      } else {
        v("Using the original frozen robot and calibration")
      },
    )
    |> ignore
    invoke(render_route, []) |> ignore
    undef()
  })
  let collect = v(() => {
    invoke(need, [draft, v("Fork a mission or reopen an exported draft first")])
    |> ignore
    invoke(stash, []) |> ignore
    let mut edits = undef()
    edits = v((variant : V, index : V) => {
      let values = fallback(lookup(variant_inputs, index), () => {
        invoke(values_for, [prop(variant, "edits")])
      })
      let number_value = v((key : V) => {
        invoke(need, [
          call(invoke(global_value("String"), [lookup(values, key)]), "trim", []),
          combine(
            combine(combine(v("Enter "), key), v(" for ")),
            prop(variant, "name"),
          ),
        ])
        |> ignore
        return invoke(global_value("Number"), [lookup(values, key)])
      })
      return obj([
        ("route_id", call(prop(values, "route"), "trim", [])),
        (
          "path_cells",
          call(
            call(call(prop(values, "cells"), "trim", []), "split", [v("\n")]),
            "map",
            [
              v((line : V) => {
                let parts = call(line, "split", [v(",")])
                invoke(need, [
                  call(parts, "every", [v((part : V) => call(part, "trim", []))]),
                  v("Each route row needs row,column"),
                ])
                |> ignore
                return call(parts, "map", [global_value("Number")])
              }),
            ],
          ),
        ),
        ("terrain_available_energy_wh", invoke(number_value, [v("energy")])),
        ("commanded_speed_mps", invoke(number_value, [v("speed")])),
        ("seed", invoke(number_value, [v("seed")])),
        (
          "injected_faults",
          call(
            call(call(prop(values, "faults"), "split", [v("\n")]), "map", [
              v((x : V) => call(x, "trim", [])),
            ]),
            "filter",
            [global_value("Boolean")],
          ),
        ),
        ("assumption_note", call(prop(values, "note"), "trim", [])),
      ])
    })
    return merge([
      obj([]),
      draft,
      obj([]),
      if truthy(prop(draft, "variants")) {
        obj([
          (
            "variants",
            call(prop(draft, "variants"), "map", [
              v((variant : V, index : V) => {
                merge([
                  obj([]),
                  variant,
                  obj([("edits", invoke(edits, [variant, index]))]),
                ])
              }),
            ]),
          ),
        ])
      } else {
        obj([
          ("edits", invoke(edits, [lookup(draft_variants(draft), v(0)), v(0)])),
        ])
      },
      obj([]),
    ])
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
                    if truthy(changed) {
                      v(" · Current draft remains open")
                    } else {
                      v("")
                    },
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
  for
    name in entries(
      sequence(
        spread([
          v(call(global_value("Array"), "from", [fields])),
          sequence([v("variant-id")]),
          sequence([v("variant-name")]),
        ]).cast(),
      ),
    ) {
    optional_method(invoke(by_id, [name]), "addEventListener", [
      v("input"),
      v(() => invoke(input_changed, [name])),
    ])
    |> ignore
  }
  optional_method(invoke(by_id, [v("variant")]), "addEventListener", [
    v("change"),
    v(() => {
      if truthy(fallback(v(!truthy(draft)), () => busy)) {
        if truthy(draft) {
          put(
            invoke(by_id, [v("variant")]),
            "value",
            invoke(global_value("String"), [selected]),
          )
          |> ignore
        }
        return undef()
      }
      let next = invoke(global_value("Number"), [
        prop(invoke(by_id, [v("variant")]), "value"),
      ])
      if truthy(
          fallback(
            v(!truthy(call(global_value("Number"), "isInteger", [next]))),
            () => v(!truthy(lookup(draft_variants(draft), next))),
          ),
        ) {
        return undef()
      }
      invoke(stash, []) |> ignore
      ({
        selected = next
        selected
      })
      |> ignore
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
      invoke(render, []) |> ignore
      undef()
    }),
  ])
  |> ignore
  for action in entries(sequence([v("add"), v("duplicate"), v("remove")])) {
    optional_method(
      invoke(by_id, [combine(v("variant-"), action)]),
      "addEventListener",
      [
        v("click"),
        invoke(run, [
          v(() => {
            promise(() => {
              @host.checked(() => {
                invoke(need, [
                  opt(draft, "variants"),
                  v("Variant management is available on a new v2 fork"),
                ])
              })
              |> ignore
              @host.checked(() => invoke(stash, [])) |> ignore
              if truthy(v(same(action, v("remove")))) {
                @host.checked(() => {
                  invoke(need, [
                    v(scalar(prop(draft, "variants"), "length") > 2.0),
                    v("Keep at least two variants"),
                  ])
                })
                |> ignore
                @host.checked(() => {
                  call(prop(draft, "variants"), "splice", [selected, v(1)])
                })
                |> ignore
                @host.checked(() => {
                  call(variant_inputs, "splice", [selected, v(1)])
                })
                |> ignore
                @host.checked(() => {
                  selected = call(global_value("Math"), "min", [
                    selected,
                    v(scalar(prop(draft, "variants"), "length") - 1.0),
                  ])
                  selected
                })
                |> ignore
              } else {
                @host.checked(() => {
                  invoke(need, [
                    v(scalar(prop(draft, "variants"), "length") < 4.0),
                    v("At most four variants per sensitivity study"),
                  ])
                })
                |> ignore
                let mut index = v(1)
                while truthy(
                        call(prop(draft, "variants"), "some", [
                          v((item : V) => {
                            v(
                              same(
                                prop(item, "variant_id"),
                                combine(v("variant-"), index),
                              ),
                            )
                          }),
                        ]),
                      ) {
                  ({
                    let prior = index
                    ({
                      index = combine(index, v(1))
                      index
                    })
                    |> ignore
                    prior
                  })
                  |> ignore
                }
                let stamp = version
                let parent = wait(() => {
                  invoke(
                    prop(prop(api_bindings, "dependency_0"), "readStudy"),
                    [prop(draft, "parent_envelope_json")],
                  )
                })
                @host.checked(() => {
                  invoke(need, [
                    v(same(stamp, version)),
                    v(
                      "Inputs changed while adding a variant; retry without losing your current edits",
                    ),
                  ])
                })
                |> ignore
                let baseline = prop(
                  lookup(
                    prop(
                      fork_mission(
                        parent,
                        prop(draft, "base_session_id"),
                        undef(),
                      ),
                      "variants",
                    ),
                    v(0),
                  ),
                  "edits",
                )
                let current = lookup(prop(draft, "variants"), selected)
                @host.checked(() => {
                  call(prop(draft, "variants"), "push", [
                    obj([
                      ("variant_id", combine(v("variant-"), index)),
                      (
                        "name",
                        if truthy(v(same(action, v("duplicate")))) {
                          combine(
                            call(prop(current, "name"), "slice", [v(0), v(113)]),
                            v(" (copy)"),
                          )
                        } else {
                          combine(v("Variant "), index)
                        },
                      ),
                      (
                        "edits",
                        invoke(clone, [
                          if truthy(v(same(action, v("duplicate")))) {
                            prop(current, "edits")
                          } else {
                            baseline
                          },
                        ]),
                      ),
                    ]),
                  ])
                })
                |> ignore
                @host.checked(() => {
                  put(
                    variant_inputs,
                    string(v(scalar(prop(draft, "variants"), "length") - 1.0)),
                    if truthy(v(same(action, v("duplicate")))) {
                      merge([obj([]), lookup(variant_inputs, selected), obj([])])
                    } else {
                      undef()
                    },
                  )
                })
                |> ignore
                @host.checked(() => {
                  selected = v(scalar(prop(draft, "variants"), "length") - 1.0)
                  selected
                })
                |> ignore
              }
              @host.checked(() => {
                changed = v(true)
                changed
              })
              |> ignore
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
              @host.checked(() => invoke(render, [])) |> ignore
              @host.checked(() => {
                invoke(status, [
                  combine(
                    combine(v("Variant "), action),
                    v(
                      " applied. All other variant edits are preserved; export or run the complete batch",
                    ),
                  ),
                ])
              })
              |> ignore
              undef()
            })
          }),
        ]),
      ],
    )
    |> ignore
  }
  call(invoke(by_id, [v("fork")]), "addEventListener", [
    v("click"),
    invoke(run, [
      v(() => {
        promise(() => {
          @host.checked(() => {
            invoke(need, [
              v(!truthy(changed)),
              v(
                "Export this draft or explicitly discard it before starting another",
              ),
            ])
          })
          |> ignore
          let active = @host.checked(() => invoke(get_active, []))
          @host.checked(() => {
            invoke(need, [active, v("Import or reopen a study first")])
          })
          |> ignore
          @host.checked(() => {
            draft = fork_mission(
              active,
              call(
                prop(invoke(by_id, [v("parent-session")]), "value"),
                "trim",
                [],
              ),
              undef(),
            )
            draft
          })
          |> ignore
          @host.checked(() => {
            selected = v(0)
            selected
          })
          |> ignore
          @host.checked(() => {
            variant_inputs = sequence([])
            variant_inputs
          })
          |> ignore
          @host.checked(() => {
            changed = v(true)
            changed
          })
          |> ignore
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
          @host.checked(() => invoke(render, [])) |> ignore
          @host.checked(() => {
            invoke(status, [
              v(
                "Fork opened. Original dossier and review are unchanged. Edit supported inputs, describe assumptions, then run or export",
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
  call(invoke(by_id, [v("discard")]), "addEventListener", [
    v("click"),
    v(() => {
      if truthy(busy) {
        return undef()
      }
      ({
        draft = absent
        draft
      })
      |> ignore
      ({
        selected = v(0)
        selected
      })
      |> ignore
      ({
        variant_inputs = sequence([])
        variant_inputs
      })
      |> ignore
      ({
        changed = v(false)
        changed
      })
      |> ignore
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
      call(fields, "forEach", [
        v((key : V) => {
          put(invoke(by_id, [key]), "value", v("")) |> ignore
          undef()
        }),
      ])
      |> ignore
      for
        key in entries(
          sequence([v("variant-id"), v("variant-name"), v("variant")]),
        ) {
        if truthy(invoke(by_id, [key])) {
          put(invoke(by_id, [key]), "value", v("")) |> ignore
        }
      }
      if truthy(invoke(by_id, [v("variants-status")])) {
        put(invoke(by_id, [v("variants-status")]), "textContent", v(""))
        |> ignore
      }
      put(invoke(by_id, [v("baseline")]), "textContent", v("")) |> ignore
      put(invoke(by_id, [v("robot-status")]), "textContent", v("")) |> ignore
      invoke(render_route, []) |> ignore
      invoke(status, [
        v(
          "Discarded the input draft; original study and review remain available",
        ),
      ])
      |> ignore
      undef()
    }),
  ])
  |> ignore
  call(invoke(by_id, [v("file")]), "addEventListener", [
    v("change"),
    invoke(run, [
      v(() => {
        promise(() => {
          @host.checked(() => {
            invoke(need, [
              v(!truthy(changed)),
              v("Export or discard current draft before reopening another"),
            ])
          })
          |> ignore
          let file = @host.checked(() => {
            optional_lookup(prop(invoke(by_id, [v("file")]), "files"), v(0))
          })
          @host.checked(() => {
            invoke(need, [
              then_value(file, () => v(number(prop(file, "size")) <= 16777216.0)),
              v("Choose a draft JSON file up to 16 MiB"),
            ])
          })
          |> ignore
          let stamp = version
          let loaded = {
            let pending_item = read_draft(wait(() => call(file, "text", [])))
            wait(() => pending_item)
          }
          @host.checked(() => {
            invoke(need, [
              then_value(v(same(stamp, version)), () => v(!truthy(changed))),
              v("Draft changed during reopen; retry after exporting"),
            ])
          })
          |> ignore
          @host.checked(() => {
            draft = prop(loaded, "draft")
            draft
          })
          |> ignore
          @host.checked(() => {
            selected = v(0)
            selected
          })
          |> ignore
          @host.checked(() => {
            variant_inputs = sequence([])
            variant_inputs
          })
          |> ignore
          @host.checked(() => {
            changed = v(false)
            changed
          })
          |> ignore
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
          @host.checked(() => invoke(render, [])) |> ignore
          @host.checked(() => {
            invoke(status, [
              v(
                "Reopened exact frozen inputs. This is still an unrun draft; no review is inherited",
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
  call(invoke(by_id, [v("robot")]), "addEventListener", [
    v("change"),
    invoke(run, [
      v(() => {
        promise(() => {
          @host.checked(() => invoke(need, [draft, v("Fork a mission first")]))
          |> ignore
          let stamp = version
          let file = @host.checked(() => {
            optional_lookup(prop(invoke(by_id, [v("robot")]), "files"), v(0))
          })
          @host.checked(() => {
            invoke(need, [
              then_value(file, () => v(number(prop(file, "size")) <= 8388608.0)),
              v("Choose a MoonRobo robot-input JSON up to 8 MiB"),
            ])
          })
          |> ignore
          let robot = {
            let pending_item = read_robot_input(
              wait(() => call(file, "text", [])),
            )
            wait(() => pending_item)
          }
          @host.checked(() => {
            invoke(need, [
              v(same(stamp, version)),
              v("Inputs changed during robot import; retry"),
            ])
          })
          |> ignore
          @host.checked(() => {
            draft = merge([
              obj([]),
              invoke(collect, []),
              obj([("robot_envelope_json", prop(robot, "text"))]),
            ])
            draft
          })
          |> ignore
          @host.checked(() => {
            changed = v(true)
            changed
          })
          |> ignore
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
          @host.checked(() => invoke(render, [])) |> ignore
          @host.checked(() => {
            invoke(status, [
              v(
                "Robot input adopted for every run in the comparable batch. Original study and review are preserved",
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
  call(invoke(by_id, [v("original-robot")]), "addEventListener", [
    v("click"),
    invoke(run, [
      v(() => {
        promise(() => {
          @host.checked(() => {
            draft = merge([
              obj([]),
              invoke(collect, []),
              obj([("robot_envelope_json", v(""))]),
            ])
            draft
          })
          |> ignore
          @host.checked(() => {
            changed = v(true)
            changed
          })
          |> ignore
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
          @host.checked(() => invoke(render, [])) |> ignore
          @host.checked(() => {
            invoke(status, [v("Original robot baseline restored in this draft")])
          })
          |> ignore
          undef()
        })
      }),
    ]),
  ])
  |> ignore
  call(invoke(by_id, [v("export")]), "addEventListener", [
    v("click"),
    invoke(run, [
      v(() => {
        promise(() => {
          let stamp = version
          let candidate = @host.checked(() => invoke(collect, []))
          let text = wait(() => export_draft(candidate))
          @host.checked(() => {
            invoke(need, [
              v(same(stamp, version)),
              v(
                "Inputs changed during export; export again to freeze the latest inputs",
              ),
            ])
          })
          |> ignore
          let filename = v(
            string(prop(candidate, "study_id")) +
            "-" +
            string(prop(candidate, "revision")) +
            "-draft.json",
          )
          let url = @host.checked(() => {
            call(global_value("URL"), "createObjectURL", [
              make(global_value("Blob"), [
                sequence([text]),
                obj([("type", v("application/json"))]),
              ]),
            ])
          })
          let link = @host.checked(() => {
            call(document, "createElement", [v("a")])
          })
          @host.checked(() => put(link, "href", url)) |> ignore
          @host.checked(() => put(link, "download", filename)) |> ignore
          @host.checked(() => call(link, "click", [])) |> ignore
          @host.checked(() => {
            call(global_value("URL"), "revokeObjectURL", [url])
          })
          |> ignore
          @host.checked(() => {
            draft = candidate
            draft
          })
          |> ignore
          @host.checked(() => {
            changed = v(false)
            changed
          })
          |> ignore
          @host.checked(() => {
            put(
              invoke(by_id, [v("command")]),
              "textContent",
              v(
                "Optional offline command from the MoonMoon repository:\nmoon run --target native cmd/mission_study -- run-draft \"" +
                string(filename) +
                "\" \"./" +
                string(prop(candidate, "study_id")) +
                "-" +
                string(prop(candidate, "revision")) +
                "-run\"\nThe output directory must be new. The Run digital mission controls instead use the supported local host and import its actual returned dossier automatically.",
              ),
            )
          })
          |> ignore
          @host.checked(() => {
            invoke(status, [
              v(
                "Prepared frozen runnable inputs download. No simulation has run yet. Reopen this file to edit later; run the command below for real results",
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
  if truthy(run_options) {
    invoke(prop(prop(api_bindings, "dependency_1"), "bindMissionRun"), [
      document,
      merge([
        obj([]),
        run_options,
        obj([
          (
            "context",
            v(() => {
              sequence([
                version,
                fallback(
                  opt(opt(invoke(get_active, []), "envelope"), "dossier_digest"),
                  () => v(""),
                ),
                call(run_options, "context", []),
              ])
            }),
          ),
          (
            "freeze",
            v(() => {
              promise(() => {
                let stamp = version
                let candidate = @host.checked(() => invoke(collect, []))
                let text = wait(() => export_draft(candidate))
                @host.checked(() => {
                  invoke(need, [
                    v(same(stamp, version)),
                    v("Inputs changed while freezing the run; try again"),
                  ])
                })
                |> ignore
                @host.checked(() => {
                  frozen_version = stamp
                  frozen_version
                })
                |> ignore
                return text
              })
            }),
          ),
          (
            "submitted",
            v((text : V) => {
              promise(() => {
                let loaded = wait(() => read_draft(text))
                if truthy(v(!same(version, frozen_version))) {
                  @host.checked(() => {
                    invoke(status, [
                      v(
                        "Earlier frozen inputs were accepted by the host. Your newer draft edits remain unsaved",
                      ),
                    ])
                  })
                  |> ignore
                  return undef()
                }
                @host.checked(() => {
                  draft = prop(loaded, "draft")
                  draft
                })
                |> ignore
                @host.checked(() => {
                  changed = v(false)
                  changed
                })
                |> ignore
                @host.checked(() => {
                  invoke(status, [
                    v(
                      "Exact run inputs retained on the local host; later edits require another revision",
                    ),
                  ])
                })
                |> ignore
                undef()
              })
            }),
          ),
          (
            "restore",
            v((text : V) => {
              promise(() => {
                @host.checked(() => {
                  invoke(need, [
                    then_value(v(!truthy(changed)), () => v(!truthy(busy))),
                    v(
                      "Export or discard current input edits before restoring retained inputs",
                    ),
                  ])
                })
                |> ignore
                let stamp = version
                let loaded = wait(() => read_draft(text))
                @host.checked(() => {
                  invoke(need, [
                    then_value(v(same(stamp, version)), () => {
                      v(!truthy(changed))
                    }),
                    v("Draft changed during restore; current edits were kept"),
                  ])
                })
                |> ignore
                @host.checked(() => {
                  draft = prop(loaded, "draft")
                  draft
                })
                |> ignore
                @host.checked(() => {
                  selected = v(0)
                  selected
                })
                |> ignore
                @host.checked(() => {
                  variant_inputs = sequence([])
                  variant_inputs
                })
                |> ignore
                @host.checked(() => {
                  changed = v(false)
                  changed
                })
                |> ignore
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
                @host.checked(() => invoke(render, [])) |> ignore
                @host.checked(() => {
                  invoke(status, [
                    v(
                      "Reopened exact host-retained inputs. Use a new revision for changed inputs",
                    ),
                  ])
                })
                |> ignore
                undef()
              })
            }),
          ),
        ]),
      ]),
    ])
    |> ignore
  }
  undef()
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  obj([
    ("readRobotInput", v(read_robot_input)),
    ("draftVariants", v(draft_variants)),
    ("forkMission", v(fork_mission)),
    ("validateDraft", v(validate_draft)),
    ("exportDraft", v(export_draft)),
    ("readDraft", v(read_draft)),
    ("bindMissionAuthoring", v(bind_mission_authoring)),
  ])
}
