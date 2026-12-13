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
  coalesce,
  default_value,
  optional_invoke,
  wait,
  promise,
  wrap_async,
  fallthrough,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let parent_text : Ref[V] = Ref(undef())

///|
let robot_text : Ref[V] = Ref(undef())

///|
let parent : Ref[V] = Ref(undef())

///|
let valid : Ref[V] = Ref(undef())

///|
#export_name("base__Element__Object__0")
pub fn element_init(receiver : V) -> V {
  put(receiver, "dataset", obj([])) |> ignore
  put(receiver, "value", v("")) |> ignore
  put(receiver, "textContent", v("")) |> ignore
  put(receiver, "events", make(global_value("Map"), [])) |> ignore
  put(receiver, "files", sequence([])) |> ignore
  put(receiver, "children", sequence([])) |> ignore
  undef()
}

///|
#export_name("method__Element__appendChild__1")
pub fn element_append_child(receiver : V, child : V) -> V {
  call(prop(receiver, "children"), "push", [child]) |> ignore
  undef()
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
fn ui(arg_0 : V) -> V {
  let storage = default_value(arg_0, () => {
    make(prop(api_bindings, "Storage"), [])
  })
  let names = sequence([
    v("file"),
    v("status"),
    v("comparison"),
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
  ])
  let draft_names = sequence([
    v("fork"),
    v("discard"),
    v("file"),
    v("parent-session"),
    v("baseline"),
    v("id"),
    v("revision"),
    v("route"),
    v("cells"),
    v("energy"),
    v("speed"),
    v("seed"),
    v("faults"),
    v("note"),
    v("robot"),
    v("original-robot"),
    v("robot-status"),
    v("export"),
    v("command"),
    v("status"),
    v("variant"),
    v("variant-id"),
    v("variant-name"),
    v("variant-add"),
    v("variant-duplicate"),
    v("variant-remove"),
    v("variants-status"),
  ])
  let elements = make(global_value("Map"), [
    call(
      sequence(
        spread([
          sequence([v("mission-study-panel")]),
          v(
            call(global_value("Array"), "from", [
              call(names, "map", [v((n : V) => combine(v("study-"), n))]),
            ]),
          ),
          v(
            call(global_value("Array"), "from", [
              call(draft_names, "map", [
                v((n : V) => combine(v("study-draft-"), n)),
              ]),
            ]),
          ),
        ]).cast(),
      ),
      "map",
      [v((n : V) => sequence([n, make(prop(api_bindings, "Element"), [])]))],
    ),
  ])
  let downloads = sequence([])
  let doc = obj([
    ("getElementById", v((n : V) => call(elements, "get", [n]))),
    (
      "createElement",
      v(() => {
        call(global_value("Object"), "assign", [
          make(prop(api_bindings, "Element"), []),
          obj([
            (
              "click",
              invoke(prop(api_bindings, "method"), [
                v((receiver : V) => {
                  call(downloads, "push", [receiver]) |> ignore
                  undef()
                }),
              ]),
            ),
          ]),
        ])
      }),
    ),
  ])
  invoke(prop(prop(api_bindings, "dependency_7"), "bindMissionStudy"), [
    doc,
    v(() => { return storage }),
  ])
  |> ignore
  let mut get_value = undef()
  get_value = v((n : V) => call(elements, "get", [combine(v("study-"), n)]))
  let d = v((n : V) => invoke(get_value, [combine(v("draft-"), n)]))
  let import_parent = v(() => {
    promise(() => {
      @host.checked(() => {
        put(
          invoke(get_value, [v("file")]),
          "files",
          sequence([
            obj([
              (
                "size",
                call(global_value("Buffer"), "byteLength", [parent_text.val]),
              ),
              ("text", v(() => promise(() => { return parent_text.val }))),
            ]),
          ]),
        )
      })
      |> ignore
      wait(() => call(invoke(get_value, [v("file")]), "fire", [v("change")]))
      |> ignore
      wait(() => call(invoke(get_value, [v("save")]), "fire", [v("click")]))
      |> ignore
      undef()
    })
  })
  return obj([
    ("get", get_value),
    ("d", d),
    ("downloads", downloads),
    ("storage", storage),
    ("importParent", import_parent),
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
        prop(prop(api_bindings, "dependency_6"), "webcrypto"),
      )
      |> ignore
    }
    parent_text.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
        make(global_value("URL"), [
          v("./fixtures/mission-study-local.json"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ])
    })
    robot_text.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
        make(global_value("URL"), [
          v("./fixtures/moonrobo-simulation-input.json"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ])
    })
    parent.val = wait(() => {
      invoke(prop(prop(api_bindings, "dependency_7"), "readStudy"), [
        parent_text.val,
      ])
    })
    valid.val = v(() => {
      let draft = invoke(
        prop(prop(api_bindings, "dependency_8"), "forkMission"),
        [parent.val, v("q11-a"), obj([("version", v(1))])],
      )
      put(
        prop(draft, "edits"),
        "assumption_note",
        v("Inert source fixture: lower assumed energy"),
      )
      |> ignore
      return draft
    })
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "retraced alternatives roundtrip in both portable draft versions with exact frozen parent and no result",
      ),
      v(() => {
        promise(() => {
          for version in entries(sequence([v(1), v(2)])) {
            let draft = @host.checked(() => {
              invoke(prop(prop(api_bindings, "dependency_8"), "forkMission"), [
                parent.val,
                v("q11-a"),
                obj([("version", version)]),
              ])
            })
            let variants = fallback(prop(draft, "variants"), () => {
              sequence([obj([("edits", prop(draft, "edits"))])])
            })
            let outbound = @host.checked(() => {
              invoke(global_value("structuredClone"), [
                prop(prop(lookup(variants, v(0)), "edits"), "path_cells"),
              ])
            })
            @host.checked(() => {
              put(
                prop(lookup(variants, v(0)), "edits"),
                "assumption_note",
                v("Authored retrace; energy and feasibility unassessed"),
              )
            })
            |> ignore
            @host.checked(() => {
              put(
                prop(lookup(variants, v(0)), "edits"),
                "path_cells",
                prop(
                  invoke(
                    prop(prop(api_bindings, "dependency_9"), "planRouteReturn"),
                    [outbound, v(20)],
                  ),
                  "route",
                ),
              )
            })
            |> ignore
            let text = wait(() => {
              invoke(prop(prop(api_bindings, "dependency_8"), "exportDraft"), [
                draft,
              ])
            })
            let reopened = wait(() => {
              invoke(prop(prop(api_bindings, "dependency_8"), "readDraft"), [
                text,
              ])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [prop(reopened, "draft"), draft],
              )
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              wait(() => {
                invoke(
                  prop(prop(api_bindings, "dependency_8"), "exportDraft"),
                  [prop(reopened, "draft")],
                )
              }),
              text,
            ])
            |> ignore
            if truthy(v(same(version, v(2)))) {
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "deepEqual",
                  [
                    prop(
                      prop(
                        lookup(prop(prop(reopened, "draft"), "variants"), v(1)),
                        "edits",
                      ),
                      "path_cells",
                    ),
                    outbound,
                  ],
                )
              })
              |> ignore
            }
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(prop(reopened, "parent"), "text"), parent_text.val],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(draft, "result"), undef()],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(draft, "physical_execution_allowed"), v(false)],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(draft, "review_required"), v(true)],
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
        "mission fork preserves frozen parent and review boundary and roundtrips runnable inputs",
      ),
      v(() => {
        promise(() => {
          let before = @host.checked(() => {
            call(global_value("JSON"), "stringify", [parent.val])
          })
          let draft = @host.checked(() => invoke(valid.val, []))
          @host.checked(() => {
            call(prop(prop(draft, "edits"), "path_cells"), "reverse", [])
          })
          |> ignore
          @host.checked(() => {
            put(prop(draft, "edits"), "terrain_available_energy_wh", v(1))
          })
          |> ignore
          @host.checked(() => {
            put(prop(draft, "edits"), "commanded_speed_mps", v(0.05))
          })
          |> ignore
          @host.checked(() => put(prop(draft, "edits"), "seed", v(2026)))
          |> ignore
          @host.checked(() => {
            put(
              prop(draft, "edits"),
              "injected_faults",
              sequence([v("unknown-wheel-fault")]),
            )
          })
          |> ignore
          let frozen = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_8"), "exportDraft"), [
              draft,
            ])
          })
          let reopened = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_8"), "readDraft"), [
              frozen,
            ])
          })
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "deepEqual",
              [prop(reopened, "draft"), draft],
            )
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(reopened, "parent"), "text"),
              parent_text.val,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(global_value("JSON"), "stringify", [parent.val]),
              before,
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(draft, "review_required"),
              v(true),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(draft, "physical_execution_allowed"),
              v(false),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(draft, "result"),
              undef(),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(draft, "review"),
              undef(),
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
        "default sensitivity fork freezes 2–4 independent named variants with version-matched envelopes",
      ),
      v(() => {
        promise(() => {
          let draft = @host.checked(() => {
            invoke(prop(prop(api_bindings, "dependency_8"), "forkMission"), [
              parent.val,
              v("q11-a"),
            ])
          })
          let before = @host.checked(() => {
            call(global_value("JSON"), "stringify", [parent.val])
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(draft, "contract_id"),
              v("moonmoon.mission-draft.v2"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(draft, "edits"),
              undef(),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(draft, "variants"), "length"),
              v(2),
            ])
          })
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
            call(
              prop(
                prop(lookup(prop(draft, "variants"), v(0)), "edits"),
                "path_cells",
              ),
              "reverse",
              [],
            )
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "notDeepEqual",
              [
                prop(
                  prop(lookup(prop(draft, "variants"), v(0)), "edits"),
                  "path_cells",
                ),
                prop(
                  prop(lookup(prop(draft, "variants"), v(1)), "edits"),
                  "path_cells",
                ),
              ],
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
                obj([
                  ("variant_id", v("Case")),
                  ("name", v("Case-sensitive identity")),
                ]),
              ]),
              merge([
                obj([]),
                invoke(global_value("structuredClone"), [
                  lookup(prop(draft, "variants"), v(1)),
                ]),
                obj([("variant_id", v("case")), ("name", v("Fourth variant"))]),
              ]),
            ])
          })
          |> ignore
          let text = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_8"), "exportDraft"), [
              draft,
            ])
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(global_value("JSON"), "parse", [text]), "contract_id"),
              v("moonmoon.mission-draft-envelope.v2"),
            ])
          })
          |> ignore
          call(
            prop(prop(api_bindings, "dependency_0"), "default"),
            "deepEqual",
            [
              prop(
                wait(() => {
                  invoke(
                    prop(prop(api_bindings, "dependency_8"), "readDraft"),
                    [text],
                  )
                }),
                "draft",
              ),
              draft,
            ],
          )
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(global_value("JSON"), "stringify", [parent.val]),
              before,
            ])
          })
          |> ignore
          let mismatch = @host.checked(() => {
            call(global_value("JSON"), "parse", [text])
          })
          @host.checked(() => {
            put(
              mismatch,
              "contract_id",
              v("moonmoon.mission-draft-envelope.v1"),
            )
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_8"), "readDraft"), [
                  call(global_value("JSON"), "stringify", [mismatch]),
                ]),
                make(global_value("RegExp"), [v("version mismatch"), v("")]),
              ],
            )
          })
          |> ignore
          for
            mutate in entries(
              sequence([
                v((d : V) => {
                  call(prop(d, "variants"), "pop", []) |> ignore
                  call(prop(d, "variants"), "pop", []) |> ignore
                  call(prop(d, "variants"), "pop", []) |> ignore
                  undef()
                }),
                v((d : V) => {
                  call(prop(d, "variants"), "push", [
                    invoke(global_value("structuredClone"), [
                      lookup(prop(d, "variants"), v(0)),
                    ]),
                  ])
                  |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(
                    lookup(prop(d, "variants"), v(1)),
                    "variant_id",
                    prop(lookup(prop(d, "variants"), v(0)), "variant_id"),
                  )
                  |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(
                    lookup(prop(d, "variants"), v(0)),
                    "variant_id",
                    v("reference"),
                  )
                  |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(
                    lookup(prop(d, "variants"), v(0)),
                    "variant_id",
                    v("../escape"),
                  )
                  |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(
                    lookup(prop(d, "variants"), v(0)),
                    "variant_id",
                    call(v("x"), "repeat", [v(65)]),
                  )
                  |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(lookup(prop(d, "variants"), v(0)), "name", v("  "))
                  |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(
                    lookup(prop(d, "variants"), v(0)),
                    "name",
                    call(v("x"), "repeat", [v(121)]),
                  )
                  |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(
                    prop(lookup(prop(d, "variants"), v(3)), "edits"),
                    "seed",
                    v(0),
                  )
                  |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(
                    prop(lookup(prop(d, "variants"), v(3)), "edits"),
                    "assumption_note",
                    v(""),
                  )
                  |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(
                    d,
                    "edits",
                    prop(lookup(prop(d, "variants"), v(0)), "edits"),
                  )
                  |> ignore
                  undef()
                }),
              ]),
            ) {
            let invalid = @host.checked(() => {
              invoke(global_value("structuredClone"), [draft])
            })
            @host.checked(() => invoke(mutate, [invalid])) |> ignore
            wait(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "rejects",
                [
                  invoke(
                    prop(prop(api_bindings, "dependency_8"), "exportDraft"),
                    [invalid],
                  ),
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
        "actual native MoonRobo package is consumed with exact binding and no terrain or mission invented",
      ),
      v(() => {
        promise(() => {
          let loaded = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_8"), "readRobotInput"), [
              robot_text.val,
            ])
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(loaded, "robot"), "design_id"),
              v("excavation-haul"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(loaded, "robot"), "revision"),
              v("r1"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                prop(prop(loaded, "robot"), "robot_artifact"),
                "physical_transport_enabled",
              ),
              v(false),
            ])
          })
          |> ignore
          let draft = @host.checked(() => invoke(valid.val, []))
          @host.checked(() => put(draft, "robot_envelope_json", robot_text.val))
          |> ignore
          call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
            prop(
              prop(
                {
                  let pending_item = invoke(
                    prop(prop(api_bindings, "dependency_8"), "readDraft"),
                    [
                      wait(() => {
                        invoke(
                          prop(
                            prop(api_bindings, "dependency_8"),
                            "exportDraft",
                          ),
                          [draft],
                        )
                      }),
                    ],
                  )
                  wait(() => pending_item)
                },
                "draft",
              ),
              "robot_envelope_json",
            ),
            robot_text.val,
          ])
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(loaded, "robot"), "terrain"),
              undef(),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(loaded, "robot"), "mission"),
              undef(),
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
        "changed digests, unsafe or physical robot input and refused integration are blocked",
      ),
      v(() => {
        promise(() => {
          let envelope = @host.checked(() => {
            call(global_value("JSON"), "parse", [robot_text.val])
          })
          @host.checked(() => {
            put(
              envelope,
              "package_json",
              combine(prop(envelope, "package_json"), v(" ")),
            )
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(
                  prop(prop(api_bindings, "dependency_8"), "readRobotInput"),
                  [call(global_value("JSON"), "stringify", [envelope])],
                ),
                make(global_value("RegExp"), [v("digest"), v("")]),
              ],
            )
          })
          |> ignore
          let change = v((fn_value : V) => {
            promise(() => {
              let e = @host.checked(() => {
                call(global_value("JSON"), "parse", [robot_text.val])
              })
              let p = @host.checked(() => {
                call(global_value("JSON"), "parse", [prop(e, "package_json")])
              })
              wait(() => invoke(fn_value, [p])) |> ignore
              @host.checked(() => {
                put(
                  e,
                  "package_json",
                  call(global_value("JSON"), "stringify", [p]),
                )
              })
              |> ignore
              put(
                e,
                "package_digest",
                wait(() => {
                  invoke(prop(prop(api_bindings, "dependency_7"), "sha256"), [
                    prop(e, "package_json"),
                  ])
                }),
              )
              |> ignore
              return @host.checked(() => {
                call(global_value("JSON"), "stringify", [e])
              })
            })
          })
          ({
            let pending_item = call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(
                  prop(prop(api_bindings, "dependency_8"), "readRobotInput"),
                  [
                    wait(() => {
                      invoke(change, [
                        v((p : V) => {
                          put(p, "physical_execution_allowed", v(true))
                          |> ignore
                          undef()
                        }),
                      ])
                    }),
                  ],
                ),
                make(global_value("RegExp"), [v("physical"), v("")]),
              ],
            )
            wait(() => pending_item)
          })
          |> ignore
          ({
            let pending_item = call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(
                  prop(prop(api_bindings, "dependency_8"), "readRobotInput"),
                  [
                    wait(() => {
                      invoke(change, [
                        v((p : V) => {
                          put(
                            lookup(prop(p, "sources"), v(0)),
                            "artifact_ref",
                            v("../escape"),
                          )
                          |> ignore
                          undef()
                        }),
                      ])
                    }),
                  ],
                ),
                make(global_value("RegExp"), [v("Unsafe"), v("")]),
              ],
            )
            wait(() => pending_item)
          })
          |> ignore
          ({
            let pending_item = call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(
                  prop(prop(api_bindings, "dependency_8"), "readRobotInput"),
                  [
                    {
                      let pending_item = invoke(change, [
                        v((p : V) => {
                          promise(() => {
                            let source = @host.checked(() => {
                              call(prop(p, "sources"), "find", [
                                v((s : V) => {
                                  v(
                                    same(
                                      prop(s, "artifact_ref"),
                                      prop(p, "integration_receipt_ref"),
                                    ),
                                  )
                                }),
                              ])
                            })
                            let receipt = @host.checked(() => {
                              call(global_value("JSON"), "parse", [
                                prop(source, "text"),
                              ])
                            })
                            @host.checked(() => {
                              put(prop(receipt, "output"), "accepted", v(false))
                            })
                            |> ignore
                            @host.checked(() => {
                              put(
                                source,
                                "text",
                                call(global_value("JSON"), "stringify", [
                                  receipt,
                                ]),
                              )
                            })
                            |> ignore
                            put(
                              source,
                              "digest",
                              wait(() => {
                                invoke(
                                  prop(
                                    prop(api_bindings, "dependency_7"),
                                    "sha256",
                                  ),
                                  [prop(source, "text")],
                                )
                              }),
                            )
                            |> ignore
                            undef()
                          })
                        }),
                      ])
                      wait(() => pending_item)
                    },
                  ],
                ),
                make(global_value("RegExp"), [v("integration receipt"), v("")]),
              ],
            )
            wait(() => pending_item)
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "invalid supported inputs, identity reuse and authority escalation cannot export",
      ),
      v(() => {
        promise(() => {
          for
            mutate in entries(
              sequence([
                v((d : V) => {
                  put(d, "revision", v("r1")) |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(
                    d,
                    "parent_digest",
                    combine(v("sha256:"), call(v("0"), "repeat", [v(64)])),
                  )
                  |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(d, "physical_execution_allowed", v(true)) |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(prop(d, "edits"), "assumption_note", v("")) |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(
                    prop(d, "edits"),
                    "path_cells",
                    sequence([sequence([v(0), v(0)])]),
                  )
                  |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(
                    prop(prop(d, "edits"), "path_cells"),
                    string(v(0)),
                    sequence([v(-1.0), v(0)]),
                  )
                  |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(
                    prop(d, "edits"),
                    "terrain_available_energy_wh",
                    global_value("NaN"),
                  )
                  |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(prop(d, "edits"), "terrain_available_energy_wh", v(-1.0))
                  |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(prop(d, "edits"), "commanded_speed_mps", v(0)) |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(prop(d, "edits"), "seed", v(2147483648.0)) |> ignore
                  undef()
                }),
                v((d : V) => {
                  put(
                    prop(d, "edits"),
                    "injected_faults",
                    sequence([v("fault"), v("fault")]),
                  )
                  |> ignore
                  undef()
                }),
              ]),
            ) {
            let d = @host.checked(() => invoke(valid.val, []))
            @host.checked(() => invoke(mutate, [d])) |> ignore
            wait(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "rejects",
                [
                  invoke(
                    prop(prop(api_bindings, "dependency_8"), "exportDraft"),
                    [d],
                  ),
                ],
              )
            })
            |> ignore
          }
          let e = call(global_value("JSON"), "parse", [
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_8"), "exportDraft"), [
                invoke(valid.val, []),
              ])
            }),
          ])
          @host.checked(() => {
            put(e, "draft_json", combine(prop(e, "draft_json"), v(" ")))
          })
          |> ignore
          wait(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "rejects",
              [
                invoke(prop(prop(api_bindings, "dependency_8"), "readDraft"), [
                  call(global_value("JSON"), "stringify", [e]),
                ]),
                make(global_value("RegExp"), [v("digest"), v("")]),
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
        "real handlers fork edit export reopen and adopt robot without changing saved review",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => ui(undef()))
          wait(() => call(f, "importParent", [])) |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("reviewer")]), "value", v("Digital reviewer"))
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("choice")]), "value", v("none"))
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("rationale")]),
              "value",
              v("Original revision only"),
            )
          })
          |> ignore
          wait(() => call(call(f, "get", [v("save")]), "fire", [v("click")]))
          |> ignore
          let key = v("moonmoon.study.v1/local-study/r1")
          let original = @host.checked(() => {
            call(prop(f, "storage"), "getItem", [key])
          })
          @host.checked(() => {
            put(call(f, "d", [v("parent-session")]), "value", v("q11-a"))
          })
          |> ignore
          wait(() => call(call(f, "d", [v("fork")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "d", [v("status")]), "textContent"),
              make(global_value("RegExp"), [v("Fork opened"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "d", [v("baseline")]), "textContent"),
              make(global_value("RegExp"), [v("constraints stay frozen"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => put(call(f, "d", [v("energy")]), "value", v("1")))
          |> ignore
          wait(() => call(call(f, "d", [v("energy")]), "fire", [v("input")]))
          |> ignore
          @host.checked(() => {
            put(
              call(f, "d", [v("note")]),
              "value",
              v("Low-energy design assumption"),
            )
          })
          |> ignore
          wait(() => call(call(f, "d", [v("fork")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "d", [v("status")]), "textContent"),
              make(global_value("RegExp"), [v("Export this draft"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              call(f, "d", [v("robot")]),
              "files",
              sequence([
                obj([
                  (
                    "size",
                    call(global_value("Buffer"), "byteLength", [robot_text.val]),
                  ),
                  ("text", v(() => promise(() => { return robot_text.val }))),
                ]),
              ]),
            )
          })
          |> ignore
          wait(() => call(call(f, "d", [v("robot")]), "fire", [v("change")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "d", [v("robot-status")]), "textContent"),
              make(global_value("RegExp"), [v("incomparable"), v("")]),
            ])
          })
          |> ignore
          wait(() => call(call(f, "d", [v("export")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(f, "downloads"), "length"),
              v(1),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "d", [v("command")]), "textContent"),
              make(global_value("RegExp"), [
                v("moon run --target native cmd\\/mission_study -- run-draft"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "d", [v("status")]), "textContent"),
              make(global_value("RegExp"), [v("No simulation has run"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(prop(f, "storage"), "getItem", [key]),
              original,
            ])
          })
          |> ignore
          let reopened_review = wait(() => {
            call(
              make(prop(prop(api_bindings, "dependency_7"), "StudyStore"), [
                prop(f, "storage"),
              ]),
              "open",
              [v("local-study"), v("r1")],
            )
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(reopened_review, "review"), "rationale"),
              v("Original revision only"),
            ])
          })
          |> ignore
          wait(() => call(call(f, "d", [v("discard")]), "fire", [v("click")]))
          |> ignore
          let frozen = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_8"), "exportDraft"), [
              invoke(valid.val, []),
            ])
          })
          @host.checked(() => {
            put(
              call(f, "d", [v("file")]),
              "files",
              sequence([
                obj([
                  ("size", call(global_value("Buffer"), "byteLength", [frozen])),
                  ("text", v(() => promise(() => { return frozen }))),
                ]),
              ]),
            )
          })
          |> ignore
          wait(() => call(call(f, "d", [v("file")]), "fire", [v("change")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "d", [v("seed")]), "value"),
              v("1101"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "d", [v("status")]), "textContent"),
              make(global_value("RegExp"), [v("unrun draft"), v("")]),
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
        "invalid edits and delayed imports preserve active draft and cannot silently export stale bytes",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => ui(undef()))
          wait(() => call(f, "importParent", [])) |> ignore
          @host.checked(() => {
            put(call(f, "d", [v("parent-session")]), "value", v("q11-a"))
          })
          |> ignore
          wait(() => call(call(f, "d", [v("fork")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            put(call(f, "d", [v("note")]), "value", v("Keep my work"))
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "d", [v("cells")]), "value", v("0,\n1,3"))
          })
          |> ignore
          wait(() => call(call(f, "d", [v("export")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "d", [v("status")]), "textContent"),
              make(global_value("RegExp"), [v("row,column"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(f, "downloads"), "length"),
              v(0),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "d", [v("cells")]), "value", v("0,3\n1,3\n2,3\n3,3"))
          })
          |> ignore
          let mut finish = undef()
          @host.checked(() => {
            put(
              call(f, "d", [v("robot")]),
              "files",
              sequence([
                obj([
                  (
                    "size",
                    call(global_value("Buffer"), "byteLength", [robot_text.val]),
                  ),
                  (
                    "text",
                    v(() => {
                      make(global_value("Promise"), [
                        v((resolve : V) => {
                          ({
                            finish = resolve
                            finish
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
          let loading = @host.checked(() => {
            call(call(f, "d", [v("robot")]), "fire", [v("change")])
          })
          @host.checked(() => put(call(f, "d", [v("energy")]), "value", v("15")))
          |> ignore
          wait(() => call(call(f, "d", [v("energy")]), "fire", [v("input")]))
          |> ignore
          @host.checked(() => invoke(finish, [robot_text.val])) |> ignore
          wait(() => loading) |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "d", [v("status")]), "textContent"),
              make(global_value("RegExp"), [v("Inputs changed"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "d", [v("energy")]), "value"),
              v("15"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "d", [v("note")]), "value"),
              v("Keep my work"),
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
        "variant controls preserve raw edits across switch duplicate remove export and reopen",
      ),
      v(() => {
        promise(() => {
          let f = @host.checked(() => ui(undef()))
          wait(() => call(f, "importParent", [])) |> ignore
          @host.checked(() => {
            put(call(f, "d", [v("parent-session")]), "value", v("q11-a"))
          })
          |> ignore
          wait(() => call(call(f, "d", [v("fork")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "d", [v("variants-status")]), "textContent"),
              make(global_value("RegExp"), [v("2 named variants"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "d", [v("variant-name")]), "value", v("Low power"))
          })
          |> ignore
          @host.checked(() => put(call(f, "d", [v("energy")]), "value", v("1")))
          |> ignore
          @host.checked(() => {
            put(call(f, "d", [v("note")]), "value", v("Low-energy assumption"))
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "d", [v("cells")]), "value", v("0,\n1,3"))
          })
          |> ignore
          @host.checked(() => put(call(f, "d", [v("variant")]), "value", v("1")))
          |> ignore
          wait(() => call(call(f, "d", [v("variant")]), "fire", [v("change")]))
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "notEqual",
              [prop(call(f, "d", [v("energy")]), "value"), v("1")],
            )
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "d", [v("variant-name")]), "value", v("Slow"))
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "d", [v("speed")]), "value", v("0.05"))
          })
          |> ignore
          @host.checked(() => put(call(f, "d", [v("variant")]), "value", v("0")))
          |> ignore
          wait(() => call(call(f, "d", [v("variant")]), "fire", [v("change")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "d", [v("variant-name")]), "value"),
              v("Low power"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "d", [v("cells")]), "value"),
              v("0,\n1,3"),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "d", [v("cells")]), "value", v("0,3\n1,3\n2,3\n3,3"))
          })
          |> ignore
          wait(() => {
            call(call(f, "d", [v("variant-duplicate")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "d", [v("energy")]), "value"),
              v("1"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "d", [v("variant-name")]), "value"),
              v("Low power (copy)"),
            ])
          })
          |> ignore
          @host.checked(() => put(call(f, "d", [v("energy")]), "value", v("12")))
          |> ignore
          wait(() => {
            call(call(f, "d", [v("variant-add")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "d", [v("variants-status")]), "textContent"),
              make(global_value("RegExp"), [v("4 named variants"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "notEqual",
              [prop(call(f, "d", [v("energy")]), "value"), v("12")],
            )
          })
          |> ignore
          wait(() => {
            call(call(f, "d", [v("variant-add")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "d", [v("status")]), "textContent"),
              make(global_value("RegExp"), [v("At most four"), v("")]),
            ])
          })
          |> ignore
          wait(() => {
            call(call(f, "d", [v("variant-remove")]), "fire", [v("click")])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "d", [v("variants-status")]), "textContent"),
              make(global_value("RegExp"), [v("3 named variants"), v("")]),
            ])
          })
          |> ignore
          let original_create = prop(global_value("URL"), "createObjectURL")
          let original_revoke = prop(global_value("URL"), "revokeObjectURL")
          let mut blob = undef()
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
                return v("blob:sensitivity-test")
              }),
            )
          })
          |> ignore
          @host.checked(() => {
            put(global_value("URL"), "revokeObjectURL", v(() => undef()))
          })
          |> ignore
          let attempted = wrap_async(() => {
            wait(() => call(call(f, "d", [v("export")]), "fire", [v("click")]))
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(prop(f, "downloads"), "length"), v(1)],
              )
            })
            |> ignore
            let text = wait(() => call(blob, "text", []))
            let loaded = wait(() => {
              invoke(prop(prop(api_bindings, "dependency_8"), "readDraft"), [
                text,
              ])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [
                  call(prop(prop(loaded, "draft"), "variants"), "map", [
                    v((item : V) => prop(item, "name")),
                  ]),
                  sequence([v("Low power"), v("Slow"), v("Low power (copy)")]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [
                  call(prop(prop(loaded, "draft"), "variants"), "map", [
                    v((item : V) => {
                      prop(prop(item, "edits"), "terrain_available_energy_wh")
                    }),
                  ]),
                  sequence([
                    v(1),
                    prop(
                      prop(
                        prop(
                          prop(
                            lookup(prop(parent.val, "alternatives"), v(0)),
                            "design",
                          ),
                          "environment",
                        ),
                        "illumination",
                      ),
                      "terrain_available_energy_wh",
                    ),
                    v(12),
                  ]),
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
                      lookup(prop(prop(loaded, "draft"), "variants"), v(1)),
                      "edits",
                    ),
                    "commanded_speed_mps",
                  ),
                  v(0.05),
                ],
              )
            })
            |> ignore
            wait(() => call(call(f, "d", [v("discard")]), "fire", [v("click")]))
            |> ignore
            @host.checked(() => {
              put(
                call(f, "d", [v("file")]),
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
            wait(() => call(call(f, "d", [v("file")]), "fire", [v("change")]))
            |> ignore
            @host.checked(() => {
              put(call(f, "d", [v("variant")]), "value", v("2"))
            })
            |> ignore
            wait(() => call(call(f, "d", [v("variant")]), "fire", [v("change")]))
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(call(f, "d", [v("energy")]), "value"), v("12")],
              )
            })
            |> ignore
            wait(() => {
              call(call(f, "d", [v("variant-remove")]), "fire", [v("click")])
            })
            |> ignore
            wait(() => {
              call(call(f, "d", [v("variant-remove")]), "fire", [v("click")])
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  prop(call(f, "d", [v("status")]), "textContent"),
                  make(global_value("RegExp"), [v("at least two"), v("")]),
                ],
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
        "native-produced draft and result fixtures reopen as comparable digital evidence",
      ),
      v(() => {
        promise(() => {
          for suffix in entries(sequence([v("local"), v("robot")])) {
            let input = {
              let pending_item = invoke(
                prop(prop(api_bindings, "dependency_8"), "readDraft"),
                [
                  wait(() => {
                    invoke(
                      prop(prop(api_bindings, "dependency_2"), "readFile"),
                      [
                        make(global_value("URL"), [
                          v(
                            "./fixtures/mission-draft-" +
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
            let result_value = {
              let pending_item = invoke(
                prop(prop(api_bindings, "dependency_7"), "readStudy"),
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
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  prop(prop(result_value, "dossier"), "parent_digest"),
                  prop(prop(input, "draft"), "parent_digest"),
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
                    lookup(prop(result_value, "alternatives"), v(0)),
                    "baseline_digest",
                  ),
                  prop(
                    lookup(prop(result_value, "alternatives"), v(1)),
                    "baseline_digest",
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
            if truthy(v(same(suffix, v("robot")))) {
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "notEqual",
                  [
                    prop(
                      lookup(prop(result_value, "alternatives"), v(0)),
                      "baseline_digest",
                    ),
                    prop(
                      lookup(prop(parent.val, "alternatives"), v(0)),
                      "baseline_digest",
                    ),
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
            }
          }
          undef()
        })
      }),
    ])
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "browser-exported draft crosses actual native CLI and reimports with original review intact",
      ),
      obj([
        (
          "skip",
          v(
            !truthy(
              prop(prop(global_value("process"), "env"), "MOONMOON_NATIVE_CLI"),
            ),
          ),
        ),
      ]),
      v(() => {
        promise(() => {
          let directory = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_2"), "mkdtemp"), [
              invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                invoke(prop(prop(api_bindings, "dependency_3"), "tmpdir"), []),
                v("moonmoon-browser-native-"),
              ]),
            ])
          })
          let draft = @host.checked(() => invoke(valid.val, []))
          @host.checked(() => put(draft, "robot_envelope_json", robot_text.val))
          |> ignore
          @host.checked(() => {
            call(prop(prop(draft, "edits"), "path_cells"), "reverse", [])
          })
          |> ignore
          @host.checked(() => {
            put(prop(draft, "edits"), "terrain_available_energy_wh", v(1))
          })
          |> ignore
          @host.checked(() => {
            put(prop(draft, "edits"), "commanded_speed_mps", v(0.05))
          })
          |> ignore
          @host.checked(() => put(prop(draft, "edits"), "seed", v(2026)))
          |> ignore
          let draft_text = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_8"), "exportDraft"), [
              draft,
            ])
          })
          let draft_path = @host.checked(() => {
            invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
              directory,
              v("browser-draft.json"),
            ])
          })
          let workspace = @host.checked(() => {
            invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
              directory,
              v("native-run"),
            ])
          })
          wait(() => {
            invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
              draft_path, draft_text,
            ])
          })
          |> ignore
          let stdout = @host.checked(() => {
            invoke(prop(prop(api_bindings, "dependency_5"), "execFileSync"), [
              prop(prop(global_value("process"), "env"), "MOONMOON_NATIVE_CLI"),
              sequence([v("run-draft"), draft_path, workspace]),
              obj([("encoding", v("utf8")), ("timeout", v(30000))]),
            ])
          })
          let dossier_path = @host.checked(() => {
            lookup(call(stdout, "split", [v("\n")]), v(0))
          })
          let dossier_text = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
              dossier_path,
              v("utf8"),
            ])
          })
          let checked = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_7"), "readStudy"), [
              dossier_text,
            ])
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                prop(lookup(prop(checked, "alternatives"), v(1)), "result"),
                "robot_id",
              ),
              v("excavation-haul"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                prop(lookup(prop(checked, "alternatives"), v(1)), "result"),
                "duration_s",
              ),
              v(1200),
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
                        lookup(prop(checked, "alternatives"), v(1)),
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
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(
                prop(lookup(prop(checked, "alternatives"), v(1)), "result"),
                "result",
              ),
              v("rejected"),
            ])
          })
          |> ignore
          @host.checked(() => {
            invoke(prop(prop(api_bindings, "dependency_5"), "execFileSync"), [
              prop(prop(global_value("process"), "env"), "MOONMOON_NATIVE_CLI"),
              sequence([v("inspect"), dossier_path]),
              obj([("encoding", v("utf8")), ("timeout", v(30000))]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(
              prop(prop(api_bindings, "dependency_0"), "default"),
              "throws",
              [
                v(() => {
                  invoke(
                    prop(prop(api_bindings, "dependency_5"), "execFileSync"),
                    [
                      prop(
                        prop(global_value("process"), "env"),
                        "MOONMOON_NATIVE_CLI",
                      ),
                      sequence([v("run-draft"), draft_path, workspace]),
                      obj([
                        ("encoding", v("utf8")),
                        ("timeout", v(30000)),
                        ("stdio", v("pipe")),
                      ]),
                    ],
                  )
                }),
                v((error_value : V) => {
                  call(
                    prop(prop(api_bindings, "dependency_0"), "default"),
                    "notEqual",
                    [prop(error_value, "status"), v(0)],
                  )
                  |> ignore
                  call(
                    prop(prop(api_bindings, "dependency_0"), "default"),
                    "match",
                    [
                      combine(
                        invoke(global_value("String"), [
                          prop(error_value, "stdout"),
                        ]),
                        invoke(global_value("String"), [
                          prop(error_value, "stderr"),
                        ]),
                      ),
                      make(global_value("RegExp"), [v("must not exist"), v("")]),
                    ],
                  )
                  |> ignore
                  return v(true)
                }),
              ],
            )
          })
          |> ignore
          let f = @host.checked(() => ui(undef()))
          wait(() => call(f, "importParent", [])) |> ignore
          @host.checked(() => {
            put(
              call(f, "get", [v("reviewer")]),
              "value",
              v("Original reviewer"),
            )
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("choice")]), "value", v("none"))
          })
          |> ignore
          @host.checked(() => {
            put(call(f, "get", [v("rationale")]), "value", v("Only the parent"))
          })
          |> ignore
          wait(() => call(call(f, "get", [v("save")]), "fire", [v("click")]))
          |> ignore
          let original = @host.checked(() => {
            call(prop(f, "storage"), "getItem", [
              v("moonmoon.study.v1/local-study/r1"),
            ])
          })
          @host.checked(() => {
            put(
              call(f, "get", [v("file")]),
              "files",
              sequence([
                obj([
                  (
                    "size",
                    call(global_value("Buffer"), "byteLength", [dossier_text]),
                  ),
                  ("text", v(() => promise(() => { return dossier_text }))),
                ]),
              ]),
            )
          })
          |> ignore
          wait(() => call(call(f, "get", [v("file")]), "fire", [v("change")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("comparison")]), "textContent"),
              make(global_value("RegExp"), [v("energy margin -"), v("")]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              prop(call(f, "get", [v("comparison")]), "textContent"),
              make(global_value("RegExp"), [
                v("Required for this exact revision"),
                v(""),
              ]),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(call(f, "get", [v("reviewer")]), "value"),
              v(""),
            ])
          })
          |> ignore
          wait(() => call(call(f, "get", [v("save")]), "fire", [v("click")]))
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              call(prop(f, "storage"), "getItem", [
                v("moonmoon.study.v1/local-study/r1"),
              ]),
              original,
            ])
          })
          |> ignore
          if truthy(
              prop(prop(global_value("process"), "env"), "MOONMOON_JOURNEY_DIR"),
            ) {
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_2"), "mkdir"), [
                prop(
                  prop(global_value("process"), "env"),
                  "MOONMOON_JOURNEY_DIR",
                ),
                obj([("recursive", v(true))]),
              ])
            })
            |> ignore
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
                invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                  prop(
                    prop(global_value("process"), "env"),
                    "MOONMOON_JOURNEY_DIR",
                  ),
                  v("browser-exported-draft.json"),
                ]),
                draft_text,
              ])
            })
            |> ignore
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
                invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                  prop(
                    prop(global_value("process"), "env"),
                    "MOONMOON_JOURNEY_DIR",
                  ),
                  v("native-returned-dossier.json"),
                ]),
                dossier_text,
              ])
            })
            |> ignore
            wait(() => {
              invoke(prop(prop(api_bindings, "dependency_2"), "writeFile"), [
                invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                  prop(
                    prop(global_value("process"), "env"),
                    "MOONMOON_JOURNEY_DIR",
                  ),
                  v("journey-result.json"),
                ]),
                call(global_value("JSON"), "stringify", [
                  obj([
                    (
                      "native_cli",
                      prop(
                        prop(global_value("process"), "env"),
                        "MOONMOON_NATIVE_CLI",
                      ),
                    ),
                    (
                      "input_digest",
                      prop(
                        call(global_value("JSON"), "parse", [draft_text]),
                        "draft_digest",
                      ),
                    ),
                    (
                      "dossier_digest",
                      prop(prop(checked, "envelope"), "dossier_digest"),
                    ),
                    ("original_review_preserved", v(true)),
                    ("new_review_required", v(true)),
                    (
                      "output",
                      prop(
                        lookup(prop(checked, "alternatives"), v(1)),
                        "result",
                      ),
                    ),
                    (
                      "limitations",
                      prop(prop(checked, "dossier"), "limitations"),
                    ),
                  ]),
                  absent,
                  v(2),
                ]),
              ])
            })
            |> ignore
          }
          undef()
        })
      }),
    ])
    |> ignore
    obj([])
  })
}
