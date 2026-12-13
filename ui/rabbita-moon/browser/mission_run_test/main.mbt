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
  coalesce,
  then_value,
  default_value,
  optional_invoke,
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
let source : Ref[V] = Ref(undef())

///|
let parent : Ref[V] = Ref(undef())

///|
let robot : Ref[V] = Ref(undef())

///|
let native : Ref[V] = Ref(undef())

///|
let frozen : Ref[V] = Ref(undef())

///|
let until : Ref[V] = Ref(undef())

///|
fn fixture(arg_0 : V, existing : V) -> V {
  promise(() => {
    let cli_path = default_value(arg_0, () => v("/does-not-exist/mission_study"))
    let directory = {
      let condition = existing
      if truthy(condition) {
        condition
      } else {
        wait(() => {
          invoke(prop(prop(api_bindings, "dependency_2"), "mkdtemp"), [
            invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
              invoke(prop(prop(api_bindings, "dependency_3"), "tmpdir"), []),
              v("moonmoon-local-host-"),
            ]),
          ])
        })
      }
    }
    wait(() => {
      invoke(prop(prop(api_bindings, "dependency_2"), "mkdir"), [
        invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
          directory,
          v("dist"),
        ]),
        obj([("recursive", v(true))]),
      ])
    })
    |> ignore
    wait(() => {
      invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
        invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
          directory,
          v("dist/index.html"),
        ]),
        v("<!doctype html><title>Inert static-host fixture</title>"),
      ])
    })
    |> ignore
    let host = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_6"), "createMissionHost"), [
        obj([
          ("cliPath", cli_path),
          (
            "root",
            invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
              directory,
              v("runs"),
            ]),
          ),
          (
            "staticRoot",
            invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
              directory,
              v("dist"),
            ]),
          ),
          ("port", v(0)),
        ]),
      ])
    })
    let client = @host.checked(() => {
      make(prop(prop(api_bindings, "dependency_7"), "MissionRunClient"), [
        v((path : V, options : V) => {
          invoke(global_value("fetch"), [
            combine(prop(host, "origin"), path),
            options,
          ])
        }),
      ])
    })
    return obj([("host", host), ("client", client), ("directory", directory)])
  })
}

///|
let terminal : Ref[V] = Ref(undef())

///|
#export_name("base__Storage__Object__0")
pub fn storage_init(receiver : V) -> V {
  put(receiver, "values", make(global_value("Map"), [])) |> ignore
  undef()
}

///|
#export_name("method__Storage__getItem__1")
pub fn storage_get_item(receiver : V, key : V) -> V {
  return coalesce(call(prop(receiver, "values"), "get", [key]), () => absent)
}

///|
#export_name("method__Storage__setItem__2")
pub fn storage_set_item(receiver : V, key : V, value : V) -> V {
  call(prop(receiver, "values"), "set", [key, value]) |> ignore
  undef()
}

///|
#export_name("method__Storage__removeItem__1")
pub fn storage_remove_item(receiver : V, key : V) -> V {
  call(prop(receiver, "values"), "delete", [key]) |> ignore
  undef()
}

///|
#export_name("method__Element__setAttribute__2")
pub fn element_set_attribute(receiver : V, name : V, value : V) -> V {
  put(
    put(
      receiver,
      "attributes",
      fallback(prop(receiver, "attributes"), () => obj([])),
    ),
    string(name),
    invoke(global_value("String"), [value]),
  )
  |> ignore
  undef()
}

///|
#export_name("base__Element__Object__1")
pub fn element_init(receiver : V, input_0 : V) -> V {
  let tag_name = default_value(input_0, () => v(""))
  put(receiver, "tagName", tag_name) |> ignore
  put(receiver, "dataset", obj([])) |> ignore
  put(receiver, "value", v("")) |> ignore
  put(receiver, "children", sequence([])) |> ignore
  put(receiver, "textContent", v("")) |> ignore
  put(receiver, "files", sequence([])) |> ignore
  put(receiver, "events", make(global_value("Map"), [])) |> ignore
  put(receiver, "isConnected", v(true)) |> ignore
  undef()
}

///|
#export_name("set__Element__textContent__1")
pub fn element_set_text_content(receiver : V, value : V) -> V {
  put(receiver, "text", invoke(global_value("String"), [value])) |> ignore
  put(receiver, "children", sequence([])) |> ignore
  undef()
}

///|
#export_name("get__Element__textContent__0")
pub fn element_get_text_content(receiver : V) -> V {
  return combine(
    prop(receiver, "text"),
    call(
      call(prop(receiver, "children"), "map", [
        v((child : V) => prop(child, "textContent")),
      ]),
      "join",
      [v(" ")],
    ),
  )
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
  put(receiver, "text", v("")) |> ignore
  put(receiver, "children", children) |> ignore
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
fn ui(client : V, arg_1 : V) -> V {
  let storage = default_value(arg_1, () => {
    make(prop(api_bindings, "Storage"), [])
  })
  let nodes = make(global_value("Map"), [])
  let downloads = sequence([])
  let document = obj([
    ("location", obj([("href", v("http://127.0.0.1/mission"))])),
    (
      "getElementById",
      v((id : V) => {
        if truthy(v(!truthy(call(nodes, "has", [id])))) {
          call(nodes, "set", [id, make(prop(api_bindings, "Element"), [])])
          |> ignore
        }
        return call(nodes, "get", [id])
      }),
    ),
    (
      "createElement",
      v((tag_name : V) => {
        let element = make(prop(api_bindings, "Element"), [tag_name])
        put(element, "click", v(() => call(downloads, "push", [element])))
        |> ignore
        return element
      }),
    ),
  ])
  let get_value = v((name : V) => {
    call(document, "getElementById", [combine(v("study-"), name)])
  })
  invoke(prop(prop(api_bindings, "dependency_8"), "bindMissionStudy"), [
    document,
    v(() => { return storage }),
    client,
  ])
  |> ignore
  let import_parent = v(() => {
    promise(() => {
      @host.checked(() => {
        put(
          invoke(get_value, [v("file")]),
          "files",
          sequence([
            obj([
              ("size", call(global_value("Buffer"), "byteLength", [source.val])),
              ("text", v(() => promise(() => { return source.val }))),
            ]),
          ]),
        )
      })
      |> ignore
      wait(() => call(invoke(get_value, [v("file")]), "fire", [v("change")]))
      |> ignore
      @host.checked(() => {
        put(
          invoke(get_value, [v("reviewer")]),
          "value",
          v("Fixture original reviewer"),
        )
      })
      |> ignore
      @host.checked(() => {
        put(invoke(get_value, [v("choice")]), "value", v("none"))
      })
      |> ignore
      @host.checked(() => {
        put(
          invoke(get_value, [v("rationale")]),
          "value",
          v("Original digital study only"),
        )
      })
      |> ignore
      wait(() => call(invoke(get_value, [v("save")]), "fire", [v("click")]))
      |> ignore
      undef()
    })
  })
  return obj([
    ("get", get_value),
    ("document", document),
    ("downloads", downloads),
    ("storage", storage),
    ("importParent", import_parent),
  ])
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  promise(() => {
    source.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
        make(global_value("URL"), [
          v("./fixtures/mission-study-local.json"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ])
    })
    parent.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_8"), "readStudy"), [source.val])
    })
    robot.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
        make(global_value("URL"), [
          v("./fixtures/moonrobo-simulation-input.json"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ])
    })
    native.val = prop(
      prop(global_value("process"), "env"),
      "MOONMOON_NATIVE_CLI",
    )
    frozen.val = v((arg_0 : V, arg_1 : V) => {
      promise(() => {
        let revision = default_value(arg_0, () => v("ui-run-r2"))
        let change = default_value(arg_1, () => v(() => undef()))
        let draft = @host.checked(() => {
          invoke(prop(prop(api_bindings, "dependency_9"), "forkMission"), [
            parent.val,
            v("q11-a"),
            obj([("version", v(1))]),
          ])
        })
        @host.checked(() => put(draft, "revision", revision)) |> ignore
        @host.checked(() => {
          put(
            prop(draft, "edits"),
            "assumption_note",
            v(
              "Synthetic deterministic fixture; changed assumed energy, no physical readiness",
            ),
          )
        })
        |> ignore
        @host.checked(() => {
          put(prop(draft, "edits"), "terrain_available_energy_wh", v(1))
        })
        |> ignore
        @host.checked(() => invoke(change, [draft])) |> ignore
        return @host.checked(() => {
          invoke(prop(prop(api_bindings, "dependency_9"), "exportDraft"), [
            draft,
          ])
        })
      })
    })
    until.val = v((predicate : V) => {
      promise(() => {
        let end = @host.checked(() => {
          combine(call(global_value("Date"), "now", []), v(30000))
        })
        while truthy(
                v(number(call(global_value("Date"), "now", [])) < number(end)),
              ) {
          let value = wait(() => invoke(predicate, []))
          if truthy(value) {
            return value
          }
          wait(() => {
            make(global_value("Promise"), [
              v((ok : V) => invoke(global_value("setTimeout"), [ok, v(20)])),
            ])
          })
          |> ignore
        }
        @host.checked(() => {
          call(prop(prop(api_bindings, "dependency_0"), "default"), "fail", [
            v("Timed out waiting for an observed fixture state"),
          ])
        })
        |> ignore
        undef()
      })
    })
    terminal.val = v((client : V, id : V) => {
      promise(() => {
        invoke(until.val, [
          v(() => {
            promise(() => {
              let run = wait(() => call(client, "get", [id]))
              return @host.checked(() => {
                then_value(
                  call(
                    sequence([
                      v("failed"),
                      v("cancelled"),
                      v("completed"),
                      v("interrupted"),
                    ]),
                    "includes",
                    [prop(run, "state")],
                  ),
                  () => run,
                )
              })
            })
          }),
        ])
      })
    })
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "production host is loopback-only, serves assets, rejects cross-origin and arbitrary routes",
      ),
      v(() => {
        promise(() => {
          let f = wait(() => fixture(undef(), undef()))
          let attempted = wrap_async(() => {
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(
                    call(prop(prop(f, "host"), "server"), "address", []),
                    "address",
                  ),
                  v("127.0.0.1"),
                ],
              )
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              {
                let pending_item = call(
                  wait(() => {
                    invoke(global_value("fetch"), [
                      prop(prop(f, "host"), "origin"),
                    ])
                  }),
                  "text",
                  [],
                )
                wait(() => pending_item)
              },
              make(global_value("RegExp"), [
                v("Inert static-host fixture"),
                v(""),
              ]),
            ])
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => {
                  invoke(global_value("fetch"), [
                    combine(
                      prop(prop(f, "host"), "origin"),
                      v("/api/mission-runs"),
                    ),
                  ])
                }),
                "status",
              ),
              v(400),
            ])
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => {
                  invoke(global_value("fetch"), [
                    combine(
                      prop(prop(f, "host"), "origin"),
                      v("/api/mission-runs"),
                    ),
                    obj([
                      (
                        "headers",
                        obj([
                          ("X-MoonMoon-Local", v("1")),
                          ("Origin", v("https://untrusted.invalid")),
                        ]),
                      ),
                    ]),
                  ])
                }),
                "status",
              ),
              v(400),
            ])
            |> ignore
            let wrong_host = wait(() => {
              make(global_value("Promise"), [
                v((ok : V) => {
                  call(
                    prop(prop(api_bindings, "dependency_5"), "default"),
                    "get",
                    [
                      combine(
                        prop(prop(f, "host"), "origin"),
                        v("/api/mission-runs"),
                      ),
                      obj([
                        (
                          "headers",
                          obj([
                            ("X-MoonMoon-Local", v("1")),
                            ("Host", v("evil.invalid")),
                          ]),
                        ),
                      ]),
                      v((response : V) => {
                        call(response, "resume", []) |> ignore
                        invoke(ok, [prop(response, "statusCode")]) |> ignore
                        undef()
                      }),
                    ],
                  )
                  |> ignore
                  undef()
                }),
              ])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [wrong_host, v(400)],
              )
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => {
                  invoke(global_value("fetch"), [
                    combine(
                      combine(
                        combine(
                          prop(prop(f, "host"), "origin"),
                          v("/api/mission-runs/run-"),
                        ),
                        call(v("0"), "repeat", [v(64)]),
                      ),
                      v("/execute"),
                    ),
                    obj([("headers", obj([("X-MoonMoon-Local", v("1"))]))]),
                  ])
                }),
                "status",
              ),
              v(404),
            ])
            |> ignore
            wait(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "rejects",
                [
                  call(prop(f, "client"), "start", [v("{}")]),
                  make(global_value("RegExp"), [v("digest"), v("")]),
                ],
              )
            })
            |> ignore
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [wait(() => call(prop(f, "client"), "list", [])), sequence([])],
            )
            |> ignore
            wait(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "rejects",
                [
                  invoke(
                    prop(
                      prop(api_bindings, "dependency_6"),
                      "createMissionHost",
                    ),
                    [
                      obj([
                        ("cliPath", v("/bin/false")),
                        (
                          "root",
                          invoke(
                            prop(prop(api_bindings, "dependency_4"), "join"),
                            [prop(f, "directory"), v("runs")],
                          ),
                        ),
                        (
                          "staticRoot",
                          invoke(
                            prop(prop(api_bindings, "dependency_4"), "join"),
                            [prop(f, "directory"), v("dist")],
                          ),
                        ),
                        ("port", v(0)),
                      ]),
                    ],
                  ),
                  make(global_value("RegExp"), [v("locked"), v("")]),
                ],
              )
            })
            |> ignore
            fallthrough
          })
          wait(() => call(prop(f, "host"), "close", [])) |> ignore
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
        "host binds retained v1 output to every accepted input and frozen safety constraint",
      ),
      v(() => {
        promise(() => {
          for suffix in entries(sequence([v("local"), v("robot")])) {
            let text = wait(() => {
              invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
                make(global_value("URL"), [
                  v("./fixtures/mission-draft-" + string(suffix) + ".json"),
                  prop(prop(api_bindings, "meta"), "url"),
                ]),
                v("utf8"),
              ])
            })
            let result_value = {
              let pending_item = invoke(
                prop(prop(api_bindings, "dependency_8"), "readStudy"),
                [
                  wait(() => {
                    invoke(
                      prop(prop(api_bindings, "dependency_2"), "readFile"),
                      [
                        make(global_value("URL"), [
                          v(
                            "./fixtures/mission-authored-" +
                            string(suffix) +
                            ".json",
                          ),
                          prop(prop(api_bindings, "meta"), "url"),
                        ]),
                        v("utf8"),
                      ],
                    )
                  }),
                ],
              )
              wait(() => pending_item)
            }
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => {
                  invoke(
                    prop(
                      prop(api_bindings, "dependency_6"),
                      "verifyDraftResult",
                    ),
                    [text, result_value],
                  )
                }),
                "length",
              ),
              v(2),
            ])
            |> ignore
            for
              change in entries(
                sequence([
                  v((value : V) => {
                    call(prop(value, "alternatives"), "reverse", []) |> ignore
                    undef()
                  }),
                  v((value : V) => {
                    put(
                      lookup(prop(value, "alternatives"), v(1)),
                      "session_id",
                      combine(
                        prop(
                          lookup(prop(value, "alternatives"), v(1)),
                          "session_id",
                        ),
                        v("-other"),
                      ),
                    )
                    |> ignore
                    undef()
                  }),
                  v((value : V) => {
                    put(
                      prop(
                        prop(
                          prop(
                            lookup(prop(value, "alternatives"), v(1)),
                            "design",
                          ),
                          "environment",
                        ),
                        "illumination",
                      ),
                      "terrain_available_energy_wh",
                      combine(
                        prop(
                          prop(
                            prop(
                              prop(
                                lookup(prop(value, "alternatives"), v(1)),
                                "design",
                              ),
                              "environment",
                            ),
                            "illumination",
                          ),
                          "terrain_available_energy_wh",
                        ),
                        v(1),
                      ),
                    )
                    |> ignore
                    undef()
                  }),
                  v((value : V) => {
                    put(
                      prop(
                        prop(
                          prop(
                            lookup(prop(value, "alternatives"), v(1)),
                            "design",
                          ),
                          "verification_criteria",
                        ),
                        "path",
                      ),
                      "commanded_speed_mps",
                      combine(
                        prop(
                          prop(
                            prop(
                              prop(
                                lookup(prop(value, "alternatives"), v(1)),
                                "design",
                              ),
                              "verification_criteria",
                            ),
                            "path",
                          ),
                          "commanded_speed_mps",
                        ),
                        v(1),
                      ),
                    )
                    |> ignore
                    undef()
                  }),
                  v((value : V) => {
                    call(
                      prop(
                        prop(
                          prop(
                            lookup(prop(value, "alternatives"), v(1)),
                            "design",
                          ),
                          "environment",
                        ),
                        "path_cells",
                      ),
                      "reverse",
                      [],
                    )
                    |> ignore
                    undef()
                  }),
                  v((value : V) => {
                    put(
                      prop(
                        prop(
                          lookup(prop(value, "alternatives"), v(1)),
                          "design",
                        ),
                        "scenario",
                      ),
                      "seed",
                      combine(
                        prop(
                          prop(
                            prop(
                              lookup(prop(value, "alternatives"), v(1)),
                              "design",
                            ),
                            "scenario",
                          ),
                          "seed",
                        ),
                        v(1),
                      ),
                    )
                    |> ignore
                    undef()
                  }),
                  v((value : V) => {
                    call(
                      prop(
                        prop(
                          prop(
                            lookup(prop(value, "alternatives"), v(1)),
                            "design",
                          ),
                          "scenario",
                        ),
                        "injected_faults",
                      ),
                      "push",
                      [v("unaccepted")],
                    )
                    |> ignore
                    undef()
                  }),
                  v((value : V) => {
                    put(
                      prop(
                        prop(
                          prop(
                            lookup(prop(value, "alternatives"), v(0)),
                            "design",
                          ),
                          "constraints",
                        ),
                        "route_length_m",
                      ),
                      "max",
                      combine(
                        prop(
                          prop(
                            prop(
                              prop(
                                lookup(prop(value, "alternatives"), v(0)),
                                "design",
                              ),
                              "constraints",
                            ),
                            "route_length_m",
                          ),
                          "max",
                        ),
                        v(1),
                      ),
                    )
                    |> ignore
                    undef()
                  }),
                  v((value : V) => {
                    put(
                      prop(
                        prop(
                          lookup(prop(value, "alternatives"), v(0)),
                          "design",
                        ),
                        "robot_artifact",
                      ),
                      "robot_revision",
                      combine(
                        prop(
                          prop(
                            prop(
                              lookup(prop(value, "alternatives"), v(0)),
                              "design",
                            ),
                            "robot_artifact",
                          ),
                          "robot_revision",
                        ),
                        v("-other"),
                      ),
                    )
                    |> ignore
                    undef()
                  }),
                  v((value : V) => {
                    let baseline = call(global_value("JSON"), "parse", [
                      prop(
                        lookup(prop(value, "alternatives"), v(0)),
                        "baseline_json",
                      ),
                    ])
                    put(
                      baseline,
                      "terrain_digest",
                      combine(v("sha256:"), call(v("a"), "repeat", [v(64)])),
                    )
                    |> ignore
                    put(
                      lookup(prop(value, "alternatives"), v(0)),
                      "baseline_json",
                      call(global_value("JSON"), "stringify", [baseline]),
                    )
                    |> ignore
                    undef()
                  }),
                ]),
              ) {
              let forged = @host.checked(() => {
                invoke(global_value("structuredClone"), [result_value])
              })
              @host.checked(() => invoke(change, [forged])) |> ignore
              wait(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "rejects",
                  [
                    invoke(
                      prop(
                        prop(api_bindings, "dependency_6"),
                        "verifyDraftResult",
                      ),
                      [text, forged],
                    ),
                    make(global_value("RegExp"), [v("bind"), v("")]),
                  ],
                )
              })
              |> ignore
            }
          }
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "v2 batch retains exact inputs through duplicate retry cancellation and reconnect",
      ),
      v(() => {
        promise(() => {
          let draft = @host.checked(() => {
            invoke(prop(prop(api_bindings, "dependency_9"), "forkMission"), [
              parent.val,
              v("q11-a"),
            ])
          })
          @host.checked(() => put(draft, "revision", v("v2-retained")))
          |> ignore
          @host.checked(() => {
            put(lookup(prop(draft, "variants"), v(0)), "name", v("Low energy"))
          })
          |> ignore
          @host.checked(() => {
            put(
              prop(lookup(prop(draft, "variants"), v(0)), "edits"),
              "terrain_available_energy_wh",
              v(1),
            )
          })
          |> ignore
          @host.checked(() => {
            put(lookup(prop(draft, "variants"), v(1)), "name", v("Slow"))
          })
          |> ignore
          @host.checked(() => {
            put(
              prop(lookup(prop(draft, "variants"), v(1)), "edits"),
              "commanded_speed_mps",
              v(0.05),
            )
          })
          |> ignore
          let text = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_9"), "exportDraft"), [
              draft,
            ])
          })
          let f = wait(() => fixture(v("/usr/bin/yes"), undef()))
          let first = wait(() => call(prop(f, "client"), "start", [text]))
          ({
            let pending_item = invoke(until.val, [
              v(() => {
                promise(() => {
                  v(
                    same(
                      prop(
                        wait(() => {
                          call(prop(f, "client"), "get", [prop(first, "run_id")])
                        }),
                        "state",
                      ),
                      v("running"),
                    ),
                  )
                })
              }),
            ])
            wait(() => pending_item)
          })
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(wait(() => call(prop(f, "client"), "start", [text])), "run_id"),
            prop(first, "run_id"),
          ])
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            wait(() => call(prop(f, "client"), "draft", [prop(first, "run_id")])),
            text,
          ])
          |> ignore
          wait(() => call(prop(f, "host"), "close", [])) |> ignore
          let reopened = wait(() => {
            fixture(v("/usr/bin/false"), prop(f, "directory"))
          })
          let attempted = wrap_async(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => {
                  call(prop(reopened, "client"), "get", [prop(first, "run_id")])
                }),
                "state",
              ),
              v("interrupted"),
            ])
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              wait(() => {
                call(prop(reopened, "client"), "draft", [prop(first, "run_id")])
              }),
              text,
            ])
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => call(prop(reopened, "client"), "start", [text])),
                "state",
              ),
              v("interrupted"),
            ])
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => {
                  call(prop(reopened, "client"), "reconcile", [
                    prop(first, "run_id"),
                  ])
                }),
                "state",
              ),
              v("interrupted"),
            ])
            |> ignore
            fallthrough
          })
          wait(() => call(prop(reopened, "host"), "close", [])) |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => return @host.reject(thrown)
          }
          let cancelled = wait(() => fixture(v("/usr/bin/yes"), undef()))
          let attempted = wrap_async(() => {
            let run = wait(() => {
              call(prop(cancelled, "client"), "start", [text])
            })
            ({
              let pending_item = invoke(until.val, [
                v(() => {
                  promise(() => {
                    v(
                      same(
                        prop(
                          wait(() => {
                            call(prop(cancelled, "client"), "get", [
                              prop(run, "run_id"),
                            ])
                          }),
                          "state",
                        ),
                        v("running"),
                      ),
                    )
                  })
                }),
              ])
              wait(() => pending_item)
            })
            |> ignore
            wait(() => {
              call(prop(cancelled, "client"), "cancel", [prop(run, "run_id")])
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => {
                  invoke(terminal.val, [
                    prop(cancelled, "client"),
                    prop(run, "run_id"),
                  ])
                }),
                "state",
              ),
              v("cancelled"),
            ])
            |> ignore
            wait(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "rejects",
                [
                  call(prop(cancelled, "client"), "result", [
                    prop(run, "run_id"),
                  ]),
                  make(global_value("RegExp"), [v("No confirmed"), v("")]),
                ],
              )
            })
            |> ignore
            fallthrough
          })
          wait(() => call(prop(cancelled, "host"), "close", [])) |> ignore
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
        "exact duplicate Run reuses retained identity, different bytes cannot overwrite it, missing dependency is honest",
      ),
      v(() => {
        promise(() => {
          let f = wait(() => fixture(undef(), undef()))
          let text = wait(() => invoke(frozen.val, []))
          let attempted = wrap_async(() => {
            let group_8760 = wait(() => {
              call(global_value("Promise"), "all", [
                sequence([
                  call(prop(f, "client"), "start", [text]),
                  call(prop(f, "client"), "start", [text]),
                ]),
              ])
            })
            let a = opt(group_8760, "0")
            let b = opt(group_8760, "1")
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(a, "run_id"), prop(b, "run_id")],
              )
            })
            |> ignore
            let failed = wait(() => {
              invoke(terminal.val, [prop(f, "client"), prop(a, "run_id")])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(failed, "state"), v("failed")],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(failed, "native_exit_observed"), v(false)],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(failed, "message"),
                  make(global_value("RegExp"), [v("ENOENT"), v("")]),
                ],
              )
            })
            |> ignore
            wait(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "rejects",
                [
                  call(prop(f, "client"), "result", [prop(a, "run_id")]),
                  make(global_value("RegExp"), [v("No confirmed"), v("")]),
                ],
              )
            })
            |> ignore
            ({
              let pending_item = call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "rejects",
                [
                  call(prop(f, "client"), "start", [
                    wait(() => {
                      invoke(frozen.val, [
                        v("ui-run-r2"),
                        v((d : V) => {
                          put(prop(d, "edits"), "seed", v(9)) |> ignore
                          undef()
                        }),
                      ])
                    }),
                  ]),
                  make(global_value("RegExp"), [v("new revision"), v("")]),
                ],
              )
              wait(() => pending_item)
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(wait(() => call(prop(f, "client"), "list", [])), "length"),
              v(1),
            ])
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              wait(() => call(prop(f, "client"), "draft", [prop(a, "run_id")])),
              text,
            ])
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => call(prop(f, "client"), "start", [text])),
                "state",
              ),
              v("failed"),
            ])
            |> ignore
            fallthrough
          })
          wait(() => call(prop(f, "host"), "close", [])) |> ignore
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
        "actual nonzero process exit and actual cancellation never produce fake results",
      ),
      v(() => {
        promise(() => {
          let failure = wait(() => fixture(v("/usr/bin/false"), undef()))
          let attempted = wrap_async(() => {
            let start = {
              let pending_item = call(prop(failure, "client"), "start", [
                wait(() => invoke(frozen.val, [v("failure-r2")])),
              ])
              wait(() => pending_item)
            }
            let end = wait(() => {
              invoke(terminal.val, [
                prop(failure, "client"),
                prop(start, "run_id"),
              ])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(end, "state"), v("failed")],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(end, "exit_code"), v(1)],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(end, "native_exit_observed"), v(true)],
              )
            })
            |> ignore
            fallthrough
          })
          wait(() => call(prop(failure, "host"), "close", [])) |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => return @host.reject(thrown)
          }
          let cancel = wait(() => fixture(v("/usr/bin/yes"), undef()))
          let attempted = wrap_async(() => {
            let start = {
              let pending_item = call(prop(cancel, "client"), "start", [
                wait(() => invoke(frozen.val, [v("cancel-r2")])),
              ])
              wait(() => pending_item)
            }
            ({
              let pending_item = invoke(until.val, [
                v(() => {
                  promise(() => {
                    v(
                      same(
                        prop(
                          wait(() => {
                            call(prop(cancel, "client"), "get", [
                              prop(start, "run_id"),
                            ])
                          }),
                          "state",
                        ),
                        v("running"),
                      ),
                    )
                  })
                }),
              ])
              wait(() => pending_item)
            })
            |> ignore
            let queued = {
              let pending_item = call(prop(cancel, "client"), "start", [
                wait(() => invoke(frozen.val, [v("cancel-queued-r2")])),
              ])
              wait(() => pending_item)
            }
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(queued, "state"), v("queued")],
              )
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => {
                  call(prop(cancel, "client"), "cancel", [
                    prop(queued, "run_id"),
                  ])
                }),
                "state",
              ),
              v("cancelled"),
            ])
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => {
                  call(prop(cancel, "client"), "get", [prop(queued, "run_id")])
                }),
                "native_exit_observed",
              ),
              v(false),
            ])
            |> ignore
            wait(() => {
              call(global_value("Promise"), "all", [
                sequence([
                  call(prop(cancel, "client"), "cancel", [prop(start, "run_id")]),
                  call(prop(cancel, "client"), "cancel", [prop(start, "run_id")]),
                ]),
              ])
            })
            |> ignore
            let end = wait(() => {
              invoke(terminal.val, [
                prop(cancel, "client"),
                prop(start, "run_id"),
              ])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(end, "state"), v("cancelled")],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(end, "native_exit_observed"), v(true)],
              )
            })
            |> ignore
            @host.checked(() => {
              call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
                call(sequence([v("SIGTERM"), v("SIGKILL")]), "includes", [
                  prop(end, "exit_signal"),
                ]),
              ])
            })
            |> ignore
            wait(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "rejects",
                [
                  call(prop(cancel, "client"), "result", [prop(start, "run_id")]),
                  make(global_value("RegExp"), [v("No confirmed"), v("")]),
                ],
              )
            })
            |> ignore
            fallthrough
          })
          wait(() => call(prop(cancel, "host"), "close", [])) |> ignore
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
        "shutdown and fresh host reconnect preserve unconfirmed interruption without rerunning",
      ),
      v(() => {
        promise(() => {
          let f = wait(() => fixture(v("/usr/bin/yes"), undef()))
          let text = wait(() => invoke(frozen.val, [v("interruption-r2")]))
          let start = wait(() => call(prop(f, "client"), "start", [text]))
          ({
            let pending_item = invoke(until.val, [
              v(() => {
                promise(() => {
                  v(
                    same(
                      prop(
                        wait(() => {
                          call(prop(f, "client"), "get", [prop(start, "run_id")])
                        }),
                        "state",
                      ),
                      v("running"),
                    ),
                  )
                })
              }),
            ])
            wait(() => pending_item)
          })
          |> ignore
          wait(() => call(prop(f, "host"), "close", [])) |> ignore
          let reopened = wait(() => {
            fixture(v("/usr/bin/false"), prop(f, "directory"))
          })
          let attempted = wrap_async(() => {
            let run = wait(() => {
              call(prop(reopened, "client"), "get", [prop(start, "run_id")])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(run, "state"), v("interrupted")],
              )
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              wait(() => {
                call(prop(reopened, "client"), "draft", [prop(run, "run_id")])
              }),
              text,
            ])
            |> ignore
            let reconciled = wait(() => {
              call(prop(reopened, "client"), "reconcile", [prop(run, "run_id")])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(reconciled, "state"), v("interrupted")],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(reconciled, "message"),
                  make(global_value("RegExp"), [v("unconfirmed"), v("")]),
                ],
              )
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => call(prop(reopened, "client"), "start", [text])),
                "state",
              ),
              v("interrupted"),
            ])
            |> ignore
            fallthrough
          })
          wait(() => call(prop(reopened, "host"), "close", [])) |> ignore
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
        "controller guards duplicate clicks, stale route, edited review, lost reply and reload",
      ),
      v(() => {
        promise(() => {
          let text = wait(() => invoke(frozen.val, []))
          let id = combine(
            v("run-"),
            call(
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_8"), "sha256"), [
                  text,
                ])
              }),
              "slice",
              [v(7)],
            ),
          )
          let mut calls = v(0)
          let mut release = undef()
          let mut context = v("route-a")
          let mut delivered = v(0)
          let state = obj([("run_id", id), ("state", v("running"))])
          let client = obj([
            (
              "start",
              v(() => {
                promise(() => {
                  ({
                    let prior = calls
                    ({
                      calls = combine(calls, v(1))
                      calls
                    })
                    |> ignore
                    prior
                  })
                  |> ignore
                  wait(() => {
                    make(global_value("Promise"), [
                      v((ok : V) => {
                        ({
                          release = ok
                          release
                        })
                        |> ignore
                        undef()
                      }),
                    ])
                  })
                  |> ignore
                  return state
                })
              }),
            ),
            ("get", v(() => promise(() => { return state }))),
          ])
          let storage = @host.checked(() => {
            make(prop(api_bindings, "Storage"), [])
          })
          let controller = @host.checked(() => {
            make(
              prop(prop(api_bindings, "dependency_7"), "MissionRunController"),
              [
                obj([
                  ("client", client),
                  ("storage", storage),
                  ("context", v(() => { return context })),
                  (
                    "deliver",
                    v(() => {
                      promise(() => {
                        ({
                          let prior = delivered
                          ({
                            delivered = combine(delivered, v(1))
                            delivered
                          })
                          |> ignore
                          prior
                        })
                        |> ignore
                        undef()
                      })
                    }),
                  ),
                  ("update", v(() => undef())),
                ]),
              ],
            )
          })
          let start = @host.checked(() => call(controller, "start", [text]))
          wait(() => invoke(until.val, [v(() => { return release })])) |> ignore
          wait(() => call(controller, "start", [text])) |> ignore
          @host.checked(() => invoke(release, [])) |> ignore
          wait(() => start) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              calls,
              v(1),
            ])
          })
          |> ignore
          let real_text = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
              make(global_value("URL"), [
                v("./fixtures/mission-authored-local.json"),
                prop(prop(api_bindings, "meta"), "url"),
              ]),
              v("utf8"),
            ])
          })
          let checked = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_8"), "readStudy"), [
              real_text,
            ])
          })
          @host.checked(() => {
            call(global_value("Object"), "assign", [
              state,
              obj([
                ("state", v("completed")),
                ("study_id", prop(prop(checked, "dossier"), "study_id")),
                ("revision", prop(prop(checked, "dossier"), "revision")),
                (
                  "parent_digest",
                  prop(prop(checked, "dossier"), "parent_digest"),
                ),
                (
                  "dossier_digest",
                  prop(prop(checked, "envelope"), "dossier_digest"),
                ),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(client, "result", v(() => promise(() => { return real_text })))
          })
          |> ignore
          @host.checked(() => {
            context = v("route-b")
            context
          })
          |> ignore
          wait(() => call(controller, "refresh", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              delivered,
              v(0),
            ])
          })
          |> ignore
          wait(() => {
            call(controller, "refresh", [obj([("explicitlyOpen", v(true))])])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              delivered,
              v(1),
            ])
          })
          |> ignore
          wait(() => call(controller, "refresh", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              delivered,
              v(1),
            ])
          })
          |> ignore
          @host.checked(() => {
            context = v("another-study-opened")
            context
          })
          |> ignore
          wait(() => {
            call(controller, "refresh", [obj([("explicitlyOpen", v(true))])])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              delivered,
              v(2),
            ])
          })
          |> ignore
          wait(() => call(controller, "refresh", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              delivered,
              v(2),
            ])
          })
          |> ignore
          let reloaded = @host.checked(() => {
            make(
              prop(prop(api_bindings, "dependency_7"), "MissionRunController"),
              [
                obj([
                  ("client", client),
                  ("storage", storage),
                  ("context", v(() => { return context })),
                  (
                    "deliver",
                    v(() => {
                      promise(() => {
                        ({
                          let prior = delivered
                          ({
                            delivered = combine(delivered, v(1))
                            delivered
                          })
                          |> ignore
                          prior
                        })
                        |> ignore
                        undef()
                      })
                    }),
                  ),
                  ("update", v(() => undef())),
                ]),
              ],
            )
          })
          wait(() => call(reloaded, "reconnect", [])) |> ignore
          wait(() => call(reloaded, "refresh", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              delivered,
              v(2),
            ])
          })
          |> ignore
          wait(() => {
            call(reloaded, "refresh", [obj([("explicitlyOpen", v(true))])])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              delivered,
              v(3),
            ])
          })
          |> ignore
          let lost = @host.checked(() => {
            make(
              prop(prop(api_bindings, "dependency_7"), "MissionRunController"),
              [
                obj([
                  (
                    "client",
                    obj([
                      (
                        "start",
                        v(() => {
                          promise(() => {
                            return @host.reject(
                              make(global_value("Error"), [v("connection lost")]),
                            )
                          })
                        }),
                      ),
                      ("get", prop(client, "get")),
                    ]),
                  ),
                  ("storage", storage),
                  ("context", v(() => { return context })),
                  ("deliver", v(() => undef())),
                  ("update", v(() => undef())),
                ]),
              ],
            )
          })
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                call(lost, "start", [text]),
                make(global_value("RegExp"), [v("connection lost"), v("")]),
              ],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(lost, "lastId"),
              id,
            ])
          })
          |> ignore
          wait(() => call(lost, "reconnect", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(lost, "current"), "state"),
              v("completed"),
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
        "denied run-ID storage keeps Run and existing Book controls bound with honest in-memory fallback",
      ),
      v(() => {
        promise(() => {
          let denied = @host.checked(() => {
            obj([
              (
                "getItem",
                v(() => {
                  return throw_value(
                    make(global_value("Error"), [v("SecurityError fixture")]),
                  )
                }),
              ),
              (
                "setItem",
                v(() => {
                  return throw_value(
                    make(global_value("Error"), [v("SecurityError fixture")]),
                  )
                }),
              ),
            ])
          })
          let screen = @host.checked(() => ui(obj([]), denied))
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(
                prop(call(screen, "get", [v("run-start")]), "events"),
                "has",
                [v("click")],
              ),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
              call(
                prop(call(screen, "get", [v("outcome-receipt")]), "events"),
                "has",
                [v("change")],
              ),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(screen, "get", [v("run-status")]), "textContent"),
              make(global_value("RegExp"), [
                v("Browser run-ID storage is unavailable"),
                v(""),
              ]),
            ])
          })
          |> ignore
          let text = wait(() => invoke(frozen.val, []))
          let id = combine(
            v("run-"),
            call(
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_8"), "sha256"), [
                  text,
                ])
              }),
              "slice",
              [v(7)],
            ),
          )
          let state = obj([("run_id", id), ("state", v("running"))])
          let controller = @host.checked(() => {
            make(
              prop(prop(api_bindings, "dependency_7"), "MissionRunController"),
              [
                obj([
                  (
                    "client",
                    obj([
                      ("start", v(() => promise(() => { return state }))),
                      ("get", v(() => promise(() => { return state }))),
                    ]),
                  ),
                  ("storage", denied),
                  ("context", v(() => v("view"))),
                  ("deliver", v(() => undef())),
                  ("update", v(() => undef())),
                ]),
              ],
            )
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(controller, "persistenceAvailable"),
              v(false),
            ])
          })
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(wait(() => call(controller, "start", [text])), "run_id"),
            id,
          ])
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(controller, "lastId"),
              id,
            ])
          })
          |> ignore
          wait(() => call(controller, "reconnect", [])) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(controller, "current"), "state"),
              v("running"),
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
        "actual production UI handlers → host → native simulation → compare/review → Book outcome",
      ),
      obj([("skip", v(!truthy(native.val)))]),
      v(() => {
        promise(() => {
          let f = wait(() => fixture(native.val, undef()))
          let screen = @host.checked(() => ui(prop(f, "client"), undef()))
          let original_create = prop(global_value("URL"), "createObjectURL")
          let original_revoke = prop(global_value("URL"), "revokeObjectURL")
          let blobs = @host.checked(() => make(global_value("Map"), []))
          @host.checked(() => {
            put(
              global_value("URL"),
              "createObjectURL",
              v((blob : V) => {
                let id = combine(v("blob:fixture-"), prop(blobs, "size"))
                call(blobs, "set", [id, blob]) |> ignore
                return id
              }),
            )
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", v(() => undef()))
          })
          |> ignore
          let attempted = wrap_async(() => {
            wait(() => call(screen, "importParent", [])) |> ignore
            let original = @host.checked(() => {
              call(prop(screen, "storage"), "getItem", [
                v("moonmoon.study.v1/local-study/r1"),
              ])
            })
            @host.checked(() => {
              put(
                call(screen, "get", [v("draft-parent-session")]),
                "value",
                v("q11-a"),
              )
            })
            |> ignore
            wait(() => {
              call(call(screen, "get", [v("draft-fork")]), "fire", [v("click")])
            })
            |> ignore
            @host.checked(() => {
              put(
                call(screen, "get", [v("draft-revision")]),
                "value",
                v("host-r2"),
              )
            })
            |> ignore
            @host.checked(() => {
              put(call(screen, "get", [v("draft-energy")]), "value", v("1"))
            })
            |> ignore
            @host.checked(() => {
              put(call(screen, "get", [v("draft-speed")]), "value", v("0.05"))
            })
            |> ignore
            @host.checked(() => {
              put(
                call(screen, "get", [v("draft-note")]),
                "value",
                v(
                  "Fixture edited energy and speed; robot adoption clears calibration and inherits power assumptions",
                ),
              )
            })
            |> ignore
            wait(() => {
              call(call(screen, "get", [v("draft-note")]), "fire", [v("input")])
            })
            |> ignore
            @host.checked(() => {
              put(
                call(screen, "get", [v("draft-robot")]),
                "files",
                sequence([
                  obj([
                    (
                      "size",
                      call(global_value("Buffer"), "byteLength", [robot.val]),
                    ),
                    ("text", v(() => promise(() => { return robot.val }))),
                  ]),
                ]),
              )
            })
            |> ignore
            wait(() => {
              call(call(screen, "get", [v("draft-robot")]), "fire", [
                v("change"),
              ])
            })
            |> ignore
            wait(() => {
              call(global_value("Promise"), "all", [
                sequence([
                  call(call(screen, "get", [v("run-start")]), "fire", [
                    v("click"),
                  ]),
                  call(call(screen, "get", [v("run-start")]), "fire", [
                    v("click"),
                  ]),
                ]),
              ])
            })
            |> ignore
            wait(() => {
              invoke(until.val, [
                v(() => {
                  call(
                    make(global_value("RegExp"), [
                      v("Imported actual native result automatically"),
                      v(""),
                    ]),
                    "test",
                    [prop(call(screen, "get", [v("status")]), "textContent")],
                  )
                }),
              ])
            })
            |> ignore
            let runs = wait(() => call(prop(f, "client"), "list", []))
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(runs, "length"), v(1)],
              )
            })
            |> ignore
            let run = lookup(runs, v(0))
            let text = wait(() => {
              call(prop(f, "client"), "result", [prop(run, "run_id")])
            })
            let result_value = wait(() => {
              invoke(prop(prop(api_bindings, "dependency_8"), "readStudy"), [
                text,
              ])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(run, "state"), v("completed")],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(run, "physical_execution_allowed"), v(false)],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(run, "native_exit_observed"), v(true)],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(prop(result_value, "alternatives"), "length"), v(3)],
              )
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                call(global_value("JSON"), "parse", [
                  wait(() => {
                    call(prop(f, "client"), "draft", [prop(run, "run_id")])
                  }),
                ]),
                "contract_id",
              ),
              v("moonmoon.mission-draft-envelope.v2"),
            ])
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(call(screen, "get", [v("comparison")]), "textContent"),
                  make(global_value("RegExp"), [v("Variant 1"), v("")]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(call(screen, "get", [v("comparison")]), "textContent"),
                  make(global_value("RegExp"), [v("Δ"), v("")]),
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
                    prop(
                      lookup(prop(result_value, "alternatives"), v(1)),
                      "result",
                    ),
                    "robot_id",
                  ),
                  v("excavation-haul"),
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
                    prop(
                      lookup(prop(result_value, "alternatives"), v(1)),
                      "result",
                    ),
                    "result",
                  ),
                  v("rejected"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
                v(
                  number(
                    prop(
                      prop(
                        prop(
                          lookup(prop(result_value, "alternatives"), v(1)),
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
                "equal",
                [
                  prop(
                    prop(
                      lookup(prop(result_value, "alternatives"), v(1)),
                      "result",
                    ),
                    "duration_s",
                  ),
                  v(1200),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  call(
                    prop(prop(result_value, "dossier"), "limitations"),
                    "join",
                    [v(" ")],
                  ),
                  make(global_value("RegExp"), [
                    v("Prior calibration was cleared"),
                    v(""),
                  ]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(call(screen, "get", [v("comparison")]), "textContent"),
                  make(global_value("RegExp"), [v("energy margin -"), v("")]),
                ],
              )
            })
            |> ignore
            let matrix = @host.checked(() => {
              call(screen, "get", [v("sensitivity-matrix")])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(lookup(prop(matrix, "children"), v(0)), "tagName"),
                  v("table"),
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
                    prop(
                      lookup(
                        prop(lookup(prop(matrix, "children"), v(0)), "children"),
                        v(2),
                      ),
                      "children",
                    ),
                    "length",
                  ),
                  v(3),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(matrix, "textContent"),
                  make(global_value("RegExp"), [
                    v("Native sensitivity results"),
                    v(""),
                  ]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(matrix, "textContent"),
                  make(global_value("RegExp"), [v("Variant 1"), v("")]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(matrix, "textContent"),
                  make(global_value("RegExp"), [v("Variant 2"), v("")]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(matrix, "textContent"),
                  make(global_value("RegExp"), [v("Δ"), v("")]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(matrix, "textContent"),
                  make(global_value("RegExp"), [
                    v("energy margin is below"),
                    v(""),
                  ]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(call(screen, "get", [v("reviewer")]), "value"), v("")],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  call(prop(screen, "storage"), "getItem", [
                    v("moonmoon.study.v1/local-study/r1"),
                  ]),
                  original,
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              put(
                call(screen, "get", [v("reviewer")]),
                "value",
                v("Fixture child reviewer"),
              )
            })
            |> ignore
            @host.checked(() => {
              put(call(screen, "get", [v("choice")]), "value", v("none"))
            })
            |> ignore
            @host.checked(() => {
              put(
                call(screen, "get", [v("rationale")]),
                "value",
                v(
                  "Reject the negative energy margin; synthetic digital evidence only",
                ),
              )
            })
            |> ignore
            wait(() => {
              call(call(screen, "get", [v("save")]), "fire", [v("click")])
            })
            |> ignore
            let saved = wait(() => {
              call(
                make(prop(prop(api_bindings, "dependency_8"), "StudyStore"), [
                  prop(screen, "storage"),
                ]),
                "open",
                [v("local-study"), v("host-r2")],
              )
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(prop(saved, "study"), "text"), text],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(prop(saved, "review"), "reviewer"),
                  v("Fixture child reviewer"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              put(
                call(screen, "get", [v("outcome-session")]),
                "value",
                prop(
                  lookup(prop(result_value, "alternatives"), v(1)),
                  "session_id",
                ),
              )
            })
            |> ignore
            @host.checked(() => {
              put(
                call(screen, "get", [v("outcome-observed")]),
                "value",
                v("2026-10-07T00:00:00Z"),
              )
            })
            |> ignore
            @host.checked(() => {
              put(
                call(screen, "get", [v("outcome-summary")]),
                "value",
                v(
                  "Actual native fixture result rejects energy adequacy. No physical or customer claim",
                ),
              )
            })
            |> ignore
            for
              gap in entries(
                sequence([v("information"), v("recognition"), v("decisiveness")]),
              ) {
              @host.checked(() => {
                put(
                  call(screen, "get", [
                    combine(combine(v("outcome-"), gap), v("-severity")),
                  ]),
                  "value",
                  v("0"),
                )
              })
              |> ignore
              @host.checked(() => {
                put(
                  call(screen, "get", [
                    combine(combine(v("outcome-"), gap), v("-summary")),
                  ]),
                  "value",
                  v(
                    "No additional gap asserted in this bounded synthetic fixture; qualification limits retained",
                  ),
                )
              })
              |> ignore
            }
            wait(() => {
              call(call(screen, "get", [v("outcome-export")]), "fire", [
                v("click"),
              ])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(prop(screen, "downloads"), "length"), v(1)],
              )
            })
            |> ignore
            let book_text = wait(() => {
              call(
                call(blobs, "get", [
                  prop(lookup(prop(screen, "downloads"), v(0)), "href"),
                ]),
                "text",
                [],
              )
            })
            let payload = @host.checked(() => {
              call(global_value("JSON"), "parse", [
                prop(
                  call(global_value("JSON"), "parse", [book_text]),
                  "payload_json",
                ),
              ])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(lookup(prop(payload, "artifacts"), v(0)), "text"), text],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(lookup(prop(payload, "artifacts"), v(1)), "text"),
                  prop(
                    lookup(prop(result_value, "alternatives"), v(1)),
                    "resultText",
                  ),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(prop(payload, "submission"), "source_product"),
                  v("moonmoon"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  call(prop(screen, "storage"), "getItem", [
                    v("moonmoon.study.v1/local-study/r1"),
                  ]),
                  original,
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              put(call(screen, "get", [v("id")]), "value", v("local-study"))
            })
            |> ignore
            @host.checked(() => {
              put(call(screen, "get", [v("revision")]), "value", v("r1"))
            })
            |> ignore
            wait(() => {
              call(call(screen, "get", [v("reopen")]), "fire", [v("click")])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(call(screen, "get", [v("reviewer")]), "value"),
                  v("Fixture original reviewer"),
                ],
              )
            })
            |> ignore
            wait(() => {
              call(call(screen, "get", [v("run-open")]), "fire", [v("click")])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(call(screen, "get", [v("revision")]), "value"),
                  v("host-r2"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(call(screen, "get", [v("reviewer")]), "value"),
                  v("Fixture child reviewer"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              put(
                call(screen, "get", [v("reviewer")]),
                "value",
                v("New unsaved reviewer"),
              )
            })
            |> ignore
            wait(() => {
              call(call(screen, "get", [v("reviewer")]), "fire", [v("input")])
            })
            |> ignore
            wait(() => {
              call(call(screen, "get", [v("run-open")]), "fire", [v("click")])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(call(screen, "get", [v("reviewer")]), "value"),
                  v("New unsaved reviewer"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(call(screen, "get", [v("run-status")]), "textContent"),
                  make(global_value("RegExp"), [
                    v("Save or explicitly discard"),
                    v(""),
                  ]),
                ],
              )
            })
            |> ignore
            wait(() => {
              call(call(screen, "get", [v("discard")]), "fire", [v("click")])
            })
            |> ignore
            if truthy(
                prop(
                  prop(global_value("process"), "env"),
                  "MOONMOON_RUN_JOURNEY_DIR",
                ),
              ) {
              let out_value = prop(
                prop(global_value("process"), "env"),
                "MOONMOON_RUN_JOURNEY_DIR",
              )
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_2"), "mkdir"), [
                  out_value,
                  obj([("recursive", v(true))]),
                ])
              })
              |> ignore
              ({
                let pending_item = invoke(
                  prop(prop(api_bindings, "dependency_2"), "writeFile"),
                  [
                    invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                      out_value,
                      v("host-accepted-draft.json"),
                    ]),
                    wait(() => {
                      call(prop(f, "client"), "draft", [prop(run, "run_id")])
                    }),
                  ],
                )
                wait(() => pending_item)
              })
              |> ignore
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
                  invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                    out_value,
                    v("host-returned-dossier.json"),
                  ]),
                  text,
                ])
              })
              |> ignore
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
                  invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                    out_value,
                    v("book-outcome-package.json"),
                  ]),
                  book_text,
                ])
              })
              |> ignore
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
                  invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                    out_value,
                    v("run-receipt.json"),
                  ]),
                  combine(
                    call(global_value("JSON"), "stringify", [run, absent, v(2)]),
                    v("\n"),
                  ),
                ])
              })
              |> ignore
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
                  invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                    out_value,
                    v("ui-comparison.txt"),
                  ]),
                  prop(call(screen, "get", [v("comparison")]), "textContent"),
                ])
              })
              |> ignore
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
                  invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                    out_value,
                    v("ui-matrix.txt"),
                  ]),
                  prop(matrix, "textContent"),
                ])
              })
              |> ignore
            }
            let reload = @host.checked(() => {
              ui(prop(f, "client"), prop(screen, "storage"))
            })
            wait(() => {
              invoke(until.val, [
                v(() => {
                  call(
                    make(global_value("RegExp"), [v("completed"), v("")]),
                    "test",
                    [
                      prop(
                        call(reload, "get", [v("run-status")]),
                        "textContent",
                      ),
                    ],
                  )
                }),
              ])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(call(reload, "get", [v("id")]), "value"), v("")],
              )
            })
            |> ignore
            wait(() => {
              call(call(reload, "get", [v("run-open")]), "fire", [v("click")])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(call(reload, "get", [v("reviewer")]), "value"),
                  v("Fixture child reviewer"),
                ],
              )
            })
            |> ignore
            let cancellation = wait(() => {
              call(prop(f, "client"), "cancel", [prop(run, "run_id")])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(cancellation, "state"), v("completed")],
              )
            })
            |> ignore
            fallthrough
          })
          @host.checked(() => {
            put(global_value("URL"), "createObjectURL", original_create)
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", original_revoke)
          })
          |> ignore
          wait(() => call(prop(f, "host"), "close", [])) |> ignore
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
        "actual retained native output can reconcile interrupted host state without rerunning",
      ),
      obj([("skip", v(!truthy(native.val)))]),
      v(() => {
        promise(() => {
          let f = wait(() => fixture(native.val, undef()))
          let text = wait(() => invoke(frozen.val, [v("recover-r2")]))
          let run = wait(() => call(prop(f, "client"), "start", [text]))
          let completed = wait(() => {
            invoke(terminal.val, [prop(f, "client"), prop(run, "run_id")])
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(completed, "state"),
              v("completed"),
            ])
          })
          |> ignore
          let result_value = wait(() => {
            call(prop(f, "client"), "result", [prop(run, "run_id")])
          })
          wait(() => call(prop(f, "host"), "close", [])) |> ignore
          let path = @host.checked(() => {
            invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
              prop(f, "directory"),
              v("runs"),
              prop(run, "run_id"),
              v("state.json"),
            ])
          })
          let state = call(global_value("JSON"), "parse", [
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
                path,
                v("utf8"),
              ])
            }),
          ])
          @host.checked(() => put(state, "state", v("running"))) |> ignore
          @host.checked(() => put(state, "native_exit_observed", v(false)))
          |> ignore
          wait(() => {
            invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
              path,
              call(global_value("JSON"), "stringify", [state]),
            ])
          })
          |> ignore
          let reopened = wait(() => fixture(native.val, prop(f, "directory")))
          let attempted = wrap_async(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => {
                  call(prop(reopened, "client"), "get", [prop(run, "run_id")])
                }),
                "state",
              ),
              v("interrupted"),
            ])
            |> ignore
            let recovered = wait(() => {
              call(prop(reopened, "client"), "reconcile", [prop(run, "run_id")])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(recovered, "state"), v("completed")],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(recovered, "recovered_from_interruption"), v(true)],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(recovered, "native_exit_observed"), v(false)],
              )
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              wait(() => {
                call(prop(reopened, "client"), "result", [prop(run, "run_id")])
              }),
              result_value,
            ])
            |> ignore
            fallthrough
          })
          wait(() => call(prop(reopened, "host"), "close", [])) |> ignore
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
        "actual native four-variant batch binds all sessions fields names and assumptions",
      ),
      obj([("skip", v(!truthy(native.val)))]),
      v(() => {
        promise(() => {
          let draft = @host.checked(() => {
            invoke(prop(prop(api_bindings, "dependency_9"), "forkMission"), [
              parent.val,
              v("q11-a"),
            ])
          })
          @host.checked(() => put(draft, "revision", v("four-variant-native")))
          |> ignore
          @host.checked(() => {
            put(lookup(prop(draft, "variants"), v(0)), "name", v("Low energy"))
          })
          |> ignore
          @host.checked(() => {
            put(
              prop(lookup(prop(draft, "variants"), v(0)), "edits"),
              "terrain_available_energy_wh",
              v(1),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              prop(lookup(prop(draft, "variants"), v(0)), "edits"),
              "assumption_note",
              v("Low available energy sensitivity"),
            )
          })
          |> ignore
          @host.checked(() => {
            put(lookup(prop(draft, "variants"), v(1)), "name", v("Slow"))
          })
          |> ignore
          @host.checked(() => {
            put(
              prop(lookup(prop(draft, "variants"), v(1)), "edits"),
              "commanded_speed_mps",
              v(0.05),
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(draft, "variants"), "push", [
              merge([
                obj([]),
                invoke(global_value("structuredClone"), [
                  lookup(prop(draft, "variants"), v(1)),
                ]),
                obj([("variant_id", v("reverse")), ("name", v("Reverse route"))]),
              ]),
              merge([
                obj([]),
                invoke(global_value("structuredClone"), [
                  lookup(prop(draft, "variants"), v(0)),
                ]),
                obj([("variant_id", v("fault")), ("name", v("Unknown fault"))]),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(
                prop(lookup(prop(draft, "variants"), v(2)), "edits"),
                "path_cells",
              ),
              "reverse",
              [],
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              prop(lookup(prop(draft, "variants"), v(2)), "edits"),
              "seed",
              v(2003),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              prop(lookup(prop(draft, "variants"), v(3)), "edits"),
              "injected_faults",
              sequence([v("unsupported-fault")]),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              prop(lookup(prop(draft, "variants"), v(3)), "edits"),
              "seed",
              v(2004),
            )
          })
          |> ignore
          let text = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_9"), "exportDraft"), [
              draft,
            ])
          })
          let f = wait(() => fixture(native.val, undef()))
          let attempted = wrap_async(() => {
            let run = wait(() => call(prop(f, "client"), "start", [text]))
            let completed = wait(() => {
              invoke(terminal.val, [prop(f, "client"), prop(run, "run_id")])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(completed, "state"),
                  v("completed"),
                  prop(completed, "message"),
                ],
              )
            })
            |> ignore
            let result_value = {
              let pending_item = invoke(
                prop(prop(api_bindings, "dependency_8"), "readStudy"),
                [
                  wait(() => {
                    call(prop(f, "client"), "result", [prop(run, "run_id")])
                  }),
                ],
              )
              wait(() => pending_item)
            }
            let expected = wait(() => {
              invoke(
                prop(prop(api_bindings, "dependency_6"), "verifyDraftResult"),
                [text, result_value],
              )
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(expected, "length"), v(5)],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [
                  call(prop(result_value, "alternatives"), "map", [
                    v((item : V) => prop(item, "session_id")),
                  ]),
                  expected,
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
                v(
                  number(
                    prop(
                      prop(
                        prop(
                          lookup(prop(result_value, "alternatives"), v(1)),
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
                "equal",
                [
                  prop(
                    prop(
                      lookup(prop(result_value, "alternatives"), v(4)),
                      "result",
                    ),
                    "result",
                  ),
                  v("rejected"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
                v(
                  scalar(
                    prop(
                      prop(
                        lookup(prop(result_value, "alternatives"), v(4)),
                        "result",
                      ),
                      "blockers",
                    ),
                    "length",
                  ) >
                  0.0,
                ),
              ])
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                wait(() => call(prop(f, "client"), "start", [text])),
                "run_id",
              ),
              prop(run, "run_id"),
            ])
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              wait(() => call(prop(f, "client"), "draft", [prop(run, "run_id")])),
              text,
            ])
            |> ignore
            for
              mutate in entries(
                sequence([
                  v((value : V) => {
                    call(prop(value, "alternatives"), "splice", [v(2), v(1)])
                    |> ignore
                    undef()
                  }),
                  v((value : V) => {
                    call(
                      prop(
                        prop(
                          prop(
                            lookup(prop(value, "alternatives"), v(3)),
                            "design",
                          ),
                          "environment",
                        ),
                        "path_cells",
                      ),
                      "reverse",
                      [],
                    )
                    |> ignore
                    undef()
                  }),
                  v((value : V) => {
                    ({
                      let prior = prop(
                        prop(
                          prop(
                            lookup(prop(value, "alternatives"), v(4)),
                            "design",
                          ),
                          "scenario",
                        ),
                        "seed",
                      )
                      put(
                        prop(
                          prop(
                            lookup(prop(value, "alternatives"), v(4)),
                            "design",
                          ),
                          "scenario",
                        ),
                        "seed",
                        combine(
                          prop(
                            prop(
                              prop(
                                lookup(prop(value, "alternatives"), v(4)),
                                "design",
                              ),
                              "scenario",
                            ),
                            "seed",
                          ),
                          v(1),
                        ),
                      )
                      |> ignore
                      prior
                    })
                    |> ignore
                    undef()
                  }),
                  v((value : V) => {
                    let baseline = call(global_value("JSON"), "parse", [
                      prop(
                        lookup(prop(value, "alternatives"), v(2)),
                        "baseline_json",
                      ),
                    ])
                    put(
                      prop(baseline, "calibration"),
                      "qualified",
                      v(
                        !truthy(
                          prop(prop(baseline, "calibration"), "qualified"),
                        ),
                      ),
                    )
                    |> ignore
                    put(
                      lookup(prop(value, "alternatives"), v(2)),
                      "baseline_json",
                      call(global_value("JSON"), "stringify", [baseline]),
                    )
                    |> ignore
                    undef()
                  }),
                  v((value : V) => {
                    put(
                      prop(value, "dossier"),
                      "limitations",
                      call(
                        prop(prop(value, "dossier"), "limitations"),
                        "filter",
                        [
                          v((line : V) => {
                            v(
                              !truthy(
                                call(line, "startsWith", [
                                  v("Authored variant: "),
                                ]),
                              ),
                            )
                          }),
                        ],
                      ),
                    )
                    |> ignore
                    undef()
                  }),
                ]),
              ) {
              let forged = @host.checked(() => {
                invoke(global_value("structuredClone"), [result_value])
              })
              @host.checked(() => invoke(mutate, [forged])) |> ignore
              wait(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "rejects",
                  [
                    invoke(
                      prop(
                        prop(api_bindings, "dependency_6"),
                        "verifyDraftResult",
                      ),
                      [text, forged],
                    ),
                    make(global_value("RegExp"), [v("bind"), v("")]),
                  ],
                )
              })
              |> ignore
            }
            let retained = wait(() => {
              call(prop(f, "client"), "result", [prop(run, "run_id")])
            })
            wait(() => call(prop(f, "host"), "close", [])) |> ignore
            let path = @host.checked(() => {
              invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                prop(f, "directory"),
                v("runs"),
                prop(run, "run_id"),
                v("state.json"),
              ])
            })
            let state = call(global_value("JSON"), "parse", [
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
                  path,
                  v("utf8"),
                ])
              }),
            ])
            @host.checked(() => put(state, "state", v("running"))) |> ignore
            @host.checked(() => put(state, "native_exit_observed", v(false)))
            |> ignore
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
                path,
                call(global_value("JSON"), "stringify", [state]),
              ])
            })
            |> ignore
            let reopened = wait(() => fixture(native.val, prop(f, "directory")))
            let attempted = wrap_async(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(
                    wait(() => {
                      call(prop(reopened, "client"), "get", [
                        prop(run, "run_id"),
                      ])
                    }),
                    "state",
                  ),
                  v("interrupted"),
                ],
              )
              |> ignore
              let recovered = wait(() => {
                call(prop(reopened, "client"), "reconcile", [
                  prop(run, "run_id"),
                ])
              })
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "equal",
                  [
                    prop(recovered, "state"),
                    v("completed"),
                    prop(recovered, "message"),
                  ],
                )
              })
              |> ignore
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "equal",
                  [prop(recovered, "recovered_from_interruption"), v(true)],
                )
              })
              |> ignore
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  wait(() => {
                    call(prop(reopened, "client"), "result", [
                      prop(run, "run_id"),
                    ])
                  }),
                  retained,
                ],
              )
              |> ignore
              fallthrough
            })
            wait(() => call(prop(reopened, "host"), "close", [])) |> ignore
            match attempted {
              Ok(value) => if !same(value, fallthrough) { return value }
              Err(thrown) => return @host.reject(thrown)
            }
            fallthrough
          })
          if truthy(prop(prop(prop(f, "host"), "server"), "listening")) {
            wait(() => call(prop(f, "host"), "close", [])) |> ignore
          }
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
        "real native invalid route remains rejected and completion/cancellation race stays terminal",
      ),
      obj([("skip", v(!truthy(native.val)))]),
      v(() => {
        promise(() => {
          let f = wait(() => fixture(native.val, undef()))
          let attempted = wrap_async(() => {
            let invalid = {
              let pending_item = call(prop(f, "client"), "start", [
                wait(() => {
                  invoke(frozen.val, [
                    v("invalid-route-r2"),
                    v((d : V) => {
                      put(
                        prop(d, "edits"),
                        "path_cells",
                        sequence([
                          sequence([v(999), v(998)]),
                          sequence([v(999), v(999)]),
                        ]),
                      )
                      |> ignore
                      undef()
                    }),
                  ])
                }),
              ])
              wait(() => pending_item)
            }
            let rejected = wait(() => {
              invoke(terminal.val, [prop(f, "client"), prop(invalid, "run_id")])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(rejected, "state"), v("completed")],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(rejected, "native_exit_observed"), v(true)],
              )
            })
            |> ignore
            let result_value = {
              let pending_item = invoke(
                prop(prop(api_bindings, "dependency_8"), "readStudy"),
                [
                  wait(() => {
                    call(prop(f, "client"), "result", [prop(invalid, "run_id")])
                  }),
                ],
              )
              wait(() => pending_item)
            }
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(
                    prop(
                      lookup(prop(result_value, "alternatives"), v(1)),
                      "result",
                    ),
                    "result",
                  ),
                  v("rejected"),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
                v(
                  scalar(
                    prop(
                      prop(
                        lookup(prop(result_value, "alternatives"), v(1)),
                        "result",
                      ),
                      "blockers",
                    ),
                    "length",
                  ) >
                  0.0,
                ),
              ])
            })
            |> ignore
            let race = {
              let pending_item = call(prop(f, "client"), "start", [
                wait(() => invoke(frozen.val, [v("cancel-race-r2")])),
              ])
              wait(() => pending_item)
            }
            wait(() => call(prop(f, "client"), "cancel", [prop(race, "run_id")]))
            |> ignore
            let final_value = wait(() => {
              invoke(terminal.val, [prop(f, "client"), prop(race, "run_id")])
            })
            @host.checked(() => {
              call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
                call(sequence([v("completed"), v("cancelled")]), "includes", [
                  prop(final_value, "state"),
                ]),
              ])
            })
            |> ignore
            if truthy(v(same(prop(final_value, "state"), v("cancelled")))) {
              wait(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "rejects",
                  [
                    call(prop(f, "client"), "result", [prop(race, "run_id")]),
                    make(global_value("RegExp"), [v("No confirmed"), v("")]),
                  ],
                )
              })
              |> ignore
            } else {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(
                    prop(
                      {
                        let pending_item = invoke(
                          prop(prop(api_bindings, "dependency_8"), "readStudy"),
                          [
                            wait(() => {
                              call(prop(f, "client"), "result", [
                                prop(race, "run_id"),
                              ])
                            }),
                          ],
                        )
                        wait(() => pending_item)
                      },
                      "envelope",
                    ),
                    "dossier_digest",
                  ),
                  prop(final_value, "dossier_digest"),
                ],
              )
              |> ignore
            }
            fallthrough
          })
          wait(() => call(prop(f, "host"), "close", [])) |> ignore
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
        "production host serves actual built MoonMoon entry and run-controller asset",
      ),
      obj([
        (
          "skip",
          fallback(
            v(
              !truthy(
                prop(
                  prop(global_value("process"), "env"),
                  "MOONMOON_BUILD_DIST",
                ),
              ),
            ),
            () => v(!truthy(native.val)),
          ),
        ),
      ]),
      v(() => {
        promise(() => {
          let root = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_2"), "mkdtemp"), [
              invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                invoke(prop(prop(api_bindings, "dependency_3"), "tmpdir"), []),
                v("moonmoon-built-host-"),
              ]),
            ])
          })
          let host = wait(() => {
            invoke(
              prop(prop(api_bindings, "dependency_6"), "createMissionHost"),
              [
                obj([
                  ("cliPath", native.val),
                  ("root", root),
                  (
                    "staticRoot",
                    prop(
                      prop(global_value("process"), "env"),
                      "MOONMOON_BUILD_DIST",
                    ),
                  ),
                  ("port", v(0)),
                ]),
              ],
            )
          })
          let attempted = wrap_async(() => {
            let response = wait(() => {
              invoke(global_value("fetch"), [prop(host, "origin")])
            })
            let html = wait(() => call(response, "text", []))
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(response, "status"), v(200)],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  html,
                  make(global_value("RegExp"), [v("MoonMoon Rabbita"), v("")]),
                ],
              )
            })
            |> ignore
            let entry = @host.checked(() => {
              call(
                make(global_value("RegExp"), [v("src=\"([^\"]+\\.js)\""), v("")]),
                "exec",
                [html],
              )
            })
            @host.checked(() => {
              call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
                entry,
                v("Built production entry must be referenced"),
              ])
            })
            |> ignore
            let script = wait(() => {
              invoke(global_value("fetch"), [
                make(global_value("URL"), [
                  lookup(entry, v(1)),
                  combine(prop(host, "origin"), v("/")),
                ]),
              ])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(script, "status"), v(200)],
              )
            })
            |> ignore
            let bundle = wait(() => call(script, "text", []))
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  bundle,
                  make(global_value("RegExp"), [
                    v("\\/api\\/mission-runs"),
                    v(""),
                  ]),
                ],
              )
            })
            |> ignore
            for
              marker in entries(
                sequence([
                  v("Frozen study route map"),
                  v("study-map-session"),
                  v("study-map-overlay"),
                  v("study-map-detail-selection"),
                  v("Map unavailable:"),
                  v("Exact native segment evidence missing or ambiguous"),
                ]),
              ) {
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "ok",
                  [call(bundle, "includes", [marker]), marker],
                )
              })
              |> ignore
            }
            for
              marker in entries(
                sequence([
                  v("Draft route on frozen terrain"),
                  v("Append selected frozen cell"),
                  v("Undo last route edit"),
                  v("Move selected occurrence"),
                  v("Route occurrence to remove or reorder"),
                ]),
              ) {
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "ok",
                  [call(bundle, "includes", [marker]), marker],
                )
              })
              |> ignore
            }
            let rabbita = call(
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_2"), "readdir"), [
                  invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                    prop(
                      prop(global_value("process"), "env"),
                      "MOONMOON_BUILD_DIST",
                    ),
                    v("assets"),
                  ]),
                ])
              }),
              "find",
              [
                v((name : V) => {
                  then_value(
                    call(name, "startsWith", [v("_rabbita_main-entry-")]),
                    () => call(name, "endsWith", [v(".js")]),
                  )
                }),
              ],
            )
            @host.checked(() => {
              call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
                rabbita,
                v("Actual compiled Rabbita entry must exist"),
              ])
            })
            |> ignore
            let rendered = wait(() => {
              invoke(global_value("fetch"), [
                combine(combine(prop(host, "origin"), v("/assets/")), rabbita),
              ])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(rendered, "status"), v(200)],
              )
            })
            |> ignore
            let compiled = wait(() => call(rendered, "text", []))
            for
              selector in entries(
                sequence([
                  v("Run digital mission"),
                  v("study-draft-variant"),
                  v("study-draft-variant-add"),
                  v("study-draft-variant-duplicate"),
                  v("study-draft-variant-remove"),
                  v("study-sensitivity-matrix"),
                  v("study-route-map"),
                ]),
              ) {
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "ok",
                  [call(compiled, "includes", [selector]), selector],
                )
              })
              |> ignore
            }
            @host.checked(() => {
              call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
                call(compiled, "includes", [v("study-draft-map")]),
              ])
            })
            |> ignore
            let client = @host.checked(() => {
              make(
                prop(prop(api_bindings, "dependency_7"), "MissionRunClient"),
                [
                  v((path : V, options : V) => {
                    invoke(global_value("fetch"), [
                      combine(prop(host, "origin"), path),
                      options,
                    ])
                  }),
                ],
              )
            })
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [wait(() => call(client, "list", [])), sequence([])],
            )
            |> ignore
            if truthy(
                prop(
                  prop(global_value("process"), "env"),
                  "MOONMOON_SERVED_PROOF",
                ),
              ) {
              ({
                let pending_item = invoke(
                  prop(prop(api_bindings, "dependency_2"), "writeFile"),
                  [
                    prop(
                      prop(global_value("process"), "env"),
                      "MOONMOON_SERVED_PROOF",
                    ),
                    combine(
                      call(global_value("JSON"), "stringify", [
                        obj([
                          ("origin", prop(host, "origin")),
                          ("index_status", prop(response, "status")),
                          (
                            "index_digest",
                            wait(() => {
                              invoke(
                                prop(
                                  prop(api_bindings, "dependency_8"),
                                  "sha256",
                                ),
                                [html],
                              )
                            }),
                          ),
                          ("entry", lookup(entry, v(1))),
                          ("entry_status", prop(script, "status")),
                          (
                            "entry_digest",
                            wait(() => {
                              invoke(
                                prop(
                                  prop(api_bindings, "dependency_8"),
                                  "sha256",
                                ),
                                [bundle],
                              )
                            }),
                          ),
                          ("compiled_entry", combine(v("/assets/"), rabbita)),
                          ("compiled_status", prop(rendered, "status")),
                          (
                            "compiled_digest",
                            wait(() => {
                              invoke(
                                prop(
                                  prop(api_bindings, "dependency_8"),
                                  "sha256",
                                ),
                                [compiled],
                              )
                            }),
                          ),
                          ("map_code_served", v(true)),
                          ("compiled_map_mount_served", v(true)),
                          ("draft_editor_code_served", v(true)),
                          ("compiled_draft_mount_served", v(true)),
                          ("empty_run_list", v(true)),
                        ]),
                        absent,
                        v(2),
                      ]),
                      v("\n"),
                    ),
                  ],
                )
                wait(() => pending_item)
              })
              |> ignore
            }
            fallthrough
          })
          wait(() => call(host, "close", [])) |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => return @host.reject(thrown)
          }
          undef()
        })
      }),
    ])
    |> ignore
    obj([])
  })
}
