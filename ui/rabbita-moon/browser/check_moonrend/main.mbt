///|
using @host {
  type V,
  v,
  prop,
  call,
  invoke,
  global_value,
  obj,
  wait,
  sequence,
  string,
  number,
}

///|
async fn run_browser(browser : V, bindings : V) -> V {
  let page = wait(() => {
    call(browser, "newPage", [
      obj([
        ("viewport", obj([("width", v(840)), ("height", v(550))])),
        ("serviceWorkers", v("block")),
      ]),
    ])
  })
  let errors : Array[String] = []
  call(page, "on", [
    v("pageerror"),
    v((e : V) => errors.push(string(prop(e, "stack")))),
  ])
  |> ignore
  call(page, "on", [
    v("console"),
    v((m : V) => {
      let text = string(call(m, "text", []))
      if string(call(m, "type", [])) == "error" ||
        text.contains("GL_INVALID") ||
        text.contains("WebGL: INVALID") ||
        text.contains("GL_OUT_OF_MEMORY") {
        errors.push(text)
      }
    }),
  ])
  |> ignore
  wait(() => {
    call(page, "route", [
      @host.create("RegExp", [v("^https?:")]),
      v((route : V) => call(route, "abort", [])),
    ])
  })
  |> ignore
  let url = @host.create("URL", [
    v("./moonrend-test.html"),
    @host.get(bindings, "meta.url"),
  ])
  wait(() => call(page, "goto", [prop(url, "href")])) |> ignore
  let output = call(page, "locator", [
    v("output"),
    obj([("hasText", @host.create("RegExp", [v("^(Passed|Failed)")]))]),
  ])
  wait(() => call(output, "waitFor", [obj([("timeout", v(90000))])])) |> ignore
  let result = string(wait(() => call(output, "textContent", [])))
  println(result)
  guard result.has_prefix("Passed") else { fail(result) }
  let canvas = call(page, "locator", [v("canvas")])
  let frames = wait(() => {
    call(canvas, "getAttribute", [v("data-rendered-frames")])
  })
  let calls = wait(() => {
    call(canvas, "getAttribute", [v("data-moonrend-render-calls")])
  })
  let triangles = wait(() => {
    call(canvas, "getAttribute", [v("data-moonrend-render-triangles")])
  })
  println(
    string(frames) +
    " frames, " +
    string(calls) +
    " calls, " +
    string(triangles) +
    " triangles",
  )
  guard string(frames) == "5" && number(triangles) > 40000.0 else {
    fail("Incorrect frame or triangle count")
  }
  let dir = @host.get(global_value("process"), "env.MOONREND_IMAGES")
  if @host.truthy(dir) {
    wait(() => {
      call(page, "screenshot", [
        obj([("path", v(string(dir) + "/moonmoon.png"))]),
      ])
    })
    |> ignore
  }
  guard errors.is_empty() else { fail(errors.join("\n")) }
  @host.undef()
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  let load = invoke(@host.get(bindings, "dependency_0.createRequire"), [
    @host.get(bindings, "meta.url"),
  ])
  let module_path = @host.fallback(
    @host.get(global_value("process"), "env.PLAYWRIGHT_MODULE"),
    () => v("playwright"),
  )
  let chromium = prop(invoke(load, [module_path]), "chromium")
  @host.promise(() => {
    let browser = wait(() => {
      call(chromium, "launch", [
        obj([
          ("channel", v("chrome")),
          (
            "args",
            sequence([
              v("--allow-file-access-from-files"),
              v("--enable-unsafe-swiftshader"),
            ]),
          ),
        ]),
      ])
    })
    let outcome = @host.wrap_async(() => run_browser(browser, bindings))
    wait(() => call(browser, "close", [])) |> ignore
    match outcome {
      Ok(value) => value
      Err(err) => @host.reject(err)
    }
  })
}
