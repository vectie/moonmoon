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
  spread,
  fallback,
  coalesce,
  then_value,
  default_value,
  optional_method,
  scalar,
  throw_value,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let k_deg : V = v(number(prop(global_value("Math"), "PI")) / 180.0)

///|
let k_lunar_texture_url : Ref[V] = Ref(undef())

///|
fn clamp(value : V, min : V, max : V) -> V {
  return call(global_value("Math"), "max", [
    min,
    call(global_value("Math"), "min", [max, value]),
  ])
}

///|
fn identity() -> V {
  return sequence([
    v(1),
    v(0),
    v(0),
    v(0),
    v(0),
    v(1),
    v(0),
    v(0),
    v(0),
    v(0),
    v(1),
    v(0),
    v(0),
    v(0),
    v(0),
    v(1),
  ])
}

///|
fn multiply(a : V, b : V) -> V {
  let out_value = make(global_value("Array"), [v(16)])
  for col = v(0); truthy(v(number(col) < 4.0)); col = combine(col, v(1)) {
    for row = v(0); truthy(v(number(row) < 4.0)); row = combine(row, v(1)) {
      put(
        out_value,
        string(combine(v(number(col) * 4.0), row)),
        combine(
          combine(
            combine(
              v(
                number(lookup(a, row)) * number(lookup(b, v(number(col) * 4.0))),
              ),
              v(
                number(lookup(a, combine(v(4), row))) *
                number(lookup(b, combine(v(number(col) * 4.0), v(1)))),
              ),
            ),
            v(
              number(lookup(a, combine(v(8), row))) *
              number(lookup(b, combine(v(number(col) * 4.0), v(2)))),
            ),
          ),
          v(
            number(lookup(a, combine(v(12), row))) *
            number(lookup(b, combine(v(number(col) * 4.0), v(3)))),
          ),
        ),
      )
      |> ignore
    }
  }
  return out_value
}

///|
fn translate(matrix : V, x : V, y : V, z : V) -> V {
  let next = identity()
  put(next, string(v(12)), x) |> ignore
  put(next, string(v(13)), y) |> ignore
  put(next, string(v(14)), z) |> ignore
  return multiply(matrix, next)
}

///|
fn rotate_x(matrix : V, angle : V) -> V {
  let c = call(global_value("Math"), "cos", [angle])
  let s = call(global_value("Math"), "sin", [angle])
  return multiply(
    matrix,
    sequence([
      v(1),
      v(0),
      v(0),
      v(0),
      v(0),
      c,
      s,
      v(0),
      v(0),
      v(-number(s)),
      c,
      v(0),
      v(0),
      v(0),
      v(0),
      v(1),
    ]),
  )
}

///|
fn rotate_y(matrix : V, angle : V) -> V {
  let c = call(global_value("Math"), "cos", [angle])
  let s = call(global_value("Math"), "sin", [angle])
  return multiply(
    matrix,
    sequence([
      c,
      v(0),
      v(-number(s)),
      v(0),
      v(0),
      v(1),
      v(0),
      v(0),
      s,
      v(0),
      c,
      v(0),
      v(0),
      v(0),
      v(0),
      v(1),
    ]),
  )
}

///|
fn perspective(fov : V, aspect : V, near : V, far : V) -> V {
  let f = v(
    1.0 / number(call(global_value("Math"), "tan", [v(number(fov) / 2.0)])),
  )
  let nf = v(1.0 / (number(near) - number(far)))
  return sequence([
    v(number(f) / number(aspect)),
    v(0),
    v(0),
    v(0),
    v(0),
    f,
    v(0),
    v(0),
    v(0),
    v(0),
    v(number(combine(far, near)) * number(nf)),
    v(-1.0),
    v(0),
    v(0),
    v(2.0 * number(far) * number(near) * number(nf)),
    v(0),
  ])
}

///|
fn compile_program(
  gl : V,
  vertex_source : V,
  fragment_source : V,
  attributes : V,
  uniforms : V,
) -> V {
  let compile = v((type_value : V, source : V) => {
    let shader = call(gl, "createShader", [type_value])
    call(gl, "shaderSource", [shader, source]) |> ignore
    call(gl, "compileShader", [shader]) |> ignore
    if truthy(
        v(
          !truthy(
            call(gl, "getShaderParameter", [shader, prop(gl, "COMPILE_STATUS")]),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          fallback(call(gl, "getShaderInfoLog", [shader]), () => {
            v("Moon shader compilation failed")
          }),
        ]),
      )
    }
    return shader
  })
  let vertex = invoke(compile, [prop(gl, "VERTEX_SHADER"), vertex_source])
  let fragment = invoke(compile, [prop(gl, "FRAGMENT_SHADER"), fragment_source])
  let program = call(gl, "createProgram", [])
  call(gl, "attachShader", [program, vertex]) |> ignore
  call(gl, "attachShader", [program, fragment]) |> ignore
  call(gl, "linkProgram", [program]) |> ignore
  call(gl, "deleteShader", [vertex]) |> ignore
  call(gl, "deleteShader", [fragment]) |> ignore
  if truthy(
      v(
        !truthy(
          call(gl, "getProgramParameter", [program, prop(gl, "LINK_STATUS")]),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        fallback(call(gl, "getProgramInfoLog", [program]), () => {
          v("Moon shader linking failed")
        }),
      ]),
    )
  }
  return obj([
    ("program", program),
    (
      "attributes",
      call(global_value("Object"), "fromEntries", [
        call(attributes, "map", [
          v((name : V) => {
            sequence([name, call(gl, "getAttribLocation", [program, name])])
          }),
        ]),
      ]),
    ),
    (
      "uniforms",
      call(global_value("Object"), "fromEntries", [
        call(uniforms, "map", [
          v((name : V) => {
            sequence([name, call(gl, "getUniformLocation", [program, name])])
          }),
        ]),
      ]),
    ),
  ])
}

///|
fn create_sphere(arg_0 : V, arg_1 : V) -> V {
  let lat_bands = default_value(arg_0, () => v(44))
  let lon_bands = default_value(arg_1, () => v(88))
  let positions = sequence([])
  let uvs = sequence([])
  let point = v((latitude : V, longitude : V) => {
    let latitude_cos = call(global_value("Math"), "cos", [latitude])
    return sequence([
      v(
        number(latitude_cos) *
        number(call(global_value("Math"), "cos", [longitude])),
      ),
      call(global_value("Math"), "sin", [latitude]),
      v(
        number(latitude_cos) *
        number(call(global_value("Math"), "sin", [longitude])),
      ),
    ])
  })
  let mut push = undef()
  push = v((position : V, u : V, v_value : V) => {
    call(
      positions,
      "push",
      spread([v(call(global_value("Array"), "from", [position]))]).cast(),
    )
    |> ignore
    call(uvs, "push", [u, v_value]) |> ignore
    undef()
  })
  for lat = v(0)
      truthy(v(number(lat) < number(lat_bands)))
      lat = combine(lat, v(1)) {
    let lat0 = combine(
      v(-number(prop(global_value("Math"), "PI")) / 2.0),
      v(
        number(lat) /
        number(lat_bands) *
        number(prop(global_value("Math"), "PI")),
      ),
    )
    let lat1 = combine(
      v(-number(prop(global_value("Math"), "PI")) / 2.0),
      v(
        number(combine(lat, v(1))) /
        number(lat_bands) *
        number(prop(global_value("Math"), "PI")),
      ),
    )
    for lon = v(0)
        truthy(v(number(lon) < number(lon_bands)))
        lon = combine(lon, v(1)) {
      let lon0 = v(
        number(lon) /
        number(lon_bands) *
        number(prop(global_value("Math"), "PI")) *
        2.0,
      )
      let lon1 = v(
        number(combine(lon, v(1))) /
        number(lon_bands) *
        number(prop(global_value("Math"), "PI")) *
        2.0,
      )
      let a = invoke(point, [lat0, lon0])
      let b = invoke(point, [lat1, lon0])
      let c = invoke(point, [lat1, lon1])
      let d = invoke(point, [lat0, lon1])
      let u0 = v(1.0 - number(lon) / number(lon_bands))
      let u1 = v(1.0 - number(combine(lon, v(1))) / number(lon_bands))
      let v0 = v(1.0 - number(lat) / number(lat_bands))
      let v1 = v(1.0 - number(combine(lat, v(1))) / number(lat_bands))
      invoke(push, [a, u0, v0]) |> ignore
      invoke(push, [b, u0, v1]) |> ignore
      invoke(push, [c, u1, v1]) |> ignore
      invoke(push, [a, u0, v0]) |> ignore
      invoke(push, [c, u1, v1]) |> ignore
      invoke(push, [d, u1, v0]) |> ignore
    }
  }
  return obj([
    ("positions", make(global_value("Float32Array"), [positions])),
    ("uvs", make(global_value("Float32Array"), [uvs])),
  ])
}

///|
fn create_buffer(gl : V, values : V) -> V {
  let buffer = call(gl, "createBuffer", [])
  call(gl, "bindBuffer", [prop(gl, "ARRAY_BUFFER"), buffer]) |> ignore
  call(gl, "bufferData", [
    prop(gl, "ARRAY_BUFFER"),
    values,
    prop(gl, "STATIC_DRAW"),
  ])
  |> ignore
  return buffer
}

///|
fn create_texture(gl : V, canvas : V) -> V {
  let texture = call(gl, "createTexture", [])
  call(gl, "bindTexture", [prop(gl, "TEXTURE_2D"), texture]) |> ignore
  call(gl, "texParameteri", [
    prop(gl, "TEXTURE_2D"),
    prop(gl, "TEXTURE_MIN_FILTER"),
    prop(gl, "LINEAR"),
  ])
  |> ignore
  call(gl, "texParameteri", [
    prop(gl, "TEXTURE_2D"),
    prop(gl, "TEXTURE_MAG_FILTER"),
    prop(gl, "LINEAR"),
  ])
  |> ignore
  call(gl, "texParameteri", [
    prop(gl, "TEXTURE_2D"),
    prop(gl, "TEXTURE_WRAP_S"),
    prop(gl, "CLAMP_TO_EDGE"),
  ])
  |> ignore
  call(gl, "texParameteri", [
    prop(gl, "TEXTURE_2D"),
    prop(gl, "TEXTURE_WRAP_T"),
    prop(gl, "CLAMP_TO_EDGE"),
  ])
  |> ignore
  call(gl, "texImage2D", [
    prop(gl, "TEXTURE_2D"),
    v(0),
    prop(gl, "RGBA"),
    v(1),
    v(1),
    v(0),
    prop(gl, "RGBA"),
    prop(gl, "UNSIGNED_BYTE"),
    make(global_value("Uint8Array"), [sequence([v(86), v(84), v(78), v(255)])]),
  ])
  |> ignore
  let image = make(global_value("Image"), [])
  put(
    image,
    "onload",
    v(() => {
      call(gl, "bindTexture", [prop(gl, "TEXTURE_2D"), texture]) |> ignore
      call(gl, "pixelStorei", [prop(gl, "UNPACK_FLIP_Y_WEBGL"), v(true)])
      |> ignore
      call(gl, "texImage2D", [
        prop(gl, "TEXTURE_2D"),
        v(0),
        prop(gl, "RGBA"),
        prop(gl, "RGBA"),
        prop(gl, "UNSIGNED_BYTE"),
        image,
      ])
      |> ignore
      put(
        prop(canvas, "dataset"),
        "textureStatus",
        v("lunar-global-texture-loaded"),
      )
      |> ignore
      undef()
    }),
  )
  |> ignore
  put(
    image,
    "onerror",
    v(() => {
      put(
        prop(canvas, "dataset"),
        "textureStatus",
        v("lunar-global-texture-unavailable"),
      )
      |> ignore
      undef()
    }),
  )
  |> ignore
  put(image, "src", k_lunar_texture_url.val) |> ignore
  put(
    prop(canvas, "dataset"),
    "textureStatus",
    v("lunar-global-texture-loading"),
  )
  |> ignore
  return texture
}

///|
fn resize(canvas : V, gl : V) -> V {
  let ratio = call(global_value("Math"), "min", [
    v(2),
    fallback(prop(global_value("window"), "devicePixelRatio"), () => v(1)),
  ])
  let rect = call(canvas, "getBoundingClientRect", [])
  let width = call(global_value("Math"), "max", [
    v(320),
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
  call(gl, "viewport", [
    v(0),
    v(0),
    prop(canvas, "width"),
    prop(canvas, "height"),
  ])
  |> ignore
  undef()
}

///|
fn init_moon_globe(canvas : V, view : V) -> V {
  let gl = call(canvas, "getContext", [
    v("webgl"),
    obj([("antialias", v(true))]),
  ])
  if truthy(v(!truthy(gl))) {
    put(prop(canvas, "dataset"), "sceneStatus", v("webgl-unavailable"))
    |> ignore
    return undef()
  }
  let moon_program = compile_program(
    gl,
    v(
      "\n    attribute vec3 a_position;\n    attribute vec2 a_uv;\n    uniform mat4 u_mvp;\n    varying vec2 v_uv;\n    varying vec3 v_normal;\n    void main() {\n      gl_Position = u_mvp * vec4(a_position, 1.0);\n      v_uv = a_uv;\n      v_normal = normalize(a_position);\n    }\n  ",
    ),
    v(
      "\n    precision mediump float;\n    uniform sampler2D u_texture;\n    uniform vec3 u_sun_direction;\n    uniform float u_ambient_light;\n    varying vec2 v_uv;\n    varying vec3 v_normal;\n    void main() {\n      vec3 tex = texture2D(u_texture, v_uv).rgb;\n      float daylight = max(dot(normalize(v_normal), normalize(u_sun_direction)), 0.0);\n      float shade = u_ambient_light + daylight * (1.0 - u_ambient_light);\n      gl_FragColor = vec4(tex * shade, 1.0);\n    }\n  ",
    ),
    sequence([v("a_position"), v("a_uv")]),
    sequence([
      v("u_mvp"),
      v("u_texture"),
      v("u_sun_direction"),
      v("u_ambient_light"),
    ]),
  )
  let point_program = compile_program(
    gl,
    v(
      "\n    attribute vec3 a_position;\n    uniform mat4 u_mvp;\n    void main() {\n      gl_Position = u_mvp * vec4(a_position, 1.0);\n      gl_PointSize = 7.0;\n    }\n  ",
    ),
    v(
      "\n    precision mediump float;\n    void main() { gl_FragColor = vec4(0.94, 0.76, 0.25, 1.0); }\n  ",
    ),
    sequence([v("a_position")]),
    sequence([v("u_mvp")]),
  )
  let sphere = create_sphere(undef(), undef())
  let position_buffer = create_buffer(gl, prop(sphere, "positions"))
  let uv_buffer = create_buffer(gl, prop(sphere, "uvs"))
  let site_lat = v(
    number(
      invoke(global_value("Number"), [
        fallback(prop(view, "site_latitude_deg"), () => v(-89.88)),
      ]),
    ) *
    number(k_deg),
  )
  let site_lon = v(
    number(
      invoke(global_value("Number"), [
        fallback(prop(view, "site_longitude_deg"), () => v(0.12)),
      ]),
    ) *
    number(k_deg),
  )
  let site_radius = v(1.025)
  let site_position = make(global_value("Float32Array"), [
    sequence([
      v(
        number(site_radius) *
        number(call(global_value("Math"), "cos", [site_lat])) *
        number(call(global_value("Math"), "cos", [site_lon])),
      ),
      v(
        number(site_radius) *
        number(call(global_value("Math"), "sin", [site_lat])),
      ),
      v(
        number(site_radius) *
        number(call(global_value("Math"), "cos", [site_lat])) *
        number(call(global_value("Math"), "sin", [site_lon])),
      ),
    ]),
  ])
  let site_buffer = create_buffer(gl, site_position)
  let texture = create_texture(gl, canvas)
  let terrain_switch = call(global_value("document"), "getElementById", [
    v("moon-terrain-switch"),
  ])
  let focus_button = call(global_value("document"), "getElementById", [
    v("moon-focus-site"),
  ])
  let reset_button = call(global_value("document"), "getElementById", [
    v("moon-reset-view"),
  ])
  let orbit_button = call(global_value("document"), "getElementById", [
    v("moon-toggle-orbit"),
  ])
  let lighting_input = call(global_value("document"), "getElementById", [
    v("moon-lighting-time-index"),
  ])
  let lighting_mode_button = call(global_value("document"), "getElementById", [
    v("moon-lighting-mode"),
  ])
  let lighting = fallback(prop(view, "lighting"), () => obj([]))
  let lighting_samples = fallback(prop(lighting, "samples"), () => sequence([]))
  let stored_lighting_index = invoke(
    prop(prop(api_bindings, "dependency_1"), "readSessionState"),
    [v("moonmoon.lightingSampleIndex")],
  )
  let mut lighting_sample_index = clamp(
    invoke(global_value("Number"), [
      coalesce(
        coalesce(stored_lighting_index, () => {
          prop(lighting, "default_sample_index")
        }),
        () => v(0),
      ),
    ]),
    v(0),
    call(global_value("Math"), "max", [
      v(0),
      v(scalar(lighting_samples, "length") - 1.0),
    ]),
  )
  let mut readable_lighting = v(
    same(
      invoke(prop(prop(api_bindings, "dependency_1"), "readSessionState"), [
        v("moonmoon.lightingMode"),
      ]),
      v("readable"),
    ),
  )
  let mut sun_direction = sequence([v(1), v(0), v(0)])
  let default_view = obj([
    ("yaw", v(0.35)),
    ("pitch", v(-0.92)),
    ("distance", v(4.05)),
  ])
  let group_8309 = default_view
  let mut yaw = prop(group_8309, "yaw")
  let mut pitch = prop(group_8309, "pitch")
  let mut distance = prop(group_8309, "distance")
  let mut orbit = v(
    !same(
      opt(
        optional_method(global_value("window"), "matchMedia", [
          v("(prefers-reduced-motion: reduce)"),
        ]),
        "matches",
      ),
      v(true),
    ),
  )
  let mut dragging = v(false)
  let mut last_x = v(0)
  let mut last_y = v(0)
  let update_orbit_button = v(() => {
    if truthy(v(!truthy(orbit_button))) {
      return undef()
    }
    let label = if truthy(orbit) { v("Pause orbit") } else { v("Resume orbit") }
    call(orbit_button, "setAttribute", [v("aria-label"), label]) |> ignore
    call(orbit_button, "setAttribute", [
      v("aria-pressed"),
      invoke(global_value("String"), [orbit]),
    ])
    |> ignore
    let tooltip = call(orbit_button, "querySelector", [v(".control-tooltip")])
    if truthy(tooltip) {
      put(tooltip, "textContent", label) |> ignore
    }
    undef()
  })
  let focus_site = v(() => {
    if truthy(terrain_switch) {
      put(terrain_switch, "checked", v(true)) |> ignore
      invoke(prop(prop(api_bindings, "dependency_1"), "writeSessionState"), [
        v("moonmoon.terrainView"),
        v("terrain"),
      ])
      |> ignore
    }
    undef()
  })
  let reset_view = v(() => {
    if truthy(terrain_switch) {
      put(terrain_switch, "checked", v(false)) |> ignore
      invoke(prop(prop(api_bindings, "dependency_1"), "writeSessionState"), [
        v("moonmoon.terrainView"),
        v("moon"),
      ])
      |> ignore
    }
    ({
      let assigned = default_view
      ({
        yaw = prop(assigned, "yaw")
        yaw
      })
      |> ignore
      ({
        pitch = prop(assigned, "pitch")
        pitch
      })
      |> ignore
      ({
        distance = prop(assigned, "distance")
        distance
      })
      |> ignore
      assigned
    })
    |> ignore
    undef()
  })
  let toggle_orbit = v(() => {
    ({
      orbit = v(!truthy(orbit))
      orbit
    })
    |> ignore
    invoke(update_orbit_button, []) |> ignore
    undef()
  })
  let update_lighting = v(() => {
    let sample = lookup(lighting_samples, lighting_sample_index)
    if truthy(v(!truthy(sample))) {
      return undef()
    }
    ({
      sun_direction = sequence([
        prop(sample, "sun_body_x"),
        prop(sample, "sun_body_z"),
        prop(sample, "sun_body_y"),
      ])
      sun_direction
    })
    |> ignore
    let set_text = v((id : V, value : V) => {
      let element = call(global_value("document"), "getElementById", [id])
      if truthy(element) {
        put(element, "textContent", value) |> ignore
      }
      undef()
    })
    invoke(set_text, [v("moon-lighting-time"), prop(sample, "timestamp_utc")])
    |> ignore
    invoke(set_text, [
      v("moon-lighting-altitude"),
      v(
        string(
          call(
            invoke(global_value("Number"), [prop(sample, "sun_altitude_deg")]),
            "toFixed",
            [v(3)],
          ),
        ) +
        " deg",
      ),
    ])
    |> ignore
    invoke(set_text, [
      v("moon-lighting-azimuth"),
      v(
        string(
          call(
            invoke(global_value("Number"), [prop(sample, "sun_azimuth_deg")]),
            "toFixed",
            [v(1)],
          ),
        ) +
        " deg",
      ),
    ])
    |> ignore
    invoke(set_text, [
      v("moon-earth-phase"),
      v(
        string(
          call(global_value("Math"), "round", [
            v(
              number(
                invoke(global_value("Number"), [
                  prop(sample, "earth_illuminated_fraction"),
                ]),
              ) *
              100.0,
            ),
          ]),
        ) +
        "%",
      ),
    ])
    |> ignore
    optional_method(lighting_input, "setAttribute", [
      v("aria-valuetext"),
      prop(sample, "timestamp_utc"),
    ])
    |> ignore
    if truthy(lighting_input) {
      put(
        lighting_input,
        "value",
        invoke(global_value("String"), [lighting_sample_index]),
      )
      |> ignore
    }
    invoke(prop(prop(api_bindings, "dependency_1"), "writeSessionState"), [
      v("moonmoon.lightingSampleIndex"),
      invoke(global_value("String"), [lighting_sample_index]),
    ])
    |> ignore
    put(
      prop(canvas, "dataset"),
      "lightingTimestamp",
      prop(sample, "timestamp_utc"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "sunBodyFixed",
      call(global_value("JSON"), "stringify", [
        sequence([
          prop(sample, "sun_body_x"),
          prop(sample, "sun_body_y"),
          prop(sample, "sun_body_z"),
        ]),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthBodyFixed",
      call(global_value("JSON"), "stringify", [
        sequence([
          prop(sample, "earth_body_x"),
          prop(sample, "earth_body_y"),
          prop(sample, "earth_body_z"),
        ]),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "sunAltitudeDeg",
      invoke(global_value("String"), [prop(sample, "sun_altitude_deg")]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "sunAzimuthDeg",
      invoke(global_value("String"), [prop(sample, "sun_azimuth_deg")]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthAltitudeDeg",
      invoke(global_value("String"), [prop(sample, "earth_altitude_deg")]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthAzimuthDeg",
      invoke(global_value("String"), [prop(sample, "earth_azimuth_deg")]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthIlluminatedFraction",
      invoke(global_value("String"), [
        prop(sample, "earth_illuminated_fraction"),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "lightingSampleIndex",
      invoke(global_value("String"), [lighting_sample_index]),
    )
    |> ignore
    call(global_value("window"), "dispatchEvent", [
      make(global_value("CustomEvent"), [
        v("moonmoon:lighting-sample-change"),
        obj([
          (
            "detail",
            obj([("sampleIndex", lighting_sample_index), ("sample", sample)]),
          ),
        ]),
      ]),
    ])
    |> ignore
    undef()
  })
  let change_lighting_time = v((event : V) => {
    ({
      lighting_sample_index = clamp(
        invoke(global_value("Number"), [
          prop(prop(event, "currentTarget"), "value"),
        ]),
        v(0),
        call(global_value("Math"), "max", [
          v(0),
          v(scalar(lighting_samples, "length") - 1.0),
        ]),
      )
      lighting_sample_index
    })
    |> ignore
    put(
      prop(event, "currentTarget"),
      "value",
      invoke(global_value("String"), [lighting_sample_index]),
    )
    |> ignore
    invoke(update_lighting, []) |> ignore
    undef()
  })
  let set_lighting_from_pointer = v((event : V) => {
    if truthy(
        fallback(v(!truthy(lighting_input)), () => {
          v(scalar(lighting_samples, "length") < 2.0)
        }),
      ) {
      return undef()
    }
    let bounds = call(lighting_input, "getBoundingClientRect", [])
    let ratio = clamp(
      v(
        (number(prop(event, "clientX")) - number(prop(bounds, "left"))) /
        number(call(global_value("Math"), "max", [v(1), prop(bounds, "width")])),
      ),
      v(0),
      v(1),
    )
    put(
      lighting_input,
      "value",
      invoke(global_value("String"), [
        call(global_value("Math"), "round", [
          v(number(ratio) * (scalar(lighting_samples, "length") - 1.0)),
        ]),
      ]),
    )
    |> ignore
    invoke(change_lighting_time, [obj([("currentTarget", lighting_input)])])
    |> ignore
    undef()
  })
  let step_lighting_from_keyboard = v((event : V) => {
    if truthy(v(!truthy(lighting_input))) {
      return undef()
    }
    let delta = if truthy(
        fallback(v(same(prop(event, "key"), v("ArrowLeft"))), () => {
          v(same(prop(event, "key"), v("ArrowDown")))
        }),
      ) {
      v(-1.0)
    } else if truthy(
        fallback(v(same(prop(event, "key"), v("ArrowRight"))), () => {
          v(same(prop(event, "key"), v("ArrowUp")))
        }),
      ) {
      v(1)
    } else {
      v(0)
    }
    if truthy(v(same(delta, v(0)))) {
      return undef()
    }
    call(event, "preventDefault", []) |> ignore
    put(
      lighting_input,
      "value",
      invoke(global_value("String"), [
        clamp(
          combine(
            invoke(global_value("Number"), [prop(lighting_input, "value")]),
            delta,
          ),
          v(0),
          call(global_value("Math"), "max", [
            v(0),
            v(scalar(lighting_samples, "length") - 1.0),
          ]),
        ),
      ]),
    )
    |> ignore
    invoke(change_lighting_time, [obj([("currentTarget", lighting_input)])])
    |> ignore
    undef()
  })
  let toggle_lighting_mode = v(() => {
    ({
      readable_lighting = v(!truthy(readable_lighting))
      readable_lighting
    })
    |> ignore
    put(
      lighting_mode_button,
      "textContent",
      if truthy(readable_lighting) {
        v("Readable")
      } else {
        v("Physical")
      },
    )
    |> ignore
    call(lighting_mode_button, "setAttribute", [
      v("aria-pressed"),
      invoke(global_value("String"), [readable_lighting]),
    ])
    |> ignore
    put(
      prop(canvas, "dataset"),
      "lightingMode",
      if truthy(readable_lighting) {
        v("readable")
      } else {
        v("physical")
      },
    )
    |> ignore
    invoke(prop(prop(api_bindings, "dependency_1"), "writeSessionState"), [
      v("moonmoon.lightingMode"),
      prop(prop(canvas, "dataset"), "lightingMode"),
    ])
    |> ignore
    call(global_value("window"), "dispatchEvent", [
      make(global_value("CustomEvent"), [
        v("moonmoon:lighting-mode-change"),
        obj([
          (
            "detail",
            obj([("mode", prop(prop(canvas, "dataset"), "lightingMode"))]),
          ),
        ]),
      ]),
    ])
    |> ignore
    undef()
  })
  let change_terrain_view = v(() => {
    if truthy(v(!truthy(terrain_switch))) {
      return undef()
    }
    invoke(prop(prop(api_bindings, "dependency_1"), "writeSessionState"), [
      v("moonmoon.terrainView"),
      if truthy(prop(terrain_switch, "checked")) {
        v("terrain")
      } else {
        v("moon")
      },
    ])
    |> ignore
    undef()
  })
  optional_method(focus_button, "addEventListener", [v("click"), focus_site])
  |> ignore
  optional_method(reset_button, "addEventListener", [v("click"), reset_view])
  |> ignore
  optional_method(orbit_button, "addEventListener", [v("click"), toggle_orbit])
  |> ignore
  optional_method(lighting_input, "addEventListener", [
    v("input"),
    change_lighting_time,
  ])
  |> ignore
  optional_method(lighting_input, "addEventListener", [
    v("pointerdown"),
    set_lighting_from_pointer,
  ])
  |> ignore
  optional_method(lighting_input, "addEventListener", [
    v("keydown"),
    step_lighting_from_keyboard,
  ])
  |> ignore
  optional_method(lighting_mode_button, "addEventListener", [
    v("click"),
    toggle_lighting_mode,
  ])
  |> ignore
  if truthy(terrain_switch) {
    put(
      terrain_switch,
      "checked",
      v(
        same(
          invoke(prop(prop(api_bindings, "dependency_1"), "readSessionState"), [
            v("moonmoon.terrainView"),
          ]),
          v("terrain"),
        ),
      ),
    )
    |> ignore
    call(terrain_switch, "addEventListener", [v("change"), change_terrain_view])
    |> ignore
  }
  if truthy(then_value(lighting_mode_button, () => readable_lighting)) {
    put(lighting_mode_button, "textContent", v("Readable")) |> ignore
    call(lighting_mode_button, "setAttribute", [v("aria-pressed"), v("true")])
    |> ignore
  }
  invoke(update_orbit_button, []) |> ignore
  put(
    prop(canvas, "dataset"),
    "lightingModel",
    fallback(prop(lighting, "method_id"), () => v("unavailable")),
  )
  |> ignore
  put(
    prop(canvas, "dataset"),
    "lightingFrame",
    fallback(prop(lighting, "frame_id"), () => v("unavailable")),
  )
  |> ignore
  put(
    prop(canvas, "dataset"),
    "lightingSource",
    fallback(prop(lighting, "source_path"), () => v("unavailable")),
  )
  |> ignore
  put(
    prop(canvas, "dataset"),
    "lightingOrientationSource",
    fallback(prop(lighting, "orientation_source_path"), () => v("unavailable")),
  )
  |> ignore
  put(
    prop(canvas, "dataset"),
    "lightingMode",
    if truthy(readable_lighting) {
      v("readable")
    } else {
      v("physical")
    },
  )
  |> ignore
  invoke(update_lighting, []) |> ignore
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
      ({
        last_y = prop(event, "clientY")
        last_y
      })
      |> ignore
      call(canvas, "setPointerCapture", [prop(event, "pointerId")]) |> ignore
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
          v((number(prop(event, "clientX")) - number(last_x)) * 0.008),
        )
        yaw
      })
      |> ignore
      ({
        pitch = clamp(
          combine(
            pitch,
            v((number(prop(event, "clientY")) - number(last_y)) * 0.006),
          ),
          v(-1.45),
          v(1.45),
        )
        pitch
      })
      |> ignore
      ({
        last_x = prop(event, "clientX")
        last_x
      })
      |> ignore
      ({
        last_y = prop(event, "clientY")
        last_y
      })
      |> ignore
      undef()
    }),
  )
  |> ignore
  put(
    canvas,
    "onpointerup",
    v((event : V) => {
      ({
        dragging = v(false)
        dragging
      })
      |> ignore
      if truthy(call(canvas, "hasPointerCapture", [prop(event, "pointerId")])) {
        call(canvas, "releasePointerCapture", [prop(event, "pointerId")])
        |> ignore
      }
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
  put(
    canvas,
    "onwheel",
    v((event : V) => {
      call(event, "preventDefault", []) |> ignore
      ({
        distance = clamp(
          combine(distance, v(number(prop(event, "deltaY")) * 0.003)),
          v(2.45),
          v(6.2),
        )
        distance
      })
      |> ignore
      undef()
    }),
  )
  |> ignore
  let bind_attribute = v((location : V, buffer : V, size : V) => {
    call(gl, "bindBuffer", [prop(gl, "ARRAY_BUFFER"), buffer]) |> ignore
    call(gl, "enableVertexAttribArray", [location]) |> ignore
    call(gl, "vertexAttribPointer", [
      location,
      size,
      prop(gl, "FLOAT"),
      v(false),
      v(0),
      v(0),
    ])
    |> ignore
    undef()
  })
  invoke(prop(prop(api_bindings, "dependency_0"), "startCanvasRenderLoop"), [
    canvas,
    v(() => {
      resize(canvas, gl) |> ignore
      call(gl, "clearColor", [v(0.02), v(0.026), v(0.024), v(1)]) |> ignore
      call(gl, "clear", [
        v(
          number(prop(gl, "COLOR_BUFFER_BIT")).to_int() |
          number(prop(gl, "DEPTH_BUFFER_BIT")).to_int(),
        ),
      ])
      |> ignore
      call(gl, "enable", [prop(gl, "DEPTH_TEST")]) |> ignore
      let mut model = identity()
      ({
        model = rotate_x(model, pitch)
        model
      })
      |> ignore
      ({
        model = rotate_y(model, yaw)
        model
      })
      |> ignore
      let view_matrix = translate(identity(), v(0), v(0), v(-number(distance)))
      let mvp = multiply(
        perspective(
          v(44.0 * number(k_deg)),
          v(
            number(prop(canvas, "width")) /
            number(
              call(global_value("Math"), "max", [v(1), prop(canvas, "height")]),
            ),
          ),
          v(0.1),
          v(20),
        ),
        multiply(view_matrix, model),
      )
      call(gl, "useProgram", [prop(moon_program, "program")]) |> ignore
      call(gl, "uniformMatrix4fv", [
        prop(prop(moon_program, "uniforms"), "u_mvp"),
        v(false),
        make(global_value("Float32Array"), [mvp]),
      ])
      |> ignore
      call(gl, "activeTexture", [prop(gl, "TEXTURE0")]) |> ignore
      call(gl, "bindTexture", [prop(gl, "TEXTURE_2D"), texture]) |> ignore
      call(gl, "uniform1i", [
        prop(prop(moon_program, "uniforms"), "u_texture"),
        v(0),
      ])
      |> ignore
      call(gl, "uniform3f", [
        prop(prop(moon_program, "uniforms"), "u_sun_direction"),
        lookup(sun_direction, v(0)),
        lookup(sun_direction, v(1)),
        lookup(sun_direction, v(2)),
      ])
      |> ignore
      call(gl, "uniform1f", [
        prop(prop(moon_program, "uniforms"), "u_ambient_light"),
        if truthy(readable_lighting) {
          v(0.28)
        } else {
          v(0.035)
        },
      ])
      |> ignore
      invoke(bind_attribute, [
        prop(prop(moon_program, "attributes"), "a_position"),
        position_buffer,
        v(3),
      ])
      |> ignore
      invoke(bind_attribute, [
        prop(prop(moon_program, "attributes"), "a_uv"),
        uv_buffer,
        v(2),
      ])
      |> ignore
      call(gl, "drawArrays", [
        prop(gl, "TRIANGLES"),
        v(0),
        v(scalar(prop(sphere, "positions"), "length") / 3.0),
      ])
      |> ignore
      call(gl, "useProgram", [prop(point_program, "program")]) |> ignore
      call(gl, "uniformMatrix4fv", [
        prop(prop(point_program, "uniforms"), "u_mvp"),
        v(false),
        make(global_value("Float32Array"), [mvp]),
      ])
      |> ignore
      invoke(bind_attribute, [
        prop(prop(point_program, "attributes"), "a_position"),
        site_buffer,
        v(3),
      ])
      |> ignore
      call(gl, "drawArrays", [prop(gl, "POINTS"), v(0), v(1)]) |> ignore
      put(
        prop(canvas, "dataset"),
        "sceneStatus",
        v("moon-globe-webgl-rendered"),
      )
      |> ignore
      put(
        prop(canvas, "dataset"),
        "renderedFrames",
        invoke(global_value("String"), [
          combine(
            invoke(global_value("Number"), [
              fallback(prop(prop(canvas, "dataset"), "renderedFrames"), () => {
                v(0)
              }),
            ]),
            v(1),
          ),
        ]),
      )
      |> ignore
      if truthy(then_value(v(!truthy(dragging)), () => orbit)) {
        ({
          yaw = combine(yaw, v(0.0015))
          yaw
        })
        |> ignore
      }
      undef()
    }),
    v(() => {
      optional_method(focus_button, "removeEventListener", [
        v("click"),
        focus_site,
      ])
      |> ignore
      optional_method(reset_button, "removeEventListener", [
        v("click"),
        reset_view,
      ])
      |> ignore
      optional_method(orbit_button, "removeEventListener", [
        v("click"),
        toggle_orbit,
      ])
      |> ignore
      optional_method(lighting_input, "removeEventListener", [
        v("input"),
        change_lighting_time,
      ])
      |> ignore
      optional_method(lighting_input, "removeEventListener", [
        v("pointerdown"),
        set_lighting_from_pointer,
      ])
      |> ignore
      optional_method(lighting_input, "removeEventListener", [
        v("keydown"),
        step_lighting_from_keyboard,
      ])
      |> ignore
      optional_method(lighting_mode_button, "removeEventListener", [
        v("click"),
        toggle_lighting_mode,
      ])
      |> ignore
      optional_method(terrain_switch, "removeEventListener", [
        v("change"),
        change_terrain_view,
      ])
      |> ignore
      put(canvas, "onpointerdown", absent) |> ignore
      put(canvas, "onpointermove", absent) |> ignore
      put(canvas, "onpointerup", absent) |> ignore
      put(canvas, "onpointercancel", absent) |> ignore
      put(canvas, "onwheel", absent) |> ignore
      call(gl, "deleteBuffer", [position_buffer]) |> ignore
      call(gl, "deleteBuffer", [uv_buffer]) |> ignore
      call(gl, "deleteBuffer", [site_buffer]) |> ignore
      call(gl, "deleteTexture", [texture]) |> ignore
      call(gl, "deleteProgram", [prop(moon_program, "program")]) |> ignore
      call(gl, "deleteProgram", [prop(point_program, "program")]) |> ignore
      undef()
    }),
  ])
  |> ignore
  undef()
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  k_lunar_texture_url.val = prop(prop(api_bindings, "texture"), "href")
  obj([("initMoonGlobe", v(init_moon_globe))])
}
