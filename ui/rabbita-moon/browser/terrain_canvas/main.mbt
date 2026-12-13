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
  scalar,
}

///|
fn terrain_point(col : V, row : V, elevation : V, state : V) -> V {
  return obj([
    ("x", v(number(col) - number(prop(state, "cols")) / 2.0)),
    (
      "y",
      v(
        (number(elevation) - number(prop(state, "minElevation"))) /
        number(prop(state, "elevationSpan")) *
        1.8,
      ),
    ),
    ("z", v(number(row) - number(prop(state, "rows")) / 2.0)),
  ])
}

///|
fn clamp(value : V, min : V, max : V) -> V {
  return call(global_value("Math"), "max", [
    min,
    call(global_value("Math"), "min", [max, value]),
  ])
}

///|
fn project(point : V, canvas : V, yaw : V) -> V {
  let cy = call(global_value("Math"), "cos", [yaw])
  let sy = call(global_value("Math"), "sin", [yaw])
  let x = v(scalar(point, "x") * number(cy) - scalar(point, "z") * number(sy))
  let z = combine(
    v(scalar(point, "x") * number(sy)),
    v(scalar(point, "z") * number(cy)),
  )
  let scale = v(
    number(
      call(global_value("Math"), "min", [
        prop(canvas, "width"),
        prop(canvas, "height"),
      ]),
    ) *
    0.16,
  )
  return obj([
    (
      "x",
      combine(
        v(number(prop(canvas, "width")) * 0.5),
        v(number(x) * number(scale)),
      ),
    ),
    (
      "y",
      v(
        number(
          combine(
            v(number(prop(canvas, "height")) * 0.72),
            v(number(z) * number(scale) * 0.48),
          ),
        ) -
        scalar(point, "y") * number(scale) * 1.18,
      ),
    ),
    ("depth", z),
  ])
}

///|
fn polygon(ctx : V, points : V, fill : V, stroke : V) -> V {
  call(ctx, "beginPath", []) |> ignore
  call(ctx, "moveTo", [
    prop(lookup(points, v(0)), "x"),
    prop(lookup(points, v(0)), "y"),
  ])
  |> ignore
  for i = v(1)
      truthy(v(number(i) < scalar(points, "length")))
      i = combine(i, v(1)) {
    call(ctx, "lineTo", [
      prop(lookup(points, i), "x"),
      prop(lookup(points, i), "y"),
    ])
    |> ignore
  }
  call(ctx, "closePath", []) |> ignore
  put(ctx, "fillStyle", fill) |> ignore
  call(ctx, "fill", []) |> ignore
  put(ctx, "strokeStyle", stroke) |> ignore
  call(ctx, "stroke", []) |> ignore
  undef()
}

///|
fn top_color(cell : V, t : V) -> V {
  if truthy(prop(cell, "selected")) {
    return v(
      "rgb(" +
      string(combine(v(196), v(number(t) * 28.0))) +
      ", " +
      string(combine(v(216), v(number(t) * 18.0))) +
      ", " +
      string(combine(v(206), v(number(t) * 14.0))) +
      ")",
    )
  }
  if truthy(v(same(prop(cell, "hazard"), v("blocked")))) {
    return v(
      "rgb(" +
      string(combine(v(124), v(number(t) * 62.0))) +
      ", " +
      string(combine(v(94), v(number(t) * 44.0))) +
      ", " +
      string(combine(v(75), v(number(t) * 32.0))) +
      ")",
    )
  }
  return v(
    "rgb(" +
    string(combine(v(82), v(number(t) * 68.0))) +
    ", " +
    string(combine(v(132), v(number(t) * 52.0))) +
    ", " +
    string(combine(v(112), v(number(t) * 38.0))) +
    ")",
  )
}

///|
fn cell_mesh(cell : V, state : V, canvas : V, yaw : V) -> V {
  let c = invoke(global_value("Number"), [prop(cell, "col")])
  let r = invoke(global_value("Number"), [prop(cell, "row")])
  let h = invoke(global_value("Number"), [
    fallback(prop(cell, "elevation_m"), () => v(0)),
  ])
  let top = sequence([
    terrain_point(c, r, h, state),
    terrain_point(combine(c, v(0.95)), r, h, state),
    terrain_point(combine(c, v(0.95)), combine(r, v(0.95)), h, state),
    terrain_point(c, combine(r, v(0.95)), h, state),
  ])
  let base = call(top, "map", [
    v((point : V) => merge([obj([]), point, obj([("y", v(0))])])),
  ])
  return obj([
    ("cell", cell),
    ("top", top),
    ("base", base),
    (
      "depth",
      v(
        number(
          call(top, "reduce", [
            v((sum : V, point : V) => {
              combine(sum, prop(project(point, canvas, yaw), "depth"))
            }),
            v(0),
          ]),
        ) /
        4.0,
      ),
    ),
  ])
}

///|
fn draw_route(ctx : V, canvas : V, state : V, yaw : V) -> V {
  let selected = prop(state, "selected")
  let route_window = call(prop(state, "corridorWindows"), "find", [
    v((window : V) => {
      v(same(prop(window, "selected_route_id"), prop(state, "selectedRouteId")))
    }),
  ])
  let mut col_direction = invoke(global_value("Number"), [
    fallback(opt(route_window, "col_offset"), () => v(0)),
  ])
  let mut row_direction = invoke(global_value("Number"), [
    fallback(opt(route_window, "row_offset"), () => v(0)),
  ])
  if truthy(
      then_value(v(same(col_direction, v(0))), () => {
        v(same(row_direction, v(0)))
      }),
    ) {
    ({
      col_direction = v(1)
      col_direction
    })
    |> ignore
    ({
      row_direction = v(-1.0)
      row_direction
    })
    |> ignore
  }
  let direction_scale = call(global_value("Math"), "max", [
    call(global_value("Math"), "abs", [col_direction]),
    call(global_value("Math"), "abs", [row_direction]),
    v(1),
  ])
  ({
    col_direction = v(number(col_direction) / number(direction_scale))
    col_direction
  })
  |> ignore
  ({
    row_direction = v(number(row_direction) / number(direction_scale))
    row_direction
  })
  |> ignore
  let start_point = terrain_point(
    combine(prop(selected, "col"), v(0.48)),
    combine(prop(selected, "row"), v(0.48)),
    prop(selected, "elevation_m"),
    state,
  )
  let end_point = terrain_point(
    clamp(
      combine(
        combine(prop(selected, "col"), v(0.48)),
        v(number(col_direction) * 2.2),
      ),
      v(0.18),
      v(number(prop(state, "cols")) - 0.18),
    ),
    clamp(
      combine(
        combine(prop(selected, "row"), v(0.48)),
        v(number(row_direction) * 2.2),
      ),
      v(0.18),
      v(number(prop(state, "rows")) - 0.18),
    ),
    prop(selected, "elevation_m"),
    state,
  )
  let start = project(start_point, canvas, yaw)
  let end = project(end_point, canvas, yaw)
  call(ctx, "beginPath", []) |> ignore
  call(ctx, "moveTo", [prop(start, "x"), prop(start, "y")]) |> ignore
  call(ctx, "lineTo", [prop(end, "x"), prop(end, "y")]) |> ignore
  call(ctx, "setLineDash", [sequence([v(12), v(7)])]) |> ignore
  put(ctx, "strokeStyle", v("rgba(184, 79, 62, 0.94)")) |> ignore
  put(ctx, "lineWidth", v(4)) |> ignore
  call(ctx, "stroke", []) |> ignore
  call(ctx, "setLineDash", [sequence([])]) |> ignore
  call(ctx, "beginPath", []) |> ignore
  call(ctx, "arc", [
    prop(end, "x"),
    prop(end, "y"),
    v(5),
    v(0),
    v(number(prop(global_value("Math"), "PI")) * 2.0),
  ])
  |> ignore
  put(ctx, "fillStyle", v("#e7b84f")) |> ignore
  call(ctx, "fill", []) |> ignore
  put(
    prop(canvas, "dataset"),
    "inspectedRouteId",
    prop(state, "selectedRouteId"),
  )
  |> ignore
  put(
    prop(canvas, "dataset"),
    "corridorWindowId",
    fallback(opt(route_window, "window_id"), () => v("local-direct-window")),
  )
  |> ignore
  undef()
}

///|
fn draw_selected_pin(ctx : V, canvas : V, state : V, yaw : V) -> V {
  let selected = prop(state, "selected")
  let p = project(
    terrain_point(
      combine(prop(selected, "col"), v(0.48)),
      combine(prop(selected, "row"), v(0.48)),
      prop(selected, "elevation_m"),
      state,
    ),
    canvas,
    yaw,
  )
  call(ctx, "beginPath", []) |> ignore
  call(ctx, "arc", [
    prop(p, "x"),
    v(scalar(p, "y") - 10.0),
    v(6),
    v(0),
    v(number(prop(global_value("Math"), "PI")) * 2.0),
  ])
  |> ignore
  put(ctx, "fillStyle", v("#236f5c")) |> ignore
  call(ctx, "fill", []) |> ignore
  put(ctx, "strokeStyle", v("#f7fbf9")) |> ignore
  put(ctx, "lineWidth", v(2)) |> ignore
  call(ctx, "stroke", []) |> ignore
  call(ctx, "beginPath", []) |> ignore
  call(ctx, "moveTo", [prop(p, "x"), v(scalar(p, "y") - 3.0)]) |> ignore
  call(ctx, "lineTo", [prop(p, "x"), combine(prop(p, "y"), v(20))]) |> ignore
  put(ctx, "strokeStyle", v("rgba(35, 111, 92, 0.78)")) |> ignore
  put(ctx, "lineWidth", v(2)) |> ignore
  call(ctx, "stroke", []) |> ignore
  undef()
}

///|
#export_name("initialize")
pub fn initialize(_bindings : V) -> V {
  put(
    global_value("globalThis"),
    "__moonmoonRenderTerrain",
    v((model_json : V) => {
      let canvas = call(global_value("document"), "getElementById", [
        v("moonmoon-terrain-3d"),
      ])
      if truthy(v(!truthy(canvas))) {
        return undef()
      }
      let view = call(global_value("JSON"), "parse", [model_json])
      let cells = fallback(prop(view, "terrain_cells"), () => sequence([]))
      let ctx = call(canvas, "getContext", [v("2d")])
      if truthy(
          fallback(v(!truthy(ctx)), () => v(same(prop(cells, "length"), v(0)))),
        ) {
        return undef()
      }
      let elevations = call(cells, "map", [
        v((cell : V) => {
          invoke(global_value("Number"), [
            fallback(prop(cell, "elevation_m"), () => v(0)),
          ])
        }),
      ])
      let state = obj([
        ("cells", cells),
        ("routes", fallback(prop(view, "routes"), () => sequence([]))),
        (
          "corridorWindows",
          fallback(prop(view, "corridor_windows"), () => sequence([])),
        ),
        ("rows", fallback(prop(prop(view, "viewport"), "rows"), () => v(4))),
        ("cols", fallback(prop(prop(view, "viewport"), "cols"), () => v(4))),
        (
          "selected",
          fallback(prop(view, "selected_tile"), () => lookup(cells, v(0))),
        ),
        ("selectedRouteId", prop(view, "selected_route_id")),
        (
          "minElevation",
          call(
            global_value("Math"),
            "min",
            spread([v(call(global_value("Array"), "from", [elevations]))]).cast(),
          ),
        ),
        (
          "maxElevation",
          call(
            global_value("Math"),
            "max",
            spread([v(call(global_value("Array"), "from", [elevations]))]).cast(),
          ),
        ),
      ])
      put(
        state,
        "elevationSpan",
        call(global_value("Math"), "max", [
          v(1),
          v(
            number(prop(state, "maxElevation")) -
            number(prop(state, "minElevation")),
          ),
        ]),
      )
      |> ignore
      let mut yaw = v(-0.72)
      let mut dragging = v(false)
      let mut last_x = v(0)
      let mut frame = v(0)
      put(
        canvas,
        "onpointerdown",
        v((event : V) => {
          ({
            dragging = v(true)
            dragging
          })
          |> ignore
          ({
            last_x = prop(event, "clientX")
            last_x
          })
          |> ignore
          call(canvas, "setPointerCapture", [prop(event, "pointerId")])
          |> ignore
          undef()
        }),
      )
      |> ignore
      put(
        canvas,
        "onpointermove",
        v((event : V) => {
          if truthy(v(!truthy(dragging))) {
            return undef()
          }
          ({
            yaw = combine(
              yaw,
              v((number(prop(event, "clientX")) - number(last_x)) * 0.01),
            )
            yaw
          })
          |> ignore
          ({
            last_x = prop(event, "clientX")
            last_x
          })
          |> ignore
          undef()
        }),
      )
      |> ignore
      put(
        canvas,
        "onpointerup",
        v(() => {
          ({
            dragging = v(false)
            dragging
          })
          |> ignore
          undef()
        }),
      )
      |> ignore
      put(
        canvas,
        "onpointercancel",
        v(() => {
          ({
            dragging = v(false)
            dragging
          })
          |> ignore
          undef()
        }),
      )
      |> ignore
      fn select_cell(cell_id : V) -> V {
        let selected = call(prop(state, "cells"), "find", [
          v((cell : V) => v(same(prop(cell, "cell_id"), cell_id))),
        ])
        if truthy(v(!truthy(selected))) {
          return undef()
        }
        put(state, "selected", selected) |> ignore
        for cell in entries(prop(state, "cells")) {
          put(cell, "selected", v(same(prop(cell, "cell_id"), cell_id)))
          |> ignore
        }
        put(prop(canvas, "dataset"), "selectedCellId", cell_id) |> ignore
        undef()
      }
      fn select_route(route_id : V) -> V {
        if truthy(
            v(
              !truthy(
                call(prop(state, "routes"), "some", [
                  v((route : V) => v(same(prop(route, "route_id"), route_id))),
                ]),
              ),
            ),
          ) {
          return undef()
        }
        put(state, "selectedRouteId", route_id) |> ignore
        put(prop(canvas, "dataset"), "inspectedRouteId", route_id) |> ignore
        undef()
      }
      put(
        global_value("globalThis"),
        "__moonmoonTerrainController",
        obj([("selectCell", v(select_cell)), ("selectRoute", v(select_route))]),
      )
      |> ignore
      select_cell(prop(prop(state, "selected"), "cell_id")) |> ignore
      select_route(prop(state, "selectedRouteId")) |> ignore
      fn render() -> V {
        let ratio = fallback(prop(global_value("window"), "devicePixelRatio"), () => {
          v(1)
        })
        let rect = call(canvas, "getBoundingClientRect", [])
        if truthy(
            fallback(
              fallback(v(!truthy(prop(canvas, "isConnected"))), () => {
                v(number(prop(rect, "width")) < 2.0)
              }),
              () => v(number(prop(rect, "height")) < 2.0),
            ),
          ) {
          put(prop(canvas, "dataset"), "renderPaused", v("true")) |> ignore
          call(global_value("window"), "requestAnimationFrame", [v(render)])
          |> ignore
          return undef()
        }
        put(prop(canvas, "dataset"), "renderPaused", v("false")) |> ignore
        let width = call(global_value("Math"), "max", [
          v(360),
          call(global_value("Math"), "floor", [
            v(number(prop(rect, "width")) * number(ratio)),
          ]),
        ])
        let height = call(global_value("Math"), "max", [
          v(260),
          call(global_value("Math"), "floor", [
            v(number(prop(rect, "height")) * number(ratio)),
          ]),
        ])
        if truthy(
            fallback(v(!same(prop(canvas, "width"), width)), () => {
              v(!same(prop(canvas, "height"), height))
            }),
          ) {
          put(canvas, "width", width) |> ignore
          put(canvas, "height", height) |> ignore
        }
        let gradient = call(ctx, "createLinearGradient", [
          v(0),
          v(0),
          v(0),
          prop(canvas, "height"),
        ])
        call(gradient, "addColorStop", [v(0), v("#17201d")]) |> ignore
        call(gradient, "addColorStop", [v(1), v("#eef0ea")]) |> ignore
        put(ctx, "fillStyle", gradient) |> ignore
        call(ctx, "fillRect", [
          v(0),
          v(0),
          prop(canvas, "width"),
          prop(canvas, "height"),
        ])
        |> ignore
        let meshes = call(
          call(cells, "map", [
            v((cell : V) => cell_mesh(cell, state, canvas, yaw)),
          ]),
          "sort",
          [
            v((a : V, b : V) => {
              v(number(prop(a, "depth")) - number(prop(b, "depth")))
            }),
          ],
        )
        for mesh in entries(meshes) {
          let top = call(prop(mesh, "top"), "map", [
            v((point : V) => project(point, canvas, yaw)),
          ])
          let base = call(prop(mesh, "base"), "map", [
            v((point : V) => project(point, canvas, yaw)),
          ])
          let t = v(
            (
              number(
                invoke(global_value("Number"), [
                  fallback(prop(prop(mesh, "cell"), "elevation_m"), () => v(0)),
                ]),
              ) -
              number(prop(state, "minElevation"))
            ) /
            number(prop(state, "elevationSpan")),
          )
          polygon(
            ctx,
            sequence([
              lookup(base, v(0)),
              lookup(base, v(1)),
              lookup(top, v(1)),
              lookup(top, v(0)),
            ]),
            v("rgba(67, 71, 65, 0.46)"),
            v("rgba(34, 39, 35, 0.34)"),
          )
          |> ignore
          polygon(
            ctx,
            sequence([
              lookup(base, v(1)),
              lookup(base, v(2)),
              lookup(top, v(2)),
              lookup(top, v(1)),
            ]),
            v("rgba(48, 53, 49, 0.42)"),
            v("rgba(34, 39, 35, 0.30)"),
          )
          |> ignore
          polygon(
            ctx,
            top,
            top_color(prop(mesh, "cell"), t),
            v("rgba(255, 255, 255, 0.30)"),
          )
          |> ignore
        }
        draw_route(ctx, canvas, state, yaw) |> ignore
        draw_selected_pin(ctx, canvas, state, yaw) |> ignore
        ({
          yaw = combine(yaw, if truthy(dragging) { v(0) } else { v(0.0018) })
          yaw
        })
        |> ignore
        put(
          prop(canvas, "dataset"),
          "renderedFrames",
          invoke(global_value("String"), [frame]),
        )
        |> ignore
        ({
          frame = combine(frame, v(1))
          frame
        })
        |> ignore
        call(global_value("window"), "requestAnimationFrame", [v(render)])
        |> ignore
        undef()
      }
      render() |> ignore
      undef()
    }),
  )
  |> ignore
  obj([])
}
