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
  lookup,
  truthy,
  string,
  same,
  obj,
  merge,
  sequence,
  spread,
  coalesce,
  optional_method,
  throw_value,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let result_value : Ref[V] = Ref(undef())

///|
let html : Ref[V] = Ref(undef())

///|
fn require_match(pattern : V, label : V) -> V {
  let match_value = call(html.val, "match", [pattern])
  if truthy(v(!truthy(match_value))) {
    return throw_value(
      make(global_value("Error"), [v("missing " + string(label))]),
    )
  }
  return match_value
}

///|
let model_text : Ref[V] = Ref(undef())

///|
let runtime_text : Ref[V] = Ref(undef())

///|
let model : Ref[V] = Ref(undef())

///|
fn require_value(condition : V, message : V) -> V {
  if truthy(v(!truthy(condition))) {
    return throw_value(make(global_value("Error"), [message]))
  }
  undef()
}

///|
let selected_route : Ref[V] = Ref(undef())

///|
let controls : Ref[V] = Ref(undef())

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  result_value.val = invoke(
    prop(prop(api_bindings, "dependency_0"), "spawnSync"),
    [
      v("moon"),
      sequence([v("run"), v("cmd/main"), v("--"), v("ui"), v("html")]),
      obj([("encoding", v("utf8")), ("maxBuffer", v(16.0 * 1024.0 * 1024.0))]),
    ],
  )
  if truthy(v(!same(prop(result_value.val, "status"), v(0)))) {
    call(prop(global_value("process"), "stderr"), "write", [
      prop(result_value.val, "stderr"),
    ])
    |> ignore
    call(prop(global_value("process"), "stderr"), "write", [
      prop(result_value.val, "stdout"),
    ])
    |> ignore
    call(global_value("process"), "exit", [
      coalesce(prop(result_value.val, "status"), () => v(1)),
    ])
    |> ignore
  }
  html.val = prop(result_value.val, "stdout")
  model_text.val = lookup(
    require_match(
      make(global_value("RegExp"), [
        v(
          "<script id=\"moonmoon-view-model\" type=\"application\\/json\">([\\s\\S]*?)<\\/script>",
        ),
        v(""),
      ]),
      v("view-model JSON"),
    ),
    v(1),
  )
  runtime_text.val = lookup(
    require_match(
      make(global_value("RegExp"), [
        v("<script id=\"moonmoon-globe-runtime\">([\\s\\S]*?)<\\/script>"),
        v(""),
      ]),
      v("globe runtime"),
    ),
    v(1),
  )
  model.val = call(global_value("JSON"), "parse", [model_text.val])
  // Compile the classic script without evaluating it. Check the actual
  // embedded artifact as well as its source-level rendering operations.
  make(@host.get(api_bindings, "dependency_1.Script"), [runtime_text.val])
  |> ignore
  let read_file = @host.get(api_bindings, "dependency_2.readFileSync")
  let expected = invoke(read_file, [
    v("src/ui/standalone-globe.generated.js"),
    v("utf8"),
  ])
  require_value(
    v(same(call(runtime_text.val, "trim", []), call(expected, "trim", []))),
    v("Embedded globe does not match the current bundle"),
  )
  |> ignore
  let source = invoke(read_file, [
    v("ui/rabbita-moon/browser/standalone_globe/main.mbt"),
    v("utf8"),
  ])
  require_value(
    v(same(prop(model.val, "selected_route_id"), v("northeast-stepout"))),
    v("selected route mismatch"),
  )
  |> ignore
  require_value(
    v(
      same(
        opt(opt(prop(model.val, "globe_overlay"), "corridor_windows"), "length"),
        v(81),
      ),
    ),
    v("corridor window count mismatch"),
  )
  |> ignore
  require_value(
    v(same(opt(prop(model.val, "terrain_cells"), "length"), v(16))),
    v("terrain cell count mismatch"),
  )
  |> ignore
  selected_route.val = optional_method(prop(model.val, "routes"), "find", [
    v((route : V) => {
      v(same(prop(route, "route_id"), prop(model.val, "selected_route_id")))
    }),
  ])
  require_value(
    v(!same(selected_route.val, absent)),
    v("selected route projection missing"),
  )
  |> ignore
  require_value(
    v(
      same(
        opt(
          opt(prop(selected_route.val, "illumination"), "recommended_window"),
          "time_start_utc",
        ),
        v("2026-11-08T00:00:00Z"),
      ),
    ),
    v("selected route recommendation mismatch"),
  )
  |> ignore
  require_value(
    v(
      same(
        prop(
          prop(prop(selected_route.val, "illumination"), "recommended_window"),
          "meets_illumination_constraint",
        ),
        v(true),
      ),
    ),
    v("selected route recommendation must clear illumination"),
  )
  |> ignore
  require_value(
    v(
      same(
        opt(prop(model.val, "globe_overlay"), "source_dataset_id"),
        v("lro-lola-first-trusted-square-dem-v1"),
      ),
    ),
    v("source dataset mismatch"),
  )
  |> ignore
  require_value(
    call(prop(model.val, "terrain_cells"), "some", [
      v((cell : V) => prop(cell, "selected")),
    ]),
    v("missing selected terrain cell"),
  )
  |> ignore
  require_value(
    call(html.val, "includes", [
      v("data-terrain-texture=\"lola-dem-elevation-hazard\""),
    ]),
    v("missing terrain texture marker"),
  )
  |> ignore
  require_value(
    call(html.val, "includes", [
      v(
        "data-source=\"" +
        string(prop(prop(model.val, "globe_overlay"), "source_path")) +
        "\"",
      ),
    ]),
    v("canvas source path mismatch"),
  )
  |> ignore
  require_value(
    call(html.val, "includes", [
      v("data-route=\"" + string(prop(model.val, "selected_route_id")) + "\""),
    ]),
    v("canvas selected route mismatch"),
  )
  |> ignore
  require_value(
    call(source, "includes", [v("fn draw_source_terrain_texture(")]),
    v("missing terrain texture renderer"),
  )
  |> ignore
  require_value(
    call(source, "includes", [v("fn terrain_color(")]),
    v("missing terrain color mapping"),
  )
  |> ignore
  require_value(
    call(source, "includes", [v("fn terrain_cell_center(")]),
    v("missing terrain projection mapping"),
  )
  |> ignore
  require_value(
    call(source, "includes", [v("let texture_stats")]),
    v("missing terrain texture stats"),
  )
  |> ignore
  controls.val = call(
    call(
      sequence(
        spread([
          v(
            call(global_value("Array"), "from", [
              call(html.val, "matchAll", [
                make(global_value("RegExp"), [
                  v("data-moon-action=\"([^\"]+)\""),
                  v("g"),
                ]),
              ]),
            ]),
          ),
        ]).cast(),
      ),
      "map",
      [v((match_value : V) => lookup(match_value, v(1)))],
    ),
    "sort",
    [],
  )
  require_value(
    v(
      same(
        call(global_value("JSON"), "stringify", [controls.val]),
        call(global_value("JSON"), "stringify", [
          sequence([v("focus"), v("orbit"), v("reset")]),
        ]),
      ),
    ),
    v("moon controls mismatch"),
  )
  |> ignore
  call(global_value("console"), "log", [
    v(
      "Standalone UI runtime check passed: " +
      string(prop(model.val, "selected_route_id")) +
      ", " +
      string(prop(prop(model.val, "terrain_cells"), "length")) +
      " terrain cells, " +
      string(
        prop(
          prop(prop(model.val, "globe_overlay"), "corridor_windows"),
          "length",
        ),
      ) +
      " corridor windows",
    ),
  ])
  |> ignore
  obj([])
}
