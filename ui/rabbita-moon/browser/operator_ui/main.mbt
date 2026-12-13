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
  coalesce,
  then_value,
  default_value,
  optional_method,
  optional_lookup,
  type_name,
  wrap_exception,
  fallthrough,
  absent,
}

///|
let api_bindings : V = obj([])

///|
fn set_text(id : V, value : V) -> V {
  let element = call(global_value("document"), "getElementById", [id])
  if truthy(element) {
    put(element, "textContent", invoke(global_value("String"), [value]))
    |> ignore
  }
  undef()
}

///|
fn status_class(status : V) -> V {
  let normalized = call(
    invoke(global_value("String"), [status]),
    "toLowerCase",
    [],
  )
  if truthy(
      fallback(call(normalized, "includes", [v("block")]), () => {
        call(normalized, "includes", [v("gated")])
      }),
    ) {
    return v("is-blocked")
  }
  if truthy(
      fallback(call(normalized, "includes", [v("review")]), () => {
        call(normalized, "includes", [v("caution")])
      }),
    ) {
    return v("is-review")
  }
  return v("is-ready")
}

///|
fn set_status(element : V, status : V) -> V {
  if truthy(v(!truthy(element))) {
    return undef()
  }
  call(prop(element, "classList"), "remove", [
    v("is-blocked"),
    v("is-review"),
    v("is-ready"),
  ])
  |> ignore
  call(prop(element, "classList"), "add", [status_class(status)]) |> ignore
  put(element, "textContent", status) |> ignore
  undef()
}

///|
fn set_illumination_status(element : V, status : V) -> V {
  set_status(element, status) |> ignore
  if truthy(v(!truthy(element))) {
    return undef()
  }
  let normalized = call(
    invoke(global_value("String"), [status]),
    "toLowerCase",
    [],
  )
  put(
    element,
    "textContent",
    if truthy(call(normalized, "includes", [v("block")])) {
      v("illumination block")
    } else if truthy(
        fallback(call(normalized, "includes", [v("review")]), () => {
          call(normalized, "includes", [v("caution")])
        }),
      ) {
      v("illumination review")
    } else {
      v("illumination pass")
    },
  )
  |> ignore
  undef()
}

///|
fn set_candidate_status(element : V, status : V) -> V {
  if truthy(v(!truthy(element))) {
    return undef()
  }
  let blocked = call(
    call(invoke(global_value("String"), [status]), "toLowerCase", []),
    "includes",
    [v("block")],
  )
  call(prop(element, "classList"), "remove", [
    v("is-blocked"),
    v("is-review"),
    v("is-ready"),
  ])
  |> ignore
  call(prop(element, "classList"), "add", [
    if truthy(blocked) {
      v("is-blocked")
    } else {
      v("is-review")
    },
  ])
  |> ignore
  put(
    element,
    "textContent",
    if truthy(blocked) {
      v("not viable")
    } else {
      v("candidate")
    },
  )
  |> ignore
  undef()
}

///|
fn compact_number(value : V, arg_1 : V) -> V {
  let digits = default_value(arg_1, () => v(3))
  let number_value = invoke(global_value("Number"), [value])
  if truthy(
      v(!truthy(call(global_value("Number"), "isFinite", [number_value]))),
    ) {
    return invoke(global_value("String"), [value])
  }
  return call(call(number_value, "toFixed", [digits]), "replace", [
    make(global_value("RegExp"), [v("\\.?0+$"), v("")]),
    v(""),
  ])
}

///|
fn update_horizon_profile(samples : V) -> V {
  for sample in entries(fallback(samples, () => sequence([]))) {
    let angle = invoke(global_value("Number"), [
      prop(sample, "horizon_angle_deg"),
    ])
    let level = if truthy(call(global_value("Number"), "isFinite", [angle])) {
      call(global_value("Math"), "max", [
        v(0.06),
        call(global_value("Math"), "min", [
          v(1),
          v(number(combine(angle, v(30))) / 60.0),
        ]),
      ])
    } else {
      v(0.06)
    }
    let bar = call(global_value("document"), "getElementById", [
      v("operator-horizon-bar-" + string(prop(sample, "label"))),
    ])
    if truthy(bar) {
      put(
        prop(bar, "style"),
        "height",
        v(string(v(number(level) * 100.0)) + "%"),
      )
      |> ignore
      call(prop(bar, "classList"), "toggle", [
        v("below-horizon"),
        v(number(angle) < 0.0),
      ])
      |> ignore
    }
    set_text(
      v("operator-horizon-angle-" + string(prop(sample, "label"))),
      compact_number(angle, v(1)),
    )
    |> ignore
  }
  undef()
}

///|
fn bind_page_navigation() -> V {
  let pages = obj([
    (
      "operator",
      call(global_value("document"), "getElementById", [v("operator-page")]),
    ),
    (
      "moonbook",
      call(global_value("document"), "getElementById", [v("moonbook-page")]),
    ),
  ])
  let links = sequence(
    spread([
      v(
        call(global_value("Array"), "from", [
          call(global_value("document"), "querySelectorAll", [
            v("[data-app-page]"),
          ]),
        ]),
      ),
    ]).cast(),
  )
  if truthy(
      fallback(
        fallback(v(!truthy(prop(pages, "operator"))), () => {
          v(!truthy(prop(pages, "moonbook")))
        }),
        () => v(same(prop(links, "length"), v(0))),
      ),
    ) {
    return undef()
  }
  let page_from_location = v(() => {
    if truthy(v(same(prop(global_value("location"), "hash"), v("#moonbook")))) {
      v("moonbook")
    } else {
      v("operator")
    }
  })
  let show_page = v((page_name : V, arg_1 : V) => {
    let scroll = default_value(arg_1, () => v(true))
    let selected = if truthy(lookup(pages, page_name)) {
      page_name
    } else {
      v("operator")
    }
    for
      element_2822 in entries(call(global_value("Object"), "entries", [pages])) {
      let group_2822 = element_2822
      let name = opt(group_2822, "0")
      let page = opt(group_2822, "1")
      put(page, "hidden", v(!same(name, selected))) |> ignore
    }
    for link in entries(links) {
      let active = v(same(prop(prop(link, "dataset"), "appPage"), selected))
      call(prop(link, "classList"), "toggle", [v("active"), active]) |> ignore
      if truthy(active) {
        call(link, "setAttribute", [v("aria-current"), v("page")]) |> ignore
      } else {
        call(link, "removeAttribute", [v("aria-current")]) |> ignore
      }
    }
    put(
      prop(prop(global_value("document"), "body"), "dataset"),
      "appPage",
      selected,
    )
    |> ignore
    put(
      global_value("document"),
      "title",
      if truthy(v(same(selected, v("moonbook")))) {
        v("Moonbook & Guide · MoonMoon")
      } else {
        v("Lunar Operator · MoonMoon")
      },
    )
    |> ignore
    if truthy(scroll) {
      call(global_value("window"), "scrollTo", [
        obj([("top", v(0)), ("behavior", v("instant"))]),
      ])
      |> ignore
    }
    undef()
  })
  for link in entries(links) {
    call(link, "addEventListener", [
      v("click"),
      v((event : V) => {
        call(event, "preventDefault", []) |> ignore
        let page = prop(prop(link, "dataset"), "appPage")
        let hash = if truthy(v(same(page, v("moonbook")))) {
          v("#moonbook")
        } else {
          v("#operator")
        }
        if truthy(v(!same(prop(global_value("location"), "hash"), hash))) {
          call(global_value("history"), "pushState", [
            obj([("moonmoonPage", page)]),
            v(""),
            hash,
          ])
          |> ignore
        }
        invoke(show_page, [page]) |> ignore
        undef()
      }),
    ])
    |> ignore
  }
  call(global_value("window"), "addEventListener", [
    v("popstate"),
    v(() => invoke(show_page, [invoke(page_from_location, [])])),
  ])
  |> ignore
  if truthy(v(!truthy(prop(global_value("location"), "hash")))) {
    call(global_value("history"), "replaceState", [
      obj([("moonmoonPage", v("operator"))]),
      v(""),
      v("#operator"),
    ])
    |> ignore
  }
  invoke(show_page, [invoke(page_from_location, []), v(false)]) |> ignore
  undef()
}

///|
fn bind_moonbook(view : V, registry : V) -> V {
  let page = call(global_value("document"), "getElementById", [
    v("moonbook-page"),
  ])
  if truthy(
      fallback(v(!truthy(page)), () => {
        v(same(prop(prop(page, "dataset"), "bookkeeperBound"), v("true")))
      }),
    ) {
    return undef()
  }
  put(prop(page, "dataset"), "bookkeeperBound", v("true")) |> ignore
  let selected_route = fallback(
    call(fallback(prop(view, "routes"), () => sequence([])), "find", [
      v((route : V) => {
        v(same(prop(route, "route_id"), prop(view, "selected_route_id")))
      }),
    ]),
    () => lookup(fallback(prop(view, "routes"), () => sequence([])), v(0)),
  )
  let recommended = fallback(
    opt(opt(selected_route, "illumination"), "recommended_window"),
    () => obj([]),
  )
  let blockers = fallback(prop(view, "blockers"), () => sequence([]))
  let source_path = fallback(
    opt(prop(view, "source_panel"), "local_source_path"),
    () => v("source unavailable"),
  )
  let horizon_path = fallback(
    opt(opt(selected_route, "illumination"), "horizon_evidence_path"),
    () => v("evidence unavailable"),
  )
  let project_source = v("ui/rabbita-moon/main/moonbook.mbt")
  let is_chinese = v(() => {
    v(
      same(
        optional_method(
          prop(global_value("globalThis"), "MoonSuiteI18n"),
          "locale",
          [],
        ),
        v("zh-Hans"),
      ),
    )
  })
  let topics = obj([
    (
      "mission",
      obj([
        ("kind", v("Mission guide")),
        ("title", v("Why the mission is blocked")),
        (
          "summary",
          v(
            "The current trusted-square decision is " +
            string(opt(prop(view, "scorecard"), "decision")) +
            ". " +
            string(prop(blockers, "length")) +
            " controlling blockers must be cleared before route motion can be authorized.",
          ),
        ),
        ("action", opt(prop(view, "scorecard"), "next_action")),
        ("authority", v("Mission gate; not a robot preview")),
        ("source", source_path),
      ]),
    ),
    (
      "terrain",
      obj([
        ("kind", v("Moon facts")),
        ("title", v("How to read trusted terrain")),
        (
          "summary",
          v(
            string(
              fallback(opt(prop(view, "terrain_cells"), "length"), () => v(0)),
            ) +
            " terrain cells carry elevation, slope, roughness, hazard, and confidence. Selecting a cell changes inspection only; it does not select a route.",
          ),
        ),
        (
          "action",
          v(
            "Choose a terrain cell, then compare its hazard and confidence with the route corridor.",
          ),
        ),
        (
          "authority",
          fallback(opt(prop(view, "source_panel"), "authority"), () => {
            v("NASA PDS Geosciences / LRO LOLA")
          }),
        ),
        ("source", source_path),
      ]),
    ),
    (
      "lighting",
      obj([
        ("kind", v("Moon and mission facts")),
        ("title", v("How illumination gates a route")),
        (
          "summary",
          v(
            "The ranked window for " +
            string(opt(selected_route, "route_id")) +
            " runs " +
            string(prop(recommended, "time_start_utc")) +
            " to " +
            string(prop(recommended, "time_end_utc")) +
            ", with " +
            string(
              compact_number(
                prop(recommended, "terrain_available_energy_wh"),
                undef(),
              ),
            ) +
            " Wh available.",
          ),
        ),
        (
          "action",
          v(
            "Compare route sunlight, longest darkness, and minimum solar clearance before treating a window as viable.",
          ),
        ),
        (
          "authority",
          v("Mission-window evidence; candidate until every gate passes"),
        ),
        ("source", horizon_path),
      ]),
    ),
    (
      "routes",
      obj([
        ("kind", v("Mission guide")),
        ("title", v("Selected is not the same as inspected")),
        (
          "summary",
          v(
            string(prop(view, "selected_route_id")) +
            " is mission-selected. Inspecting another of the " +
            string(fallback(opt(prop(view, "routes"), "length"), () => v(0))) +
            " measured corridors changes the evidence view but never changes mission authority.",
          ),
        ),
        (
          "action",
          v(
            "Use Compare route candidates, then return to the mission-selected route before handoff.",
          ),
        ),
        ("authority", v("Mission selection remains authoritative")),
        ("source", v("src/ui/route_overlay.mbt")),
      ]),
    ),
    (
      "motion",
      obj([
        ("kind", v("Project boundary")),
        ("title", v("Robot motion cannot authorize a route")),
        (
          "summary",
          v(
            "The Noetix E1 scene is an explicit, non-authoritative adapter preview. It visualizes a gated handoff but cannot clear terrain, power, or illumination blockers.",
          ),
        ),
        (
          "action",
          v(
            "Clear the mission evidence gates before exporting or executing a motion contract.",
          ),
        ),
        ("authority", v("Preview only; mission gate owns authorization")),
        ("source", v("src/ui/motion_contract.mbt")),
      ]),
    ),
    (
      "project",
      obj([
        ("kind", v("Project facts")),
        ("title", v("Where the product logic lives")),
        (
          "summary",
          v(
            "MoonBit owns the domain and view model. Rabbita renders semantic UI. Small JavaScript adapters bind browser history, WebGL, and input events without replacing the MoonBit product model.",
          ),
        ),
        (
          "action",
          v(
            "Change mission truth in MoonBit, render it through Rabbita, and keep adapters at the browser boundary.",
          ),
        ),
        ("authority", v("Repository architecture")),
        ("source", project_source),
      ]),
    ),
  ])
  let set_topic = v((topic_id : V) => {
    let topic = fallback(lookup(topics, topic_id), () => prop(topics, "mission"))
    for
      button in entries(
        call(page, "querySelectorAll", [v("[data-moonbook-topic]")]),
      ) {
      let active = v(
        same(prop(prop(button, "dataset"), "moonbookTopic"), topic_id),
      )
      call(prop(button, "classList"), "toggle", [v("active"), active]) |> ignore
      call(button, "setAttribute", [
        v("aria-pressed"),
        invoke(global_value("String"), [active]),
      ])
      |> ignore
    }
    set_text(v("moonbook-topic-kind"), prop(topic, "kind")) |> ignore
    set_text(v("moonbook-topic-title"), prop(topic, "title")) |> ignore
    set_text(v("moonbook-topic-summary"), prop(topic, "summary")) |> ignore
    set_text(v("moonbook-topic-action"), prop(topic, "action")) |> ignore
    set_text(v("moonbook-topic-authority"), prop(topic, "authority")) |> ignore
    set_text(v("moonbook-topic-source"), prop(topic, "source")) |> ignore
    undef()
  })
  for
    button in entries(
      call(page, "querySelectorAll", [v("[data-moonbook-topic]")]),
    ) {
    call(button, "addEventListener", [
      v("click"),
      v(() => {
        invoke(set_topic, [prop(prop(button, "dataset"), "moonbookTopic")])
      }),
    ])
    |> ignore
  }
  let question = call(global_value("document"), "getElementById", [
    v("bookkeeper-question"),
  ])
  let answer = call(global_value("document"), "getElementById", [
    v("bookkeeper-answer"),
  ])
  let answer_category = v((raw_question : V) => {
    let normalized = call(call(raw_question, "trim", []), "toLowerCase", [])
    if truthy(v(!truthy(normalized))) {
      return v("empty")
    }
    if truthy(
        call(
          make(global_value("RegExp"), [
            v("(block|why.*mission|任务.*阻|为什么.*任务)"),
            v(""),
          ]),
          "test",
          [normalized],
        ),
      ) {
      return v("blocked")
    }
    if truthy(
        call(
          make(global_value("RegExp"), [
            v("(light|illumination|window|sun|光照|窗口|太阳)"),
            v(""),
          ]),
          "test",
          [normalized],
        ),
      ) {
      return v("window")
    }
    if truthy(
        call(
          make(global_value("RegExp"), [
            v(
              "(terrain|lola|elevation|slope|source|地形|高程|坡度|来源)",
            ),
            v(""),
          ]),
          "test",
          [normalized],
        ),
      ) {
      return v("terrain_source")
    }
    if truthy(
        call(
          make(global_value("RegExp"), [
            v(
              "(robot|motion|authorize|authority|preview|机器人|运动|授权|权限|预览)",
            ),
            v(""),
          ]),
          "test",
          [normalized],
        ),
      ) {
      return v("robot_authority")
    }
    if truthy(
        call(
          make(global_value("RegExp"), [
            v(
              "(moonbit|rabbita|project|architecture|code|项目|架构|代码)",
            ),
            v(""),
          ]),
          "test",
          [normalized],
        ),
      ) {
      return v("project")
    }
    return v("unknown")
  })
  let answer_for = v((raw_question : V) => {
    let category = invoke(answer_category, [raw_question])
    let locale = if truthy(invoke(is_chinese, [])) {
      v("zh_hans")
    } else {
      v("en_us")
    }
    return fallback(
      optional_lookup(optional_lookup(registry, category), locale),
      () => optional_lookup(opt(registry, "unknown"), locale),
    )
  })
  let render_answer = v((result_value : V) => {
    call(prop(answer, "classList"), "remove", [
      v("is-empty"),
      v("is-warning"),
      v("is-answered"),
      v("is-unknown"),
    ])
    |> ignore
    call(prop(answer, "classList"), "add", [prop(result_value, "state")])
    |> ignore
    set_text(v("bookkeeper-answer-kind"), prop(result_value, "kind")) |> ignore
    set_text(v("bookkeeper-answer-title"), prop(result_value, "title"))
    |> ignore
    set_text(v("bookkeeper-answer-body"), prop(result_value, "body")) |> ignore
    for index = v(0)
        truthy(v(number(index) < 3.0))
        index = combine(index, v(1)) {
      let item = call(global_value("document"), "getElementById", [
        v("bookkeeper-source-" + string(combine(index, v(1)))),
      ])
      let value = lookup(prop(result_value, "sources"), index)
      if truthy(item) {
        put(item, "hidden", v(!truthy(value))) |> ignore
        put(
          item,
          "textContent",
          if truthy(value) {
            v("Source: " + string(value))
          } else {
            v("")
          },
        )
        |> ignore
      }
    }
    undef()
  })
  let ask = v((value : V) => {
    let next_question = coalesce(
      coalesce(value, () => opt(question, "value")),
      () => v(""),
    )
    if truthy(then_value(question, () => v(!same(value, absent)))) {
      put(question, "value", value) |> ignore
    }
    invoke(render_answer, [invoke(answer_for, [next_question])]) |> ignore
    undef()
  })
  let canonical_questions = obj([
    ("blocked", v("Why is the mission blocked?")),
    ("window", v("What is the best illumination window?")),
    ("terrain-source", v("Where does terrain data come from?")),
    ("robot-authority", v("Can robot motion authorize a route?")),
  ])
  for
    button in entries(
      call(page, "querySelectorAll", [v("[data-bookkeeper-question]")]),
    ) {
    call(button, "addEventListener", [
      v("click"),
      v(() => {
        invoke(ask, [
          lookup(
            canonical_questions,
            prop(prop(button, "dataset"), "bookkeeperQuestion"),
          ),
        ])
      }),
    ])
    |> ignore
  }
  optional_method(
    call(global_value("document"), "getElementById", [v("bookkeeper-form")]),
    "addEventListener",
    [
      v("submit"),
      v((event : V) => {
        call(event, "preventDefault", []) |> ignore
        invoke(ask, []) |> ignore
        undef()
      }),
    ],
  )
  |> ignore
  optional_method(
    call(global_value("document"), "getElementById", [v("bookkeeper-clear")]),
    "addEventListener",
    [
      v("click"),
      v(() => {
        if truthy(question) {
          put(question, "value", v("")) |> ignore
        }
        put(answer, "className", v("bookkeeper-answer is-empty")) |> ignore
        set_text(
          v("bookkeeper-answer-kind"),
          if truthy(invoke(is_chinese, [])) {
            v("就绪")
          } else {
            v("Ready")
          },
        )
        |> ignore
        set_text(
          v("bookkeeper-answer-title"),
          if truthy(invoke(is_chinese, [])) {
            v("输入问题以开始")
          } else {
            v("Ask a question to begin")
          },
        )
        |> ignore
        set_text(
          v("bookkeeper-answer-body"),
          if truthy(invoke(is_chinese, [])) {
            v(
              "选择常见问题或自行输入。回答会区分月球事实与项目事实，并列出证据来源。",
            )
          } else {
            v(
              "Choose a common question or write your own. Answers distinguish Moon facts from project facts and cite their evidence.",
            )
          },
        )
        |> ignore
        for index = v(1)
            truthy(v(number(index) <= 3.0))
            index = combine(index, v(1)) {
          let item = call(global_value("document"), "getElementById", [
            v("bookkeeper-source-" + string(index)),
          ])
          if truthy(item) {
            put(item, "hidden", v(true)) |> ignore
            put(item, "textContent", v("")) |> ignore
          }
        }
        optional_method(question, "focus", []) |> ignore
        undef()
      }),
    ],
  )
  |> ignore
  undef()
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  put(
    global_value("globalThis"),
    "__moonmoonBindOperatorUi",
    v((model_json : V, bookkeeper_json : V) => {
      let root = call(global_value("document"), "querySelector", [
        v(".operator-shell"),
      ])
      if truthy(
          fallback(v(!truthy(root)), () => {
            v(same(prop(prop(root, "dataset"), "operatorBound"), v("true")))
          }),
        ) {
        return undef()
      }
      put(prop(root, "dataset"), "operatorBound", v("true")) |> ignore
      invoke(prop(prop(api_bindings, "dependency_0"), "createIcons"), [
        obj([
          (
            "icons",
            obj([
              (
                "Crosshair",
                prop(prop(api_bindings, "dependency_0"), "Crosshair"),
              ),
              ("Database", prop(prop(api_bindings, "dependency_0"), "Database")),
              (
                "MapPinned",
                prop(prop(api_bindings, "dependency_0"), "MapPinned"),
              ),
              ("Pause", prop(prop(api_bindings, "dependency_0"), "Pause")),
              ("Play", prop(prop(api_bindings, "dependency_0"), "Play")),
              (
                "RotateCcw",
                prop(prop(api_bindings, "dependency_0"), "RotateCcw"),
              ),
              ("Route", prop(prop(api_bindings, "dependency_0"), "Route")),
              (
                "SearchCheck",
                prop(prop(api_bindings, "dependency_0"), "SearchCheck"),
              ),
              (
                "ShieldCheck",
                prop(prop(api_bindings, "dependency_0"), "ShieldCheck"),
              ),
              ("Undo2", prop(prop(api_bindings, "dependency_0"), "Undo2")),
            ]),
          ),
          ("attrs", obj([("aria-hidden", v("true")), ("stroke-width", v(1.5))])),
        ]),
      ])
      |> ignore
      let view = call(global_value("JSON"), "parse", [model_json])
      let bookkeeper_registry = call(global_value("JSON"), "parse", [
        bookkeeper_json,
      ])
      let routes = make(global_value("Map"), [
        call(fallback(prop(view, "routes"), () => sequence([])), "map", [
          v((route : V) => sequence([prop(route, "route_id"), route])),
        ]),
      ])
      let cells = make(global_value("Map"), [
        call(fallback(prop(view, "terrain_cells"), () => sequence([])), "map", [
          v((cell : V) => sequence([prop(cell, "cell_id"), cell])),
        ]),
      ])
      let route_buttons = sequence(
        spread([
          v(
            call(global_value("Array"), "from", [
              call(global_value("document"), "querySelectorAll", [
                v("[data-route-id]"),
              ]),
            ]),
          ),
        ]).cast(),
      )
      let cell_buttons = sequence(
        spread([
          v(
            call(global_value("Array"), "from", [
              call(global_value("document"), "querySelectorAll", [
                v("[data-cell-id]"),
              ]),
            ]),
          ),
        ]).cast(),
      )
      let terrain_switch = call(global_value("document"), "getElementById", [
        v("moon-terrain-switch"),
      ])
      let evidence_handoff = call(global_value("document"), "querySelector", [
        v(".evidence-handoff"),
      ])
      let mut stored_state = obj([])
      let attempted = wrap_exception(() => {
        let parsed = call(global_value("JSON"), "parse", [
          fallback(
            invoke(
              prop(prop(api_bindings, "dependency_1"), "readSessionState"),
              [v("moonmoon.operatorState")],
            ),
            () => v("{}"),
          ),
        ])
        ({
          stored_state = if truthy(
              then_value(parsed, () => {
                v(same(v(type_name(parsed)), v("object")))
              }),
            ) {
            parsed
          } else {
            obj([])
          }
          stored_state
        })
        |> ignore
        fallthrough
      })
      match attempted {
        Ok(value) => if !same(value, fallthrough) { return value }
        Err(thrown) => {
          ignore(thrown)
          ({
            stored_state = obj([])
            stored_state
          })
          |> ignore
        }
      }
      let state = obj([
        ("missionSelectedRouteId", prop(view, "selected_route_id")),
        (
          "inspectedRouteId",
          if truthy(
              call(routes, "has", [prop(stored_state, "inspectedRouteId")]),
            ) {
            prop(stored_state, "inspectedRouteId")
          } else {
            prop(view, "selected_route_id")
          },
        ),
        (
          "selectedCellId",
          if truthy(call(cells, "has", [prop(stored_state, "selectedCellId")])) {
            prop(stored_state, "selectedCellId")
          } else {
            prop(view, "selected_cell_id")
          },
        ),
      ])
      let persist_state = v(() => {
        invoke(prop(prop(api_bindings, "dependency_1"), "writeSessionState"), [
          v("moonmoon.operatorState"),
          call(global_value("JSON"), "stringify", [
            obj([
              ("inspectedRouteId", prop(state, "inspectedRouteId")),
              ("selectedCellId", prop(state, "selectedCellId")),
            ]),
          ]),
        ])
      })
      fn show_terrain() -> V {
        if truthy(terrain_switch) {
          put(terrain_switch, "checked", v(true)) |> ignore
          invoke(
            prop(prop(api_bindings, "dependency_1"), "writeSessionState"),
            [v("moonmoon.terrainView"), v("terrain")],
          )
          |> ignore
        }
        undef()
      }
      fn select_route(route_id : V, arg_1 : V) -> V {
        let reveal_terrain = default_value(arg_1, () => v(true))
        let route = call(routes, "get", [route_id])
        if truthy(v(!truthy(route))) {
          return undef()
        }
        put(state, "inspectedRouteId", route_id) |> ignore
        invoke(persist_state, []) |> ignore
        put(prop(root, "dataset"), "inspectedRouteId", route_id) |> ignore
        put(
          prop(root, "dataset"),
          "missionSelectedRouteId",
          prop(state, "missionSelectedRouteId"),
        )
        |> ignore
        for button in entries(route_buttons) {
          let active = v(
            same(prop(prop(button, "dataset"), "routeId"), route_id),
          )
          call(prop(button, "classList"), "toggle", [v("active"), active])
          |> ignore
          call(button, "setAttribute", [
            v("aria-pressed"),
            invoke(global_value("String"), [active]),
          ])
          |> ignore
        }
        set_text(
          v("operator-route-context"),
          if truthy(v(same(route_id, prop(state, "missionSelectedRouteId")))) {
            v("Mission selected route")
          } else {
            v("Inspecting candidate; mission selection unchanged")
          },
        )
        |> ignore
        set_text(v("operator-route-label"), prop(route, "label")) |> ignore
        set_text(v("operator-route-id"), prop(route, "route_id")) |> ignore
        set_status(
          call(global_value("document"), "getElementById", [
            v("operator-route-decision"),
          ]),
          prop(route, "decision"),
        )
        |> ignore
        set_text(v("operator-route-score"), prop(route, "score")) |> ignore
        set_text(
          v("operator-route-grade"),
          compact_number(prop(route, "max_grade"), undef()),
        )
        |> ignore
        set_text(
          v("operator-route-roughness"),
          v(string(compact_number(prop(route, "roughness_m"), undef())) + " m"),
        )
        |> ignore
        set_text(v("operator-route-action"), prop(route, "next_action"))
        |> ignore
        let illumination = fallback(prop(route, "illumination"), () => obj([]))
        set_illumination_status(
          call(global_value("document"), "getElementById", [
            v("operator-illumination-status"),
          ]),
          fallback(prop(illumination, "decision"), () => v("blocked")),
        )
        |> ignore
        set_text(
          v("operator-illumination-window"),
          v(
            string(
              fallback(prop(illumination, "time_start_utc"), () => v("unknown")),
            ) +
            " to " +
            string(
              fallback(prop(illumination, "time_end_utc"), () => v("unknown")),
            ),
          ),
        )
        |> ignore
        set_text(
          v("operator-illumination-sunlit"),
          v(
            string(
              compact_number(
                prop(illumination, "terrain_sunlit_hours"),
                undef(),
              ),
            ) +
            " h",
          ),
        )
        |> ignore
        set_text(
          v("operator-illumination-dark"),
          v(
            string(
              compact_number(prop(illumination, "longest_dark_hours"), undef()),
            ) +
            " h",
          ),
        )
        |> ignore
        set_text(
          v("operator-illumination-energy"),
          v(
            string(
              compact_number(
                prop(illumination, "terrain_available_energy_wh"),
                undef(),
              ),
            ) +
            " Wh",
          ),
        )
        |> ignore
        set_text(
          v("operator-illumination-clearance"),
          v(
            string(
              compact_number(
                prop(illumination, "maximum_solar_clearance_deg"),
                undef(),
              ),
            ) +
            " deg",
          ),
        )
        |> ignore
        set_text(
          v("operator-illumination-evidence"),
          fallback(prop(illumination, "horizon_evidence_path"), () => v("")),
        )
        |> ignore
        update_horizon_profile(prop(illumination, "horizon_profile")) |> ignore
        let recommended = fallback(prop(illumination, "recommended_window"), () => {
          obj([])
        })
        set_candidate_status(
          call(global_value("document"), "getElementById", [
            v("operator-window-status"),
          ]),
          fallback(prop(recommended, "decision"), () => v("review")),
        )
        |> ignore
        set_text(
          v("operator-window-range"),
          v(
            string(
              fallback(prop(recommended, "time_start_utc"), () => v("unknown")),
            ) +
            " to " +
            string(
              fallback(prop(recommended, "time_end_utc"), () => v("unknown")),
            ),
          ),
        )
        |> ignore
        set_text(
          v("operator-window-sunlit"),
          v(
            string(
              compact_number(prop(recommended, "terrain_sunlit_hours"), undef()),
            ) +
            " h",
          ),
        )
        |> ignore
        set_text(
          v("operator-window-dark"),
          v(
            string(
              compact_number(prop(recommended, "longest_dark_hours"), undef()),
            ) +
            " h",
          ),
        )
        |> ignore
        set_text(
          v("operator-window-energy"),
          v(
            string(
              compact_number(
                prop(recommended, "terrain_available_energy_wh"),
                undef(),
              ),
            ) +
            " Wh",
          ),
        )
        |> ignore
        set_text(
          v("operator-window-clearance"),
          v(
            string(
              compact_number(
                prop(recommended, "minimum_solar_clearance_deg"),
                undef(),
              ),
            ) +
            " deg",
          ),
        )
        |> ignore
        optional_method(
          prop(global_value("globalThis"), "__moonmoonTerrainController"),
          "selectRoute",
          [route_id],
        )
        |> ignore
        if truthy(reveal_terrain) {
          show_terrain() |> ignore
        }
        undef()
      }
      fn select_cell(cell_id : V, arg_1 : V) -> V {
        let reveal_terrain = default_value(arg_1, () => v(true))
        let cell = call(cells, "get", [cell_id])
        if truthy(v(!truthy(cell))) {
          return undef()
        }
        put(state, "selectedCellId", cell_id) |> ignore
        invoke(persist_state, []) |> ignore
        put(prop(root, "dataset"), "selectedCellId", cell_id) |> ignore
        for button in entries(cell_buttons) {
          let active = v(same(prop(prop(button, "dataset"), "cellId"), cell_id))
          call(prop(button, "classList"), "toggle", [v("selected"), active])
          |> ignore
          call(button, "setAttribute", [
            v("aria-pressed"),
            invoke(global_value("String"), [active]),
          ])
          |> ignore
        }
        set_text(v("operator-cell-id"), prop(cell, "cell_id")) |> ignore
        set_text(v("operator-cell-hazard"), prop(cell, "hazard")) |> ignore
        set_text(
          v("operator-cell-elevation"),
          v(string(compact_number(prop(cell, "elevation_m"), undef())) + " m"),
        )
        |> ignore
        set_text(
          v("operator-cell-slope"),
          compact_number(prop(cell, "slope_grade"), undef()),
        )
        |> ignore
        set_text(
          v("operator-cell-roughness"),
          v(string(compact_number(prop(cell, "roughness_m"), undef())) + " m"),
        )
        |> ignore
        set_text(
          v("operator-cell-confidence"),
          compact_number(prop(cell, "confidence"), v(2)),
        )
        |> ignore
        optional_method(
          prop(global_value("globalThis"), "__moonmoonTerrainController"),
          "selectCell",
          [cell_id],
        )
        |> ignore
        if truthy(reveal_terrain) {
          show_terrain() |> ignore
        }
        undef()
      }
      for button in entries(route_buttons) {
        call(button, "addEventListener", [
          v("click"),
          v(() => {
            select_route(prop(prop(button, "dataset"), "routeId"), undef())
          }),
        ])
        |> ignore
      }
      for button in entries(cell_buttons) {
        call(button, "addEventListener", [
          v("click"),
          v(() => select_cell(prop(prop(button, "dataset"), "cellId"), undef())),
        ])
        |> ignore
      }
      optional_method(
        call(global_value("document"), "getElementById", [
          v("review-blocking-evidence"),
        ]),
        "addEventListener",
        [
          v("click"),
          v(() => {
            if truthy(v(!truthy(evidence_handoff))) {
              return undef()
            }
            put(evidence_handoff, "open", v(true)) |> ignore
            call(evidence_handoff, "scrollIntoView", [
              obj([("block", v("nearest")), ("behavior", v("smooth"))]),
            ])
            |> ignore
            optional_method(
              call(evidence_handoff, "querySelector", [v("summary")]),
              "focus",
              [],
            )
            |> ignore
            undef()
          }),
        ],
      )
      |> ignore
      optional_method(
        call(global_value("document"), "getElementById", [
          v("return-mission-route"),
        ]),
        "addEventListener",
        [
          v("click"),
          v(() => {
            select_route(prop(state, "missionSelectedRouteId"), undef())
            |> ignore
            optional_method(
              call(global_value("document"), "getElementById", [
                v("operator-route-label"),
              ]),
              "focus",
              [],
            )
            |> ignore
            undef()
          }),
        ],
      )
      |> ignore
      select_route(prop(state, "inspectedRouteId"), v(false)) |> ignore
      select_cell(prop(state, "selectedCellId"), v(false)) |> ignore
      bind_page_navigation() |> ignore
      bind_moonbook(view, bookkeeper_registry) |> ignore
      invoke(prop(prop(api_bindings, "dependency_2"), "bindMissionStudy"), [
        global_value("document"),
      ])
      |> ignore
      optional_method(
        prop(global_value("globalThis"), "MoonSuiteI18n"),
        "translate",
        [prop(global_value("document"), "body")],
      )
      |> ignore
      put(
        global_value("globalThis"),
        "__moonmoonOperatorUi",
        obj([
          ("state", state),
          ("selectRoute", v(select_route)),
          ("selectCell", v(select_cell)),
        ]),
      )
      |> ignore
      undef()
    }),
  )
  |> ignore
  obj([])
}
