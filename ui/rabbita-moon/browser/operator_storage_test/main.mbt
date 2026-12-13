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
  same,
  obj,
  merge,
  sequence,
  entries,
  fallback,
  coalesce,
  default_value,
  wait,
  promise,
  throw_value,
  absent,
}

///|
let api_bindings : V = obj([])

///|
#export_name("base__MockCustomEvent__Object__2")
pub fn event_init(receiver : V, name : V, init : V) -> V {
  put(receiver, "name", name) |> ignore
  put(receiver, "detail", prop(init, "detail"))
}

///|
#export_name("base__MockImage__Object__0")
pub fn image_init(_receiver : V) -> V {
  undef()
}

///|
let base : Ref[V] = Ref(undef())

///|
#export_name("base__Element__Object__1")
pub fn element_init(receiver : V, input_0 : V) -> V {
  let dataset = default_value(input_0, () => obj([]))
  put(receiver, "dataset", dataset) |> ignore
  put(receiver, "attributes", obj([])) |> ignore
  put(receiver, "events", make(global_value("Map"), [])) |> ignore
  put(receiver, "classes", make(global_value("Set"), [])) |> ignore
  put(
    receiver,
    "classList",
    obj([
      (
        "add",
        invoke(prop(api_bindings, "collectArgs"), [
          v((names : V) => {
            call(names, "forEach", [
              v((name : V) => call(prop(receiver, "classes"), "add", [name])),
            ])
          }),
        ]),
      ),
      (
        "remove",
        invoke(prop(api_bindings, "collectArgs"), [
          v((names : V) => {
            call(names, "forEach", [
              v((name : V) => call(prop(receiver, "classes"), "delete", [name])),
            ])
          }),
        ]),
      ),
      (
        "toggle",
        v((name : V, active : V) => {
          if truthy(active) {
            call(prop(receiver, "classes"), "add", [name])
          } else {
            call(prop(receiver, "classes"), "delete", [name])
          }
        }),
      ),
    ]),
  )
  |> ignore
  put(receiver, "style", obj([])) |> ignore
  put(receiver, "textContent", v("")) |> ignore
  put(receiver, "value", v("")) |> ignore
  undef()
}

///|
#export_name("method__Element__setAttribute__2")
pub fn element_set_attribute(receiver : V, key : V, value : V) -> V {
  put(prop(receiver, "attributes"), string(key), value) |> ignore
  undef()
}

///|
#export_name("method__Element__removeAttribute__1")
pub fn element_remove_attribute(receiver : V, key : V) -> V {
  call(global_value("Reflect"), "deleteProperty", [
    prop(receiver, "attributes"),
    v(string(key)),
  ])
  |> ignore
  undef()
}

///|
#export_name("method__Element__addEventListener__2")
pub fn element_add_event_listener(receiver : V, name : V, callback : V) -> V {
  let callbacks = fallback(call(prop(receiver, "events"), "get", [name]), () => {
    sequence([])
  })
  call(callbacks, "push", [callback]) |> ignore
  call(prop(receiver, "events"), "set", [name, callbacks]) |> ignore
  undef()
}

///|
#export_name("method__Element__fire__2")
pub fn element_fire(receiver : V, name : V, input_1 : V) -> V {
  let event = default_value(input_1, () => obj([]))
  for
    callback in entries(
      fallback(call(prop(receiver, "events"), "get", [name]), () => sequence([])),
    ) {
    invoke(callback, [
      merge([
        obj([("currentTarget", receiver), ("preventDefault", v(() => undef()))]),
        event,
        obj([]),
      ]),
    ])
    |> ignore
  }
  undef()
}

///|
#export_name("method__Element__focus__0")
pub fn element_focus(receiver : V) -> V {
  put(receiver, "focused", v(true)) |> ignore
  undef()
}

///|
#export_name("method__Element__scrollIntoView__0")
pub fn element_scroll_into_view(_receiver : V) -> V {
  undef()
}

///|
#export_name("method__Element__querySelector__0")
pub fn element_query_selector(_receiver : V) -> V {
  return absent
}

///|
fn fixture(mode : V, arg_1 : V) -> V {
  promise(() => {
    let stored = default_value(arg_1, () => absent)
    let ids = @host.checked(() => make(global_value("Map"), []))
    let element = v((id : V) => {
      let node = make(prop(api_bindings, "Element"), [])
      call(ids, "set", [id, node]) |> ignore
      return node
    })
    let root = @host.checked(() => make(prop(api_bindings, "Element"), []))
    let shell = @host.checked(() => make(prop(api_bindings, "Element"), []))
    @host.checked(() => {
      put(
        shell,
        "prepend",
        v((node : V) => call(ids, "set", [prop(node, "id"), node])),
      )
    })
    |> ignore
    let routes = @host.checked(() => {
      call(sequence([v("mission-route"), v("candidate-route")]), "map", [
        v((route_id : V) => {
          make(prop(api_bindings, "Element"), [obj([("routeId", route_id)])])
        }),
      ])
    })
    let cells = @host.checked(() => {
      call(sequence([v("cell-a"), v("cell-b")]), "map", [
        v((cell_id : V) => {
          make(prop(api_bindings, "Element"), [obj([("cellId", cell_id)])])
        }),
      ])
    })
    let links = @host.checked(() => {
      call(sequence([v("operator"), v("moonbook")]), "map", [
        v((app_page : V) => {
          make(prop(api_bindings, "Element"), [obj([("appPage", app_page)])])
        }),
      ])
    })
    let topic = @host.checked(() => {
      make(prop(api_bindings, "Element"), [
        obj([("moonbookTopic", v("routes"))]),
      ])
    })
    let question_button = @host.checked(() => {
      make(prop(api_bindings, "Element"), [
        obj([("bookkeeperQuestion", v("blocked"))]),
      ])
    })
    for
      id in entries(
        sequence([
          v("operator-page"),
          v("moonbook-page"),
          v("moon-terrain-switch"),
          v("operator-route-label"),
          v("operator-route-context"),
          v("operator-cell-id"),
          v("return-mission-route"),
          v("bookkeeper-form"),
          v("bookkeeper-question"),
          v("bookkeeper-answer"),
          v("bookkeeper-clear"),
          v("bookkeeper-answer-title"),
          v("bookkeeper-answer-kind"),
          v("bookkeeper-answer-body"),
          v("bookkeeper-source-1"),
          v("bookkeeper-source-2"),
          v("bookkeeper-source-3"),
          v("moonbook-topic-title"),
          v("moon-focus-site"),
          v("moon-reset-view"),
          v("moon-toggle-orbit"),
          v("moon-lighting-time-index"),
          v("moon-lighting-mode"),
          v("moonmoon-globe-3d"),
        ]),
      ) {
      @host.checked(() => invoke(element, [id])) |> ignore
    }
    @host.checked(() => {
      put(
        call(ids, "get", [v("moonbook-page")]),
        "querySelectorAll",
        v((selector : V) => {
          if truthy(v(same(selector, v("[data-moonbook-topic]")))) {
            return sequence([topic])
          }
          if truthy(v(same(selector, v("[data-bookkeeper-question]")))) {
            return sequence([question_button])
          }
          return sequence([])
        }),
      )
    })
    |> ignore
    let document = @host.checked(() => {
      obj([
        ("body", make(prop(api_bindings, "Element"), [])),
        (
          "getElementById",
          v((id : V) => fallback(call(ids, "get", [id]), () => absent)),
        ),
        ("createElement", v(() => make(prop(api_bindings, "Element"), []))),
        (
          "querySelector",
          v((selector : V) => {
            fallback(
              lookup(
                obj([(".operator-shell", root), (".moon-shell", shell)]),
                selector,
              ),
              () => absent,
            )
          }),
        ),
        (
          "querySelectorAll",
          v((selector : V) => {
            fallback(
              lookup(
                obj([
                  ("[data-route-id]", routes),
                  ("[data-cell-id]", cells),
                  ("[data-app-page]", links),
                ]),
                selector,
              ),
              () => sequence([]),
            )
          }),
        ),
      ])
    })
    let window = @host.checked(() => make(prop(api_bindings, "Element"), []))
    @host.checked(() => {
      put(window, "matchMedia", v(() => obj([("matches", v(true))])))
    })
    |> ignore
    @host.checked(() => put(window, "scrollTo", v(() => undef()))) |> ignore
    @host.checked(() => put(window, "dispatchEvent", v(() => undef())))
    |> ignore
    let location = obj([("hash", v(""))])
    let history = obj([
      (
        "pushState",
        v((_data : V, _title : V, hash : V) => {
          put(location, "hash", hash) |> ignore
          undef()
        }),
      ),
      (
        "replaceState",
        v((_data : V, _title : V, hash : V) => {
          put(location, "hash", hash) |> ignore
          undef()
        }),
      ),
    ])
    let values = @host.checked(() => {
      make(global_value("Map"), [
        if truthy(v(same(stored, absent))) {
          sequence([])
        } else {
          sequence([sequence([v("moonmoon.operatorState"), stored])])
        },
      ])
    })
    let storage = @host.checked(() => {
      obj([
        (
          "getItem",
          v((key : V) => {
            if truthy(v(same(mode, v("blocked-methods")))) {
              return throw_value(
                make(global_value("Error"), [v("SecurityError fixture")]),
              )
            }
            return coalesce(call(values, "get", [key]), () => absent)
          }),
        ),
        (
          "setItem",
          v((key : V, value : V) => {
            if truthy(v(!same(mode, v("working")))) {
              return throw_value(
                make(global_value("Error"), [v("QuotaExceededError fixture")]),
              )
            }
            call(values, "set", [key, value]) |> ignore
            undef()
          }),
        ),
      ])
    })
    let terrain_selections = sequence([])
    let context = @host.checked(() => {
      call(
        prop(prop(api_bindings, "dependency_3"), "default"),
        "createContext",
        [
          obj([
            ("document", document),
            ("window", window),
            ("location", location),
            ("history", history),
            ("URL", global_value("URL")),
            ("TextEncoder", global_value("TextEncoder")),
            ("CustomEvent", prop(api_bindings, "MockCustomEvent")),
            ("Image", prop(api_bindings, "MockImage")),
            ("requestAnimationFrame", v(() => v(1))),
            ("cancelAnimationFrame", v(() => undef())),
            (
              "fetch",
              v(() => {
                return throw_value(
                  make(global_value("Error"), [
                    v("No network is permitted in this test"),
                  ]),
                )
              }),
            ),
            (
              "__moonmoonTerrainController",
              obj([
                (
                  "selectRoute",
                  v((value : V) => {
                    call(terrain_selections, "push", [
                      sequence([v("route"), value]),
                    ])
                  }),
                ),
                (
                  "selectCell",
                  v((value : V) => {
                    call(terrain_selections, "push", [
                      sequence([v("cell"), value]),
                    ])
                  }),
                ),
              ]),
            ),
          ]),
        ],
      )
    })
    @host.checked(() => {
      call(global_value("Object"), "defineProperty", [
        context,
        v("sessionStorage"),
        obj([
          (
            "get",
            v(() => {
              if truthy(v(same(mode, v("blocked-property")))) {
                return throw_value(
                  make(global_value("Error"), [v("SecurityError fixture")]),
                )
              }
              return storage
            }),
          ),
        ]),
      ])
    })
    |> ignore
    let gl = @host.checked(() => {
      make(global_value("Proxy"), [
        obj([]),
        obj([("get", v(() => v(() => v(true))))]),
      ])
    })
    @host.checked(() => {
      put(
        call(ids, "get", [v("moonmoon-globe-3d")]),
        "getContext",
        v(() => { return gl }),
      )
    })
    |> ignore
    let modules = @host.checked(() => make(global_value("Map"), []))
    let lucide_names = sequence([
      v("createIcons"),
      v("Crosshair"),
      v("Database"),
      v("MapPinned"),
      v("Pause"),
      v("Play"),
      v("RotateCcw"),
      v("Route"),
      v("SearchCheck"),
      v("ShieldCheck"),
      v("Undo2"),
    ])
    let load = v((url : V) => {
      if truthy(call(modules, "has", [url])) {
        return call(modules, "get", [url])
      }
      let pending = invoke(
        v(() => {
          promise(() => {
            if truthy(v(same(url, v("lucide")))) {
              make(
                prop(
                  prop(prop(api_bindings, "dependency_3"), "default"),
                  "SyntheticModule",
                ),
                [
                  lucide_names,
                  invoke(prop(api_bindings, "method"), [
                    v((receiver : V) => {
                      for name in entries(lucide_names) {
                        call(receiver, "setExport", [name, v(() => undef())])
                        |> ignore
                      }
                      undef()
                    }),
                  ]),
                  obj([("context", context)]),
                ],
              )
            } else {
              make(
                prop(
                  prop(prop(api_bindings, "dependency_3"), "default"),
                  "SourceTextModule",
                ),
                [
                  wait(() => {
                    invoke(
                      prop(prop(api_bindings, "dependency_1"), "readFile"),
                      [make(global_value("URL"), [url]), v("utf8")],
                    )
                  }),
                  obj([
                    ("context", context),
                    ("identifier", url),
                    (
                      "initializeImportMeta",
                      v((meta : V) => {
                        put(meta, "url", url) |> ignore
                        undef()
                      }),
                    ),
                  ]),
                ],
              )
            }
          })
        }),
        [],
      )
      call(modules, "set", [url, pending]) |> ignore
      return pending
    })
    for entry in entries(sequence([v("scene-shell.js"), v("operator-ui.js")])) {
      let module_value = wait(() => {
        invoke(load, [
          prop(make(global_value("URL"), [entry, base.val]), "href"),
        ])
      })
      if truthy(v(same(prop(module_value, "status"), v("unlinked")))) {
        wait(() => {
          call(module_value, "link", [
            v((specifier : V, parent : V) => {
              invoke(load, [
                if truthy(v(same(specifier, v("lucide")))) {
                  v("lucide")
                } else {
                  prop(
                    make(global_value("URL"), [
                      specifier,
                      prop(parent, "identifier"),
                    ]),
                    "href",
                  )
                },
              ])
            }),
          ])
        })
        |> ignore
      }
      wait(() => call(module_value, "evaluate", [])) |> ignore
    }
    let view = @host.checked(() => {
      obj([
        ("selected_route_id", v("mission-route")),
        ("selected_cell_id", v("cell-a")),
        (
          "routes",
          call(sequence([v("mission-route"), v("candidate-route")]), "map", [
            v((route_id : V) => {
              obj([
                ("route_id", route_id),
                ("label", route_id),
                ("decision", v("blocked")),
              ])
            }),
          ]),
        ),
        (
          "terrain_cells",
          call(sequence([v("cell-a"), v("cell-b")]), "map", [
            v((cell_id : V) => {
              obj([("cell_id", cell_id), ("hazard", v("review"))])
            }),
          ]),
        ),
        (
          "scorecard",
          obj([
            ("decision", v("blocked")),
            ("next_action", v("Review fixture evidence")),
          ]),
        ),
        (
          "lighting",
          obj([
            (
              "samples",
              sequence([
                obj([
                  ("timestamp_utc", v("fixture-time")),
                  ("sun_altitude_deg", v(3)),
                  ("earth_illuminated_fraction", v(0.5)),
                ]),
              ]),
            ),
          ]),
        ),
      ])
    })
    let answer = obj([
      ("state", v("is-answered")),
      ("kind", v("Fixture")),
      ("title", v("Fixture answer")),
      ("body", v("Local registry answer")),
      ("sources", sequence([v("fixture-source")])),
    ])
    let registry = obj([
      ("blocked", obj([("en_us", answer)])),
      ("unknown", obj([("en_us", answer)])),
    ])
    @host.checked(() => {
      call(context, "__moonmoonRenderScene3d", [
        call(global_value("JSON"), "stringify", [view]),
      ])
    })
    |> ignore
    @host.checked(() => {
      call(context, "__moonmoonBindOperatorUi", [
        call(global_value("JSON"), "stringify", [view]),
        call(global_value("JSON"), "stringify", [registry]),
      ])
    })
    |> ignore
    return obj([
      ("context", context),
      ("root", root),
      ("ids", ids),
      ("routes", routes),
      ("cells", cells),
      ("links", links),
      ("topic", topic),
      ("questionButton", question_button),
      ("location", location),
      ("window", window),
      ("values", values),
      ("terrainSelections", terrain_selections),
    ])
  })
}

///|
fn assert_interactions(f : V) -> V {
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(prop(prop(f, "root"), "dataset"), "inspectedRouteId"),
    v("mission-route"),
  ])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(
      prop(call(prop(f, "ids"), "get", [v("moonbook-page")]), "dataset"),
      "bookkeeperBound",
    ),
    v("true"),
  ])
  |> ignore
  call(prop(f, "context"), "__moonmoonBindOperatorUi", [
    v("not parsed on a repeat bind"),
    v("{}"),
  ])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(
      call(prop(lookup(prop(f, "routes"), v(1)), "events"), "get", [v("click")]),
      "length",
    ),
    v(1),
  ])
  |> ignore
  call(lookup(prop(f, "routes"), v(1)), "fire", [v("click")]) |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(prop(prop(f, "root"), "dataset"), "inspectedRouteId"),
    v("candidate-route"),
  ])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(prop(prop(f, "root"), "dataset"), "missionSelectedRouteId"),
    v("mission-route"),
  ])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(
      call(prop(f, "ids"), "get", [v("operator-route-context")]),
      "textContent",
    ),
    v("Inspecting candidate; mission selection unchanged"),
  ])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    lookup(
      prop(lookup(prop(f, "routes"), v(1)), "attributes"),
      v("aria-pressed"),
    ),
    v("true"),
  ])
  |> ignore
  call(lookup(prop(f, "cells"), v(1)), "fire", [v("click")]) |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(prop(prop(f, "root"), "dataset"), "selectedCellId"),
    v("cell-b"),
  ])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(call(prop(f, "ids"), "get", [v("moon-terrain-switch")]), "checked"),
    v(true),
  ])
  |> ignore
  call(lookup(prop(f, "links"), v(1)), "fire", [v("click")]) |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(prop(f, "location"), "hash"),
    v("#moonbook"),
  ])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(call(prop(f, "ids"), "get", [v("moonbook-page")]), "hidden"),
    v(false),
  ])
  |> ignore
  call(prop(f, "topic"), "fire", [v("click")]) |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(
      call(prop(f, "ids"), "get", [v("moonbook-topic-title")]),
      "textContent",
    ),
    v("Selected is not the same as inspected"),
  ])
  |> ignore
  call(prop(f, "questionButton"), "fire", [v("click")]) |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(
      call(prop(f, "ids"), "get", [v("bookkeeper-answer-body")]),
      "textContent",
    ),
    v("Local registry answer"),
  ])
  |> ignore
  put(
    call(prop(f, "ids"), "get", [v("bookkeeper-question")]),
    "value",
    v("Why is the mission blocked?"),
  )
  |> ignore
  call(call(prop(f, "ids"), "get", [v("bookkeeper-form")]), "fire", [
    v("submit"),
  ])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(call(prop(f, "ids"), "get", [v("bookkeeper-source-1")]), "textContent"),
    v("Source: fixture-source"),
  ])
  |> ignore
  call(call(prop(f, "ids"), "get", [v("bookkeeper-clear")]), "fire", [
    v("click"),
  ])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(call(prop(f, "ids"), "get", [v("bookkeeper-question")]), "value"),
    v(""),
  ])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(call(prop(f, "ids"), "get", [v("bookkeeper-source-1")]), "hidden"),
    v(true),
  ])
  |> ignore
  put(prop(f, "location"), "hash", v("#operator")) |> ignore
  call(prop(f, "window"), "fire", [v("popstate")]) |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(call(prop(f, "ids"), "get", [v("operator-page")]), "hidden"),
    v(false),
  ])
  |> ignore
  call(call(prop(f, "ids"), "get", [v("return-mission-route")]), "fire", [
    v("click"),
  ])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(prop(prop(f, "root"), "dataset"), "inspectedRouteId"),
    v("mission-route"),
  ])
  |> ignore
  call(call(prop(f, "ids"), "get", [v("moon-reset-view")]), "fire", [v("click")])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(call(prop(f, "ids"), "get", [v("moon-terrain-switch")]), "checked"),
    v(false),
  ])
  |> ignore
  call(call(prop(f, "ids"), "get", [v("moon-focus-site")]), "fire", [v("click")])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(call(prop(f, "ids"), "get", [v("moon-terrain-switch")]), "checked"),
    v(true),
  ])
  |> ignore
  call(call(prop(f, "ids"), "get", [v("moon-lighting-mode")]), "fire", [
    v("click"),
  ])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
    prop(
      prop(call(prop(f, "ids"), "get", [v("moonmoon-globe-3d")]), "dataset"),
      "lightingMode",
    ),
    v("readable"),
  ])
  |> ignore
  call(call(prop(f, "ids"), "get", [v("moon-lighting-time-index")]), "fire", [
    v("input"),
  ])
  |> ignore
  call(call(prop(f, "ids"), "get", [v("moon-terrain-switch")]), "fire", [
    v("change"),
  ])
  |> ignore
  call(prop(prop(api_bindings, "dependency_0"), "default"), "deepEqual", [
    call(prop(f, "terrainSelections"), "at", [v(-1.0)]),
    sequence([v("route"), v("mission-route")]),
  ])
  |> ignore
  undef()
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  promise(() => {
    base.val = if truthy(
        prop(prop(global_value("process"), "env"), "MOONMOON_UI_ROOT"),
      ) {
      invoke(prop(prop(api_bindings, "dependency_2"), "pathToFileURL"), [
        v(
          string(prop(prop(global_value("process"), "env"), "MOONMOON_UI_ROOT")) +
          "/",
        ),
      ])
    } else {
      make(global_value("URL"), [
        v("./"),
        prop(prop(api_bindings, "meta"), "url"),
      ])
    }
    for
      mode in entries(
        sequence([
          v("blocked-property"),
          v("blocked-methods"),
          v("quota-full"),
          v("working"),
        ]),
      ) {
      invoke(prop(prop(api_bindings, "dependency_4"), "default"), [
        v(
          "globe and operator controls remain usable with " +
          string(mode) +
          " storage",
        ),
        v(() => {
          promise(() => {
            let f = wait(() => fixture(mode, undef()))
            @host.checked(() => assert_interactions(f)) |> ignore
            let notice = @host.checked(() => {
              call(prop(f, "ids"), "get", [v("moonmoon-persistence-notice")])
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [
                  invoke(global_value("Boolean"), [notice]),
                  v(!same(mode, v("working"))),
                ],
              )
            })
            |> ignore
            if truthy(notice) {
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "equal",
                  [prop(prop(notice, "attributes"), "role"), v("status")],
                )
              })
              |> ignore
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "match",
                  [
                    prop(notice, "textContent"),
                    make(global_value("RegExp"), [
                      v("may not be restored after reload"),
                      v(""),
                    ]),
                  ],
                )
              })
              |> ignore
            } else {
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "equal",
                  [
                    prop(
                      call(global_value("JSON"), "parse", [
                        call(prop(f, "values"), "get", [
                          v("moonmoon.operatorState"),
                        ]),
                      ]),
                      "selectedCellId",
                    ),
                    v("cell-b"),
                  ],
                )
              })
              |> ignore
              @host.checked(() => {
                call(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "equal",
                  [
                    call(prop(f, "values"), "get", [v("moonmoon.terrainView")]),
                    v("terrain"),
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
    }
    invoke(prop(prop(api_bindings, "dependency_4"), "default"), [
      v("valid stored inspection restores without changing mission authority"),
      v(() => {
        promise(() => {
          let f = wait(() => {
            fixture(
              v("working"),
              call(global_value("JSON"), "stringify", [
                obj([
                  ("inspectedRouteId", v("candidate-route")),
                  ("selectedCellId", v("cell-b")),
                ]),
              ]),
            )
          })
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(prop(f, "root"), "dataset"), "inspectedRouteId"),
              v("candidate-route"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(prop(f, "root"), "dataset"), "selectedCellId"),
              v("cell-b"),
            ])
          })
          |> ignore
          @host.checked(() => {
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              prop(prop(prop(f, "root"), "dataset"), "missionSelectedRouteId"),
              v("mission-route"),
            ])
          })
          |> ignore
          undef()
        })
      }),
    ])
    |> ignore
    for
      stored in entries(
        sequence([
          v("null"),
          v("broken-json"),
          v("false"),
          v("{\"inspectedRouteId\":\"missing\",\"selectedCellId\":\"missing\"}"),
        ]),
      ) {
      invoke(prop(prop(api_bindings, "dependency_4"), "default"), [
        v("invalid stored inspection falls back safely: " + string(stored)),
        v(() => {
          promise(() => {
            assert_interactions(wait(() => fixture(v("working"), stored)))
            |> ignore
            undef()
          })
        }),
      ])
      |> ignore
    }
    obj([])
  })
}
