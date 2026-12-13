///|
using @host {
  type V,
  v,
  prop,
  global_value,
  undef,
  call,
  invoke,
  make,
  truthy,
  string,
  same,
  obj,
  merge,
  fallback,
  coalesce,
  then_value,
  optional_method,
  throw_value,
}

///|
let api_bindings : V = obj([])

///|
let moonrobo_root : Ref[V] = Ref(undef())

///|
let generated_asset_pack_root : Ref[V] = Ref(undef())

///|
let asset_pack_root : Ref[V] = Ref(undef())

///|
let contract_pack_prefix : Ref[V] = Ref(undef())

///|
fn link_id_for_mesh_path(local_path : V) -> V {
  return coalesce(
    optional_method(
      call(call(local_path, "split", [v("/")]), "pop", []),
      "replace",
      [make(global_value("RegExp"), [v("\\.[^.]+$"), v("")]), v("")],
    ),
    () => v("unknown_link"),
  )
}

///|
fn resolve_mesh(local_path : V) -> V {
  let repository_path = call(
    prop(prop(api_bindings, "dependency_1"), "default"),
    "join",
    [moonrobo_root.val, local_path],
  )
  if truthy(
      invoke(prop(prop(api_bindings, "dependency_0"), "existsSync"), [
        repository_path,
      ]),
    ) {
    return obj([
      ("absolutePath", repository_path),
      ("assetUri", v("moonrobo://" + string(local_path))),
      ("resolvedFrom", v("moonrobo-repository")),
    ])
  }
  if truthy(call(local_path, "startsWith", [contract_pack_prefix.val])) {
    let suffix = call(local_path, "slice", [
      prop(contract_pack_prefix.val, "length"),
    ])
    return obj([
      (
        "absolutePath",
        call(prop(prop(api_bindings, "dependency_1"), "default"), "join", [
          asset_pack_root.val,
          suffix,
        ]),
      ),
      (
        "assetUri",
        v("moonsuite-input://noetix-e1/e1_asm_251028/" + string(suffix)),
      ),
      ("resolvedFrom", v("moonsuite-input-cache")),
    ])
  }
  return obj([
    ("absolutePath", repository_path),
    ("assetUri", v("moonrobo://" + string(local_path))),
    ("resolvedFrom", v("unresolved")),
  ])
}

///|
fn visual_mesh_assets(contract : V) -> V {
  let assets = call(prop(contract, "mesh_paths"), "map", [
    v((local_path : V) => {
      let resolved = resolve_mesh(local_path)
      let format = coalesce(
        optional_method(
          call(call(local_path, "split", [v(".")]), "pop", []),
          "toLowerCase",
          [],
        ),
        () => v(""),
      )
      let exists_value = invoke(
        prop(prop(api_bindings, "dependency_0"), "existsSync"),
        [prop(resolved, "absolutePath")],
      )
      return obj([
        ("link_id", link_id_for_mesh_path(local_path)),
        ("local_path", local_path),
        ("moonrobo_path", prop(resolved, "assetUri")),
        ("format", format),
        (
          "byte_length",
          if truthy(exists_value) {
            prop(
              invoke(prop(prop(api_bindings, "dependency_0"), "statSync"), [
                prop(resolved, "absolutePath"),
              ]),
              "size",
            )
          } else {
            v(0)
          },
        ),
        (
          "source",
          v(string(prop(resolved, "resolvedFrom")) + ":" + string(local_path)),
        ),
        ("resolved_from", prop(resolved, "resolvedFrom")),
        (
          "status",
          if truthy(exists_value) {
            v("moonrobo-" + string(format) + "-mesh-referenced")
          } else {
            v("moonrobo-mesh-missing")
          },
        ),
      ])
    }),
  ])
  if truthy(
      v(
        !truthy(
          call(assets, "some", [
            v((asset : V) => {
              then_value(v(same(prop(asset, "link_id"), v("base_link"))), () => {
                v(same(prop(asset, "format"), v("stl")))
              })
            }),
          ]),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo Noetix contract did not expose base_link STL mesh"),
      ]),
    )
  }
  return assets
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  moonrobo_root.val = invoke(
    prop(prop(api_bindings, "dependency_2"), "fileURLToPath"),
    [
      make(global_value("URL"), [
        v("../../../moonrobo"),
        prop(prop(api_bindings, "meta"), "url"),
      ]),
    ],
  )
  generated_asset_pack_root.val = invoke(
    prop(prop(api_bindings, "dependency_2"), "fileURLToPath"),
    [
      make(global_value("URL"), [
        v("./.generated/e1-asm-assets/e1_asm_251028"),
        prop(prop(api_bindings, "meta"), "url"),
      ]),
    ],
  )
  asset_pack_root.val = fallback(
    prop(prop(global_value("process"), "env"), "MOONROBO_E1_ASSET_ROOT"),
    () => generated_asset_pack_root.val,
  )
  contract_pack_prefix.val = v("examples/noetix-e1/e1_asm_251028/")
  obj([
    ("moonroboRoot", moonrobo_root.val),
    ("visualMeshAssets", v(visual_mesh_assets)),
  ])
}
