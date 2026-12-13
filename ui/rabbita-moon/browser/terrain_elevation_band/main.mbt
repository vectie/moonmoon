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
  sequence,
  entries,
  fallback,
  then_value,
  default_value,
  scalar,
  throw_value,
  wrap_exception,
  fallthrough,
  absent,
}

///|
let elevation_band_state : V = v(() => {
  obj([("minimum", v("")), ("maximum", v(""))])
})

///|
fn elevation_band(bundle : V, state : V) -> V {
  let bound = v((value : V) => {
    if truthy(
        v(
          same(call(invoke(global_value("String"), [value]), "trim", []), v("")),
        ),
      ) {
      return absent
    }
    let number_value = invoke(global_value("Number"), [value])
    if truthy(
        v(!truthy(call(global_value("Number"), "isFinite", [number_value]))),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v("Use finite elevations in metres or leave a bound empty."),
        ]),
      )
    }
    return number_value
  })
  let minimum = invoke(bound, [prop(state, "minimum")])
  let maximum = invoke(bound, [prop(state, "maximum")])
  if truthy(
      then_value(
        then_value(v(!same(minimum, absent)), () => v(!same(maximum, absent))),
        () => v(number(minimum) > number(maximum)),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("Minimum elevation must not exceed maximum."),
      ]),
    )
  }
  let indices = sequence([])
  let unknown = sequence([])
  call(prop(bundle, "samples"), "forEach", [
    v((cell : V, index : V) => {
      if truthy(v(same(prop(cell, "elevation_m"), absent))) {
        call(unknown, "push", [index]) |> ignore
      } else if truthy(
          then_value(
            fallback(v(same(minimum, absent)), () => {
              v(number(prop(cell, "elevation_m")) >= number(minimum))
            }),
            () => {
              fallback(v(same(maximum, absent)), () => {
                v(number(prop(cell, "elevation_m")) <= number(maximum))
              })
            },
          ),
        ) {
        call(indices, "push", [index]) |> ignore
      }
      undef()
    }),
  ])
  |> ignore
  return obj([
    ("minimum", minimum),
    ("maximum", maximum),
    ("indices", indices),
    ("unknown", unknown),
  ])
}

///|
fn render_elevation_band(arg_0 : V) -> V {
  let group_1075 = arg_0
  let document = prop(group_1075, "document")
  let output = prop(group_1075, "output")
  let bundle = prop(group_1075, "bundle")
  let state = prop(group_1075, "state")
  let active = prop(group_1075, "active")
  let select_cell = prop(group_1075, "selectCell")
  let selected = prop(group_1075, "selected")
  let map_cells = prop(group_1075, "mapCells")
  let mut refresh = undef()
  let element = v((tag : V, text : V, arg_2 : V) => {
    let attrs = default_value(arg_2, () => obj([]))
    let node = call(document, "createElement", [tag])
    if truthy(v(!same(text, undef()))) {
      put(node, "textContent", text) |> ignore
    }
    for
      element_1303 in entries(call(global_value("Object"), "entries", [attrs])) {
      let group_1303 = element_1303
      let key = opt(group_1303, "0")
      let value = opt(group_1303, "1")
      call(node, "setAttribute", [key, value]) |> ignore
    }
    return node
  })
  let section = invoke(element, [
    v("section"),
    undef(),
    obj([("aria-label", v("Elevation band exploration"))]),
  ])
  call(section, "appendChild", [
    invoke(element, [v("h3"), v("Explore an elevation band")]),
  ])
  |> ignore
  call(section, "appendChild", [
    invoke(element, [
      v("p"),
      v(
        "Inclusive elevations in metres. Blank bounds include all known elevations. This selects measured/declarative values only; NODATA stays unknown. It does not identify safe terrain or alter a mission.",
      ),
    ]),
  ])
  |> ignore
  for
    element_1799 in entries(
      sequence([
        sequence([v("minimum"), v("Minimum elevation (m)")]),
        sequence([v("maximum"), v("Maximum elevation (m)")]),
      ]),
    ) {
    let group_1799 = element_1799
    let key = opt(group_1799, "0")
    let label = opt(group_1799, "1")
    let id = combine(v("terrain-band-"), key)
    let input = invoke(element, [
      v("input"),
      undef(),
      obj([("id", id), ("type", v("number")), ("step", v("any"))]),
    ])
    put(input, "value", lookup(state, key)) |> ignore
    let wrapper = invoke(element, [v("label"), label, obj([("for", id)])])
    call(wrapper, "appendChild", [input]) |> ignore
    call(section, "appendChild", [wrapper]) |> ignore
    call(input, "addEventListener", [
      v("input"),
      v(() => {
        if truthy(v(!truthy(invoke(active, [])))) {
          return undef()
        }
        put(state, string(key), prop(input, "value")) |> ignore
        invoke(refresh, []) |> ignore
        undef()
      }),
    ])
    |> ignore
  }
  let status = invoke(element, [
    v("p"),
    undef(),
    obj([
      ("id", v("terrain-band-status")),
      ("role", v("status")),
      ("aria-live", v("polite")),
    ]),
  ])
  call(section, "appendChild", [status]) |> ignore
  let previous = invoke(element, [
    v("button"),
    v("Previous matching cell"),
    obj([("id", v("terrain-band-previous")), ("type", v("button"))]),
  ])
  let next = invoke(element, [
    v("button"),
    v("Next matching cell"),
    obj([("id", v("terrain-band-next")), ("type", v("button"))]),
  ])
  call(section, "appendChild", [previous]) |> ignore
  call(section, "appendChild", [next]) |> ignore
  let mut matches = sequence([])
  refresh = v(() => {
    let attempted = wrap_exception(() => {
      let result_value = elevation_band(bundle, state)
      ({
        matches = prop(result_value, "indices")
        matches
      })
      |> ignore
      let included = make(global_value("Set"), [matches])
      call(map_cells, "forEach", [
        v((rect : V, index : V) => {
          call(rect, "setAttribute", [
            v("opacity"),
            if truthy(call(included, "has", [index])) {
              v("1")
            } else {
              v("0.3")
            },
          ])
          |> ignore
          call(rect, "setAttribute", [
            v("data-elevation-band-match"),
            invoke(global_value("String"), [call(included, "has", [index])]),
          ])
          |> ignore
          undef()
        }),
      ])
      |> ignore
      let position = call(matches, "indexOf", [selected])
      put(
        status,
        "textContent",
        v(
          string(prop(matches, "length")) +
          " of " +
          string(
            v(
              scalar(prop(bundle, "samples"), "length") -
              scalar(prop(result_value, "unknown"), "length"),
            ),
          ) +
          " known cells match; " +
          string(prop(prop(result_value, "unknown"), "length")) +
          " unknown cells excluded. " +
          string(
            if truthy(v(number(position) < 0.0)) {
              v("Selected cell is outside this band or unknown.")
            } else {
              combine(
                combine(
                  combine(
                    combine(v("Selected match "), combine(position, v(1))),
                    v(" of "),
                  ),
                  prop(matches, "length"),
                ),
                v("."),
              )
            },
          ) +
          " Bright cells match; dim cells do not. Frame: " +
          string(prop(bundle, "coordinate_frame")) +
          "; source " +
          string(prop(bundle, "source_digest")) +
          ".",
        ),
      )
      |> ignore
      put(
        previous,
        "disabled",
        v(
          !truthy(
            call(matches, "some", [
              v((index : V) => v(number(index) < number(selected))),
            ]),
          ),
        ),
      )
      |> ignore
      put(
        next,
        "disabled",
        v(
          !truthy(
            call(matches, "some", [
              v((index : V) => v(number(index) > number(selected))),
            ]),
          ),
        ),
      )
      |> ignore
      fallthrough
    })
    match attempted {
      Ok(value) => if !same(value, fallthrough) { return value }
      Err(thrown) => {
        let error_value = thrown
        ({
          matches = sequence([])
          matches
        })
        |> ignore
        put(previous, "disabled", put(next, "disabled", v(true))) |> ignore
        call(map_cells, "forEach", [
          v((rect : V) => {
            call(rect, "setAttribute", [v("opacity"), v("1")]) |> ignore
            call(rect, "setAttribute", [
              v("data-elevation-band-match"),
              v("false"),
            ])
            |> ignore
            undef()
          }),
        ])
        |> ignore
        put(
          status,
          "textContent",
          combine(prop(error_value, "message"), v(" No band is highlighted.")),
        )
        |> ignore
      }
    }
    undef()
  })
  call(previous, "addEventListener", [
    v("click"),
    v(() => {
      if truthy(v(!truthy(invoke(active, [])))) {
        return undef()
      }
      let index = call(
        call(matches, "filter", [
          v((index : V) => v(number(index) < number(selected))),
        ]),
        "at",
        [v(-1.0)],
      )
      if truthy(v(!same(index, undef()))) {
        invoke(select_cell, [index]) |> ignore
      }
      undef()
    }),
  ])
  |> ignore
  call(next, "addEventListener", [
    v("click"),
    v(() => {
      if truthy(v(!truthy(invoke(active, [])))) {
        return undef()
      }
      let index = call(matches, "find", [
        v((index : V) => v(number(index) > number(selected))),
      ])
      if truthy(v(!same(index, undef()))) {
        invoke(select_cell, [index]) |> ignore
      }
      undef()
    }),
  ])
  |> ignore
  call(output, "appendChild", [section]) |> ignore
  invoke(refresh, []) |> ignore
  undef()
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  @host.set_thrower(prop(bindings, "throwValue"))
  obj([
    ("elevationBandState", elevation_band_state),
    ("elevationBand", v(elevation_band)),
    ("renderElevationBand", v(render_elevation_band)),
  ])
}
