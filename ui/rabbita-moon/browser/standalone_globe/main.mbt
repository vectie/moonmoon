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
  sequence,
  entries,
  spread,
  fallback,
  then_value,
  scalar,
  absent,
}

///|
#export_name("initialize")
pub fn initialize(_bindings : V) -> V {
  invoke(
    v(() => {
      let model_node = call(global_value("document"), "getElementById", [
        v("moonmoon-view-model"),
      ])
      let canvas = call(global_value("document"), "getElementById", [
        v("moon-globe-canvas"),
      ])
      if truthy(fallback(v(!truthy(model_node)), () => v(!truthy(canvas)))) {
        return undef()
      }
      let view = call(global_value("JSON"), "parse", [
        prop(model_node, "textContent"),
      ])
      let ctx = call(canvas, "getContext", [v("2d")])
      let overlay = prop(view, "globe_overlay")
      let terrain_cells = fallback(prop(view, "terrain_cells"), () => {
        sequence([])
      })
      let terrain_rows = call(global_value("Math"), "max", [
        v(1),
        fallback(opt(prop(view, "viewport"), "rows"), () => v(1)),
      ])
      let terrain_cols = call(global_value("Math"), "max", [
        v(1),
        fallback(opt(prop(view, "viewport"), "cols"), () => v(1)),
      ])
      let state = obj([
        ("centerLat", v(-58.0)),
        ("centerLon", prop(view, "site_longitude_deg")),
        ("zoom", v(0.94)),
        ("dragging", v(false)),
        ("lastX", v(0)),
        ("lastY", v(0)),
        ("orbit", v(false)),
      ])
      let clamp = v((v_value : V, lo : V, hi : V) => {
        call(global_value("Math"), "max", [
          lo,
          call(global_value("Math"), "min", [hi, v_value]),
        ])
      })
      let rad = v((deg : V) => {
        v(number(deg) * number(prop(global_value("Math"), "PI")) / 180.0)
      })
      let texture_stats = call(terrain_cells, "reduce", [
        v((stats : V, cell : V) => {
          obj([
            (
              "minElevation",
              call(global_value("Math"), "min", [
                prop(stats, "minElevation"),
                prop(cell, "elevation_m"),
              ]),
            ),
            (
              "maxElevation",
              call(global_value("Math"), "max", [
                prop(stats, "maxElevation"),
                prop(cell, "elevation_m"),
              ]),
            ),
            (
              "maxSlope",
              call(global_value("Math"), "max", [
                prop(stats, "maxSlope"),
                prop(cell, "slope_grade"),
              ]),
            ),
            (
              "maxRoughness",
              call(global_value("Math"), "max", [
                prop(stats, "maxRoughness"),
                prop(cell, "roughness_m"),
              ]),
            ),
          ])
        }),
        obj([
          ("minElevation", prop(global_value("Number"), "POSITIVE_INFINITY")),
          ("maxElevation", prop(global_value("Number"), "NEGATIVE_INFINITY")),
          ("maxSlope", v(0)),
          ("maxRoughness", v(0)),
        ]),
      ])
      fn resize() -> V {
        let rect = call(canvas, "getBoundingClientRect", [])
        let dpr = call(global_value("Math"), "max", [
          v(1),
          fallback(prop(global_value("window"), "devicePixelRatio"), () => v(1)),
        ])
        let w = call(global_value("Math"), "max", [
          v(320),
          call(global_value("Math"), "floor", [
            v(number(prop(rect, "width")) * number(dpr)),
          ]),
        ])
        let h = call(global_value("Math"), "max", [
          v(260),
          call(global_value("Math"), "floor", [
            v(number(prop(rect, "height")) * number(dpr)),
          ]),
        ])
        if truthy(
            fallback(v(!same(prop(canvas, "width"), w)), () => {
              v(!same(prop(canvas, "height"), h))
            }),
          ) {
          put(canvas, "width", w) |> ignore
          put(canvas, "height", h) |> ignore
        }
        undef()
      }
      fn project(lat : V, lon : V, radius : V, cx : V, cy : V) -> V {
        let lat_r = invoke(rad, [lat])
        let lon_r = invoke(rad, [
          v(number(lon) - number(prop(state, "centerLon"))),
        ])
        let c_lat = invoke(rad, [prop(state, "centerLat")])
        let x = v(
          number(call(global_value("Math"), "cos", [lat_r])) *
          number(call(global_value("Math"), "sin", [lon_r])),
        )
        let y = v(
          number(call(global_value("Math"), "cos", [c_lat])) *
          number(call(global_value("Math"), "sin", [lat_r])) -
          number(call(global_value("Math"), "sin", [c_lat])) *
          number(call(global_value("Math"), "cos", [lat_r])) *
          number(call(global_value("Math"), "cos", [lon_r])),
        )
        let z = combine(
          v(
            number(call(global_value("Math"), "sin", [c_lat])) *
            number(call(global_value("Math"), "sin", [lat_r])),
          ),
          v(
            number(call(global_value("Math"), "cos", [c_lat])) *
            number(call(global_value("Math"), "cos", [lat_r])) *
            number(call(global_value("Math"), "cos", [lon_r])),
          ),
        )
        if truthy(v(number(z) <= -0.04)) {
          return absent
        }
        return obj([
          ("x", combine(cx, v(number(x) * number(radius)))),
          ("y", v(number(cy) - number(y) * number(radius))),
          ("z", z),
        ])
      }
      fn terrain_bounds() -> V {
        let lats = call(prop(overlay, "footprint"), "map", [
          v((point : V) => prop(point, "latitude_deg")),
        ])
        let lons = call(prop(overlay, "footprint"), "map", [
          v((point : V) => prop(point, "longitude_deg")),
        ])
        return obj([
          (
            "south",
            call(
              global_value("Math"),
              "min",
              spread([v(call(global_value("Array"), "from", [lats]))]).cast(),
            ),
          ),
          (
            "north",
            call(
              global_value("Math"),
              "max",
              spread([v(call(global_value("Array"), "from", [lats]))]).cast(),
            ),
          ),
          (
            "west",
            call(
              global_value("Math"),
              "min",
              spread([v(call(global_value("Array"), "from", [lons]))]).cast(),
            ),
          ),
          (
            "east",
            call(
              global_value("Math"),
              "max",
              spread([v(call(global_value("Array"), "from", [lons]))]).cast(),
            ),
          ),
        ])
      }
      fn terrain_cell_center(cell : V, bounds : V) -> V {
        let lat_step = v(
          (number(prop(bounds, "north")) - number(prop(bounds, "south"))) /
          number(terrain_rows),
        )
        let lon_step = v(
          (number(prop(bounds, "east")) - number(prop(bounds, "west"))) /
          number(terrain_cols),
        )
        return obj([
          (
            "latitude_deg",
            v(
              number(prop(bounds, "north")) -
              number(combine(prop(cell, "row"), v(0.5))) * number(lat_step),
            ),
          ),
          (
            "longitude_deg",
            combine(
              prop(bounds, "west"),
              v(number(combine(prop(cell, "col"), v(0.5))) * number(lon_step)),
            ),
          ),
        ])
      }
      fn terrain_color(cell : V) -> V {
        let range = call(global_value("Math"), "max", [
          v(0.001),
          v(
            number(prop(texture_stats, "maxElevation")) -
            number(prop(texture_stats, "minElevation")),
          ),
        ])
        let elevation_t = invoke(clamp, [
          v(
            (
              number(prop(cell, "elevation_m")) -
              number(prop(texture_stats, "minElevation"))
            ) /
            number(range),
          ),
          v(0),
          v(1),
        ])
        let slope_t = invoke(clamp, [
          v(
            number(prop(cell, "slope_grade")) /
            number(
              call(global_value("Math"), "max", [
                v(0.001),
                prop(texture_stats, "maxSlope"),
              ]),
            ),
          ),
          v(0),
          v(1),
        ])
        let rough_t = invoke(clamp, [
          v(
            number(prop(cell, "roughness_m")) /
            number(
              call(global_value("Math"), "max", [
                v(0.001),
                prop(texture_stats, "maxRoughness"),
              ]),
            ),
          ),
          v(0),
          v(1),
        ])
        let base = combine(v(92), v(number(elevation_t) * 92.0))
        let warm = if truthy(v(same(prop(cell, "hazard"), v("blocked")))) {
          combine(v(28), v(number(slope_t) * 54.0))
        } else {
          v(0)
        }
        let green = v(number(base) - number(rough_t) * 22.0)
        let blue = v(number(base) - number(slope_t) * 34.0)
        return v(
          "rgba(" +
          string(call(global_value("Math"), "round", [combine(base, warm)])) +
          ", " +
          string(call(global_value("Math"), "round", [green])) +
          ", " +
          string(call(global_value("Math"), "round", [blue])) +
          ", 0.76)",
        )
      }
      fn draw_source_terrain_texture(radius : V, cx : V, cy : V) -> V {
        if truthy(
            fallback(v(!truthy(prop(terrain_cells, "length"))), () => {
              v(!truthy(prop(prop(overlay, "footprint"), "length")))
            }),
          ) {
          return undef()
        }
        let bounds = terrain_bounds()
        let projected_cells = sequence([])
        for cell in entries(terrain_cells) {
          let center = terrain_cell_center(cell, bounds)
          let p = project(
            prop(center, "latitude_deg"),
            prop(center, "longitude_deg"),
            radius,
            cx,
            cy,
          )
          if truthy(v(!truthy(p))) {
            continue
          }
          call(projected_cells, "push", [obj([("cell", cell), ("p", p)])])
          |> ignore
        }
        call(projected_cells, "sort", [
          v((a : V, b : V) => {
            v(scalar(prop(a, "p"), "z") - scalar(prop(b, "p"), "z"))
          }),
        ])
        |> ignore
        put(
          prop(canvas, "dataset"),
          "projectedTerrainCells",
          prop(projected_cells, "length"),
        )
        |> ignore
        for entry in entries(projected_cells) {
          let size = call(global_value("Math"), "max", [
            v(2.5),
            v(
              number(radius) *
              number(
                if truthy(prop(prop(entry, "cell"), "selected")) {
                  v(0.026)
                } else {
                  v(0.017)
                },
              ) *
              number(invoke(clamp, [prop(state, "zoom"), v(0.8), v(2.4)])),
            ),
          ])
          call(ctx, "beginPath", []) |> ignore
          call(ctx, "arc", [
            prop(prop(entry, "p"), "x"),
            prop(prop(entry, "p"), "y"),
            size,
            v(0),
            v(number(prop(global_value("Math"), "PI")) * 2.0),
          ])
          |> ignore
          let color = terrain_color(prop(entry, "cell"))
          put(ctx, "fillStyle", color) |> ignore
          if truthy(prop(prop(entry, "cell"), "selected")) {
            put(prop(canvas, "dataset"), "selectedTerrainColor", color)
            |> ignore
          }
          call(ctx, "fill", []) |> ignore
          put(
            ctx,
            "strokeStyle",
            if truthy(prop(prop(entry, "cell"), "selected")) {
              v("#2dba89")
            } else {
              v("rgba(255,255,255,.22)")
            },
          )
          |> ignore
          put(
            ctx,
            "lineWidth",
            if truthy(prop(prop(entry, "cell"), "selected")) {
              call(global_value("Math"), "max", [
                v(1.5),
                v(number(radius) * 0.006),
              ])
            } else {
              call(global_value("Math"), "max", [
                v(0.8),
                v(number(radius) * 0.0025),
              ])
            },
          )
          |> ignore
          call(ctx, "stroke", []) |> ignore
        }
        undef()
      }
      fn draw_moon(radius : V, cx : V, cy : V) -> V {
        call(ctx, "clearRect", [
          v(0),
          v(0),
          prop(canvas, "width"),
          prop(canvas, "height"),
        ])
        |> ignore
        let sky = call(ctx, "createLinearGradient", [
          v(0),
          v(0),
          prop(canvas, "width"),
          prop(canvas, "height"),
        ])
        call(sky, "addColorStop", [v(0), v("#05070a")]) |> ignore
        call(sky, "addColorStop", [v(0.62), v("#111821")]) |> ignore
        call(sky, "addColorStop", [v(1), v("#201b16")]) |> ignore
        put(ctx, "fillStyle", sky) |> ignore
        call(ctx, "fillRect", [
          v(0),
          v(0),
          prop(canvas, "width"),
          prop(canvas, "height"),
        ])
        |> ignore
        call(ctx, "save", []) |> ignore
        call(ctx, "beginPath", []) |> ignore
        call(ctx, "arc", [
          cx,
          cy,
          radius,
          v(0),
          v(number(prop(global_value("Math"), "PI")) * 2.0),
        ])
        |> ignore
        call(ctx, "clip", []) |> ignore
        let body = call(ctx, "createRadialGradient", [
          v(number(cx) - number(radius) * 0.3),
          v(number(cy) - number(radius) * 0.35),
          v(number(radius) * 0.05),
          cx,
          cy,
          radius,
        ])
        call(body, "addColorStop", [v(0), v("#f1ede0")]) |> ignore
        call(body, "addColorStop", [v(0.35), v("#b8b7ad")]) |> ignore
        call(body, "addColorStop", [v(0.72), v("#6d716d")]) |> ignore
        call(body, "addColorStop", [v(1), v("#24282b")]) |> ignore
        put(ctx, "fillStyle", body) |> ignore
        call(ctx, "fillRect", [
          v(number(cx) - number(radius)),
          v(number(cy) - number(radius)),
          v(number(radius) * 2.0),
          v(number(radius) * 2.0),
        ])
        |> ignore
        put(ctx, "globalAlpha", v(0.22)) |> ignore
        put(ctx, "strokeStyle", v("#2f3637")) |> ignore
        put(
          ctx,
          "lineWidth",
          call(global_value("Math"), "max", [v(1), v(number(radius) * 0.006)]),
        )
        |> ignore
        for lat = v(-75.0)
            truthy(v(number(lat) <= 75.0))
            lat = combine(lat, v(15)) {
          call(ctx, "beginPath", []) |> ignore
          let mut started = v(false)
          for lon = v(-180.0)
              truthy(v(number(lon) <= 180.0))
              lon = combine(lon, v(4)) {
            let p = project(lat, lon, radius, cx, cy)
            if truthy(v(!truthy(p))) {
              ({
                started = v(false)
                started
              })
              |> ignore
              continue
            }
            if truthy(v(!truthy(started))) {
              call(ctx, "moveTo", [prop(p, "x"), prop(p, "y")]) |> ignore
              ({
                started = v(true)
                started
              })
              |> ignore
            } else {
              call(ctx, "lineTo", [prop(p, "x"), prop(p, "y")]) |> ignore
            }
          }
          call(ctx, "stroke", []) |> ignore
        }
        for lon = v(-180.0)
            truthy(v(number(lon) < 180.0))
            lon = combine(lon, v(30)) {
          call(ctx, "beginPath", []) |> ignore
          let mut started = v(false)
          for lat = v(-86.0)
              truthy(v(number(lat) <= 86.0))
              lat = combine(lat, v(3)) {
            let p = project(lat, lon, radius, cx, cy)
            if truthy(v(!truthy(p))) {
              ({
                started = v(false)
                started
              })
              |> ignore
              continue
            }
            if truthy(v(!truthy(started))) {
              call(ctx, "moveTo", [prop(p, "x"), prop(p, "y")]) |> ignore
              ({
                started = v(true)
                started
              })
              |> ignore
            } else {
              call(ctx, "lineTo", [prop(p, "x"), prop(p, "y")]) |> ignore
            }
          }
          call(ctx, "stroke", []) |> ignore
        }
        put(ctx, "globalAlpha", v(1)) |> ignore
        let craters = sequence([
          sequence([v(-43.0), v(-11.0), v(0.08)]),
          sequence([v(-58.0), v(0), v(0.045)]),
          sequence([v(-67.0), v(32), v(0.055)]),
          sequence([v(-25.0), v(42), v(0.035)]),
          sequence([v(-76.0), v(-48.0), v(0.035)]),
          sequence([v(-35.0), v(-72.0), v(0.04)]),
          sequence([v(12), v(18), v(0.05)]),
          sequence([v(28), v(-24.0), v(0.03)]),
        ])
        for crater in entries(craters) {
          let p = project(
            lookup(crater, v(0)),
            lookup(crater, v(1)),
            radius,
            cx,
            cy,
          )
          if truthy(v(!truthy(p))) {
            continue
          }
          let r = v(
            number(radius) *
            number(lookup(crater, v(2))) *
            number(combine(v(0.45), v(scalar(p, "z") * 0.55))),
          )
          call(ctx, "beginPath", []) |> ignore
          call(ctx, "arc", [
            prop(p, "x"),
            prop(p, "y"),
            r,
            v(0),
            v(number(prop(global_value("Math"), "PI")) * 2.0),
          ])
          |> ignore
          put(ctx, "fillStyle", v("rgba(54,58,56,.28)")) |> ignore
          call(ctx, "fill", []) |> ignore
          put(ctx, "strokeStyle", v("rgba(238,232,210,.28)")) |> ignore
          put(
            ctx,
            "lineWidth",
            call(global_value("Math"), "max", [v(1), v(number(radius) * 0.004)]),
          )
          |> ignore
          call(ctx, "stroke", []) |> ignore
        }
        call(ctx, "restore", []) |> ignore
        put(ctx, "strokeStyle", v("rgba(255,255,255,.22)")) |> ignore
        put(
          ctx,
          "lineWidth",
          call(global_value("Math"), "max", [v(1), v(number(radius) * 0.008)]),
        )
        |> ignore
        call(ctx, "beginPath", []) |> ignore
        call(ctx, "arc", [
          cx,
          cy,
          radius,
          v(0),
          v(number(prop(global_value("Math"), "PI")) * 2.0),
        ])
        |> ignore
        call(ctx, "stroke", []) |> ignore
        undef()
      }
      fn draw_path(
        points : V,
        radius : V,
        cx : V,
        cy : V,
        color : V,
        width : V,
      ) -> V {
        call(ctx, "beginPath", []) |> ignore
        let mut started = v(false)
        for point in entries(points) {
          let p = project(
            prop(point, "latitude_deg"),
            prop(point, "longitude_deg"),
            radius,
            cx,
            cy,
          )
          if truthy(v(!truthy(p))) {
            ({
              started = v(false)
              started
            })
            |> ignore
            continue
          }
          if truthy(v(!truthy(started))) {
            call(ctx, "moveTo", [prop(p, "x"), prop(p, "y")]) |> ignore
            ({
              started = v(true)
              started
            })
            |> ignore
          } else {
            call(ctx, "lineTo", [prop(p, "x"), prop(p, "y")]) |> ignore
          }
        }
        put(ctx, "strokeStyle", color) |> ignore
        put(ctx, "lineWidth", width) |> ignore
        call(ctx, "stroke", []) |> ignore
        undef()
      }
      fn draw_overlay(radius : V, cx : V, cy : V) -> V {
        draw_path(
          sequence(
            spread([
              v(
                call(global_value("Array"), "from", [prop(overlay, "footprint")]),
              ),
              sequence([lookup(prop(overlay, "footprint"), v(0))]),
            ]).cast(),
          ),
          radius,
          cx,
          cy,
          v("rgba(45, 186, 137, .95)"),
          call(global_value("Math"), "max", [v(2), v(number(radius) * 0.011)]),
        )
        |> ignore
        draw_path(
          prop(prop(overlay, "selected_route_trace"), "points"),
          radius,
          cx,
          cy,
          v("rgba(244, 184, 70, .95)"),
          call(global_value("Math"), "max", [v(2), v(number(radius) * 0.012)]),
        )
        |> ignore
        for win in entries(prop(overlay, "corridor_windows")) {
          let p = project(
            prop(win, "latitude_deg"),
            prop(win, "longitude_deg"),
            radius,
            cx,
            cy,
          )
          if truthy(v(!truthy(p))) {
            continue
          }
          let size = if truthy(prop(win, "selected")) {
            v(number(radius) * 0.022)
          } else {
            v(number(radius) * 0.008)
          }
          call(ctx, "beginPath", []) |> ignore
          call(ctx, "arc", [
            prop(p, "x"),
            prop(p, "y"),
            size,
            v(0),
            v(number(prop(global_value("Math"), "PI")) * 2.0),
          ])
          |> ignore
          put(
            ctx,
            "fillStyle",
            if truthy(prop(win, "selected")) {
              v("#f4b846")
            } else {
              v("rgba(202, 93, 75, .72)")
            },
          )
          |> ignore
          call(ctx, "fill", []) |> ignore
        }
        let site = project(
          prop(view, "site_latitude_deg"),
          prop(view, "site_longitude_deg"),
          radius,
          cx,
          cy,
        )
        if truthy(site) {
          call(ctx, "beginPath", []) |> ignore
          call(ctx, "arc", [
            prop(site, "x"),
            prop(site, "y"),
            v(number(radius) * 0.03),
            v(0),
            v(number(prop(global_value("Math"), "PI")) * 2.0),
          ])
          |> ignore
          put(ctx, "strokeStyle", v("#2dba89")) |> ignore
          put(
            ctx,
            "lineWidth",
            call(global_value("Math"), "max", [v(2), v(number(radius) * 0.012)]),
          )
          |> ignore
          call(ctx, "stroke", []) |> ignore
        }
        undef()
      }
      fn render() -> V {
        resize() |> ignore
        let radius = v(
          number(
            call(global_value("Math"), "min", [
              prop(canvas, "width"),
              prop(canvas, "height"),
            ]),
          ) *
          0.39 *
          number(prop(state, "zoom")),
        )
        let cx = v(number(prop(canvas, "width")) * 0.5)
        let cy = v(number(prop(canvas, "height")) * 0.52)
        draw_moon(radius, cx, cy) |> ignore
        draw_source_terrain_texture(radius, cx, cy) |> ignore
        draw_overlay(radius, cx, cy) |> ignore
        undef()
      }
      fn focus_site() -> V {
        put(
          state,
          "centerLat",
          invoke(clamp, [
            combine(prop(view, "site_latitude_deg"), v(1.1)),
            v(-89.0),
            v(89),
          ]),
        )
        |> ignore
        put(state, "centerLon", prop(view, "site_longitude_deg")) |> ignore
        put(state, "zoom", v(2.65)) |> ignore
        render() |> ignore
        undef()
      }
      fn reset() -> V {
        put(state, "centerLat", v(-58.0)) |> ignore
        put(state, "centerLon", prop(view, "site_longitude_deg")) |> ignore
        put(state, "zoom", v(0.94)) |> ignore
        render() |> ignore
        undef()
      }
      call(canvas, "addEventListener", [
        v("pointerdown"),
        v((event : V) => {
          put(state, "dragging", v(true)) |> ignore
          put(state, "lastX", prop(event, "clientX")) |> ignore
          put(state, "lastY", prop(event, "clientY")) |> ignore
          call(canvas, "setPointerCapture", [prop(event, "pointerId")])
          |> ignore
          undef()
        }),
      ])
      |> ignore
      call(canvas, "addEventListener", [
        v("pointermove"),
        v((event : V) => {
          if truthy(v(!truthy(prop(state, "dragging")))) {
            return undef()
          }
          let dx = v(
            number(prop(event, "clientX")) - number(prop(state, "lastX")),
          )
          let dy = v(
            number(prop(event, "clientY")) - number(prop(state, "lastY")),
          )
          put(state, "lastX", prop(event, "clientX")) |> ignore
          put(state, "lastY", prop(event, "clientY")) |> ignore
          put(
            state,
            "centerLon",
            v(
              number(
                combine(
                  v(
                    number(prop(state, "centerLon")) -
                    number(dx) * 0.18 / number(prop(state, "zoom")),
                  ),
                  v(540),
                ),
              ).mod(360.0) -
              180.0,
            ),
          )
          |> ignore
          put(
            state,
            "centerLat",
            invoke(clamp, [
              combine(
                prop(state, "centerLat"),
                v(number(dy) * 0.18 / number(prop(state, "zoom"))),
              ),
              v(-89.0),
              v(89),
            ]),
          )
          |> ignore
          render() |> ignore
          undef()
        }),
      ])
      |> ignore
      call(canvas, "addEventListener", [
        v("pointerup"),
        v((event : V) => {
          put(state, "dragging", v(false)) |> ignore
          call(canvas, "releasePointerCapture", [prop(event, "pointerId")])
          |> ignore
          undef()
        }),
      ])
      |> ignore
      call(canvas, "addEventListener", [
        v("wheel"),
        v((event : V) => {
          call(event, "preventDefault", []) |> ignore
          put(
            state,
            "zoom",
            invoke(clamp, [
              v(
                number(prop(state, "zoom")) *
                number(
                  if truthy(v(number(prop(event, "deltaY")) > 0.0)) {
                    v(0.9)
                  } else {
                    v(1.1)
                  },
                ),
              ),
              v(0.72),
              v(3.2),
            ]),
          )
          |> ignore
          render() |> ignore
          undef()
        }),
        obj([("passive", v(false))]),
      ])
      |> ignore
      call(
        call(global_value("document"), "querySelectorAll", [
          v("[data-moon-action]"),
        ]),
        "forEach",
        [
          v((button : V) => {
            call(button, "addEventListener", [
              v("click"),
              v(() => {
                let action = call(button, "getAttribute", [
                  v("data-moon-action"),
                ])
                if truthy(v(same(action, v("focus")))) {
                  focus_site() |> ignore
                }
                if truthy(v(same(action, v("reset")))) {
                  reset() |> ignore
                }
                if truthy(v(same(action, v("orbit")))) {
                  put(state, "orbit", v(!truthy(prop(state, "orbit"))))
                  |> ignore
                  call(prop(button, "classList"), "toggle", [
                    v("active"),
                    prop(state, "orbit"),
                  ])
                  |> ignore
                }
                undef()
              }),
            ])
            |> ignore
            undef()
          }),
        ],
      )
      |> ignore
      fn tick() -> V {
        if truthy(
            then_value(prop(state, "orbit"), () => {
              v(!truthy(prop(state, "dragging")))
            }),
          ) {
          put(
            state,
            "centerLon",
            v(
              number(
                combine(combine(prop(state, "centerLon"), v(0.08)), v(540)),
              ).mod(360.0) -
              180.0,
            ),
          )
          |> ignore
          render() |> ignore
        }
        invoke(global_value("requestAnimationFrame"), [v(tick)]) |> ignore
        undef()
      }
      call(global_value("window"), "addEventListener", [v("resize"), v(render)])
      |> ignore
      render() |> ignore
      invoke(global_value("requestAnimationFrame"), [v(tick)]) |> ignore
      undef()
    }),
    [],
  )
  |> ignore
  obj([])
}
