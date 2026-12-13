///|
using @host {
  type V,
  v,
  prop,
  put,
  call,
  global_value,
  obj,
  wait,
  invoke,
  make,
  sequence,
  string,
  number,
}

///|
/// Drive exactly five frames against the real assembly and a synthetic sky.
async fn exercise(canvas : V, bindings : V) -> String {
  let sample = obj([
    ("timestamp_utc", v("2026-12-12T00:00:00Z")),
    ("sun_altitude_deg", v(35)),
    ("sun_azimuth_deg", v(80)),
    ("earth_altitude_deg", v(8)),
    ("earth_azimuth_deg", v(0)),
    ("earth_illuminated_fraction", v(0.74)),
  ])
  let frames = sequence([])
  put(
    global_value("window"),
    "requestAnimationFrame",
    v((callback : V) => call(frames, "push", [callback])),
  )
  |> ignore
  let mount = @host.get(bindings, "dependency_0.mountAdapterPreview")
  wait(() => {
    invoke(mount, [
      canvas,
      obj([("samples", sequence([sample]))]),
      v(0),
      v("physical"),
    ])
  })
  |> ignore
  for i in 0..<5 {
    @host.checked(() => invoke(call(frames, "shift", []), [v(4000 + i * 16)]))
    |> ignore
  }
  let gl = call(canvas, "getContext", [v("webgl2")])
  let width = prop(canvas, "width")
  let height = prop(canvas, "height")
  let rgba = make(global_value("Uint8Array"), [
    v(number(width) * number(height) * 4.0),
  ])
  call(gl, "readPixels", [
    v(0),
    v(0),
    width,
    height,
    prop(gl, "RGBA"),
    prop(gl, "UNSIGNED_BYTE"),
    rgba,
  ])
  |> ignore
  let pixels = make(global_value("Uint32Array"), [prop(rgba, "buffer")])
  let colors = number(prop(make(global_value("Set"), [pixels]), "size")).to_int()
  let error_code = number(call(gl, "getError", [])).to_int()
  let stats = prop(canvas, "dataset")
  guard error_code == 0 &&
    colors >= 100 &&
    @host.scalar(stats, "moonrendRenderCalls") >= 50.0 else {
    fail(
      "WebGL error " +
      error_code.to_string() +
      " with " +
      colors.to_string() +
      " colors and " +
      string(call(global_value("JSON"), "stringify", [stats])),
    )
  }
  let report = @host.checked(() => {
    call(global_value("__moonmoonGaitDiagnostics"), "readViewportDiagnostics", [
      canvas,
    ])
  })
  guard string(prop(report, "adapterAuthority")) ==
    "non-authoritative-mission-gated" &&
    string(prop(report, "walkPipeline")) == "clip-targets-to-rigid-fk" &&
    string(prop(report, "renderer")) == "moonrend-stl-scene-graph" &&
    @host.exists(prop(report, "gaitQualityReport")) else {
    fail("Missing rendered frame diagnostics")
  }
  "Passed " + colors.to_string() + " colors"
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  @host.promise(() => {
    let doc = global_value("document")
    let canvas = call(doc, "querySelector", [v("canvas")])
    let output = call(doc, "querySelector", [v("output")])
    put(
      global_value("window"),
      "onerror",
      v((message : V) => {
        put(output, "textContent", v("Failed " + string(message)))
      }),
    )
    |> ignore
    let result = match @host.wrap_async(() => v(exercise(canvas, bindings))) {
      Ok(value) => string(value)
      Err(e) => "Failed " + string(e)
    }
    put(output, "value", v(result)) |> ignore
    put(doc, "title", v(result))
  })
}
