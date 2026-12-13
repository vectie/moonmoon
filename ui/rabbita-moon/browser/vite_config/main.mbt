///|
using @host {type V, v, invoke, call, obj, prop, sequence, merge, absent}

///|
/// The Rabbita plugin rebuilds on every resolution. Only the virtual
/// entry belongs to the plugin. Let Vite handle all the other modules.
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  let define_config = @host.get(bindings, "dependency_0.defineConfig")
  let rabbita = @host.get(bindings, "dependency_1.default")
  let ui = invoke(rabbita, [obj([("mainPkgDir", v("main"))])])
  let resolve = v((receiver : V, source : V, rest : V) => {
    let entry = @host.string(prop(call(source, "split", [v("?"), v(1)]), "0"))
    if entry != "/main.js" && entry != "main.js" {
      return absent
    }
    let args = call(sequence([source]), "concat", [rest])
    call(prop(ui, "resolveId"), "apply", [receiver, args])
  })
  let adapter = invoke(prop(bindings, "methodRest"), [resolve])
  let plugin = merge([obj([]), ui, obj([("resolveId", adapter)])])
  let config = obj([
    ("base", v("./")),
    ("build", obj([("chunkSizeWarningLimit", v(1200))])),
    ("plugins", sequence([plugin])),
  ])
  obj([("default", invoke(define_config, [config]))])
}
