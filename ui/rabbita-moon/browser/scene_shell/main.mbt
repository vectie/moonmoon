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
  truthy,
  same,
  obj,
  merge,
  fallback,
  coalesce,
  then_value,
  wait,
  promise,
  wrap_async,
  fallthrough,
}

///|
let api_bindings : V = obj([])

///|
let adapter_module_promise : Ref[V] = Ref(undef())

///|
fn load_adapter_module() -> V {
  ({
    adapter_module_promise.val = coalesce(adapter_module_promise.val, () => {
      invoke(prop(api_bindings, "load_0"), [])
    })
    adapter_module_promise.val
  })
  |> ignore
  return adapter_module_promise.val
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  put(
    global_value("globalThis"),
    "__moonmoonRenderScene3d",
    v((model_json : V) => {
      let view = call(global_value("JSON"), "parse", [model_json])
      let moon = call(global_value("document"), "getElementById", [
        v("moonmoon-globe-3d"),
      ])
      let adapter_preview = call(global_value("document"), "getElementById", [
        v("moonmoon-adapter-preview"),
      ])
      let third_person = call(global_value("document"), "getElementById", [
        v("moonmoon-third-person-3d"),
      ])
      if truthy(
          then_value(moon, () => {
            v(!same(prop(prop(moon, "dataset"), "sceneBooted"), v("true")))
          }),
        ) {
        put(prop(moon, "dataset"), "sceneBooted", v("true")) |> ignore
        invoke(prop(prop(api_bindings, "dependency_0"), "initMoonGlobe"), [
          moon, view,
        ])
        |> ignore
      }
      if truthy(
          fallback(
            fallback(v(!truthy(adapter_preview)), () => v(!truthy(third_person))),
            () => {
              v(
                same(
                  prop(prop(adapter_preview, "dataset"), "runtimeBound"),
                  v("true"),
                ),
              )
            },
          ),
        ) {
        return undef()
      }
      put(prop(adapter_preview, "dataset"), "runtimeBound", v("true")) |> ignore
      let boot_adapter = v(() => {
        promise(() => {
          if truthy(
              fallback(v(!truthy(prop(adapter_preview, "open"))), () => {
                v(
                  same(
                    prop(prop(third_person, "dataset"), "sceneBooted"),
                    v("true"),
                  ),
                )
              }),
            ) {
            return undef()
          }
          @host.checked(() => {
            put(
              prop(third_person, "dataset"),
              "adapterRuntime",
              v("loading-module"),
            )
          })
          |> ignore
          let attempted = wrap_async(() => {
            let adapter = wait(() => load_adapter_module())
            if truthy(v(!truthy(prop(adapter_preview, "open")))) {
              return undef()
            }
            let sample_index = @host.checked(() => {
              invoke(global_value("Number"), [
                fallback(
                  fallback(opt(opt(moon, "dataset"), "lightingSampleIndex"), () => {
                    opt(prop(view, "lighting"), "default_sample_index")
                  }),
                  () => v(0),
                ),
              ])
            })
            wait(() => {
              call(adapter, "mountAdapterPreview", [
                third_person,
                prop(view, "lighting"),
                sample_index,
                fallback(opt(opt(moon, "dataset"), "lightingMode"), () => {
                  v("physical")
                }),
              ])
            })
            |> ignore
            fallthrough
          })
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => {
              let error_value = thrown
              @host.checked(() => {
                put(
                  prop(third_person, "dataset"),
                  "adapterRuntime",
                  v("failed"),
                )
              })
              |> ignore
              @host.checked(() => {
                put(
                  prop(third_person, "dataset"),
                  "sceneError",
                  if truthy(
                      call(
                        prop(global_value("Error"), "prototype"),
                        "isPrototypeOf",
                        [error_value],
                      ),
                    ) {
                    prop(error_value, "message")
                  } else {
                    invoke(global_value("String"), [error_value])
                  },
                )
              })
              |> ignore
            }
          }
          undef()
        })
      })
      call(adapter_preview, "addEventListener", [v("toggle"), boot_adapter])
      |> ignore
      invoke(boot_adapter, []) |> ignore
      undef()
    }),
  )
  |> ignore
  obj([])
}
