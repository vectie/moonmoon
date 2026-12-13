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
  then_value,
  default_value,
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
let need : Ref[V] = Ref(undef())

///|
let active : Ref[V] = Ref(undef())

///|
let run_id : Ref[V] = Ref(undef())

///|
let max_draft : Ref[V] = Ref(undef())

///|
let stable : Ref[V] = Ref(undef())

///|
let authored_inputs : Ref[V] = Ref(undef())

///|
fn verify_draft_result(frozen : V, checked : V) -> V {
  promise(() => {
    let group_1800 = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_7"), "readDraft"), [frozen])
    })
    let draft = prop(group_1800, "draft")
    let parent = prop(group_1800, "parent")
    @host.checked(() => {
      invoke(need.val, [
        then_value(
          then_value(
            then_value(
              v(
                same(
                  prop(prop(checked, "dossier"), "study_id"),
                  prop(draft, "study_id"),
                ),
              ),
              () => {
                v(
                  same(
                    prop(prop(checked, "dossier"), "revision"),
                    prop(draft, "revision"),
                  ),
                )
              },
            ),
            () => {
              v(
                same(
                  prop(prop(checked, "dossier"), "parent_digest"),
                  prop(draft, "parent_digest"),
                ),
              )
            },
          ),
          () => {
            v(
              same(
                invoke(stable.val, [prop(prop(checked, "dossier"), "site")]),
                invoke(stable.val, [prop(prop(parent, "dossier"), "site")]),
              ),
            )
          },
        ),
        v("Native output does not bind the accepted draft identity and site"),
      ])
    })
    |> ignore
    let suffix = call(
      wait(() => {
        invoke(prop(prop(api_bindings, "dependency_8"), "sha256"), [frozen])
      }),
      "slice",
      [v(7), v(23)],
    )
    let variants = @host.checked(() => {
      invoke(prop(prop(api_bindings, "dependency_7"), "draftVariants"), [draft])
    })
    let sessions = @host.checked(() => {
      sequence(
        spread([
          sequence([combine(combine(v("authored-"), suffix), v("-reference"))]),
          v(
            call(global_value("Array"), "from", [
              call(variants, "map", [
                v((variant : V) => {
                  combine(
                    combine(combine(v("authored-"), suffix), v("-")),
                    prop(variant, "variant_id"),
                  )
                }),
              ]),
            ]),
          ),
        ]).cast(),
      )
    })
    @host.checked(() => {
      invoke(need.val, [
        v(
          same(
            invoke(stable.val, [
              call(prop(checked, "alternatives"), "map", [
                v((item : V) => prop(item, "session_id")),
              ]),
            ]),
            invoke(stable.val, [sessions]),
          ),
        ),
        v(
          "Native output does not bind the exact accepted session list and order",
        ),
      ])
    })
    |> ignore
    let parent_alternative = @host.checked(() => {
      call(prop(parent, "alternatives"), "find", [
        v((item : V) => {
          v(same(prop(item, "session_id"), prop(draft, "base_session_id")))
        }),
      ])
    })
    let baseline = @host.checked(() => {
      invoke(global_value("structuredClone"), [
        prop(parent_alternative, "design"),
      ])
    })
    if truthy(prop(draft, "robot_envelope_json")) {
      let group_2722 = wait(() => {
        invoke(prop(prop(api_bindings, "dependency_7"), "readRobotInput"), [
          prop(draft, "robot_envelope_json"),
        ])
      })
      let robot = prop(group_2722, "robot")
      @host.checked(() => put(baseline, "design_id", prop(robot, "design_id")))
      |> ignore
      @host.checked(() => put(baseline, "revision", prop(robot, "revision")))
      |> ignore
      @host.checked(() => {
        put(baseline, "robot_artifact", prop(robot, "robot_artifact"))
      })
      |> ignore
      @host.checked(() => {
        put(
          prop(baseline, "environment"),
          "calibration",
          merge([
            obj([]),
            prop(prop(baseline, "environment"), "calibration"),
            obj([
              ("qualified", v(false)),
              ("fault_models", sequence([])),
              ("testbed_reference", v("unqualified:robot-input-adoption")),
            ]),
          ]),
        )
      })
      |> ignore
    }
    let expected_baseline = @host.checked(() => {
      merge([
        obj([]),
        call(global_value("JSON"), "parse", [
          prop(parent_alternative, "baseline_json"),
        ]),
        obj([
          ("robot_artifact", prop(baseline, "robot_artifact")),
          ("calibration", prop(prop(baseline, "environment"), "calibration")),
        ]),
      ])
    })
    @host.checked(() => {
      invoke(need.val, [
        call(prop(checked, "alternatives"), "every", [
          v((item : V) => {
            v(
              same(
                invoke(stable.val, [
                  call(global_value("JSON"), "parse", [
                    prop(item, "baseline_json"),
                  ]),
                ]),
                invoke(stable.val, [expected_baseline]),
              ),
            )
          }),
        ]),
        v(
          "Native baseline does not bind accepted terrain, robot and calibration sources",
        ),
      ])
    })
    |> ignore
    let expected = @host.checked(() => {
      sequence(
        spread([
          sequence([baseline]),
          v(
            call(global_value("Array"), "from", [
              call(variants, "map", [
                v((variant : V) => {
                  let design = invoke(global_value("structuredClone"), [
                    baseline,
                  ])
                  let e = prop(variant, "edits")
                  put(prop(design, "mission"), "route_id", prop(e, "route_id"))
                  |> ignore
                  put(
                    design,
                    "scenario",
                    merge([
                      obj([]),
                      prop(design, "scenario"),
                      obj([
                        (
                          "scenario_id",
                          combine(v("authored-"), prop(variant, "variant_id")),
                        ),
                        ("seed", prop(e, "seed")),
                        (
                          "scenario_kind",
                          if truthy(prop(prop(e, "injected_faults"), "length")) {
                            v("fault-injection")
                          } else {
                            v("nominal")
                          },
                        ),
                        (
                          "injected_faults",
                          sequence(
                            spread([
                              v(
                                call(global_value("Array"), "from", [
                                  prop(e, "injected_faults"),
                                ]),
                              ),
                            ]).cast(),
                          ),
                        ),
                      ]),
                    ]),
                  )
                  |> ignore
                  put(
                    prop(design, "environment"),
                    "path_cells",
                    invoke(global_value("structuredClone"), [
                      prop(e, "path_cells"),
                    ]),
                  )
                  |> ignore
                  put(
                    prop(prop(design, "environment"), "illumination"),
                    "terrain_available_energy_wh",
                    prop(e, "terrain_available_energy_wh"),
                  )
                  |> ignore
                  put(
                    prop(prop(design, "verification_criteria"), "path"),
                    "commanded_speed_mps",
                    prop(e, "commanded_speed_mps"),
                  )
                  |> ignore
                  return design
                }),
              ]),
            ]),
          ),
        ]).cast(),
      )
    })
    @host.checked(() => {
      call(prop(checked, "alternatives"), "forEach", [
        v((item : V, index : V) => {
          invoke(need.val, [
            v(
              same(
                invoke(stable.val, [
                  invoke(authored_inputs.val, [prop(item, "design")]),
                ]),
                invoke(stable.val, [
                  invoke(authored_inputs.val, [lookup(expected, index)]),
                ]),
              ),
            ),
            combine(
              v(
                "Native design does not bind accepted inputs and safety constraints for ",
              ),
              lookup(sessions, index),
            ),
          ])
        }),
      ])
    })
    |> ignore
    if truthy(prop(draft, "variants")) {
      let descriptions = @host.checked(() => {
        call(
          call(prop(prop(checked, "dossier"), "limitations"), "filter", [
            v((line : V) => call(line, "startsWith", [v("Authored variant: ")])),
          ]),
          "map",
          [
            v((line : V) => {
              call(global_value("JSON"), "parse", [
                call(line, "slice", [prop(v("Authored variant: "), "length")]),
              ])
            }),
          ],
        )
      })
      @host.checked(() => {
        invoke(need.val, [
          v(
            same(
              invoke(stable.val, [descriptions]),
              invoke(stable.val, [
                call(variants, "map", [
                  v((arg_0 : V) => {
                    let group_4571 = arg_0
                    let variant_id = prop(group_4571, "variant_id")
                    let name = prop(group_4571, "name")
                    let edits = prop(group_4571, "edits")
                    obj([
                      ("variant_id", variant_id),
                      ("name", name),
                      ("assumption_note", prop(edits, "assumption_note")),
                    ])
                  }),
                ]),
              ]),
            ),
          ),
          v(
            "Native variant names and assumptions do not bind the accepted draft",
          ),
        ])
      })
      |> ignore
    }
    return sessions
  })
}

///|
fn create_mission_host(arg_0 : V) -> V {
  promise(() => {
    let group_4805 = arg_0
    let cli_path = prop(group_4805, "cliPath")
    let mut root = prop(group_4805, "root")
    let mut static_root = prop(group_4805, "staticRoot")
    let port = default_value(prop(group_4805, "port"), () => v(8766))
    @host.checked(() => {
      invoke(need.val, [
        then_value(
          then_value(
            invoke(prop(prop(api_bindings, "dependency_4"), "isAbsolute"), [
              cli_path,
            ]),
            () => {
              invoke(prop(prop(api_bindings, "dependency_4"), "isAbsolute"), [
                root,
              ])
            },
          ),
          () => {
            invoke(prop(prop(api_bindings, "dependency_4"), "isAbsolute"), [
              static_root,
            ])
          },
        ),
        v("Host paths must be absolute local paths"),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need.val, [
        then_value(
          then_value(call(global_value("Number"), "isInteger", [port]), () => {
            v(number(port) >= 0.0)
          }),
          () => v(number(port) <= 65535.0),
        ),
        v("Invalid loopback port"),
      ])
    })
    |> ignore
    wait(() => {
      invoke(prop(prop(api_bindings, "dependency_3"), "mkdir"), [
        root,
        obj([("recursive", v(true)), ("mode", v(448))]),
      ])
    })
    |> ignore
    ({
      root = wait(() => {
        invoke(prop(prop(api_bindings, "dependency_3"), "realpath"), [root])
      })
      root
    })
    |> ignore
    ({
      static_root = wait(() => {
        invoke(prop(prop(api_bindings, "dependency_3"), "realpath"), [
          static_root,
        ])
      })
      static_root
    })
    |> ignore
    let mut lock = undef()
    let attempted = wrap_async(() => {
      ({
        lock = wait(() => {
          invoke(prop(prop(api_bindings, "dependency_3"), "open"), [
            invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
              root,
              v("host.lock"),
            ]),
            v("wx"),
            v(384),
          ])
        })
        lock
      })
      |> ignore
      fallthrough
    })
    match attempted {
      Ok(value) => if !same(value, fallthrough) { return value }
      Err(thrown) => {
        ignore(thrown)
        return @host.reject(
          make(global_value("Error"), [
            v(
              "Run storage is already locked. If a host crashed, stop any old native processes, then remove host.lock explicitly before restarting",
            ),
          ]),
        )
      }
    }
    wait(() => {
      call(lock, "writeFile", [
        call(global_value("JSON"), "stringify", [
          obj([
            ("pid", prop(global_value("process"), "pid")),
            (
              "created_at",
              call(make(global_value("Date"), []), "toISOString", []),
            ),
          ]),
        ]),
      ])
    })
    |> ignore
    let runs = @host.checked(() => make(global_value("Map"), []))
    let processes = @host.checked(() => make(global_value("Map"), []))
    let mut closing = v(false)
    let mut working = v(false)
    let mut gate = @host.checked(() => {
      call(global_value("Promise"), "resolve", [])
    })
    let mut writes = @host.checked(() => {
      call(global_value("Promise"), "resolve", [])
    })
    let mut origin = v("")
    let serial = v((action : V) => {
      let next = call(gate, "then", [action])
      ({
        gate = call(next, "catch", [v(() => undef())])
        gate
      })
      |> ignore
      return next
    })
    let directory = v((id : V) => {
      invoke(prop(prop(api_bindings, "dependency_4"), "join"), [root, id])
    })
    let publish = v((run : V) => {
      merge([obj([]), run, obj([("physical_execution_allowed", v(false))])])
    })
    let save = v((run : V) => {
      put(
        run,
        "updated_at",
        call(make(global_value("Date"), []), "toISOString", []),
      )
      |> ignore
      let path = invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
        invoke(directory, [prop(run, "run_id")]),
        v("state.json"),
      ])
      let bytes = combine(
        call(global_value("JSON"), "stringify", [
          invoke(publish, [run]),
          absent,
          v(2),
        ]),
        v("\n"),
      )
      let write = call(writes, "then", [
        v(() => {
          promise(() => {
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_3"), "writeFile"), [
                combine(path, v(".next")),
                bytes,
                obj([("mode", v(384))]),
              ])
            })
            |> ignore
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_3"), "rename"), [
                combine(path, v(".next")),
                path,
              ])
            })
            |> ignore
            undef()
          })
        }),
      ])
      ({
        writes = call(write, "catch", [v(() => undef())])
        writes
      })
      |> ignore
      return write
    })
    let native = v((run : V, args : V) => {
      make(global_value("Promise"), [
        v((resolve_native : V) => {
          let child = invoke(
            prop(prop(api_bindings, "dependency_1"), "spawn"),
            [
              cli_path,
              args,
              obj([
                ("shell", v(false)),
                ("cwd", invoke(directory, [prop(run, "run_id")])),
                (
                  "env",
                  obj([
                    (
                      "PATH",
                      fallback(
                        prop(prop(global_value("process"), "env"), "PATH"),
                        () => v(""),
                      ),
                    ),
                  ]),
                ),
                ("stdio", sequence([v("ignore"), v("pipe"), v("pipe")])),
                ("windowsHide", v(true)),
              ]),
            ],
          )
          call(processes, "set", [prop(run, "run_id"), child]) |> ignore
          let mut output = v("")
          let mut error_value = v("")
          let mut spawn_error = v("")
          call(child, "once", [
            v("spawn"),
            v(() => {
              if truthy(v(same(prop(run, "state"), v("starting")))) {
                put(run, "state", v("running")) |> ignore
                put(
                  run,
                  "message",
                  v(
                    "Native mission_study process started; no percentage estimate",
                  ),
                )
                |> ignore
                ({
                  call(invoke(save, [run]), "catch", [
                    v((value : V) => {
                      ({
                        spawn_error = combine(
                          v("Could not retain process-start state: "),
                          prop(value, "message"),
                        )
                        spawn_error
                      })
                      |> ignore
                      call(child, "kill", [v("SIGTERM")]) |> ignore
                      undef()
                    }),
                  ])
                  |> ignore
                  undef()
                })
                |> ignore
              }
              undef()
            }),
          ])
          |> ignore
          call(prop(child, "stdout"), "on", [
            v("data"),
            v((bytes : V) => {
              ({
                output = call(
                  combine(output, call(bytes, "toString", [])),
                  "slice",
                  [v(-16384.0)],
                )
                output
              })
              |> ignore
              undef()
            }),
          ])
          |> ignore
          call(prop(child, "stderr"), "on", [
            v("data"),
            v((bytes : V) => {
              ({
                error_value = call(
                  combine(error_value, call(bytes, "toString", [])),
                  "slice",
                  [v(-16384.0)],
                )
                error_value
              })
              |> ignore
              undef()
            }),
          ])
          |> ignore
          call(child, "on", [
            v("error"),
            v((value : V) => {
              ({
                spawn_error = prop(value, "message")
                spawn_error
              })
              |> ignore
              undef()
            }),
          ])
          |> ignore
          call(child, "on", [
            v("close"),
            v((code : V, signal : V) => {
              call(processes, "delete", [prop(run, "run_id")]) |> ignore
              invoke(resolve_native, [
                obj([
                  ("code", code),
                  ("signal", signal),
                  ("output", output),
                  ("error", fallback(spawn_error, () => error_value)),
                ]),
              ])
              |> ignore
              undef()
            }),
          ])
          |> ignore
          undef()
        }),
      ])
    })
    let result_path = v((run : V) => {
      invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
        invoke(directory, [prop(run, "run_id")]),
        v("output"),
        v(".moonsuite/products/moonmoon/mission-studies"),
        prop(run, "study_id"),
        prop(run, "revision"),
        v("dossier.json"),
      ])
    })
    let inspect_result = v((run : V) => {
      promise(() => {
        let path = @host.checked(() => invoke(result_path, [run]))
        ({
          let arguments : FixedArray[V] = [
            call(
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_3"), "realpath"), [
                  path,
                ])
              }),
              "startsWith",
              [combine(invoke(directory, [prop(run, "run_id")]), v("/"))],
            ),
            v("Retained result escaped its local run directory"),
          ]
          @host.checked(() => invoke(need.val, arguments))
        })
        |> ignore
        let file = wait(() => {
          invoke(prop(prop(api_bindings, "dependency_3"), "stat"), [path])
        })
        @host.checked(() => {
          invoke(need.val, [
            then_value(call(file, "isFile", []), () => {
              v(number(prop(file, "size")) <= 8388608.0)
            }),
            v("Retained dossier is missing or too large"),
          ])
        })
        |> ignore
        let text = wait(() => {
          invoke(prop(prop(api_bindings, "dependency_3"), "readFile"), [
            path,
            v("utf8"),
          ])
        })
        let checked = wait(() => {
          invoke(prop(prop(api_bindings, "dependency_8"), "readStudy"), [text])
        })
        @host.checked(() => {
          invoke(need.val, [
            then_value(
              then_value(
                v(
                  same(
                    prop(prop(checked, "dossier"), "study_id"),
                    prop(run, "study_id"),
                  ),
                ),
                () => {
                  v(
                    same(
                      prop(prop(checked, "dossier"), "revision"),
                      prop(run, "revision"),
                    ),
                  )
                },
              ),
              () => {
                v(
                  same(
                    prop(prop(checked, "dossier"), "parent_digest"),
                    prop(run, "parent_digest"),
                  ),
                )
              },
            ),
            v("Native output does not bind the accepted draft"),
          ])
        })
        |> ignore
        let frozen = wait(() => {
          invoke(prop(prop(api_bindings, "dependency_3"), "readFile"), [
            invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
              invoke(directory, [prop(run, "run_id")]),
              v("draft.json"),
            ]),
            v("utf8"),
          ])
        })
        let suffix = @host.checked(() => {
          call(prop(run, "run_id"), "slice", [v(4), v(20)])
        })
        ({
          let arguments : FixedArray[V] = [
            v(
              same(
                wait(() => {
                  invoke(prop(prop(api_bindings, "dependency_3"), "readFile"), [
                    invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                      invoke(directory, [prop(run, "run_id")]),
                      v("output/authored"),
                      suffix,
                      v("draft.json"),
                    ]),
                    v("utf8"),
                  ])
                }),
                frozen,
              ),
            ),
            v("Native output does not bind the exact accepted draft bytes"),
          ]
          @host.checked(() => invoke(need.val, arguments))
        })
        |> ignore
        wait(() => verify_draft_result(frozen, checked)) |> ignore
        let inspection = wait(() => {
          invoke(native, [run, sequence([v("inspect"), path])])
        })
        @host.checked(() => {
          invoke(need.val, [
            v(same(prop(inspection, "code"), v(0))),
            combine(
              v("Native replay inspection failed: "),
              fallback(prop(inspection, "error"), () => {
                prop(inspection, "output")
              }),
            ),
          ])
        })
        |> ignore
        ({
          let arguments : FixedArray[V] = [
            v(
              same(
                wait(() => {
                  invoke(prop(prop(api_bindings, "dependency_3"), "readFile"), [
                    path,
                    v("utf8"),
                  ])
                }),
                text,
              ),
            ),
            v("Native output changed during inspection"),
          ]
          @host.checked(() => invoke(need.val, arguments))
        })
        |> ignore
        return obj([("text", text), ("checked", checked)])
      })
    })
    let complete = v((run : V, arg_1 : V) => {
      promise(() => {
        let recovered = default_value(arg_1, () => v(false))
        let group_8898 = wait(() => invoke(inspect_result, [run]))
        let text = prop(group_8898, "text")
        let checked = prop(group_8898, "checked")
        if truthy(v(same(prop(run, "state"), v("cancelling")))) {
          @host.checked(() => put(run, "state", v("cancelled"))) |> ignore
          @host.checked(() => {
            put(
              run,
              "message",
              v(
                "Cancellation observed; any retained output is preserved without automatic import",
              ),
            )
          })
          |> ignore
          wait(() => invoke(save, [run])) |> ignore
          return undef()
        }
        @host.checked(() => {
          put(
            run,
            "dossier_digest",
            prop(prop(checked, "envelope"), "dossier_digest"),
          )
        })
        |> ignore
        put(
          run,
          "result_bytes_digest",
          wait(() => {
            invoke(prop(prop(api_bindings, "dependency_8"), "sha256"), [text])
          }),
        )
        |> ignore
        @host.checked(() => put(run, "state", v("completed"))) |> ignore
        @host.checked(() => {
          put(
            run,
            "message",
            if truthy(recovered) {
              v(
                "Recovered retained native dossier and independently replayed it; original process exit was not observed",
              )
            } else {
              v(
                "Native simulation exited successfully; retained dossier independently replayed",
              )
            },
          )
        })
        |> ignore
        @host.checked(() => put(run, "recovered_from_interruption", recovered))
        |> ignore
        let receipt = @host.checked(() => {
          invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
            invoke(directory, [prop(run, "run_id")]),
            v("receipt.json"),
          ])
        })
        let attempted = wrap_async(() => {
          wait(() => {
            invoke(prop(prop(api_bindings, "dependency_3"), "writeFile"), [
              receipt,
              combine(
                call(global_value("JSON"), "stringify", [
                  invoke(publish, [run]),
                  absent,
                  v(2),
                ]),
                v("\n"),
              ),
              obj([("flag", v("wx")), ("mode", v(384))]),
            ])
          })
          |> ignore
          fallthrough
        })
        match attempted {
          Ok(value) => if !same(value, fallthrough) { return value }
          Err(thrown) => {
            let error_value = thrown
            if truthy(v(!same(prop(error_value, "code"), v("EEXIST")))) {
              return @host.reject(error_value)
            }
            let retained = call(global_value("JSON"), "parse", [
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_3"), "readFile"), [
                  receipt,
                  v("utf8"),
                ])
              }),
            ])
            @host.checked(() => {
              invoke(need.val, [
                then_value(
                  then_value(
                    then_value(
                      v(same(prop(retained, "run_id"), prop(run, "run_id"))),
                      () => {
                        v(
                          same(
                            prop(retained, "draft_digest"),
                            prop(run, "draft_digest"),
                          ),
                        )
                      },
                    ),
                    () => {
                      v(
                        same(
                          prop(retained, "dossier_digest"),
                          prop(run, "dossier_digest"),
                        ),
                      )
                    },
                  ),
                  () => {
                    v(
                      same(
                        prop(retained, "result_bytes_digest"),
                        prop(run, "result_bytes_digest"),
                      ),
                    )
                  },
                ),
                v("Retained receipt conflicts with recovered native output"),
              ])
            })
            |> ignore
          }
        }
        wait(() => invoke(save, [run])) |> ignore
        undef()
      })
    })
    let mut pump = undef()
    pump = v(() => {
      promise(() => {
        if truthy(fallback(working, () => closing)) {
          return undef()
        }
        let run = @host.checked(() => {
          call(
            sequence(
              spread([
                v(
                  call(global_value("Array"), "from", [call(runs, "values", [])]),
                ),
              ]).cast(),
            ),
            "find",
            [v((item : V) => v(same(prop(item, "state"), v("queued"))))],
          )
        })
        if truthy(v(!truthy(run))) {
          return undef()
        }
        @host.checked(() => {
          working = v(true)
          working
        })
        |> ignore
        let attempted = wrap_async(() => {
          wait(() => {
            invoke(prop(prop(api_bindings, "dependency_3"), "access"), [
              cli_path,
              prop(
                prop(prop(api_bindings, "dependency_2"), "constants"),
                "X_OK",
              ),
            ])
          })
          |> ignore
          if truthy(
              fallback(v(!same(prop(run, "state"), v("queued"))), () => closing),
            ) {
            return undef()
          }
          @host.checked(() => put(run, "state", v("starting"))) |> ignore
          @host.checked(() => {
            put(run, "message", v("Launching the fixed local native simulator"))
          })
          |> ignore
          wait(() => invoke(save, [run])) |> ignore
          if truthy(v(same(prop(run, "state"), v("cancelling")))) {
            @host.checked(() => put(run, "state", v("cancelled"))) |> ignore
            @host.checked(() => {
              put(run, "message", v("Cancelled before native start"))
            })
            |> ignore
            wait(() => invoke(save, [run])) |> ignore
            return undef()
          }
          let result_value = wait(() => {
            invoke(native, [
              run,
              sequence([
                v("run-draft"),
                invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                  invoke(directory, [prop(run, "run_id")]),
                  v("draft.json"),
                ]),
                invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                  invoke(directory, [prop(run, "run_id")]),
                  v("output"),
                ]),
              ]),
            ])
          })
          if truthy(closing) {
            @host.checked(() => put(run, "state", v("interrupted"))) |> ignore
            @host.checked(() => {
              put(
                run,
                "message",
                v("Host shutdown; retained outputs require reconciliation"),
              )
            })
            |> ignore
            wait(() => invoke(save, [run])) |> ignore
            return undef()
          }
          @host.checked(() => put(run, "native_exit_observed", v(true)))
          |> ignore
          @host.checked(() => put(run, "exit_code", prop(result_value, "code")))
          |> ignore
          @host.checked(() => {
            put(run, "exit_signal", prop(result_value, "signal"))
          })
          |> ignore
          if truthy(v(same(prop(run, "state"), v("cancelling")))) {
            @host.checked(() => put(run, "state", v("cancelled"))) |> ignore
            @host.checked(() => {
              put(
                run,
                "message",
                v(
                  "Native process stopped after cancellation; partial outputs retained",
                ),
              )
            })
            |> ignore
          } else if truthy(v(!same(prop(result_value, "code"), v(0)))) {
            @host.checked(() => put(run, "state", v("failed"))) |> ignore
            @host.checked(() => {
              put(
                run,
                "message",
                combine(
                  v("Native simulation failed: "),
                  fallback(
                    fallback(prop(result_value, "error"), () => {
                      prop(result_value, "output")
                    }),
                    () => {
                      invoke(global_value("String"), [
                        prop(result_value, "code"),
                      ])
                    },
                  ),
                ),
              )
            })
            |> ignore
          } else {
            @host.checked(() => put(run, "state", v("verifying"))) |> ignore
            @host.checked(() => {
              put(
                run,
                "message",
                v(
                  "Native process exited successfully; replaying exact retained dossier",
                ),
              )
            })
            |> ignore
            wait(() => invoke(save, [run])) |> ignore
            wait(() => invoke(complete, [run])) |> ignore
            return undef()
          }
          wait(() => invoke(save, [run])) |> ignore
          fallthrough
        })
        {
          defer {
            @host.checked(() => {
              working = v(false)
              working
            })
            |> ignore
            if truthy(v(!truthy(closing))) {
              @host.checked(() => {
                invoke(global_value("queueMicrotask"), [
                  v(() => {
                    ({
                      invoke(pump, []) |> ignore
                      undef()
                    })
                    |> ignore
                    undef()
                  }),
                ])
              })
              |> ignore
            }
          }
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => {
              let error_value = thrown
              @host.checked(() => {
                put(
                  run,
                  "state",
                  if truthy(closing) {
                    v("interrupted")
                  } else if truthy(v(same(prop(run, "state"), v("cancelling")))) {
                    v("cancelled")
                  } else {
                    v("failed")
                  },
                )
              })
              |> ignore
              @host.checked(() => {
                put(run, "message", prop(error_value, "message"))
              })
              |> ignore
              wait(() => invoke(save, [run])) |> ignore
            }
          }
        }
        undef()
      })
    })
    let attempted = wrap_async(() => {
      for
        entry in entries(
          wait(() => {
            invoke(prop(prop(api_bindings, "dependency_3"), "readdir"), [
              root,
              obj([("withFileTypes", v(true))]),
            ])
          }),
        ) {
        if truthy(
            @host.checked(() => {
              v(!truthy(invoke(run_id.val, [prop(entry, "name")])))
            }),
          ) {
          continue
        }
        @host.checked(() => {
          invoke(need.val, [
            then_value(call(entry, "isDirectory", []), () => {
              v(!truthy(call(entry, "isSymbolicLink", [])))
            }),
            v("Run storage contains an unsafe directory"),
          ])
        })
        |> ignore
        let run = call(global_value("JSON"), "parse", [
          wait(() => {
            invoke(prop(prop(api_bindings, "dependency_3"), "readFile"), [
              invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                root,
                prop(entry, "name"),
                v("state.json"),
              ]),
              v("utf8"),
            ])
          }),
        ])
        let frozen = wait(() => {
          invoke(prop(prop(api_bindings, "dependency_3"), "readFile"), [
            invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
              root,
              prop(entry, "name"),
              v("draft.json"),
            ]),
            v("utf8"),
          ])
        })
        let loaded = wait(() => {
          invoke(prop(prop(api_bindings, "dependency_7"), "readDraft"), [frozen])
        })
        ({
          let arguments : FixedArray[V] = [
            then_value(
              then_value(
                then_value(
                  {
                    let condition = v(
                      same(prop(run, "run_id"), prop(entry, "name")),
                    )
                    if truthy(condition) {
                      v(
                        same(
                          prop(run, "run_id"),
                          combine(
                            v("run-"),
                            call(
                              wait(() => {
                                invoke(
                                  prop(
                                    prop(api_bindings, "dependency_8"),
                                    "sha256",
                                  ),
                                  [frozen],
                                )
                              }),
                              "slice",
                              [v(7)],
                            ),
                          ),
                        ),
                      )
                    } else {
                      condition
                    }
                  },
                  () => {
                    v(
                      same(
                        prop(run, "draft_digest"),
                        prop(
                          call(global_value("JSON"), "parse", [frozen]),
                          "draft_digest",
                        ),
                      ),
                    )
                  },
                ),
                () => {
                  v(
                    same(
                      prop(run, "study_id"),
                      prop(prop(loaded, "draft"), "study_id"),
                    ),
                  )
                },
              ),
              () => {
                v(
                  same(
                    prop(run, "revision"),
                    prop(prop(loaded, "draft"), "revision"),
                  ),
                )
              },
            ),
            v("Retained run identity changed"),
          ]
          @host.checked(() => invoke(need.val, arguments))
        })
        |> ignore
        if truthy(@host.checked(() => invoke(active.val, [prop(run, "state")]))) {
          @host.checked(() => put(run, "state", v("interrupted"))) |> ignore
          @host.checked(() => {
            put(
              run,
              "message",
              v(
                "Host stopped without a confirmed terminal result. Reconcile retained output; no process is claimed to be running",
              ),
            )
          })
          |> ignore
          wait(() => invoke(save, [run])) |> ignore
        }
        @host.checked(() => call(runs, "set", [prop(run, "run_id"), run]))
        |> ignore
      }
      fallthrough
    })
    match attempted {
      Ok(value) => if !same(value, fallthrough) { return value }
      Err(thrown) => {
        let error_value = thrown
        wait(() => call(lock, "close", [])) |> ignore
        wait(() => {
          invoke(prop(prop(api_bindings, "dependency_3"), "unlink"), [
            invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
              root,
              v("host.lock"),
            ]),
          ])
        })
        |> ignore
        return @host.reject(error_value)
      }
    }
    let send = v((response : V, code : V, body : V, arg_3 : V) => {
      let type_value = default_value(arg_3, () => {
        v("application/json; charset=utf-8")
      })
      call(response, "writeHead", [
        code,
        obj([
          ("Content-Type", type_value),
          ("Cache-Control", v("no-store")),
          ("X-Content-Type-Options", v("nosniff")),
          ("Cross-Origin-Resource-Policy", v("same-origin")),
          ("Referrer-Policy", v("no-referrer")),
        ]),
      ])
      |> ignore
      call(response, "end", [
        if truthy(v(same(v(type_name(body)), v("string")))) {
          body
        } else {
          call(global_value("JSON"), "stringify", [body])
        },
      ])
      |> ignore
      undef()
    })
    let body = v((request : V) => {
      promise(() => {
        @host.checked(() => {
          invoke(need.val, [
            v(
              same(
                lookup(prop(request, "headers"), v("content-type")),
                v("application/json"),
              ),
            ),
            v("Use application/json"),
          ])
        })
        |> ignore
        let mut size = v(0)
        let chunks = sequence([])
        // IncomingMessage is an asynchronous stream. Enforce the byte limit as
        // each chunk arrives, before buffering it or attempting to parse JSON.
        let stream = @host.checked(() => {
          call(request, "iterator", [obj([("destroyOnReturn", v(false))])])
        })
        while true {
          let item = wait(() => call(stream, "next", []))
          if truthy(prop(item, "done")) {
            break
          }
          let chunk = prop(item, "value")
          size = combine(size, prop(chunk, "length"))
          if number(size) > number(max_draft.val) * 2.0 + 1024.0 {
            wait(() => call(stream, "return", [])) |> ignore
            return @host.reject(
              make(global_value("Error"), [
                v("Request exceeds the frozen-input limit"),
              ]),
            )
          }
          @host.checked(() => call(chunks, "push", [chunk])) |> ignore
        }
        return @host.checked(() => {
          call(global_value("JSON"), "parse", [
            call(call(global_value("Buffer"), "concat", [chunks]), "toString", [
              v("utf8"),
            ]),
          ])
        })
      })
    })
    let api = v((request : V, response : V, path : V) => {
      promise(() => {
        @host.checked(() => {
          invoke(need.val, [
            v(
              same(
                lookup(prop(request, "headers"), v("x-moonmoon-local")),
                v("1"),
              ),
            ),
            v("Local UI request header required"),
          ])
        })
        |> ignore
        @host.checked(() => {
          invoke(need.val, [
            fallback(v(!truthy(prop(prop(request, "headers"), "origin"))), () => {
              v(same(prop(prop(request, "headers"), "origin"), origin))
            }),
            v("Cross-origin requests are refused"),
          ])
        })
        |> ignore
        @host.checked(() => {
          invoke(need.val, [
            fallback(
              v(!truthy(lookup(prop(request, "headers"), v("sec-fetch-site")))),
              () => {
                v(
                  same(
                    lookup(prop(request, "headers"), v("sec-fetch-site")),
                    v("same-origin"),
                  ),
                )
              },
            ),
            v("Cross-site requests are refused"),
          ])
        })
        |> ignore
        if truthy(
            then_value(v(same(path, v("/api/mission-runs"))), () => {
              v(same(prop(request, "method"), v("GET")))
            }),
          ) {
          return @host.checked(() => {
            invoke(send, [
              response,
              v(200),
              obj([
                (
                  "runs",
                  call(
                    sequence(
                      spread([
                        v(
                          call(global_value("Array"), "from", [
                            call(runs, "values", []),
                          ]),
                        ),
                      ]).cast(),
                    ),
                    "map",
                    [publish],
                  ),
                ),
              ]),
            ])
          })
        }
        if truthy(
            then_value(v(same(path, v("/api/mission-runs"))), () => {
              v(same(prop(request, "method"), v("POST")))
            }),
          ) {
          let group_14194 = wait(() => invoke(body, [request]))
          let draft_text = prop(group_14194, "draft_text")
          let loaded = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_7"), "readDraft"), [
              draft_text,
            ])
          })
          let draft = prop(loaded, "draft")
          let id = combine(
            v("run-"),
            call(
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_8"), "sha256"), [
                  draft_text,
                ])
              }),
              "slice",
              [v(7)],
            ),
          )
          let run = {
            let pending_item = invoke(serial, [
              v(() => {
                promise(() => {
                  if truthy(@host.checked(() => call(runs, "has", [id]))) {
                    return @host.checked(() => call(runs, "get", [id]))
                  }
                  @host.checked(() => {
                    invoke(need.val, [
                      v(number(prop(runs, "size")) < 32.0),
                      v(
                        "This local host retains 32 runs. Use a new private run-storage directory; existing evidence is never deleted automatically",
                      ),
                    ])
                  })
                  |> ignore
                  @host.checked(() => {
                    invoke(need.val, [
                      v(
                        !truthy(
                          call(
                            sequence(
                              spread([
                                v(
                                  call(global_value("Array"), "from", [
                                    call(runs, "values", []),
                                  ]),
                                ),
                              ]).cast(),
                            ),
                            "some",
                            [
                              v((item : V) => {
                                then_value(
                                  v(
                                    same(
                                      prop(item, "study_id"),
                                      prop(draft, "study_id"),
                                    ),
                                  ),
                                  () => {
                                    v(
                                      same(
                                        prop(item, "revision"),
                                        prop(draft, "revision"),
                                      ),
                                    )
                                  },
                                )
                              }),
                            ],
                          ),
                        ),
                      ),
                      v(
                        "This study/revision already has different frozen inputs. Choose a new revision",
                      ),
                    ])
                  })
                  |> ignore
                  wait(() => {
                    invoke(prop(prop(api_bindings, "dependency_3"), "mkdir"), [
                      invoke(directory, [id]),
                      obj([("mode", v(448))]),
                    ])
                  })
                  |> ignore
                  wait(() => {
                    invoke(
                      prop(prop(api_bindings, "dependency_3"), "writeFile"),
                      [
                        invoke(
                          prop(prop(api_bindings, "dependency_4"), "join"),
                          [invoke(directory, [id]), v("draft.json")],
                        ),
                        draft_text,
                        obj([("flag", v("wx")), ("mode", v(384))]),
                      ],
                    )
                  })
                  |> ignore
                  let item = @host.checked(() => {
                    obj([
                      ("contract_id", v("moonmoon.local-mission-run.v1")),
                      ("run_id", id),
                      ("study_id", prop(draft, "study_id")),
                      ("revision", prop(draft, "revision")),
                      ("parent_digest", prop(draft, "parent_digest")),
                      (
                        "draft_digest",
                        prop(
                          call(global_value("JSON"), "parse", [draft_text]),
                          "draft_digest",
                        ),
                      ),
                      (
                        "draft_envelope_digest",
                        combine(v("sha256:"), call(id, "slice", [v(4)])),
                      ),
                      ("state", v("queued")),
                      (
                        "message",
                        v(
                          "Exact draft retained; waiting for the local native runner",
                        ),
                      ),
                      (
                        "created_at",
                        call(make(global_value("Date"), []), "toISOString", []),
                      ),
                      ("native_exit_observed", v(false)),
                      ("physical_execution_allowed", v(false)),
                    ])
                  })
                  wait(() => invoke(save, [item])) |> ignore
                  @host.checked(() => call(runs, "set", [id, item])) |> ignore
                  return item
                })
              }),
            ])
            wait(() => pending_item)
          }
          @host.checked(() => {
            invoke(send, [response, v(202), invoke(publish, [run])])
          })
          |> ignore
          @host.checked(() => {
            invoke(pump, []) |> ignore
            undef()
          })
          |> ignore
          return undef()
        }
        let match_value = @host.checked(() => {
          call(
            make(global_value("RegExp"), [
              v(
                "^\\/api\\/mission-runs\\/(run-[a-f0-9]{64})(?:\\/(result|draft|cancel|reconcile))?$",
              ),
              v(""),
            ]),
            "exec",
            [path],
          )
        })
        if truthy(
            @host.checked(() => {
              fallback(v(!truthy(match_value)), () => {
                v(!truthy(call(runs, "has", [lookup(match_value, v(1))])))
              })
            }),
          ) {
          return @host.checked(() => {
            invoke(send, [
              response,
              v(404),
              obj([("error", v("Unknown retained run"))]),
            ])
          })
        }
        let run = @host.checked(() => {
          call(runs, "get", [lookup(match_value, v(1))])
        })
        let action = lookup(match_value, v(2))
        if truthy(
            then_value(v(!truthy(action)), () => {
              v(same(prop(request, "method"), v("GET")))
            }),
          ) {
          return @host.checked(() => {
            invoke(send, [response, v(200), invoke(publish, [run])])
          })
        }
        if truthy(
            then_value(v(same(action, v("draft"))), () => {
              v(same(prop(request, "method"), v("GET")))
            }),
          ) {
          return {
            let arguments : FixedArray[V] = [
              response,
              v(200),
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_3"), "readFile"), [
                  invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                    invoke(directory, [prop(run, "run_id")]),
                    v("draft.json"),
                  ]),
                  v("utf8"),
                ])
              }),
            ]
            @host.checked(() => invoke(send, arguments))
          }
        }
        if truthy(
            then_value(v(same(action, v("result"))), () => {
              v(same(prop(request, "method"), v("GET")))
            }),
          ) {
          @host.checked(() => {
            invoke(need.val, [
              v(same(prop(run, "state"), v("completed"))),
              v("No confirmed completed dossier is available"),
            ])
          })
          |> ignore
          let text = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_3"), "readFile"), [
              invoke(result_path, [run]),
              v("utf8"),
            ])
          })
          ({
            let arguments : FixedArray[V] = [
              v(
                same(
                  wait(() => {
                    invoke(prop(prop(api_bindings, "dependency_8"), "sha256"), [
                      text,
                    ])
                  }),
                  prop(run, "result_bytes_digest"),
                ),
              ),
              v(
                "Retained result bytes changed; preserve evidence and investigate",
              ),
            ]
            @host.checked(() => invoke(need.val, arguments))
          })
          |> ignore
          return @host.checked(() => invoke(send, [response, v(200), text]))
        }
        if truthy(
            then_value(v(same(action, v("cancel"))), () => {
              v(same(prop(request, "method"), v("POST")))
            }),
          ) {
          wait(() => invoke(body, [request])) |> ignore
          if truthy(v(same(prop(run, "state"), v("queued")))) {
            @host.checked(() => put(run, "state", v("cancelled"))) |> ignore
            @host.checked(() => {
              put(run, "message", v("Cancelled before native start"))
            })
            |> ignore
            wait(() => invoke(save, [run])) |> ignore
          } else if truthy(
              @host.checked(() => invoke(active.val, [prop(run, "state")])),
            ) {
            @host.checked(() => put(run, "state", v("cancelling"))) |> ignore
            @host.checked(() => {
              put(
                run,
                "message",
                v("Cancellation requested; waiting for native process exit"),
              )
            })
            |> ignore
            wait(() => invoke(save, [run])) |> ignore
            let child = @host.checked(() => {
              call(processes, "get", [prop(run, "run_id")])
            })
            if truthy(child) {
              @host.checked(() => call(child, "kill", [v("SIGTERM")])) |> ignore
              let timer = @host.checked(() => {
                invoke(global_value("setTimeout"), [
                  v(() => {
                    if truthy(
                        v(
                          same(
                            call(processes, "get", [prop(run, "run_id")]),
                            child,
                          ),
                        ),
                      ) {
                      call(child, "kill", [v("SIGKILL")]) |> ignore
                    }
                    undef()
                  }),
                  v(2000),
                ])
              })
              @host.checked(() => call(timer, "unref", [])) |> ignore
            }
          }
          return @host.checked(() => {
            invoke(send, [response, v(200), invoke(publish, [run])])
          })
        }
        if truthy(
            then_value(v(same(action, v("reconcile"))), () => {
              v(same(prop(request, "method"), v("POST")))
            }),
          ) {
          wait(() => invoke(body, [request])) |> ignore
          @host.checked(() => {
            invoke(need.val, [
              v(same(prop(run, "state"), v("interrupted"))),
              v("Only an interrupted run needs output reconciliation"),
            ])
          })
          |> ignore
          @host.checked(() => {
            invoke(need.val, [
              then_value(v(!truthy(working)), () => {
                v(same(prop(processes, "size"), v(0)))
              }),
              v(
                "Wait for the current native process before replaying interrupted output",
              ),
            ])
          })
          |> ignore
          ({
            let pending_item = invoke(serial, [
              v(() => {
                promise(() => {
                  @host.checked(() => {
                    invoke(need.val, [
                      v(same(prop(run, "state"), v("interrupted"))),
                      v("Reconciliation is already in progress"),
                    ])
                  })
                  |> ignore
                  @host.checked(() => put(run, "state", v("verifying")))
                  |> ignore
                  @host.checked(() => {
                    put(
                      run,
                      "message",
                      v("Checking retained output without rerunning simulation"),
                    )
                  })
                  |> ignore
                  wait(() => invoke(save, [run])) |> ignore
                  let attempted = wrap_async(() => {
                    wait(() => invoke(complete, [run, v(true)])) |> ignore
                    fallthrough
                  })
                  match attempted {
                    Ok(value) => if !same(value, fallthrough) { return value }
                    Err(thrown) => {
                      let error_value = thrown
                      @host.checked(() => put(run, "state", v("interrupted")))
                      |> ignore
                      @host.checked(() => {
                        put(
                          run,
                          "message",
                          combine(
                            v("Retained result remains unconfirmed: "),
                            prop(error_value, "message"),
                          ),
                        )
                      })
                      |> ignore
                      wait(() => invoke(save, [run])) |> ignore
                    }
                  }
                  undef()
                })
              }),
            ])
            wait(() => pending_item)
          })
          |> ignore
          return @host.checked(() => {
            invoke(send, [response, v(200), invoke(publish, [run])])
          })
        }
        @host.checked(() => {
          invoke(send, [
            response,
            v(405),
            obj([("error", v("Unsupported local operation"))]),
          ])
        })
        |> ignore
        undef()
      })
    })
    let server = call(
      prop(prop(api_bindings, "dependency_0"), "default"),
      "createServer",
      [
        v((request : V, response : V) => {
          promise(() => {
            let attempted = wrap_async(() => {
              @host.checked(() => {
                invoke(need.val, [
                  v(
                    same(
                      prop(prop(request, "headers"), "host"),
                      call(origin, "slice", [v(7)]),
                    ),
                  ),
                  v("Unexpected host; use the exact loopback address"),
                ])
              })
              |> ignore
              let url = @host.checked(() => {
                make(global_value("URL"), [prop(request, "url"), origin])
              })
              if truthy(
                  @host.checked(() => {
                    call(prop(url, "pathname"), "startsWith", [v("/api/")])
                  }),
                ) {
                return wait(() => {
                  invoke(api, [request, response, prop(url, "pathname")])
                })
              }
              @host.checked(() => {
                invoke(need.val, [
                  fallback(v(same(prop(request, "method"), v("GET"))), () => {
                    v(same(prop(request, "method"), v("HEAD")))
                  }),
                  v("Read-only UI assets"),
                ])
              })
              |> ignore
              let requested = @host.checked(() => {
                invoke(global_value("decodeURIComponent"), [
                  prop(url, "pathname"),
                ])
              })
              @host.checked(() => {
                invoke(need.val, [
                  then_value(
                    v(!truthy(call(requested, "includes", [v("\\")]))),
                    () => v(!truthy(call(requested, "includes", [v("\u0000")]))),
                  ),
                  v("Unsafe asset path"),
                ])
              })
              |> ignore
              let path = wait(() => {
                invoke(prop(prop(api_bindings, "dependency_3"), "realpath"), [
                  invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                    static_root,
                    if truthy(v(same(requested, v("/")))) {
                      v("index.html")
                    } else {
                      requested
                    },
                  ]),
                ])
              })
              @host.checked(() => {
                invoke(need.val, [
                  then_value(
                    v(
                      !truthy(
                        call(
                          invoke(
                            prop(prop(api_bindings, "dependency_4"), "relative"),
                            [static_root, path],
                          ),
                          "startsWith",
                          [v("..")],
                        ),
                      ),
                    ),
                    () => {
                      v(
                        !truthy(
                          invoke(
                            prop(
                              prop(api_bindings, "dependency_4"),
                              "isAbsolute",
                            ),
                            [
                              invoke(
                                prop(
                                  prop(api_bindings, "dependency_4"),
                                  "relative",
                                ),
                                [static_root, path],
                              ),
                            ],
                          ),
                        ),
                      )
                    },
                  ),
                  v("Asset is outside the built UI"),
                ])
              })
              |> ignore
              let info = wait(() => {
                invoke(prop(prop(api_bindings, "dependency_3"), "stat"), [path])
              })
              @host.checked(() => {
                invoke(need.val, [
                  then_value(call(info, "isFile", []), () => {
                    v(number(prop(info, "size")) <= 67108864.0)
                  }),
                  v("Asset is unavailable"),
                ])
              })
              |> ignore
              let mime = @host.checked(() => {
                fallback(
                  lookup(
                    obj([
                      (".html", v("text/html; charset=utf-8")),
                      (".js", v("text/javascript; charset=utf-8")),
                      (".css", v("text/css")),
                      (".json", v("application/json")),
                      (".svg", v("image/svg+xml")),
                      (".png", v("image/png")),
                      (".woff2", v("font/woff2")),
                      (".mp4", v("video/mp4")),
                    ]),
                    invoke(
                      prop(prop(api_bindings, "dependency_4"), "extname"),
                      [path],
                    ),
                  ),
                  () => v("application/octet-stream"),
                )
              })
              let bytes = wait(() => {
                invoke(prop(prop(api_bindings, "dependency_3"), "readFile"), [
                  path,
                ])
              })
              @host.checked(() => {
                call(response, "writeHead", [
                  v(200),
                  obj([
                    ("Content-Type", mime),
                    ("X-Content-Type-Options", v("nosniff")),
                    ("Cross-Origin-Resource-Policy", v("same-origin")),
                    ("Cache-Control", v("no-cache")),
                  ]),
                ])
              })
              |> ignore
              @host.checked(() => {
                call(response, "end", [
                  if truthy(v(same(prop(request, "method"), v("HEAD")))) {
                    undef()
                  } else {
                    bytes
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
                  invoke(send, [
                    response,
                    v(400),
                    obj([("error", prop(error_value, "message"))]),
                  ])
                })
                |> ignore
              }
            }
            undef()
          })
        }),
      ],
    )
    let attempted = wrap_async(() => {
      wait(() => {
        make(global_value("Promise"), [
          v((ok : V, reject : V) => {
            call(server, "once", [v("error"), reject]) |> ignore
            call(server, "listen", [port, v("127.0.0.1"), ok]) |> ignore
            undef()
          }),
        ])
      })
      |> ignore
      fallthrough
    })
    match attempted {
      Ok(value) => if !same(value, fallthrough) { return value }
      Err(thrown) => {
        let error_value = thrown
        wait(() => call(lock, "close", [])) |> ignore
        wait(() => {
          invoke(prop(prop(api_bindings, "dependency_3"), "unlink"), [
            invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
              root,
              v("host.lock"),
            ]),
          ])
        })
        |> ignore
        return @host.reject(error_value)
      }
    }
    @host.checked(() => {
      origin = combine(
        v("http://127.0.0.1:"),
        prop(call(server, "address", []), "port"),
      )
      origin
    })
    |> ignore
    return obj([
      ("origin", origin),
      ("server", server),
      (
        "close",
        v(() => {
          promise(() => {
            @host.checked(() => {
              closing = v(true)
              closing
            })
            |> ignore
            for run in entries(call(runs, "values", [])) {
              if truthy(
                  @host.checked(() => invoke(active.val, [prop(run, "state")])),
                ) {
                @host.checked(() => put(run, "state", v("interrupted")))
                |> ignore
                @host.checked(() => {
                  put(
                    run,
                    "message",
                    v("Host shutdown; retained outputs require reconciliation"),
                  )
                })
                |> ignore
                wait(() => invoke(save, [run])) |> ignore
              }
            }
            for child in entries(call(processes, "values", [])) {
              @host.checked(() => call(child, "kill", [v("SIGKILL")])) |> ignore
            }
            wait(() => {
              make(global_value("Promise"), [
                v((ok : V) => call(server, "close", [ok])),
              ])
            })
            |> ignore
            while truthy(fallback(working, () => prop(processes, "size"))) {
              wait(() => {
                make(global_value("Promise"), [
                  v((ok : V) => invoke(global_value("setTimeout"), [ok, v(10)])),
                ])
              })
              |> ignore
            }
            wait(() => call(lock, "close", [])) |> ignore
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_3"), "unlink"), [
                invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                  root,
                  v("host.lock"),
                ]),
              ])
            })
            |> ignore
            undef()
          })
        }),
      ),
    ])
  })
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
        prop(prop(api_bindings, "dependency_6"), "webcrypto"),
      )
      |> ignore
    }
    need.val = v((ok : V, message : V) => {
      if truthy(v(!truthy(ok))) {
        return throw_value(make(global_value("Error"), [message]))
      }
      undef()
    })
    active.val = v((state : V) => {
      call(
        sequence([
          v("queued"),
          v("starting"),
          v("running"),
          v("verifying"),
          v("cancelling"),
        ]),
        "includes",
        [state],
      )
    })
    run_id.val = v((value : V) => {
      call(
        make(global_value("RegExp"), [v("^run-[a-f0-9]{64}$"), v("")]),
        "test",
        [value],
      )
    })
    max_draft.val = v(16777216)
    stable.val = v((value : V) => {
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
    authored_inputs.val = v((design : V) => {
      let value = invoke(global_value("structuredClone"), [design])
      call(global_value("Reflect"), "deleteProperty", [
        prop(value, "verification_criteria"),
        v("energy"),
      ])
      |> ignore
      for
        key in entries(
          sequence([
            v("distance_m"),
            v("waypoint_count"),
            v("drive_duration_s"),
            v("maximum_measured_segment_slope_deg"),
          ]),
        ) {
        call(global_value("Reflect"), "deleteProperty", [
          prop(prop(value, "verification_criteria"), "path"),
          v(string(key)),
        ])
        |> ignore
      }
      return value
    })
    if truthy(
        then_value(lookup(prop(global_value("process"), "argv"), v(1)), () => {
          v(
            same(
              invoke(prop(prop(api_bindings, "dependency_4"), "resolve"), [
                lookup(prop(global_value("process"), "argv"), v(1)),
              ]),
              invoke(
                prop(prop(api_bindings, "dependency_5"), "fileURLToPath"),
                [prop(prop(api_bindings, "meta"), "url")],
              ),
            ),
          )
        }),
      ) {
      let directory = invoke(
        prop(prop(api_bindings, "dependency_5"), "fileURLToPath"),
        [
          make(global_value("URL"), [
            v("."),
            prop(prop(api_bindings, "meta"), "url"),
          ]),
        ],
      )
      let host = wait(() => {
        create_mission_host(
          obj([
            (
              "cliPath",
              invoke(prop(prop(api_bindings, "dependency_4"), "resolve"), [
                fallback(
                  prop(
                    prop(global_value("process"), "env"),
                    "MOONMOON_NATIVE_CLI",
                  ),
                  () => {
                    invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                      directory,
                      v(
                        "../../_build/native/release/build/vectie/moonmoon/cmd/mission_study/mission_study.exe",
                      ),
                    ])
                  },
                ),
              ]),
            ),
            (
              "root",
              invoke(prop(prop(api_bindings, "dependency_4"), "resolve"), [
                fallback(
                  prop(
                    prop(global_value("process"), "env"),
                    "MOONMOON_RUN_ROOT",
                  ),
                  () => {
                    invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                      directory,
                      v("../../output/ui-mission-runs"),
                    ])
                  },
                ),
              ]),
            ),
            (
              "staticRoot",
              invoke(prop(prop(api_bindings, "dependency_4"), "resolve"), [
                fallback(
                  prop(prop(global_value("process"), "env"), "MOONMOON_UI_DIST"),
                  () => {
                    invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                      directory,
                      v("dist"),
                    ])
                  },
                ),
              ]),
            ),
            (
              "port",
              invoke(global_value("Number"), [
                fallback(
                  prop(prop(global_value("process"), "env"), "MOONMOON_PORT"),
                  () => v(8766),
                ),
              ]),
            ),
          ]),
        )
      })
      call(global_value("console"), "log", [
        combine(v("MoonMoon local digital mission UI: "), prop(host, "origin")),
      ])
      |> ignore
      call(global_value("console"), "log", [
        v(
          "Local simulation only. Close this process to stop the host; retained runs remain on disk.",
        ),
      ])
      |> ignore
      let mut stopping = v(false)
      let stop = v(() => {
        promise(() => {
          if truthy(stopping) {
            return undef()
          }
          @host.checked(() => {
            stopping = v(true)
            stopping
          })
          |> ignore
          wait(() => call(host, "close", [])) |> ignore
          undef()
        })
      })
      call(global_value("process"), "once", [v("SIGINT"), stop]) |> ignore
      call(global_value("process"), "once", [v("SIGTERM"), stop]) |> ignore
    }
    obj([
      ("verifyDraftResult", v(verify_draft_result)),
      ("createMissionHost", v(create_mission_host)),
    ])
  })
}
