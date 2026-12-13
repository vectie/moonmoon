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
let need : V = v((ok : V, message : V) => {
  if truthy(v(!truthy(ok))) {
    return throw_value(make(global_value("Error"), [message]))
  }
  undef()
})

///|
let local_ref : V = v((value : V) => {
  then_value(
    then_value(
      then_value(
        then_value(v(same(v(type_name(value)), v("string"))), () => {
          v(scalar(value, "length") > 0.0)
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
let digest : V = v((value : V) => {
  then_value(v(same(v(type_name(value)), v("string"))), () => {
    call(
      make(global_value("RegExp"), [v("^sha256:[a-f0-9]{64}$"), v("")]),
      "test",
      [value],
    )
  })
})

///|
let stable : V = v((value : V) => {
  call(global_value("JSON"), "stringify", [
    value,
    v((_key : V, item : V) => {
      return if truthy(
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
            [v((name : V) => sequence([name, lookup(item, name)]))],
          ),
        ])
      } else {
        item
      }
    }),
  ])
})

///|
fn sha256(text : V) -> V {
  promise(() => {
    return combine(
      v("sha256:"),
      call(
        call(
          sequence(
            spread([
              v(
                call(global_value("Array"), "from", [
                  make(global_value("Uint8Array"), [
                    wait(() => {
                      call(
                        prop(
                          prop(global_value("globalThis"), "crypto"),
                          "subtle",
                        ),
                        "digest",
                        [v("SHA-256"), call(encoder, "encode", [text])],
                      )
                    }),
                  ]),
                ]),
              ),
            ]).cast(),
          ),
          "map",
          [
            v((byte : V) => {
              call(call(byte, "toString", [v(16)]), "padStart", [v(2), v("0")])
            }),
          ],
        ),
        "join",
        [v("")],
      ),
    )
  })
}

///|
fn read_study(text : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [
        then_value(v(same(v(type_name(text)), v("string"))), () => {
          v(scalar(call(encoder, "encode", [text]), "length") <= 8388608.0)
        }),
        v("Dossier must be at most 8 MiB"),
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
              prop(envelope, "contract_id"),
              v("moonmoon.mission-study-envelope.v1"),
            ),
          ),
          () => {
            v(same(v(type_name(prop(envelope, "dossier_json"))), v("string")))
          },
        ),
        v("Unsupported dossier envelope"),
      ])
    })
    |> ignore
    ({
      let arguments : FixedArray[V] = [
        v(
          same(
            wait(() => sha256(prop(envelope, "dossier_json"))),
            prop(envelope, "dossier_digest"),
          ),
        ),
        v("Dossier digest changed"),
      ]
      @host.checked(() => invoke(need, arguments))
    })
    |> ignore
    let dossier = @host.checked(() => {
      call(global_value("JSON"), "parse", [prop(envelope, "dossier_json")])
    })
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(
            v(
              same(prop(dossier, "contract_id"), v("moonmoon.mission-study.v1")),
            ),
            () => invoke(component, [prop(dossier, "study_id")]),
          ),
          () => invoke(component, [prop(dossier, "revision")]),
        ),
        v("Unsupported study identity"),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        fallback(v(same(prop(dossier, "parent_digest"), v(""))), () => {
          invoke(digest, [prop(dossier, "parent_digest")])
        }),
        v("Invalid parent revision digest"),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        then_value(v(same(prop(dossier, "physical_readiness"), v(false))), () => {
          v(same(prop(dossier, "review_required"), v(true)))
        }),
        v("Dossier must remain digital-only and reviewable"),
      ])
    })
    |> ignore
    let site = prop(dossier, "site")
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(
            then_value(site, () => {
              call(
                sequence([
                  v("site_id"),
                  v("revision"),
                  v("frame"),
                  v("coverage"),
                  v("uncertainty"),
                ]),
                "every",
                [
                  v((key : V) => {
                    then_value(
                      v(same(v(type_name(lookup(site, key))), v("string"))),
                      () => call(lookup(site, key), "trim", []),
                    )
                  }),
                ],
              )
            }),
            () => v(same(prop(site, "distance_unit"), v("m"))),
          ),
          () => v(same(prop(site, "elevation_unit"), v("m"))),
        ),
        v("Site metadata or units are missing"),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(
            then_value(
              then_value(
                call(global_value("Array"), "isArray", [
                  prop(dossier, "sources"),
                ]),
                () => v(scalar(prop(dossier, "sources"), "length") <= 64.0),
              ),
              () => {
                call(global_value("Array"), "isArray", [
                  prop(dossier, "alternatives"),
                ])
              },
            ),
            () => v(scalar(prop(dossier, "alternatives"), "length") >= 2.0),
          ),
          () => v(scalar(prop(dossier, "alternatives"), "length") <= 8.0),
        ),
        v("Use 2–8 alternatives and at most 64 frozen sources"),
      ])
    })
    |> ignore
    let sources = @host.checked(() => make(global_value("Map"), []))
    let mut size = v(0)
    for source in entries(prop(dossier, "sources")) {
      @host.checked(() => {
        invoke(need, [
          then_value(
            then_value(invoke(local_ref, [prop(source, "artifact_ref")]), () => {
              v(!truthy(call(sources, "has", [prop(source, "artifact_ref")])))
            }),
            () => v(same(v(type_name(prop(source, "text"))), v("string"))),
          ),
          v("Invalid or repeated local source"),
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
      @host.checked(() => {
        invoke(need, [
          then_value(v(number(bytes) <= 1048576.0), () => {
            v(number(size) <= 4194304.0)
          }),
          v("Frozen sources exceed the 1 MiB/file or 4 MiB/study limit"),
        ])
      })
      |> ignore
      ({
        let arguments : FixedArray[V] = [
          v(
            same(
              wait(() => sha256(prop(source, "text"))),
              prop(source, "digest"),
            ),
          ),
          combine(
            v("Frozen source digest changed: "),
            prop(source, "artifact_ref"),
          ),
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
        combine(v("Missing frozen source: "), ref_value),
      ])
      |> ignore
      return call(sources, "get", [ref_value])
    })
    let mut parse = undef()
    parse = v((ref_value : V) => {
      call(global_value("JSON"), "parse", [
        prop(invoke(source, [ref_value]), "text"),
      ])
    })
    for alternative in entries(prop(dossier, "alternatives")) {
      ({
        let arguments : FixedArray[V] = [
          {
            let condition = v(
              same(
                v(type_name(prop(alternative, "baseline_json"))),
                v("string"),
              ),
            )
            if truthy(condition) {
              v(
                same(
                  wait(() => sha256(prop(alternative, "baseline_json"))),
                  prop(alternative, "baseline_digest"),
                ),
              )
            } else {
              condition
            }
          },
          v("Common baseline digest changed"),
        ]
        @host.checked(() => invoke(need, arguments))
      })
      |> ignore
    }
    let sessions = @host.checked(() => make(global_value("Set"), []))
    let mut baseline = undef()
    let alternatives = @host.checked(() => {
      call(prop(dossier, "alternatives"), "map", [
        v((item : V) => {
          invoke(need, [
            then_value(invoke(component, [prop(item, "session_id")]), () => {
              v(!truthy(call(sessions, "has", [prop(item, "session_id")])))
            }),
            v("Invalid or duplicate session"),
          ])
          |> ignore
          call(sessions, "add", [prop(item, "session_id")]) |> ignore
          let design = invoke(parse, [prop(item, "design_ref")])
          let result_value = invoke(parse, [prop(item, "result_ref")])
          let provenance = invoke(parse, [prop(item, "provenance_ref")])
          let replay = invoke(parse, [prop(item, "replay_ref")])
          let evaluation = invoke(parse, [prop(item, "evaluation_ref")])
          invoke(need, [
            then_value(
              then_value(
                then_value(
                  then_value(
                    then_value(
                      v(
                        same(
                          prop(design, "contract_id"),
                          v("moonsuite.robot-design.v1"),
                        ),
                      ),
                      () => {
                        v(
                          same(
                            prop(result_value, "contract_id"),
                            v("moonmoon.robot-mission-result.v1"),
                          ),
                        )
                      },
                    ),
                    () => {
                      v(
                        same(prop(result_value, "authority"), v("digital-only")),
                      )
                    },
                  ),
                  () => {
                    v(same(prop(result_value, "physical_readiness"), v(false)))
                  },
                ),
                () => {
                  v(
                    same(
                      prop(prop(design, "mission"), "authority"),
                      v("digital-only"),
                    ),
                  )
                },
              ),
              () => {
                v(
                  same(
                    prop(
                      prop(design, "robot_artifact"),
                      "physical_transport_enabled",
                    ),
                    v(false),
                  ),
                )
              },
            ),
            v("Unsupported or non-digital simulation"),
          ])
          |> ignore
          invoke(need, [
            then_value(
              then_value(
                then_value(
                  then_value(
                    then_value(
                      then_value(
                        v(
                          same(
                            prop(result_value, "design_id"),
                            prop(design, "design_id"),
                          ),
                        ),
                        () => {
                          v(
                            same(
                              prop(result_value, "revision"),
                              prop(design, "revision"),
                            ),
                          )
                        },
                      ),
                      () => {
                        v(
                          same(
                            prop(result_value, "robot_id"),
                            prop(prop(design, "robot_artifact"), "robot_id"),
                          ),
                        )
                      },
                    ),
                    () => {
                      v(
                        same(
                          prop(result_value, "robot_revision"),
                          prop(prop(design, "robot_artifact"), "robot_revision"),
                        ),
                      )
                    },
                  ),
                  () => {
                    v(
                      same(
                        prop(result_value, "route_id"),
                        prop(prop(design, "mission"), "route_id"),
                      ),
                    )
                  },
                ),
                () => {
                  v(
                    same(
                      prop(result_value, "scenario_id"),
                      prop(prop(design, "scenario"), "scenario_id"),
                    ),
                  )
                },
              ),
              () => {
                v(
                  same(
                    prop(result_value, "seed"),
                    prop(prop(design, "scenario"), "seed"),
                  ),
                )
              },
            ),
            v("Design/result identity mismatch"),
          ])
          |> ignore
          invoke(need, [
            then_value(
              then_value(
                then_value(
                  then_value(
                    then_value(
                      call(global_value("Number"), "isSafeInteger", [
                        prop(result_value, "seed"),
                      ]),
                      () => {
                        v(
                          same(
                            prop(result_value, "terrain_source_path"),
                            prop(
                              prop(design, "environment"),
                              "terrain_source_path",
                            ),
                          ),
                        )
                      },
                    ),
                    () => {
                      v(
                        same(
                          prop(result_value, "whole_grid_status"),
                          prop(prop(design, "environment"), "whole_grid_status"),
                        ),
                      )
                    },
                  ),
                  () => {
                    v(
                      same(
                        prop(result_value, "whole_grid_max_neighbor_grade_deg"),
                        prop(
                          prop(design, "environment"),
                          "whole_grid_max_neighbor_grade_deg",
                        ),
                      ),
                    )
                  },
                ),
                () => {
                  v(
                    same(
                      prop(result_value, "scenario_kind"),
                      prop(prop(design, "scenario"), "scenario_kind"),
                    ),
                  )
                },
              ),
              () => {
                v(
                  same(
                    invoke(stable, [prop(result_value, "injected_faults")]),
                    invoke(stable, [
                      prop(prop(design, "scenario"), "injected_faults"),
                    ]),
                  ),
                )
              },
            ),
            v("Result terrain, grid or scenario binding mismatch"),
          ])
          |> ignore
          let terrain = invoke(source, [
            prop(prop(design, "environment"), "terrain_source_path"),
          ])
          let integration = invoke(source, [
            prop(provenance, "moonrobo_integration_receipt_ref"),
          ])
          invoke(need, [
            then_value(
              then_value(
                then_value(
                  then_value(
                    then_value(
                      v(
                        same(
                          prop(provenance, "contract_id"),
                          v("moonmoon.mission-provenance.v1"),
                        ),
                      ),
                      () => {
                        v(
                          same(
                            prop(provenance, "session_id"),
                            prop(item, "session_id"),
                          ),
                        )
                      },
                    ),
                    () => {
                      v(
                        same(
                          prop(provenance, "mission_design_ref"),
                          prop(item, "design_ref"),
                        ),
                      )
                    },
                  ),
                  () => {
                    v(
                      same(
                        prop(provenance, "result_ref"),
                        prop(item, "result_ref"),
                      ),
                    )
                  },
                ),
                () => {
                  v(
                    same(
                      prop(provenance, "replay_receipt_ref"),
                      prop(item, "replay_ref"),
                    ),
                  )
                },
              ),
              () => {
                v(
                  same(
                    prop(provenance, "terrain_ref"),
                    prop(terrain, "artifact_ref"),
                  ),
                )
              },
            ),
            v("Provenance identity mismatch"),
          ])
          |> ignore
          invoke(need, [
            v(
              same(
                invoke(stable, [
                  call(prop(provenance, "source_digests"), "slice", [v(0), v(4)]),
                ]),
                invoke(stable, [
                  sequence([
                    prop(integration, "digest"),
                    prop(invoke(source, [prop(item, "design_ref")]), "digest"),
                    prop(terrain, "digest"),
                    prop(invoke(source, [prop(item, "result_ref")]), "digest"),
                  ]),
                ]),
              ),
            ),
            v("Source provenance digest mismatch"),
          ])
          |> ignore
          for ref_value in entries(prop(provenance, "source_refs")) {
            invoke(source, [ref_value]) |> ignore
          }
          for entry in entries(prop(provenance, "dataset_evidence")) {
            invoke(need, [
              v(
                same(
                  prop(invoke(source, [prop(entry, "evidence_ref")]), "digest"),
                  prop(entry, "digest"),
                ),
              ),
              v("Dataset digest changed"),
            ])
            |> ignore
          }
          let binding = prop(design, "robot_artifact")
          let integration_receipt = call(global_value("JSON"), "parse", [
            prop(integration, "text"),
          ])
          let output = prop(integration_receipt, "output")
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
                                      prop(integration_receipt, "contract_id"),
                                      v(
                                        "moonrobo.digital-model-integration-receipt.v1",
                                      ),
                                    ),
                                  ),
                                  () => {
                                    v(
                                      same(
                                        prop(integration_receipt, "adapter_id"),
                                        v("moonrobo-local-v1"),
                                      ),
                                    )
                                  },
                                ),
                                () => {
                                  v(
                                    same(
                                      prop(integration_receipt, "operation_id"),
                                      v("robot.integrate-digital-model"),
                                    ),
                                  )
                                },
                              ),
                              () => {
                                v(
                                  same(
                                    prop(integration_receipt, "status"),
                                    v("succeeded"),
                                  ),
                                )
                              },
                            ),
                            () => {
                              v(
                                same(
                                  prop(
                                    integration_receipt, "physical_execution_performed",
                                  ),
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
                      prop(integration_receipt, "evidence_refs"),
                    ])
                  },
                ),
                () => {
                  call(prop(integration_receipt, "evidence_refs"), "includes", [
                    prop(output, "model_ref"),
                  ])
                },
              ),
              () => {
                call(prop(integration_receipt, "evidence_refs"), "includes", [
                  prop(output, "validation_receipt_ref"),
                ])
              },
            ),
            v(
              "MoonRobo integration receipt is incompatible, refused or mismatched",
            ),
          ])
          |> ignore
          if truthy(
              prop(
                prop(prop(design, "environment"), "calibration"),
                "qualified",
              ),
            ) {
            invoke(source, [
              prop(
                prop(prop(design, "environment"), "calibration"),
                "authoritative_source",
              ),
            ])
            |> ignore
          }
          for
            element_7540 in entries(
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
            let group_7540 = element_7540
            let path = opt(group_7540, "0")
            let hash = opt(group_7540, "1")
            invoke(need, [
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
              ),
              v("Robot artifact digest mismatch"),
            ])
            |> ignore
          }
          let bridge = invoke(parse, [
            combine(
              combine(prop(binding, "artifact_root"), v("/")),
              prop(binding, "bridge_config_path"),
            ),
          ])
          invoke(need, [
            then_value(
              then_value(v(same(prop(bridge, "mode"), v("simulation-only"))), () => {
                v(same(prop(bridge, "physical_transport_enabled"), v(false)))
              }),
              () => {
                v(same(prop(bridge, "design_id"), prop(binding, "robot_id")))
              },
            ),
            v("Robot bridge is not simulation-only"),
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
                            then_value(
                              then_value(
                                then_value(
                                  v(
                                    same(
                                      prop(replay, "contract_id"),
                                      v("moonmoon.mission-replay-receipt.v1"),
                                    ),
                                  ),
                                  () => {
                                    v(
                                      same(
                                        prop(replay, "session_id"),
                                        prop(item, "session_id"),
                                      ),
                                    )
                                  },
                                ),
                                () => {
                                  v(
                                    same(
                                      prop(replay, "design_id"),
                                      prop(design, "design_id"),
                                    ),
                                  )
                                },
                              ),
                              () => {
                                v(
                                  same(
                                    prop(replay, "scenario_id"),
                                    prop(
                                      prop(design, "scenario"),
                                      "scenario_id",
                                    ),
                                  ),
                                )
                              },
                            ),
                            () => {
                              v(
                                same(
                                  prop(replay, "seed"),
                                  prop(prop(design, "scenario"), "seed"),
                                ),
                              )
                            },
                          ),
                          () => {
                            v(same(prop(replay, "byte_equivalent"), v(true)))
                          },
                        ),
                        () => {
                          v(
                            number(prop(replay, "completed_replays")) >=
                            number(
                              call(global_value("Math"), "max", [
                                v(2),
                                prop(replay, "required_replays"),
                              ]),
                            ),
                          )
                        },
                      ),
                      () => {
                        v(
                          same(
                            prop(replay, "first_result_ref"),
                            prop(item, "result_ref"),
                          ),
                        )
                      },
                    ),
                    () => {
                      v(
                        same(
                          prop(replay, "first_result_digest"),
                          prop(
                            invoke(source, [prop(item, "result_ref")]),
                            "digest",
                          ),
                        ),
                      )
                    },
                  ),
                  () => {
                    v(
                      same(
                        prop(replay, "replay_result_digest"),
                        prop(item, "result_digest"),
                      ),
                    )
                  },
                ),
                () => {
                  v(
                    same(
                      prop(
                        invoke(source, [prop(replay, "replay_result_ref")]),
                        "text",
                      ),
                      prop(invoke(source, [prop(item, "result_ref")]), "text"),
                    ),
                  )
                },
              ),
              () => {
                v(
                  same(
                    prop(item, "result_digest"),
                    prop(invoke(source, [prop(item, "result_ref")]), "digest"),
                  ),
                )
              },
            ),
            v("Replay receipt is incomplete or changed"),
          ])
          |> ignore
          invoke(need, [
            then_value(
              then_value(
                then_value(
                  call(global_value("Number"), "isSafeInteger", [
                    prop(replay, "required_replays"),
                  ]),
                  () => {
                    call(global_value("Number"), "isSafeInteger", [
                      prop(replay, "completed_replays"),
                    ])
                  },
                ),
                () => {
                  v(
                    same(
                      prop(replay, "required_replays"),
                      prop(result_value, "replay_count"),
                    ),
                  )
                },
              ),
              () => {
                v(
                  same(
                    prop(replay, "required_replays"),
                    prop(
                      prop(prop(design, "verification_criteria"), "replay"),
                      "required_runs",
                    ),
                  ),
                )
              },
            ),
            v("Replay count does not match the frozen design"),
          ])
          |> ignore
          invoke(need, [
            then_value(
              then_value(
                then_value(
                  v(
                    same(
                      prop(evaluation, "contract_id"),
                      v("moonmoon.mission-evaluation-report.v1"),
                    ),
                  ),
                  () => {
                    v(
                      same(
                        prop(evaluation, "session_id"),
                        prop(item, "session_id"),
                      ),
                    )
                  },
                ),
                () => v(same(prop(evaluation, "physical_readiness"), v(false))),
              ),
              () => v(same(prop(evaluation, "review_required"), v(true))),
            ),
            v("Evaluation is not digital review evidence"),
          ])
          |> ignore
          let dataset_coverage = if truthy(
              v(!truthy(prop(prop(provenance, "dataset_evidence"), "length"))),
            ) {
            v("conditional-not-declared")
          } else if truthy(
              call(prop(provenance, "dataset_evidence"), "every", [
                v((entry : V) => {
                  then_value(
                    then_value(
                      then_value(
                        then_value(
                          then_value(
                            then_value(
                              invoke(local_ref, [prop(entry, "evidence_ref")]),
                              () => {
                                v(
                                  same(
                                    v(type_name(prop(entry, "dataset_id"))),
                                    v("string"),
                                  ),
                                )
                              },
                            ),
                            () => call(prop(entry, "dataset_id"), "trim", []),
                          ),
                          () => {
                            v(
                              same(
                                v(type_name(prop(entry, "license_class"))),
                                v("string"),
                              ),
                            )
                          },
                        ),
                        () => call(prop(entry, "license_class"), "trim", []),
                      ),
                      () => v(same(prop(entry, "status"), v("available"))),
                    ),
                    () => invoke(digest, [prop(entry, "digest")]),
                  )
                }),
              ]),
            ) {
            v("declared-available")
          } else {
            v("conditional-incomplete")
          }
          let route_coverage = if truthy(
              v(same(prop(result_value, "whole_grid_status"), v("verified"))),
            ) {
            v("enumerated-path-with-declared-grid-verification")
          } else {
            v("enumerated-path-only")
          }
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
                                  then_value(
                                    then_value(
                                      v(
                                        same(
                                          prop(evaluation, "design_id"),
                                          prop(result_value, "design_id"),
                                        ),
                                      ),
                                      () => {
                                        v(
                                          same(
                                            prop(evaluation, "revision"),
                                            prop(result_value, "revision"),
                                          ),
                                        )
                                      },
                                    ),
                                    () => {
                                      v(
                                        same(
                                          prop(evaluation, "scenario_id"),
                                          prop(result_value, "scenario_id"),
                                        ),
                                      )
                                    },
                                  ),
                                  () => {
                                    v(
                                      same(
                                        prop(evaluation, "seed"),
                                        prop(result_value, "seed"),
                                      ),
                                    )
                                  },
                                ),
                                () => {
                                  v(
                                    same(
                                      prop(evaluation, "decision"),
                                      prop(result_value, "result"),
                                    ),
                                  )
                                },
                              ),
                              () => {
                                v(
                                  same(
                                    prop(evaluation, "result_claim"),
                                    prop(result_value, "evidence_claim"),
                                  ),
                                )
                              },
                            ),
                            () => {
                              v(
                                same(
                                  prop(evaluation, "result_ref"),
                                  prop(item, "result_ref"),
                                ),
                              )
                            },
                          ),
                          () => {
                            v(
                              same(
                                prop(evaluation, "provenance_ref"),
                                prop(item, "provenance_ref"),
                              ),
                            )
                          },
                        ),
                        () => {
                          v(
                            same(
                              prop(evaluation, "replay_receipt_ref"),
                              prop(item, "replay_ref"),
                            ),
                          )
                        },
                      ),
                      () => {
                        v(same(prop(evaluation, "replay_verified"), v(true)))
                      },
                    ),
                    () => {
                      v(
                        same(
                          invoke(stable, [prop(evaluation, "blockers")]),
                          invoke(stable, [prop(result_value, "blockers")]),
                        ),
                      )
                    },
                  ),
                  () => {
                    v(
                      same(
                        opt(prop(evaluation, "uncertainty"), "route_coverage"),
                        route_coverage,
                      ),
                    )
                  },
                ),
                () => {
                  v(
                    same(
                      opt(
                        prop(evaluation, "uncertainty"),
                        "external_dataset_coverage",
                      ),
                      dataset_coverage,
                    ),
                  )
                },
              ),
              () => {
                v(
                  same(
                    opt(prop(evaluation, "uncertainty"), "calibration_claim"),
                    prop(result_value, "evidence_claim"),
                  ),
                )
              },
            ),
            v("Evaluation does not match frozen result/provenance"),
          ])
          |> ignore
          let current = invoke(stable, [
            obj([
              ("site", site),
              ("terrain_digest", prop(terrain, "digest")),
              ("robot_artifact", binding),
              ("calibration", prop(prop(design, "environment"), "calibration")),
              ("cell_size_m", prop(prop(design, "environment"), "cell_size_m")),
              (
                "whole_grid_status",
                prop(prop(design, "environment"), "whole_grid_status"),
              ),
              (
                "whole_grid_max_neighbor_grade_deg",
                prop(
                  prop(design, "environment"),
                  "whole_grid_max_neighbor_grade_deg",
                ),
              ),
            ]),
          ])
          invoke(need, [
            v(
              same(
                invoke(stable, [
                  call(global_value("JSON"), "parse", [
                    prop(item, "baseline_json"),
                  ]),
                ]),
                current,
              ),
            ),
            v(
              "Common baseline does not match the frozen site, terrain and robot",
            ),
          ])
          |> ignore
          if truthy(v(same(baseline, undef()))) {
            ({
              baseline = current
              baseline
            })
            |> ignore
          }
          invoke(need, [
            then_value(
              then_value(v(same(current, baseline)), () => {
                invoke(digest, [prop(item, "baseline_digest")])
              }),
              () => {
                v(
                  same(
                    prop(item, "baseline_digest"),
                    prop(
                      lookup(prop(dossier, "alternatives"), v(0)),
                      "baseline_digest",
                    ),
                  ),
                )
              },
            ),
            v("Different source/robot baselines: alternatives are incomparable"),
          ])
          |> ignore
          invoke(need, [
            then_value(
              then_value(
                then_value(
                  then_value(
                    call(global_value("Number"), "isFinite", [
                      opt(prop(result_value, "energy"), "margin_wh"),
                    ]),
                    () => {
                      call(global_value("Number"), "isFinite", [
                        prop(result_value, "distance_m"),
                      ])
                    },
                  ),
                  () => {
                    call(global_value("Number"), "isFinite", [
                      prop(result_value, "duration_s"),
                    ])
                  },
                ),
                () => {
                  call(global_value("Number"), "isFinite", [
                    prop(result_value, "maximum_measured_segment_slope_deg"),
                  ])
                },
              ),
              () => {
                call(global_value("Array"), "isArray", [
                  prop(result_value, "blockers"),
                ])
              },
            ),
            v("Invalid numeric simulation evidence"),
          ])
          |> ignore
          return merge([
            obj([]),
            item,
            obj([
              ("design", design),
              ("result", result_value),
              ("evaluation", evaluation),
              (
                "resultText",
                prop(invoke(source, [prop(item, "result_ref")]), "text"),
              ),
            ]),
          ])
        }),
      ])
    })
    return obj([
      ("text", text),
      ("envelope", envelope),
      ("dossier", dossier),
      ("alternatives", alternatives),
    ])
  })
}

///|
fn sensitivity_rows(study : V) -> V {
  let metadata = make(global_value("Map"), [])
  for line in entries(prop(prop(study, "dossier"), "limitations")) {
    if truthy(call(line, "startsWith", [v("Authored variant: ")])) {
      let attempted = wrap_exception(() => {
        let item = call(global_value("JSON"), "parse", [
          call(line, "slice", [prop(v("Authored variant: "), "length")]),
        ])
        if truthy(
            then_value(
              then_value(
                v(same(v(type_name(prop(item, "variant_id"))), v("string"))),
                () => v(same(v(type_name(prop(item, "name"))), v("string"))),
              ),
              () => {
                v(
                  same(v(type_name(prop(item, "assumption_note"))), v("string")),
                )
              },
            ),
          ) {
          call(metadata, "set", [prop(item, "variant_id"), item]) |> ignore
        }
        fallthrough
      })
      match attempted {
        Ok(value) => if !same(value, fallthrough) { return value }
        Err(thrown) => ignore(thrown)
      }
    }
  }
  let reference = prop(lookup(prop(study, "alternatives"), v(0)), "result")
  return call(prop(study, "alternatives"), "map", [
    v((item : V, index : V) => {
      let authored = call(metadata, "get", [
        call(
          prop(prop(prop(item, "design"), "scenario"), "scenario_id"),
          "replace",
          [make(global_value("RegExp"), [v("^authored-"), v("")]), v("")],
        ),
      ])
      return obj([
        ("session", prop(item, "session_id")),
        (
          "name",
          if truthy(v(same(index, v(0)))) {
            v("Reference")
          } else {
            fallback(opt(authored, "name"), () => prop(item, "session_id"))
          },
        ),
        (
          "assumption",
          if truthy(v(same(index, v(0)))) {
            v("Frozen reference mission inputs")
          } else {
            fallback(opt(authored, "assumption_note"), () => {
              v("See retained study limitations")
            })
          },
        ),
        ("result", prop(item, "result")),
        (
          "coverage",
          prop(prop(prop(item, "evaluation"), "uncertainty"), "route_coverage"),
        ),
        (
          "delta",
          obj([
            (
              "distance_m",
              v(
                number(prop(prop(item, "result"), "distance_m")) -
                number(prop(reference, "distance_m")),
              ),
            ),
            (
              "duration_s",
              v(
                number(prop(prop(item, "result"), "duration_s")) -
                number(prop(reference, "duration_s")),
              ),
            ),
            (
              "maximum_measured_segment_slope_deg",
              v(
                number(
                  prop(
                    prop(item, "result"),
                    "maximum_measured_segment_slope_deg",
                  ),
                ) -
                number(prop(reference, "maximum_measured_segment_slope_deg")),
              ),
            ),
            (
              "energy_margin_wh",
              v(
                number(prop(prop(prop(item, "result"), "energy"), "margin_wh")) -
                number(prop(prop(reference, "energy"), "margin_wh")),
              ),
            ),
          ]),
        ),
      ])
    }),
  ])
}

///|
let measured : V = v((value : V, delta : V, unit : V) => {
  v(
    string(value) +
    " " +
    string(unit) +
    " (Δ " +
    string(if truthy(v(number(delta) > 0.0)) { v("+") } else { v("") }) +
    string(
      invoke(global_value("Number"), [call(delta, "toPrecision", [v(12)])]),
    ) +
    " " +
    string(unit) +
    ")",
  )
})

///|
fn render_sensitivity_matrix(document : V, study : V) -> V {
  let container = call(document, "getElementById", [
    v("study-sensitivity-matrix"),
  ])
  if truthy(v(!truthy(opt(container, "replaceChildren")))) {
    return undef()
  }
  if truthy(v(!truthy(study))) {
    call(container, "replaceChildren", []) |> ignore
    return undef()
  }
  let element = v((tag : V, text : V) => {
    let node = call(document, "createElement", [tag])
    if truthy(v(!same(text, undef()))) {
      put(node, "textContent", text) |> ignore
    }
    return node
  })
  let table = invoke(element, [v("table")])
  put(table, "className", v("study-sensitivity-matrix")) |> ignore
  call(table, "appendChild", [
    invoke(element, [
      v("caption"),
      v(
        "Native sensitivity results · deltas versus reference · digital review required",
      ),
    ]),
  ])
  |> ignore
  let head = invoke(element, [v("thead")])
  let headers = invoke(element, [v("tr")])
  for
    title in entries(
      sequence([
        v("Variant / session"),
        v("Outcome"),
        v("Distance"),
        v("Duration"),
        v("Maximum measured slope"),
        v("Energy margin"),
        v("Assumptions"),
        v("Coverage / blockers"),
      ]),
    ) {
    let cell = invoke(element, [v("th"), title])
    put(cell, "scope", v("col")) |> ignore
    call(headers, "appendChild", [cell]) |> ignore
  }
  call(head, "appendChild", [headers]) |> ignore
  call(table, "appendChild", [head]) |> ignore
  let body = invoke(element, [v("tbody")])
  for row in entries(sensitivity_rows(study)) {
    let tr = invoke(element, [v("tr")])
    let values = sequence([
      combine(combine(prop(row, "name"), v("\n")), prop(row, "session")),
      prop(prop(row, "result"), "result"),
      invoke(measured, [
        prop(prop(row, "result"), "distance_m"),
        prop(prop(row, "delta"), "distance_m"),
        v("m"),
      ]),
      invoke(measured, [
        prop(prop(row, "result"), "duration_s"),
        prop(prop(row, "delta"), "duration_s"),
        v("s"),
      ]),
      invoke(measured, [
        prop(prop(row, "result"), "maximum_measured_segment_slope_deg"),
        prop(prop(row, "delta"), "maximum_measured_segment_slope_deg"),
        v("degrees"),
      ]),
      invoke(measured, [
        prop(prop(prop(row, "result"), "energy"), "margin_wh"),
        prop(prop(row, "delta"), "energy_margin_wh"),
        v("Wh"),
      ]),
      prop(row, "assumption"),
      combine(
        combine(prop(row, "coverage"), v("\n")),
        fallback(
          call(prop(prop(row, "result"), "blockers"), "join", [v("; ")]),
          () => v("none in this bounded simulation"),
        ),
      ),
    ])
    call(values, "forEach", [
      v((value : V, index : V) => {
        let cell = invoke(element, [
          if truthy(v(same(index, v(0)))) {
            v("th")
          } else {
            v("td")
          },
          value,
        ])
        if truthy(v(same(index, v(0)))) {
          put(cell, "scope", v("row")) |> ignore
        }
        call(tr, "appendChild", [cell]) |> ignore
        undef()
      }),
    ])
    |> ignore
    call(body, "appendChild", [tr]) |> ignore
  }
  call(table, "appendChild", [body]) |> ignore
  call(container, "replaceChildren", [table]) |> ignore
  undef()
}

///|
let key_for : V = v((id : V, revision : V) => {
  invoke(need, [
    then_value(invoke(component, [id]), () => invoke(component, [revision])),
    v(
      "Enter a study ID and revision using letters, digits, hyphens or underscores",
    ),
  ])
  |> ignore
  return v("moonmoon.study.v1/" + string(id) + "/" + string(revision))
})

///|
fn validate_review(review : V, study : V) -> V {
  if truthy(v(same(review, absent))) {
    return undef()
  }
  invoke(need, [
    then_value(
      then_value(
        then_value(
          then_value(
            then_value(
              then_value(
                then_value(
                  then_value(
                    then_value(review, () => {
                      v(same(v(type_name(review)), v("object")))
                    }),
                    () => {
                      v(
                        !truthy(
                          call(global_value("Array"), "isArray", [review]),
                        ),
                      )
                    },
                  ),
                  () => v(same(prop(review, "authority"), v("digital-only"))),
                ),
                () => {
                  v(
                    same(
                      prop(review, "dossierDigest"),
                      prop(prop(study, "envelope"), "dossier_digest"),
                    ),
                  )
                },
              ),
              () => v(same(v(type_name(prop(review, "reviewer"))), v("string"))),
            ),
            () => call(prop(review, "reviewer"), "trim", []),
          ),
          () => v(same(v(type_name(prop(review, "rationale"))), v("string"))),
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
      "Saved review must name a reviewer, reason and supported digital-only choice for this exact dossier",
    ),
  ])
  |> ignore
  undef()
}

///|
fn validate_review_record(record : V, study : V) -> V {
  validate_review(prop(record, "review"), study) |> ignore
  invoke(need, [
    call(global_value("Array"), "isArray", [prop(record, "reviewHistory")]),
    v("Invalid saved review history"),
  ])
  |> ignore
  for review in entries(prop(record, "reviewHistory")) {
    invoke(need, [v(!same(review, absent)), v("Invalid saved review history")])
    |> ignore
    validate_review(review, study) |> ignore
  }
  undef()
}

///|
fn read_study_record(raw_value : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [
        v(same(v(type_name(raw_value)), v("string"))),
        v("Saved study record must contain exact JSON text"),
      ])
    })
    |> ignore
    let record = @host.checked(() => {
      call(global_value("JSON"), "parse", [raw_value])
    })
    let study = wait(() => read_study(prop(record, "envelopeText")))
    @host.checked(() => validate_review_record(record, study)) |> ignore
    return obj([
      ("study", study),
      ("review", prop(record, "review")),
      ("reviewHistory", prop(record, "reviewHistory")),
      ("observed", raw_value),
    ])
  })
}

///|
fn read_saved_record(raw_value : V, id : V, revision : V) -> V {
  promise(() => {
    let loaded = wait(() => read_study_record(raw_value))
    @host.checked(() => {
      invoke(need, [
        then_value(
          v(same(prop(prop(prop(loaded, "study"), "dossier"), "study_id"), id)),
          () => {
            v(
              same(
                prop(prop(prop(loaded, "study"), "dossier"), "revision"),
                revision,
              ),
            )
          },
        ),
        v("Saved study identity mismatch"),
      ])
    })
    |> ignore
    return loaded
  })
}

///|
let k_study_library_limits : V = call(global_value("Object"), "freeze", [
  obj([
    ("keys", v(512)),
    ("records", v(32)),
    ("recordBytes", v(24.0 * 1024.0 * 1024.0)),
    ("totalBytes", v(32.0 * 1024.0 * 1024.0)),
  ]),
])

///|
#export_name("ctor__StudyStore__Object__1")
pub fn study_store_init(receiver : V, storage : V) -> V {
  put(receiver, "storage", storage) |> ignore
  undef()
}

///|
#export_name("method__StudyStore__catalogue__0")
pub fn study_store_catalogue(receiver : V) -> V {
  promise(() => {
    let length = prop(prop(receiver, "storage"), "length")
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(call(global_value("Number"), "isSafeInteger", [length]), () => {
            v(number(length) >= 0.0)
          }),
          () => {
            v(
              same(
                v(type_name(prop(prop(receiver, "storage"), "key"))),
                v("function"),
              ),
            )
          },
        ),
        v("Browser storage cannot enumerate saved studies"),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        v(number(length) <= number(prop(k_study_library_limits, "keys"))),
        v(
          "Browser storage exceeds the " +
          string(prop(k_study_library_limits, "keys")) +
          "-key inspection limit; use exact study IDs",
        ),
      ])
    })
    |> ignore
    let identities = @host.checked(() => make(global_value("Map"), []))
    let inventory = sequence([])
    let mut invalid_keys = v(0)
    for index = v(0)
        truthy(v(number(index) < number(length)))
        index = v(number(index) + 1.0) {
      let key = @host.checked(() => {
        call(prop(receiver, "storage"), "key", [index])
      })
      @host.checked(() => {
        invoke(need, [
          v(same(v(type_name(key)), v("string"))),
          v("Browser storage changed during discovery; refresh the library"),
        ])
      })
      |> ignore
      @host.checked(() => call(inventory, "push", [key])) |> ignore
      if truthy(
          @host.checked(() => {
            v(!truthy(call(key, "startsWith", [v("moonmoon.study.v1/")])))
          }),
        ) {
        continue
      }
      let match_value = @host.checked(() => {
        call(
          make(global_value("RegExp"), [
            v(
              "^moonmoon\\.study\\.v1\\/([A-Za-z0-9_-]{1,100})\\/([A-Za-z0-9_-]{1,100})(?:\\/pending)?$",
            ),
            v(""),
          ]),
          "exec",
          [key],
        )
      })
      if truthy(v(!truthy(match_value))) {
        ({
          let prior = invalid_keys
          ({
            invalid_keys = combine(invalid_keys, v(1))
            invalid_keys
          })
          |> ignore
          prior
        })
        |> ignore
        continue
      }
      @host.checked(() => {
        call(identities, "set", [
          invoke(key_for, [lookup(match_value, v(1)), lookup(match_value, v(2))]),
          obj([
            ("id", lookup(match_value, v(1))),
            ("revision", lookup(match_value, v(2))),
          ]),
        ])
      })
      |> ignore
    }
    let entries_value = sequence([])
    let keys = @host.checked(() => {
      call(
        sequence(
          spread([
            v(
              call(global_value("Array"), "from", [call(identities, "keys", [])]),
            ),
          ]).cast(),
        ),
        "sort",
        [],
      )
    })
    let mut bytes = v(0)
    let mut truncated = v(
      scalar(keys, "length") > number(prop(k_study_library_limits, "records")),
    )
    for
      key in entries(
        call(keys, "slice", [v(0), prop(k_study_library_limits, "records")]),
      ) {
      let identity = @host.checked(() => call(identities, "get", [key]))
      let mut entry = merge([
        obj([]),
        identity,
        obj([
          ("state", v("unavailable")),
          ("message", v("Saved revision could not be inspected")),
        ]),
      ])
      let mut validating = v(false)
      let attempted = wrap_async(() => {
        let pending = @host.checked(() => {
          call(prop(receiver, "storage"), "getItem", [
            combine(key, v("/pending")),
          ])
        })
        let raw_value = @host.checked(() => {
          call(prop(receiver, "storage"), "getItem", [key])
        })
        if truthy(v(!same(pending, absent))) {
          @host.checked(() => {
            entry = merge([
              obj([]),
              identity,
              obj([
                ("state", v("interrupted")),
                (
                  "message",
                  v(
                    "An unresolved save journal is present. Reconcile this exact identity explicitly before reopening; all bytes were retained.",
                  ),
                ),
              ]),
            ])
            entry
          })
          |> ignore
        } else if truthy(v(same(raw_value, absent))) {
          @host.checked(() => {
            entry = merge([
              obj([]),
              identity,
              obj([
                ("state", v("missing")),
                (
                  "message",
                  v(
                    "This revision disappeared during discovery. Refresh before continuing.",
                  ),
                ),
              ]),
            ])
            entry
          })
          |> ignore
        } else {
          let size = @host.checked(() => {
            if truthy(
                v(
                  scalar(raw_value, "length") >
                  number(prop(k_study_library_limits, "recordBytes")),
                ),
              ) {
              prop(raw_value, "length")
            } else {
              prop(call(encoder, "encode", [raw_value]), "length")
            }
          })
          if truthy(
              fallback(
                v(
                  number(size) >
                  number(prop(k_study_library_limits, "recordBytes")),
                ),
                () => {
                  v(
                    number(combine(bytes, size)) >
                    number(prop(k_study_library_limits, "totalBytes")),
                  )
                },
              ),
            ) {
            @host.checked(() => {
              truncated = v(true)
              truncated
            })
            |> ignore
            @host.checked(() => {
              entry = merge([
                obj([]),
                identity,
                obj([
                  ("state", v("limited")),
                  (
                    "message",
                    v(
                      "Saved record exceeds the bounded library inspection budget. Use the exact-ID controls; bytes were not changed.",
                    ),
                  ),
                ]),
              ])
              entry
            })
            |> ignore
          } else {
            @host.checked(() => {
              bytes = combine(bytes, size)
              bytes
            })
            |> ignore
            @host.checked(() => {
              validating = v(true)
              validating
            })
            |> ignore
            let loaded = wait(() => {
              read_saved_record(
                raw_value,
                prop(identity, "id"),
                prop(identity, "revision"),
              )
            })
            if truthy(
                @host.checked(() => {
                  fallback(
                    fallback(v(!same(prop(loaded, "observed"), raw_value)), () => {
                      v(
                        !same(
                          call(prop(receiver, "storage"), "getItem", [key]),
                          raw_value,
                        ),
                      )
                    }),
                    () => {
                      v(
                        !same(
                          call(prop(receiver, "storage"), "getItem", [
                            combine(key, v("/pending")),
                          ]),
                          absent,
                        ),
                      )
                    },
                  )
                }),
              ) {
              @host.checked(() => {
                entry = merge([
                  obj([]),
                  identity,
                  obj([
                    ("state", v("changed")),
                    (
                      "message",
                      v(
                        "Saved revision changed during inspection. Refresh before opening; no stored data was changed.",
                      ),
                    ),
                  ]),
                ])
                entry
              })
              |> ignore
            } else {
              @host.checked(() => {
                entry = merge([
                  obj([]),
                  identity,
                  obj([
                    ("state", v("verified")),
                    ("observed", raw_value),
                    (
                      "message",
                      v(
                        string(
                          prop(
                            prop(prop(loaded, "study"), "envelope"),
                            "dossier_digest",
                          ),
                        ) +
                        "\n" +
                        string(
                          if truthy(prop(loaded, "review")) {
                            v(
                              "Digital review by " +
                              string(
                                call(
                                  prop(prop(loaded, "review"), "reviewer"),
                                  "slice",
                                  [v(0), v(160)],
                                ),
                              ) +
                              ": " +
                              string(prop(prop(loaded, "review"), "choice")),
                            )
                          } else {
                            v("No named digital review saved")
                          },
                        ) +
                        ". " +
                        string(prop(prop(loaded, "reviewHistory"), "length")) +
                        " prior review(s) retained. Digital-only; no new simulation or physical readiness.",
                      ),
                    ),
                  ]),
                ])
                entry
              })
              |> ignore
            }
          }
        }
        fallthrough
      })
      match attempted {
        Ok(value) => if !same(value, fallthrough) { return value }
        Err(thrown) => {
          let error_value = thrown
          @host.checked(() => {
            put(
              entry,
              "state",
              if truthy(validating) {
                v("invalid")
              } else {
                v("unavailable")
              },
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              entry,
              "message",
              v(
                "Cannot open this revision: " +
                string(
                  call(
                    invoke(global_value("String"), [
                      prop(error_value, "message"),
                    ]),
                    "slice",
                    [v(0), v(500)],
                  ),
                ) +
                ". Stored evidence was left untouched.",
              ),
            )
          })
          |> ignore
        }
      }
      @host.checked(() => call(entries_value, "push", [entry])) |> ignore
    }
    let mut inventory_changed = @host.checked(() => {
      fallback(v(!same(prop(prop(receiver, "storage"), "length"), length)), () => {
        v(!same(prop(make(global_value("Set"), [inventory]), "size"), length))
      })
    })
    if truthy(v(!truthy(inventory_changed))) {
      let current = sequence([])
      for index = v(0)
          truthy(v(number(index) < number(length)))
          index = v(number(index) + 1.0) {
        @host.checked(() => {
          call(current, "push", [
            call(prop(receiver, "storage"), "key", [index]),
          ])
        })
        |> ignore
      }
      @host.checked(() => {
        inventory_changed = fallback(
          fallback(
            v(!same(prop(prop(receiver, "storage"), "length"), length)),
            () => {
              call(current, "some", [
                v((key : V) => v(!same(v(type_name(key)), v("string")))),
              ])
            },
          ),
          () => {
            v(
              !same(
                call(global_value("JSON"), "stringify", [
                  call(current, "sort", []),
                ]),
                call(global_value("JSON"), "stringify", [
                  call(inventory, "sort", []),
                ]),
              ),
            )
          },
        )
        inventory_changed
      })
      |> ignore
    }
    return obj([
      ("entries", entries_value),
      ("invalidKeys", invalid_keys),
      ("truncated", fallback(truncated, () => inventory_changed)),
      ("inventoryChanged", inventory_changed),
    ])
  })
}

///|
#export_name("method__StudyStore__open__3")
pub fn study_store_open_value(
  receiver : V,
  id : V,
  revision : V,
  expected_observed : V,
) -> V {
  promise(() => {
    let key = @host.checked(() => invoke(key_for, [id, revision]))
    @host.checked(() => {
      invoke(need, [
        v(
          !truthy(
            call(prop(receiver, "storage"), "getItem", [
              combine(key, v("/pending")),
            ]),
          ),
        ),
        v(
          "Save outcome unknown. Reconcile this revision before reopening or replacing it",
        ),
      ])
    })
    |> ignore
    let raw_value = @host.checked(() => {
      call(prop(receiver, "storage"), "getItem", [key])
    })
    @host.checked(() => {
      invoke(need, [
        raw_value,
        v("No confirmed saved revision with this identity"),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        fallback(v(same(expected_observed, undef())), () => {
          v(same(raw_value, expected_observed))
        }),
        v(
          "Saved revision changed since discovery; refresh the library before opening it",
        ),
      ])
    })
    |> ignore
    return @host.checked(() => read_saved_record(raw_value, id, revision))
  })
}

///|
#export_name("method__StudyStore__save__3")
pub fn study_store_save(receiver : V, study : V, review : V, observed : V) -> V {
  promise(() => {
    let checked = wait(() => read_study(prop(study, "text")))
    let key = @host.checked(() => {
      invoke(key_for, [
        prop(prop(checked, "dossier"), "study_id"),
        prop(prop(checked, "dossier"), "revision"),
      ])
    })
    @host.checked(() => {
      invoke(need, [
        v(
          !truthy(
            call(prop(receiver, "storage"), "getItem", [
              combine(key, v("/pending")),
            ]),
          ),
        ),
        v("Save outcome unknown. Reconcile before another save"),
      ])
    })
    |> ignore
    let current = @host.checked(() => {
      call(prop(receiver, "storage"), "getItem", [key])
    })
    @host.checked(() => {
      invoke(need, [
        v(same(current, observed)),
        v(
          "This revision changed in another tab or is already saved. Reopen it before editing; keep this draft",
        ),
      ])
    })
    |> ignore
    @host.checked(() => validate_review(review, checked)) |> ignore
    let previous = @host.checked(() => {
      if truthy(current) {
        call(global_value("JSON"), "parse", [current])
      } else {
        absent
      }
    })
    if truthy(previous) {
      @host.checked(() => validate_review_record(previous, checked)) |> ignore
    }
    let review_history = @host.checked(() => {
      sequence(
        spread([
          v(
            call(global_value("Array"), "from", [
              fallback(opt(previous, "reviewHistory"), () => sequence([])),
            ]),
          ),
        ]).cast(),
      )
    })
    if truthy(
        @host.checked(() => {
          then_value(opt(previous, "review"), () => {
            v(
              !same(
                invoke(stable, [prop(previous, "review")]),
                invoke(stable, [review]),
              ),
            )
          })
        }),
      ) {
      @host.checked(() => {
        call(review_history, "push", [prop(previous, "review")])
      })
      |> ignore
    }
    let next = @host.checked(() => {
      call(global_value("JSON"), "stringify", [
        obj([
          ("envelopeText", prop(checked, "text")),
          ("review", review),
          ("reviewHistory", review_history),
        ]),
      ])
    })
    return @host.checked(() => {
      call(receiver, "commitRecord", [key, current, next])
    })
  })
}

///|
#export_name("method__StudyStore__restoreArchive__1")
pub fn study_store_restore_archive(receiver : V, text : V) -> V {
  promise(() => {
    let loaded = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_6"), "readStudyArchive"), [
        text,
        v(read_study_record),
        v(sha256),
      ])
    })
    let key = @host.checked(() => {
      invoke(key_for, [
        prop(prop(prop(loaded, "study"), "dossier"), "study_id"),
        prop(prop(prop(loaded, "study"), "dossier"), "revision"),
      ])
    })
    @host.checked(() => {
      invoke(need, [
        v(same(call(prop(receiver, "storage"), "getItem", [key]), absent)),
        v(
          "This study/revision already exists; archives never replace or merge saved evidence",
        ),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        v(
          same(
            call(prop(receiver, "storage"), "getItem", [
              combine(key, v("/pending")),
            ]),
            absent,
          ),
        ),
        v(
          "This study/revision has an unresolved save journal; reconcile it before restoring",
        ),
      ])
    })
    |> ignore
    return @host.checked(() => {
      call(receiver, "commitRecord", [key, absent, prop(loaded, "observed")])
    })
  })
}

///|
#export_name("method__StudyStore__commitRecord__3")
pub fn study_store_commit_record(
  receiver : V,
  key : V,
  current : V,
  next : V,
) -> V {
  promise(() => {
    let journal = call(global_value("JSON"), "stringify", [
      obj([
        ("previous", current),
        ("next", next),
        ("digest", wait(() => sha256(next))),
      ]),
    ])
    @host.checked(() => {
      invoke(need, [
        then_value(
          v(
            same(
              call(prop(receiver, "storage"), "getItem", [
                combine(key, v("/pending")),
              ]),
              absent,
            ),
          ),
          () => {
            v(same(call(prop(receiver, "storage"), "getItem", [key]), current))
          },
        ),
        v(
          "This revision changed while preparing the save; keep this draft and reopen",
        ),
      ])
    })
    |> ignore
    @host.checked(() => {
      call(prop(receiver, "storage"), "setItem", [
        combine(key, v("/pending")),
        journal,
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        v(
          same(
            call(prop(receiver, "storage"), "getItem", [
              combine(key, v("/pending")),
            ]),
            journal,
          ),
        ),
        v("Save outcome unknown: journal readback failed"),
      ])
    })
    |> ignore
    @host.checked(() => call(prop(receiver, "storage"), "setItem", [key, next]))
    |> ignore
    @host.checked(() => {
      invoke(need, [
        v(same(call(prop(receiver, "storage"), "getItem", [key]), next)),
        v("Save outcome unknown: record readback failed"),
      ])
    })
    |> ignore
    @host.checked(() => {
      call(prop(receiver, "storage"), "removeItem", [
        combine(key, v("/pending")),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        v(
          !truthy(
            call(prop(receiver, "storage"), "getItem", [
              combine(key, v("/pending")),
            ]),
          ),
        ),
        v("Save outcome unknown: confirmation cleanup failed"),
      ])
    })
    |> ignore
    return next
  })
}

///|
#export_name("method__StudyStore__reconcile__2")
pub fn study_store_reconcile(receiver : V, id : V, revision : V) -> V {
  promise(() => {
    let key = @host.checked(() => invoke(key_for, [id, revision]))
    let raw_value = @host.checked(() => {
      call(prop(receiver, "storage"), "getItem", [combine(key, v("/pending"))])
    })
    if truthy(v(!truthy(raw_value))) {
      return v("No unresolved save; reopen the confirmed revision")
    }
    let journal = @host.checked(() => {
      call(global_value("JSON"), "parse", [raw_value])
    })
    ({
      let arguments : FixedArray[V] = [
        v(
          same(
            wait(() => sha256(prop(journal, "next"))),
            prop(journal, "digest"),
          ),
        ),
        v("Journal changed; preserve this revision for investigation"),
      ]
      @host.checked(() => invoke(need, arguments))
    })
    |> ignore
    let next = @host.checked(() => {
      call(global_value("JSON"), "parse", [prop(journal, "next")])
    })
    let study = wait(() => read_study(prop(next, "envelopeText")))
    @host.checked(() => validate_review_record(next, study)) |> ignore
    @host.checked(() => {
      invoke(need, [
        then_value(v(same(prop(prop(study, "dossier"), "study_id"), id)), () => {
          v(same(prop(prop(study, "dossier"), "revision"), revision))
        }),
        v("Journal belongs to another study"),
      ])
    })
    |> ignore
    let current = @host.checked(() => {
      call(prop(receiver, "storage"), "getItem", [key])
    })
    @host.checked(() => {
      invoke(need, [
        fallback(v(same(current, prop(journal, "next"))), () => {
          v(same(current, prop(journal, "previous")))
        }),
        v("Conflicting persisted bytes; preserve both and investigate"),
      ])
    })
    |> ignore
    @host.checked(() => {
      call(prop(receiver, "storage"), "removeItem", [
        combine(key, v("/pending")),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        v(
          !truthy(
            call(prop(receiver, "storage"), "getItem", [
              combine(key, v("/pending")),
            ]),
          ),
        ),
        v("Storage remains unavailable; save outcome unknown"),
      ])
    })
    |> ignore
    return if truthy(v(same(current, prop(journal, "next")))) {
      v("Exact save confirmed. Reopen to inspect it")
    } else {
      v("Save was not applied. Your current draft is still unsaved")
    }
  })
}

///|
fn bind_mission_study(document : V, arg_1 : V, run_client : V) -> V {
  let storage_factory = default_value(arg_1, () => {
    v(() => prop(global_value("globalThis"), "localStorage"))
  })
  let panel = call(document, "getElementById", [v("mission-study-panel")])
  if truthy(
      fallback(v(!truthy(panel)), () => prop(prop(panel, "dataset"), "bound")),
    ) {
    return undef()
  }
  put(prop(panel, "dataset"), "bound", v("true")) |> ignore
  let by_id = v((id : V) => {
    call(document, "getElementById", [combine(v("study-"), id)])
  })
  let mut active = absent
  let mut review = absent
  let mut observed = absent
  let mut dirty = v(false)
  let mut busy = v(false)
  let mut unknown = v(false)
  let mut edit_version = v(0)
  let status = v((message : V) => {
    put(invoke(by_id, [v("status")]), "textContent", message) |> ignore
    undef()
  })
  let store = v(() => {
    make(prop(api_bindings, "StudyStore"), [invoke(storage_factory, [])])
  })
  let render_map = invoke(
    prop(prop(api_bindings, "dependency_2"), "bindStudyRouteMap"),
    [document],
  )
  let render_screen = invoke(
    prop(prop(api_bindings, "dependency_4"), "bindStudyScreen"),
    [
      document,
      panel,
      obj([
        ("getCurrent", v(() => { return active })),
        ("readStudy", v(read_study)),
        ("hash", v(sha256)),
      ]),
    ],
  )
  let render_revision = invoke(
    prop(prop(api_bindings, "dependency_5"), "bindStudyRevisionComparison"),
    [
      document,
      panel,
      obj([
        ("getCurrent", v(() => { return active })),
        ("readStudy", v(read_study)),
      ]),
    ],
  )
  let render = v(() => {
    put(
      invoke(by_id, [v("comparison")]),
      "textContent",
      if truthy(active) {
        call(
          sequence(
            spread([
              sequence([
                v(
                  string(prop(prop(active, "dossier"), "study_id")) +
                  " / " +
                  string(prop(prop(active, "dossier"), "revision")) +
                  " · " +
                  string(prop(prop(active, "envelope"), "dossier_digest")),
                ),
              ]),
              sequence([
                v(
                  "Site " +
                  string(prop(prop(prop(active, "dossier"), "site"), "site_id")) +
                  " (" +
                  string(prop(prop(prop(active, "dossier"), "site"), "frame")) +
                  "); coverage: " +
                  string(
                    prop(prop(prop(active, "dossier"), "site"), "coverage"),
                  ) +
                  "; uncertainty: " +
                  string(
                    prop(prop(prop(active, "dossier"), "site"), "uncertainty"),
                  ),
                ),
              ]),
              sequence([
                v(
                  "Common frozen baseline: " +
                  string(
                    prop(
                      lookup(prop(active, "alternatives"), v(0)),
                      "baseline_digest",
                    ),
                  ),
                ),
              ]),
              v(
                call(global_value("Array"), "from", [
                  call(sensitivity_rows(active), "map", [
                    v((row : V) => {
                      v(
                        string(prop(row, "name")) +
                        " (" +
                        string(prop(row, "session")) +
                        "): " +
                        string(prop(prop(row, "result"), "result")) +
                        "; route " +
                        string(prop(prop(row, "result"), "route_id")) +
                        "; distance " +
                        string(
                          invoke(measured, [
                            prop(prop(row, "result"), "distance_m"),
                            prop(prop(row, "delta"), "distance_m"),
                            v("m"),
                          ]),
                        ) +
                        "; duration " +
                        string(
                          invoke(measured, [
                            prop(prop(row, "result"), "duration_s"),
                            prop(prop(row, "delta"), "duration_s"),
                            v("s"),
                          ]),
                        ) +
                        "; maximum slope " +
                        string(
                          invoke(measured, [
                            prop(
                              prop(row, "result"),
                              "maximum_measured_segment_slope_deg",
                            ),
                            prop(
                              prop(row, "delta"),
                              "maximum_measured_segment_slope_deg",
                            ),
                            v("degrees"),
                          ]),
                        ) +
                        "; energy margin " +
                        string(
                          invoke(measured, [
                            prop(
                              prop(prop(row, "result"), "energy"),
                              "margin_wh",
                            ),
                            prop(prop(row, "delta"), "energy_margin_wh"),
                            v("Wh"),
                          ]),
                        ) +
                        ". Assumptions: " +
                        string(prop(row, "assumption")) +
                        ". Coverage: " +
                        string(prop(row, "coverage")) +
                        ". Blockers: " +
                        string(
                          fallback(
                            call(
                              prop(prop(row, "result"), "blockers"),
                              "join",
                              [v("; ")],
                            ),
                            () => v("none in this bounded simulation"),
                          ),
                        ),
                      )
                    }),
                  ]),
                ]),
              ),
              sequence([
                v(
                  "Review: " +
                  string(
                    if truthy(review) {
                      v(
                        string(prop(review, "reviewer")) +
                        ": " +
                        string(prop(review, "choice")) +
                        ". " +
                        string(prop(review, "rationale")),
                      )
                    } else {
                      v("Required for this exact revision")
                    },
                  ),
                ),
              ]),
              sequence([
                v(
                  "Reviewer names, including restored reviews, are unauthenticated digital claims. Integrity checks do not verify identity or grant authority.",
                ),
              ]),
              v(
                call(global_value("Array"), "from", [
                  prop(prop(active, "dossier"), "limitations"),
                ]),
              ),
              sequence([
                v(
                  "Hazard comparison is limited to measured segment slope. Obstacle, slip, sinkage and other unmodeled hazards remain unknown. Integrity checked locally. Scientific replay is performed by the native mission_study inspect command. No physical authority. Optional E1 assembly is unavailable. Manual export has no receiver acknowledgement.",
                ),
              ]),
            ]).cast(),
          ),
          "join",
          [v("\n\n")],
        )
      } else {
        v(
          "Import a dossier made by the native mission_study command, or reopen a saved study and revision",
        )
      },
    )
    |> ignore
    render_sensitivity_matrix(document, active) |> ignore
    invoke(render_screen, [active]) |> ignore
    invoke(render_map, [active]) |> ignore
    invoke(render_revision, [active]) |> ignore
    undef()
  })
  let run = v((action : V) => {
    v((event : V) => {
      promise(() => {
        optional_method(event, "preventDefault", []) |> ignore
        if truthy(busy) {
          return undef()
        }
        @host.checked(() => {
          busy = v(true)
          busy
        })
        |> ignore
        let attempted = wrap_async(() => {
          wait(() => invoke(action, [])) |> ignore
          fallthrough
        })
        {
          defer {
            @host.checked(() => {
              busy = v(false)
              busy
            })
            |> ignore
            @host.checked(() => invoke(render, [])) |> ignore
          }
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => {
              let error_value = thrown
              @host.checked(() => {
                invoke(status, [
                  combine(
                    prop(error_value, "message"),
                    if truthy(dirty) {
                      v(" · Your draft is still open")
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
  call(invoke(by_id, [v("file")]), "addEventListener", [
    v("change"),
    invoke(run, [
      v(() => {
        promise(() => {
          @host.checked(() => {
            invoke(need, [
              then_value(v(!truthy(dirty)), () => v(!truthy(unknown))),
              v(
                "Save or explicitly discard current edits before importing another revision",
              ),
            ])
          })
          |> ignore
          let file = @host.checked(() => {
            optional_lookup(prop(invoke(by_id, [v("file")]), "files"), v(0))
          })
          @host.checked(() => {
            invoke(need, [
              then_value(file, () => v(number(prop(file, "size")) <= 8388608.0)),
              v("Choose a local dossier JSON file of at most 8 MiB"),
            ])
          })
          |> ignore
          let version = edit_version
          let loaded = {
            let pending_item = read_study(wait(() => call(file, "text", [])))
            wait(() => pending_item)
          }
          @host.checked(() => {
            invoke(need, [
              then_value(
                then_value(v(same(edit_version, version)), () => {
                  v(!truthy(dirty))
                }),
                () => v(!truthy(unknown)),
              ),
              v(
                "Current edits changed during import; keep this draft and retry after saving",
              ),
            ])
          })
          |> ignore
          @host.checked(() => {
            active = loaded
            active
          })
          |> ignore
          @host.checked(() => {
            review = absent
            review
          })
          |> ignore
          @host.checked(() => {
            observed = absent
            observed
          })
          |> ignore
          @host.checked(() => {
            dirty = v(true)
            dirty
          })
          |> ignore
          @host.checked(() => {
            put(
              invoke(by_id, [v("id")]),
              "value",
              prop(prop(active, "dossier"), "study_id"),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              invoke(by_id, [v("revision")]),
              "value",
              prop(prop(active, "dossier"), "revision"),
            )
          })
          |> ignore
          @host.checked(() => {
            put(invoke(by_id, [v("reviewer")]), "value", v(""))
          })
          |> ignore
          @host.checked(() => put(invoke(by_id, [v("choice")]), "value", v("")))
          |> ignore
          @host.checked(() => {
            put(invoke(by_id, [v("rationale")]), "value", v(""))
          })
          |> ignore
          @host.checked(() => {
            invoke(status, [
              v(
                "Imported frozen digital evidence. Review is reopened; save to keep this revision in this browser",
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
  let mut open_value = undef()
  open_value = v((discard : V, arg_1 : V) => {
    promise(() => {
      let selection = default_value(arg_1, () => absent)
      @host.checked(() => {
        invoke(need, [
          fallback(v(!truthy(dirty)), () => discard),
          v("Save edits first, or use Discard edits and reopen"),
        ])
      })
      |> ignore
      @host.checked(() => {
        invoke(need, [
          v(!truthy(unknown)),
          v("Reconcile the unknown save first"),
        ])
      })
      |> ignore
      let version = edit_version
      let id = @host.checked(() => {
        fallback(opt(selection, "id"), () => {
          prop(invoke(by_id, [v("id")]), "value")
        })
      })
      let revision = @host.checked(() => {
        fallback(opt(selection, "revision"), () => {
          prop(invoke(by_id, [v("revision")]), "value")
        })
      })
      let selected_store = @host.checked(() => invoke(store, []))
      let loaded = wait(() => {
        call(selected_store, "open", [id, revision, opt(selection, "observed")])
      })
      @host.checked(() => {
        invoke(need, [
          v(same(edit_version, version)),
          v("Edits changed during reopen; keep this draft"),
        ])
      })
      |> ignore
      if truthy(selection) {
        @host.checked(() => {
          invoke(need, [
            then_value(
              then_value(
                v(same(prop(loaded, "observed"), prop(selection, "observed"))),
                () => {
                  v(
                    same(
                      call(prop(selected_store, "storage"), "getItem", [
                        invoke(key_for, [id, revision]),
                      ]),
                      prop(selection, "observed"),
                    ),
                  )
                },
              ),
              () => {
                v(
                  same(
                    call(prop(selected_store, "storage"), "getItem", [
                      combine(invoke(key_for, [id, revision]), v("/pending")),
                    ]),
                    absent,
                  ),
                )
              },
            ),
            v(
              "Saved revision changed since discovery; refresh the library before opening it",
            ),
          ])
        })
        |> ignore
      }
      @host.checked(() => {
        active = prop(loaded, "study")
        active
      })
      |> ignore
      @host.checked(() => {
        review = prop(loaded, "review")
        review
      })
      |> ignore
      @host.checked(() => {
        observed = prop(loaded, "observed")
        observed
      })
      |> ignore
      @host.checked(() => {
        dirty = v(false)
        dirty
      })
      |> ignore
      @host.checked(() => put(invoke(by_id, [v("id")]), "value", id)) |> ignore
      @host.checked(() => put(invoke(by_id, [v("revision")]), "value", revision))
      |> ignore
      @host.checked(() => {
        put(
          invoke(by_id, [v("reviewer")]),
          "value",
          fallback(opt(review, "reviewer"), () => v("")),
        )
      })
      |> ignore
      @host.checked(() => {
        put(
          invoke(by_id, [v("choice")]),
          "value",
          fallback(opt(review, "choice"), () => v("")),
        )
      })
      |> ignore
      @host.checked(() => {
        put(
          invoke(by_id, [v("rationale")]),
          "value",
          fallback(opt(review, "rationale"), () => v("")),
        )
      })
      |> ignore
      @host.checked(() => {
        invoke(status, [
          v("Reopened the exact confirmed revision and its digital review"),
        ])
      })
      |> ignore
      undef()
    })
  })
  call(invoke(by_id, [v("reopen")]), "addEventListener", [
    v("click"),
    invoke(run, [v(() => invoke(open_value, [v(false)]))]),
  ])
  |> ignore
  call(invoke(by_id, [v("discard")]), "addEventListener", [
    v("click"),
    invoke(run, [v(() => invoke(open_value, [v(true)]))]),
  ])
  |> ignore
  for name in entries(sequence([v("id"), v("revision")])) {
    call(invoke(by_id, [name]), "addEventListener", [
      v("input"),
      v(() => {
        ({
          edit_version = combine(edit_version, v(1))
          edit_version
        })
        |> ignore
        undef()
      }),
    ])
    |> ignore
  }
  invoke(prop(prop(api_bindings, "dependency_3"), "bindStudyLibrary"), [
    document,
    panel,
    obj([
      ("catalogue", v(() => call(invoke(store, []), "catalogue", []))),
      (
        "open",
        v((entry : V) => {
          promise(() => {
            @host.checked(() => {
              invoke(need, [
                v(!truthy(busy)),
                v(
                  "Wait for the current study operation before opening another revision",
                ),
              ])
            })
            |> ignore
            @host.checked(() => {
              busy = v(true)
              busy
            })
            |> ignore
            let attempted = wrap_async(() => {
              wait(() => invoke(open_value, [v(false), entry])) |> ignore
              @host.checked(() => invoke(render, [])) |> ignore
              fallthrough
            })
            @host.checked(() => {
              busy = v(false)
              busy
            })
            |> ignore
            match attempted {
              Ok(value) => if !same(value, fallthrough) { return value }
              Err(thrown) => return @host.reject(thrown)
            }
            undef()
          })
        }),
      ),
    ]),
  ])
  |> ignore
  for name in entries(sequence([v("reviewer"), v("choice"), v("rationale")])) {
    call(invoke(by_id, [name]), "addEventListener", [
      v("input"),
      v(() => {
        ({
          edit_version = combine(edit_version, v(1))
          edit_version
        })
        |> ignore
        if truthy(active) {
          ({
            dirty = v(true)
            dirty
          })
          |> ignore
          ({
            review = absent
            review
          })
          |> ignore
          invoke(status, [v("Review edits are unsaved")]) |> ignore
        }
        undef()
      }),
    ])
    |> ignore
  }
  call(invoke(by_id, [v("save")]), "addEventListener", [
    v("click"),
    invoke(run, [
      v(() => {
        promise(() => {
          @host.checked(() => {
            invoke(need, [active, v("Import or reopen a dossier first")])
          })
          |> ignore
          @host.checked(() => {
            invoke(need, [
              v(!truthy(unknown)),
              v("Reconcile the unknown save first"),
            ])
          })
          |> ignore
          let reviewer = @host.checked(() => {
            call(prop(invoke(by_id, [v("reviewer")]), "value"), "trim", [])
          })
          let choice = @host.checked(() => {
            call(prop(invoke(by_id, [v("choice")]), "value"), "trim", [])
          })
          let rationale = @host.checked(() => {
            call(prop(invoke(by_id, [v("rationale")]), "value"), "trim", [])
          })
          @host.checked(() => {
            invoke(need, [
              fallback(
                then_value(
                  then_value(v(!truthy(reviewer)), () => v(!truthy(choice))),
                  () => v(!truthy(rationale)),
                ),
                () => {
                  then_value(then_value(reviewer, () => rationale), () => {
                    fallback(v(same(choice, v("none"))), () => {
                      call(prop(active, "alternatives"), "some", [
                        v((item : V) => {
                          v(same(prop(item, "session_id"), choice))
                        }),
                      ])
                    })
                  })
                },
              ),
              v(
                "For a digital review, enter your name, an exact session ID or none, and a reason",
              ),
            ])
          })
          |> ignore
          @host.checked(() => {
            review = if truthy(reviewer) {
              obj([
                (
                  "dossierDigest",
                  prop(prop(active, "envelope"), "dossier_digest"),
                ),
                ("reviewer", reviewer),
                ("choice", choice),
                ("rationale", rationale),
                ("authority", v("digital-only")),
              ])
            } else {
              absent
            }
            review
          })
          |> ignore
          let version = edit_version
          let attempted = wrap_async(() => {
            ({
              observed = wait(() => {
                call(invoke(store, []), "save", [active, review, observed])
              })
              observed
            })
            |> ignore
            @host.checked(() => {
              dirty = v(!same(edit_version, version))
              dirty
            })
            |> ignore
            if truthy(dirty) {
              @host.checked(() => {
                review = absent
                review
              })
              |> ignore
            }
            @host.checked(() => {
              invoke(status, [
                if truthy(dirty) {
                  v("Earlier review was saved; newer edits are still unsaved")
                } else {
                  v(
                    "Saved and read back exact evidence and digital review in this browser",
                  )
                },
              ])
            })
            |> ignore
            fallthrough
          })
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => {
              let error_value = thrown
              @host.checked(() => {
                unknown = v(true)
                unknown
              })
              |> ignore
              return @host.reject(error_value)
            }
          }
          undef()
        })
      }),
    ]),
  ])
  |> ignore
  call(invoke(by_id, [v("reconcile")]), "addEventListener", [
    v("click"),
    invoke(run, [
      v(() => {
        promise(() => {
          ({
            let arguments : FixedArray[V] = [
              wait(() => {
                call(invoke(store, []), "reconcile", [
                  fallback(opt(opt(active, "dossier"), "study_id"), () => {
                    prop(invoke(by_id, [v("id")]), "value")
                  }),
                  fallback(opt(opt(active, "dossier"), "revision"), () => {
                    prop(invoke(by_id, [v("revision")]), "value")
                  }),
                ])
              }),
            ]
            @host.checked(() => invoke(status, arguments))
          })
          |> ignore
          @host.checked(() => {
            unknown = v(false)
            unknown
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
          @host.checked(() => {
            invoke(need, [
              then_value(then_value(active, () => v(!truthy(dirty))), () => {
                v(!truthy(unknown))
              }),
              v("Save and confirm this revision before exporting"),
            ])
          })
          |> ignore
          let version = edit_version
          let selected = active
          let loaded = wait(() => {
            call(invoke(store, []), "open", [
              prop(prop(active, "dossier"), "study_id"),
              prop(prop(active, "dossier"), "revision"),
            ])
          })
          @host.checked(() => {
            invoke(need, [
              then_value(
                then_value(
                  then_value(v(same(edit_version, version)), () => {
                    v(same(active, selected))
                  }),
                  () => v(!truthy(dirty)),
                ),
                () => v(!truthy(unknown)),
              ),
              v(
                "Edits changed during export; save the current review before exporting",
              ),
            ])
          })
          |> ignore
          @host.checked(() => {
            invoke(need, [
              v(same(prop(loaded, "observed"), observed)),
              v("Saved evidence changed; reopen it before export"),
            ])
          })
          |> ignore
          let item = @host.checked(() => {
            call(prop(prop(loaded, "study"), "alternatives"), "find", [
              v((item : V) => {
                v(
                  same(
                    prop(item, "session_id"),
                    call(
                      prop(invoke(by_id, [v("export-session")]), "value"),
                      "trim",
                      [],
                    ),
                  ),
                )
              }),
            ])
          })
          @host.checked(() => {
            invoke(need, [item, v("Enter the exact session ID to export")])
          })
          |> ignore
          let url = @host.checked(() => {
            call(global_value("URL"), "createObjectURL", [
              make(global_value("Blob"), [
                sequence([prop(item, "resultText")]),
                obj([("type", v("application/json"))]),
              ]),
            ])
          })
          let link = @host.checked(() => {
            call(document, "createElement", [v("a")])
          })
          @host.checked(() => put(link, "href", url)) |> ignore
          @host.checked(() => {
            put(
              link,
              "download",
              v(
                string(prop(prop(active, "dossier"), "study_id")) +
                "-" +
                string(prop(prop(active, "dossier"), "revision")) +
                "-" +
                string(prop(item, "session_id")) +
                "-digital-result.json",
              ),
            )
          })
          |> ignore
          @host.checked(() => call(link, "click", [])) |> ignore
          @host.checked(() => {
            call(global_value("URL"), "revokeObjectURL", [url])
          })
          |> ignore
          @host.checked(() => {
            invoke(status, [
              v(
                "Prepared exact digital result download " +
                string(prop(item, "result_digest")) +
                ". MoonFlow delivery and MoonRobo acknowledgement remain pending; no physical authority",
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
  invoke(prop(prop(api_bindings, "dependency_6"), "bindStudyArchive"), [
    document,
    panel,
    obj([
      (
        "inspect",
        v((text : V) => {
          invoke(prop(prop(api_bindings, "dependency_6"), "readStudyArchive"), [
            text,
            v(read_study_record),
            v(sha256),
          ])
        }),
      ),
      (
        "export",
        v(() => {
          promise(() => {
            @host.checked(() => {
              invoke(need, [
                then_value(
                  then_value(then_value(active, () => v(!truthy(dirty))), () => {
                    v(!truthy(unknown))
                  }),
                  () => v(!truthy(busy)),
                ),
                v(
                  "Save and confirm the open study before exporting its archive",
                ),
              ])
            })
            |> ignore
            @host.checked(() => {
              busy = v(true)
              busy
            })
            |> ignore
            let attempted = wrap_async(() => {
              let selected = active
              let version = edit_version
              let selected_store = @host.checked(() => invoke(store, []))
              let id = prop(prop(selected, "dossier"), "study_id")
              let revision = prop(prop(selected, "dossier"), "revision")
              let key = @host.checked(() => invoke(key_for, [id, revision]))
              @host.checked(() => {
                invoke(need, [
                  v(
                    same(
                      call(prop(selected_store, "storage"), "getItem", [
                        combine(key, v("/pending")),
                      ]),
                      absent,
                    ),
                  ),
                  v("Reconcile the unresolved save before exporting"),
                ])
              })
              |> ignore
              let loaded = wait(() => {
                call(selected_store, "open", [id, revision, observed])
              })
              let text = wait(() => {
                invoke(
                  prop(prop(api_bindings, "dependency_6"), "createStudyArchive"),
                  [prop(loaded, "observed"), v(read_study_record), v(sha256)],
                )
              })
              @host.checked(() => {
                invoke(need, [
                  then_value(
                    then_value(
                      then_value(v(same(selected, active)), () => {
                        v(same(version, edit_version))
                      }),
                      () => v(!truthy(dirty)),
                    ),
                    () => v(!truthy(unknown)),
                  ),
                  v(
                    "Review edits changed during export; save them before trying again",
                  ),
                ])
              })
              |> ignore
              @host.checked(() => {
                invoke(need, [
                  then_value(
                    v(
                      same(
                        call(prop(selected_store, "storage"), "getItem", [key]),
                        observed,
                      ),
                    ),
                    () => {
                      v(
                        same(
                          call(prop(selected_store, "storage"), "getItem", [
                            combine(key, v("/pending")),
                          ]),
                          absent,
                        ),
                      )
                    },
                  ),
                  v(
                    "Saved review changed during export; reopen before trying again",
                  ),
                ])
              })
              |> ignore
              return obj([
                ("text", text),
                (
                  "filename",
                  v(
                    string(id) + "-" + string(revision) + "-reviewed-study.json",
                  ),
                ),
              ])
            })
            @host.checked(() => {
              busy = v(false)
              busy
            })
            |> ignore
            match attempted {
              Ok(value) => return value
              Err(thrown) => return @host.reject(thrown)
            }
          })
        }),
      ),
      (
        "restore",
        v((text : V) => {
          promise(() => {
            @host.checked(() => {
              invoke(need, [
                then_value(
                  then_value(v(!truthy(dirty)), () => v(!truthy(unknown))),
                  () => v(!truthy(busy)),
                ),
                v(
                  "Save or explicitly discard current edits and reconcile unknown saves before restoring an archive",
                ),
              ])
            })
            |> ignore
            @host.checked(() => {
              busy = v(true)
              busy
            })
            |> ignore
            let attempted = wrap_async(() => {
              let version = edit_version
              let selected = active
              let checked = wait(() => {
                invoke(
                  prop(prop(api_bindings, "dependency_6"), "readStudyArchive"),
                  [text, v(read_study_record), v(sha256)],
                )
              })
              @host.checked(() => {
                invoke(need, [
                  then_value(
                    then_value(
                      then_value(v(same(version, edit_version)), () => {
                        v(same(selected, active))
                      }),
                      () => v(!truthy(dirty)),
                    ),
                    () => v(!truthy(unknown)),
                  ),
                  v(
                    "Current edits changed during archive checking; keep this draft and retry",
                  ),
                ])
              })
              |> ignore
              wait(() => call(invoke(store, []), "restoreArchive", [text]))
              |> ignore
              return v(
                string(
                  prop(prop(prop(checked, "study"), "dossier"), "study_id"),
                ) +
                " / " +
                string(
                  prop(prop(prop(checked, "study"), "dossier"), "revision"),
                ),
              )
            })
            @host.checked(() => {
              busy = v(false)
              busy
            })
            |> ignore
            match attempted {
              Ok(value) => return value
              Err(thrown) => return @host.reject(thrown)
            }
          })
        }),
      ),
    ]),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_0"), "bindMissionAuthoring"), [
    document,
    v(() => { return active }),
    merge([
      obj([("storageFactory", storage_factory)]),
      if truthy(run_client) {
        obj([("client", run_client)])
      } else {
        obj([])
      },
      obj([
        ("context", v(() => sequence([edit_version, dirty, unknown, busy]))),
        (
          "deliver",
          v((checked : V) => {
            promise(() => {
              @host.checked(() => {
                invoke(need, [
                  then_value(
                    then_value(v(!truthy(dirty)), () => v(!truthy(unknown))),
                    () => v(!truthy(busy)),
                  ),
                  v(
                    "Save or explicitly discard current study edits before opening the retained run result",
                  ),
                ])
              })
              |> ignore
              @host.checked(() => {
                busy = v(true)
                busy
              })
              |> ignore
              let attempted = wrap_async(() => {
                let version = edit_version
                let selected = active
                let storage = @host.checked(() => invoke(storage_factory, []))
                let key = @host.checked(() => {
                  invoke(key_for, [
                    prop(prop(checked, "dossier"), "study_id"),
                    prop(prop(checked, "dossier"), "revision"),
                  ])
                })
                @host.checked(() => {
                  invoke(need, [
                    v(
                      !truthy(
                        call(storage, "getItem", [combine(key, v("/pending"))]),
                      ),
                    ),
                    v(
                      "Target result has an interrupted save. Reconcile it before opening the retained result",
                    ),
                  ])
                })
                |> ignore
                let saved = if truthy(call(storage, "getItem", [key])) {
                  wait(() => {
                    call(
                      make(prop(api_bindings, "StudyStore"), [storage]),
                      "open",
                      [
                        prop(prop(checked, "dossier"), "study_id"),
                        prop(prop(checked, "dossier"), "revision"),
                      ],
                    )
                  })
                } else {
                  absent
                }
                @host.checked(() => {
                  invoke(need, [
                    fallback(v(!truthy(saved)), () => {
                      v(
                        same(
                          prop(prop(saved, "study"), "text"),
                          prop(checked, "text"),
                        ),
                      )
                    }),
                    v(
                      "Different local evidence already uses this study/revision; preserve both and choose a new revision",
                    ),
                  ])
                })
                |> ignore
                @host.checked(() => {
                  invoke(need, [
                    then_value(
                      then_value(
                        then_value(v(same(version, edit_version)), () => {
                          v(same(selected, active))
                        }),
                        () => v(!truthy(dirty)),
                      ),
                      () => v(!truthy(unknown)),
                    ),
                    v(
                      "Current review changed while importing; retained result remains available",
                    ),
                  ])
                })
                |> ignore
                @host.checked(() => {
                  active = checked
                  active
                })
                |> ignore
                @host.checked(() => {
                  review = fallback(opt(saved, "review"), () => absent)
                  review
                })
                |> ignore
                @host.checked(() => {
                  observed = fallback(opt(saved, "observed"), () => absent)
                  observed
                })
                |> ignore
                @host.checked(() => {
                  dirty = v(!truthy(saved))
                  dirty
                })
                |> ignore
                @host.checked(() => {
                  put(
                    invoke(by_id, [v("id")]),
                    "value",
                    prop(prop(checked, "dossier"), "study_id"),
                  )
                })
                |> ignore
                @host.checked(() => {
                  put(
                    invoke(by_id, [v("revision")]),
                    "value",
                    prop(prop(checked, "dossier"), "revision"),
                  )
                })
                |> ignore
                @host.checked(() => {
                  put(
                    invoke(by_id, [v("reviewer")]),
                    "value",
                    fallback(opt(review, "reviewer"), () => v("")),
                  )
                })
                |> ignore
                @host.checked(() => {
                  put(
                    invoke(by_id, [v("choice")]),
                    "value",
                    fallback(opt(review, "choice"), () => v("")),
                  )
                })
                |> ignore
                @host.checked(() => {
                  put(
                    invoke(by_id, [v("rationale")]),
                    "value",
                    fallback(opt(review, "rationale"), () => v("")),
                  )
                })
                |> ignore
                @host.checked(() => {
                  invoke(status, [
                    if truthy(saved) {
                      v(
                        "Reopened actual native result and its own saved digital review",
                      )
                    } else {
                      v(
                        "Imported actual native result automatically. Inspect the comparison, then save a new digital review before authoring a Book outcome",
                      )
                    },
                  ])
                })
                |> ignore
                fallthrough
              })
              @host.checked(() => {
                busy = v(false)
                busy
              })
              |> ignore
              @host.checked(() => invoke(render, [])) |> ignore
              match attempted {
                Ok(value) => if !same(value, fallthrough) { return value }
                Err(thrown) => return @host.reject(thrown)
              }
              undef()
            })
          }),
        ),
      ]),
    ]),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_1"), "bindMissionOutcome"), [
    document,
    v(() => {
      promise(() => {
        @host.checked(() => {
          invoke(need, [
            then_value(
              then_value(then_value(active, () => v(!truthy(dirty))), () => {
                v(!truthy(unknown))
              }),
              () => v(!truthy(busy)),
            ),
            v("Save and confirm the study and named digital review first"),
          ])
        })
        |> ignore
        let selected = active
        let version = edit_version
        let loaded = wait(() => {
          call(invoke(store, []), "open", [
            prop(prop(active, "dossier"), "study_id"),
            prop(prop(active, "dossier"), "revision"),
          ])
        })
        @host.checked(() => {
          invoke(need, [
            then_value(
              then_value(
                then_value(
                  then_value(v(same(selected, active)), () => {
                    v(same(edit_version, version))
                  }),
                  () => v(!truthy(dirty)),
                ),
                () => v(!truthy(unknown)),
              ),
              () => v(same(prop(loaded, "observed"), observed)),
            ),
            v(
              "Study changed during outcome export; reopen and save before retrying",
            ),
          ])
        })
        |> ignore
        return loaded
      })
    }),
    v((received : V) => {
      promise(() => {
        @host.checked(() => {
          invoke(need, [
            then_value(
              then_value(v(!truthy(dirty)), () => v(!truthy(unknown))),
              () => v(!truthy(busy)),
            ),
            v(
              "Save or explicitly discard current study edits before reopening a received outcome",
            ),
          ])
        })
        |> ignore
        @host.checked(() => {
          busy = v(true)
          busy
        })
        |> ignore
        let attempted = wrap_async(() => {
          let version = edit_version
          let selected = active
          let checked = wait(() => read_study(prop(received, "text")))
          let storage = @host.checked(() => invoke(storage_factory, []))
          let key = @host.checked(() => {
            invoke(key_for, [
              prop(prop(checked, "dossier"), "study_id"),
              prop(prop(checked, "dossier"), "revision"),
            ])
          })
          @host.checked(() => {
            invoke(need, [
              v(
                !truthy(call(storage, "getItem", [combine(key, v("/pending"))])),
              ),
              v(
                "Target study has an interrupted save. Reconcile it before reopening this received outcome",
              ),
            ])
          })
          |> ignore
          let raw_value = @host.checked(() => call(storage, "getItem", [key]))
          let saved = if truthy(raw_value) {
            wait(() => {
              call(make(prop(api_bindings, "StudyStore"), [storage]), "open", [
                prop(prop(checked, "dossier"), "study_id"),
                prop(prop(checked, "dossier"), "revision"),
              ])
            })
          } else {
            absent
          }
          @host.checked(() => {
            invoke(need, [
              fallback(v(!truthy(saved)), () => {
                v(
                  same(
                    prop(prop(saved, "study"), "text"),
                    prop(checked, "text"),
                  ),
                )
              }),
              v(
                "A different local study uses this identity; keep both files and resolve explicitly",
              ),
            ])
          })
          |> ignore
          @host.checked(() => {
            invoke(need, [
              then_value(
                then_value(
                  then_value(v(same(version, edit_version)), () => {
                    v(same(selected, active))
                  }),
                  () => v(!truthy(dirty)),
                ),
                () => v(!truthy(unknown)),
              ),
              v("Current study changed during reopen; your edits were kept"),
            ])
          })
          |> ignore
          @host.checked(() => {
            active = checked
            active
          })
          |> ignore
          @host.checked(() => {
            review = fallback(opt(saved, "review"), () => absent)
            review
          })
          |> ignore
          @host.checked(() => {
            observed = fallback(opt(saved, "observed"), () => absent)
            observed
          })
          |> ignore
          @host.checked(() => {
            dirty = v(!truthy(saved))
            dirty
          })
          |> ignore
          @host.checked(() => {
            put(
              invoke(by_id, [v("id")]),
              "value",
              prop(prop(checked, "dossier"), "study_id"),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              invoke(by_id, [v("revision")]),
              "value",
              prop(prop(checked, "dossier"), "revision"),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              invoke(by_id, [v("reviewer")]),
              "value",
              fallback(opt(review, "reviewer"), () => v("")),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              invoke(by_id, [v("choice")]),
              "value",
              fallback(opt(review, "choice"), () => v("")),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              invoke(by_id, [v("rationale")]),
              "value",
              fallback(opt(review, "rationale"), () => v("")),
            )
          })
          |> ignore
          @host.checked(() => {
            invoke(status, [
              if truthy(saved) {
                v(
                  "Reopened original source study and its independently saved digital review",
                )
              } else {
                v(
                  "Reopened original source study from Book receipt. Save this local study when ready; Book review was not copied into digital reviewer controls",
                )
              },
            ])
          })
          |> ignore
          fallthrough
        })
        @host.checked(() => {
          busy = v(false)
          busy
        })
        |> ignore
        @host.checked(() => invoke(render, [])) |> ignore
        match attempted {
          Ok(value) => if !same(value, fallthrough) { return value }
          Err(thrown) => return @host.reject(thrown)
        }
        undef()
      })
    }),
  ])
  |> ignore
  invoke(render, []) |> ignore
  undef()
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  obj([
    ("sha256", v(sha256)),
    ("readStudy", v(read_study)),
    ("sensitivityRows", v(sensitivity_rows)),
    ("readStudyRecord", v(read_study_record)),
    ("STUDY_LIBRARY_LIMITS", k_study_library_limits),
    ("bindMissionStudy", v(bind_mission_study)),
  ])
}
