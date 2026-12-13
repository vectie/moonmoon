///|
using @host {
  type V,
  v,
  prop,
  global_value,
  undef,
  call,
  invoke,
  put,
  truthy,
  obj,
  merge,
  wait,
  promise,
}

///|
let api_bindings : V = obj([])

///|
let app : Ref[V] = Ref(undef())

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  promise(() => {
    app.val = call(global_value("document"), "getElementById", [v("app")])
    if truthy(app.val) {
      put(
        app.val,
        "innerHTML",
        v(
          "\n    <main class=\"boot-shell\">\n      <div>\n        <p class=\"eyebrow\">MoonMoon</p>\n        <h1>Loading Rabbita 3D Moon viewer</h1>\n      </div>\n    </main>\n  ",
        ),
      )
      |> ignore
    }
    wait(() => invoke(prop(api_bindings, "load_0"), [])) |> ignore
    obj([])
  })
}
