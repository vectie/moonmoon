///|
#module("node:module")
extern "js" fn test_dom_loader(path : String) -> @js.Value = "createRequire"

///|
fn test_dom_package_path() -> String {
  let process : @js.Value = @js.globalThis.get_with_string("process")
  let root : String = process.apply_with_string(
    "cwd",
    ([] : FixedArray[@js.Value]),
  )
  root + "/package.json"
}

///|
fn test_dom_snapshot(loader : @js.Value, mount : (String) -> Unit) -> String {
  let harness : @js.Value = loader.apply(["#test-dom"])
  let project = (id : String) => {
    let window : @js.Value = @js.globalThis.get_with_string("window")
    window.set_with_string("queueMicrotask", () => ())
    let doc : @js.Value = @js.globalThis.get_with_string("document")
    let make : @js.Value = doc.get_with_string("createComment")
    let markers : Array[@js.Value] = []
    doc.set_with_string("createComment", (label : String) => {
      let node : @js.Value = make.apply_with_string("call", [
        doc,
        @js.Value::cast_from(label),
      ])
      if label == "[" || label == "]" {
        markers.push(node)
      }
      node
    })
    mount(id)
    for node in markers {
      (
        node.apply_with_string("remove", ([] : FixedArray[@js.Value])) :
        @js.Value)
      |> ignore
    }
  }
  harness.apply_with_string("renderWithDOM", [
    @js.Value::cast_from(project),
    @js.Value::cast_from(false),
  ])
}

///|
fn render_test_dom(root : () -> @rabbita.Val[@rabbita.Html]) -> String {
  test_dom_snapshot(test_dom_loader(test_dom_package_path()), fn(id) {
    @rabbita.new(root).mount(id)
  })
}
