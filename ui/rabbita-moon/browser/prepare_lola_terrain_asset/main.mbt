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
  number,
  same,
  combine,
  obj,
  merge,
  sequence,
  entries,
  then_value,
  wait,
  promise,
}

///|
let api_bindings : V = obj([])

///|
let k_source : Ref[V] = Ref(undef())

///|
let k_tile : Ref[V] = Ref(undef())

///|
fn fetch_range(url : V, start : V, end : V) -> V {
  promise(() => {
    let response = wait(() => {
      invoke(global_value("fetch"), [
        url,
        obj([
          (
            "headers",
            obj([("Range", v("bytes=" + string(start) + "-" + string(end)))]),
          ),
        ]),
      ])
    })
    if truthy(
        then_value(v(!truthy(prop(response, "ok"))), () => {
          v(!same(prop(response, "status"), v(206)))
        }),
      ) {
      return @host.reject(
        make(global_value("Error"), [
          v(
            "failed to fetch " +
            string(url) +
            ": HTTP " +
            string(prop(response, "status")),
          ),
        ]),
      )
    }
    if truthy(v(!same(prop(response, "status"), v(206)))) {
      return @host.reject(
        make(global_value("Error"), [
          v("server did not honor range request for " + string(url)),
        ]),
      )
    }
    return call(global_value("Buffer"), "from", [
      wait(() => call(response, "arrayBuffer", [])),
    ])
  })
}

///|
fn min_max(values : V) -> V {
  let mut min = global_value("Infinity")
  let mut max = v(-number(global_value("Infinity")))
  for row in entries(values) {
    for value in entries(row) {
      ({
        min = call(global_value("Math"), "min", [min, value])
        min
      })
      |> ignore
      ({
        max = call(global_value("Math"), "max", [max, value])
        max
      })
      |> ignore
    }
  }
  return obj([("min", min), ("max", max)])
}

///|
fn main_value() -> V {
  promise(() => {
    let start_row = @host.checked(() => {
      v(
        number(prop(k_tile.val, "centerRow")) -
        number(
          call(global_value("Math"), "floor", [
            v(number(prop(k_tile.val, "rows")) / 2.0),
          ]),
        ),
      )
    })
    let start_col = @host.checked(() => {
      v(
        number(prop(k_tile.val, "centerCol")) -
        number(
          call(global_value("Math"), "floor", [
            v(number(prop(k_tile.val, "cols")) / 2.0),
          ]),
        ),
      )
    })
    let end_row = v(number(combine(start_row, prop(k_tile.val, "rows"))) - 1.0)
    let start_byte = v(
      number(start_row) * number(prop(k_source.val, "recordBytes")),
    )
    let end_byte = v(
      number(combine(end_row, v(1))) * number(prop(k_source.val, "recordBytes")) -
      1.0,
    )
    let source_block = wait(() => {
      fetch_range(prop(k_source.val, "imageUrl"), start_byte, end_byte)
    })
    let elevations_m = sequence([])
    for row = v(0)
        truthy(v(number(row) < number(prop(k_tile.val, "rows"))))
        row = combine(row, v(1)) {
      let values = sequence([])
      let row_offset = v(
        number(row) * number(prop(k_source.val, "recordBytes")),
      )
      for col = v(0)
          truthy(v(number(col) < number(prop(k_tile.val, "cols"))))
          col = combine(col, v(1)) {
        let offset = combine(
          row_offset,
          v(
            number(combine(start_col, col)) *
            number(prop(k_source.val, "sampleBytes")),
          ),
        )
        @host.checked(() => {
          call(values, "push", [
            invoke(global_value("Number"), [
              call(
                v(number(call(source_block, "readFloatLE", [offset])) * 1000.0),
                "toFixed",
                [v(3)],
              ),
            ]),
          ])
        })
        |> ignore
      }
      @host.checked(() => call(elevations_m, "push", [values])) |> ignore
    }
    let stats = @host.checked(() => min_max(elevations_m))
    let asset = @host.checked(() => {
      obj([
        ("tile_id", prop(k_tile.val, "tileId")),
        (
          "source",
          obj([
            ("product_id", prop(k_source.val, "productId")),
            ("image_url", prop(k_source.val, "imageUrl")),
            ("label_url", prop(k_source.val, "labelUrl")),
            ("instrument", v("LRO LOLA")),
            ("projection", v("polar stereographic")),
            ("source_unit", prop(k_source.val, "unit")),
            ("source_map_scale_m", prop(k_source.val, "mapScaleM")),
          ]),
        ),
        (
          "site",
          obj([
            ("latitude_deg", prop(k_tile.val, "siteLatitudeDeg")),
            ("longitude_deg", prop(k_tile.val, "siteLongitudeDeg")),
            (
              "alignment",
              v("centered on checked first_trusted_square 20 m fixture window"),
            ),
          ]),
        ),
        (
          "grid",
          obj([
            ("rows", prop(k_tile.val, "rows")),
            ("cols", prop(k_tile.val, "cols")),
            ("cell_size_m", prop(k_source.val, "mapScaleM")),
            ("source_start_row", start_row),
            ("source_start_col", start_col),
            ("source_center_row", prop(k_tile.val, "centerRow")),
            ("source_center_col", prop(k_tile.val, "centerCol")),
            (
              "min_elevation_m",
              invoke(global_value("Number"), [
                call(prop(stats, "min"), "toFixed", [v(3)]),
              ]),
            ),
            (
              "max_elevation_m",
              invoke(global_value("Number"), [
                call(prop(stats, "max"), "toFixed", [v(3)]),
              ]),
            ),
            (
              "height_range_m",
              invoke(global_value("Number"), [
                call(
                  v(number(prop(stats, "max")) - number(prop(stats, "min"))),
                  "toFixed",
                  [v(3)],
                ),
              ]),
            ),
          ]),
        ),
        ("elevations_m", elevations_m),
      ])
    })
    wait(() => {
      invoke(prop(prop(api_bindings, "dependency_0"), "mkdir"), [
        invoke(prop(prop(api_bindings, "dependency_1"), "dirname"), [
          prop(k_tile.val, "outputPath"),
        ]),
        obj([("recursive", v(true))]),
      ])
    })
    |> ignore
    wait(() => {
      invoke(prop(prop(api_bindings, "dependency_0"), "writeFile"), [
        v(string(prop(k_tile.val, "outputPath"))),
        v(string(call(global_value("JSON"), "stringify", [asset])) + "\n"),
      ])
    })
    |> ignore
    @host.checked(() => {
      call(global_value("console"), "log", [
        v("wrote " + string(prop(k_tile.val, "outputPath"))),
      ])
    })
    |> ignore
    @host.checked(() => {
      call(global_value("console"), "log", [
        v(
          "height range: " +
          string(prop(prop(asset, "grid"), "height_range_m")) +
          " m",
        ),
      ])
    })
    |> ignore
    undef()
  })
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  promise(() => {
    k_source.val = obj([
      ("productId", v("LDEM_875S_5M")),
      (
        "imageUrl",
        v(
          "https://pds-geosciences.wustl.edu/lro/lro-l-lola-3-rdr-v1/lrolol_1xxx/data/lola_gdr/polar/float_img/ldem_875s_5m_float.img",
        ),
      ),
      (
        "labelUrl",
        v(
          "https://pds-geosciences.wustl.edu/lro/lro-l-lola-3-rdr-v1/lrolol_1xxx/data/lola_gdr/polar/float_img/ldem_875s_5m_float.lbl",
        ),
      ),
      ("rows", v(30336)),
      ("cols", v(30336)),
      ("recordBytes", v(121344)),
      ("sampleBytes", v(4)),
      ("mapScaleM", v(5)),
      ("unit", v("kilometer")),
    ])
    k_tile.val = obj([
      ("tileId", v("first-trusted-square-lola-5m-129")),
      ("siteLatitudeDeg", v(-89.88)),
      ("siteLongitudeDeg", v(0.12)),
      ("rows", v(129)),
      ("cols", v(129)),
      ("centerRow", v(15894)),
      ("centerCol", v(15166)),
      ("outputPath", v("assets/lro_lola/first_trusted_square_lola_5m_129.json")),
    ])
    wait(() => main_value()) |> ignore
    obj([])
  })
}
