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
  truthy,
  string,
  number,
  same,
  combine,
  obj,
  merge,
  sequence,
  entries,
  spread,
  fallback,
  then_value,
  optional_method,
  optional_lookup,
  type_name,
  wait,
  promise,
  scalar,
  throw_value,
  wrap_exception,
  wrap_async,
  fallthrough,
  absent,
}

///|
let api_bindings : V = obj([])

///|
fn read_route_c_s_v(text : V) -> V {
  if truthy(
      fallback(v(!same(v(type_name(text)), v("string"))), () => {
        v(scalar(text, "length") > 16384.0)
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [v("Route CSV exceeds 16 KiB")]),
    )
  }
  let lines = call(
    call(
      call(
        call(text, "replace", [
          make(global_value("RegExp"), [v("^\\uFEFF"), v("")]),
          v(""),
        ]),
        "replace",
        [make(global_value("RegExp"), [v("\\r\\n"), v("g")]), v("\n")],
      ),
      "trim",
      [],
    ),
    "split",
    [v("\n")],
  )
  if truthy(
      v(
        !same(
          optional_method(call(lines, "shift", []), "trim", []),
          v("row,column"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [v("Use the exact CSV header row,column")]),
    )
  }
  return invoke(prop(prop(api_bindings, "dependency_0"), "parseDraftCells"), [
    call(lines, "join", [v("\n")]),
  ])
}

///|
fn write_route_c_s_v(text : V) -> V {
  return combine(
    combine(
      v("row,column\n"),
      call(
        call(
          invoke(prop(prop(api_bindings, "dependency_0"), "parseDraftCells"), [
            text,
          ]),
          "map",
          [v((cell : V) => call(cell, "join", [v(",")]))],
        ),
        "join",
        [v("\n")],
      ),
    ),
    v("\n"),
  )
}

///|
fn bind_route_c_s_v(document : V, host : V, arg_2 : V) -> V {
  let group_685 = arg_2
  let text = prop(group_685, "text")
  let live = prop(group_685, "live")
  let commit = prop(group_685, "commit")
  let terrain = prop(group_685, "terrain")
  let element = v((tag : V, suffix : V, content : V) => {
    let node = call(document, "createElement", [tag])
    put(node, "id", combine(v("study-draft-map-csv-"), suffix)) |> ignore
    if truthy(v(!same(content, undef()))) {
      put(node, "textContent", content) |> ignore
    }
    call(host, "appendChild", [node]) |> ignore
    return node
  })
  invoke(element, [
    v("p"),
    v("help"),
    v(
      "Exchange a route CSV in this frozen terrain’s zero-based row,column indices. This file contains no source identity, frame, units or validation. Verify that it belongs to this terrain. Import stages a preview; only Apply changes the selected variant.",
    ),
  ])
  |> ignore
  invoke(element, [
    v("p"),
    v("source"),
    if truthy(prop(terrain, "available")) {
      v(
        "Target frozen source: " +
        string(prop(prop(terrain, "source"), "artifact_ref")) +
        " · " +
        string(prop(prop(terrain, "source"), "digest")) +
        ". " +
        string(prop(terrain, "cellSize")) +
        " m/index. Known sample index bounds: rows " +
        string(prop(prop(terrain, "bounds"), "minRow")) +
        "–" +
        string(prop(prop(terrain, "bounds"), "maxRow")) +
        ", columns " +
        string(prop(prop(terrain, "bounds"), "minCol")) +
        "–" +
        string(prop(prop(terrain, "bounds"), "maxCol")) +
        "; gaps remain unknown.",
      )
    } else {
      v(
        "Target terrain unavailable: " +
        string(prop(terrain, "reason")) +
        ". CSV editing remains unvalidated.",
      )
    },
  ])
  |> ignore
  let input = invoke(element, [v("input"), v("file")])
  put(input, "type", v("file")) |> ignore
  put(input, "accept", v(".csv,text/csv")) |> ignore
  call(input, "setAttribute", [v("aria-label"), v("Stage route CSV file")])
  |> ignore
  let mode = invoke(element, [v("select"), v("mode")])
  call(mode, "setAttribute", [
    v("aria-label"),
    v("Apply CSV route as replace or append"),
  ])
  |> ignore
  for
    element_1916 in entries(
      sequence([
        sequence([v("replace"), v("Replace selected route")]),
        sequence([v("append"), v("Append to selected route")]),
      ]),
    ) {
    let group_1916 = element_1916
    let value = opt(group_1916, "0")
    let label = opt(group_1916, "1")
    let option = call(document, "createElement", [v("option")])
    put(option, "value", value) |> ignore
    put(option, "textContent", label) |> ignore
    call(mode, "appendChild", [option]) |> ignore
  }
  put(mode, "value", v("replace")) |> ignore
  let status = invoke(element, [v("p"), v("status"), v("No route CSV staged.")])
  call(status, "setAttribute", [v("role"), v("status")]) |> ignore
  let preview = invoke(element, [v("pre"), v("preview")])
  let apply_value = invoke(element, [
    v("button"),
    v("apply"),
    v("Apply reviewed route CSV"),
  ])
  put(apply_value, "type", v("button")) |> ignore
  put(apply_value, "disabled", v(true)) |> ignore
  let download = invoke(element, [
    v("button"),
    v("export"),
    v("Download selected route CSV"),
  ])
  put(download, "type", v("button")) |> ignore
  let mut staged = absent
  let mut request = v(0)
  let mut current = undef()
  let attempted = wrap_exception(() => {
    ({
      current = invoke(
        prop(prop(api_bindings, "dependency_0"), "parseDraftCells"),
        [text],
      )
      current
    })
    |> ignore
    fallthrough
  })
  match attempted {
    Ok(value) => if !same(value, fallthrough) { return value }
    Err(thrown) => {
      ignore(thrown)
      put(download, "disabled", v(true)) |> ignore
    }
  }
  fn update() -> V {
    if truthy(v(!truthy(staged))) {
      return undef()
    }
    let append = v(same(prop(mode, "value"), v("append")))
    let total = combine(
      prop(staged, "length"),
      if truthy(append) {
        fallback(opt(current, "length"), () => v(0))
      } else {
        v(0)
      },
    )
    let invalid = fallback(
      fallback(
        v(
          !truthy(
            call(sequence([v("replace"), v("append")]), "includes", [
              prop(mode, "value"),
            ]),
          ),
        ),
        () => then_value(append, () => v(!truthy(current))),
      ),
      () => v(number(total) > 256.0),
    )
    let missing = if truthy(prop(terrain, "available")) {
      prop(
        call(staged, "filter", [
          v((arg_0 : V) => {
            let group_2974 = arg_0
            let r = opt(group_2974, "0")
            let c = opt(group_2974, "1")
            v(
              !truthy(
                call(prop(terrain, "byCell"), "has", [
                  v(string(r) + "," + string(c)),
                ]),
              ),
            )
          }),
        ]),
        "length",
      )
    } else {
      absent
    }
    put(
      status,
      "textContent",
      v(
        string(prop(staged, "length")) +
        " imported occurrences; " +
        string(if truthy(append) { v("append") } else { v("replace") }) +
        " produces " +
        string(total) +
        " occurrences. " +
        string(
          if truthy(v(same(missing, absent))) {
            v("Frozen terrain unavailable; coverage unknown.")
          } else {
            v(
              string(missing) +
              " imported occurrences lack an exact frozen terrain sample.",
            )
          },
        ) +
        " " +
        string(
          if truthy(invalid) {
            v(
              "Cannot apply: append needs a valid current route and total must not exceed 256.",
            )
          } else {
            v(
              "Review every occurrence and the terrain identity, then apply. No mission has run.",
            )
          },
        ),
      ),
    )
    |> ignore
    put(
      preview,
      "textContent",
      call(
        call(staged, "map", [
          v((arg_0 : V, n : V) => {
            let group_3524 = arg_0
            let r = opt(group_3524, "0")
            let c = opt(group_3524, "1")
            v(string(combine(n, v(1))) + ". " + string(r) + "," + string(c))
          }),
        ]),
        "join",
        [v("\n")],
      ),
    )
    |> ignore
    put(apply_value, "disabled", invalid) |> ignore
    undef()
  }
  call(input, "addEventListener", [
    v("change"),
    v(() => {
      promise(() => {
        if truthy(@host.checked(() => v(!truthy(invoke(live, []))))) {
          return undef()
        }
        let token = {
          request = combine(request, v(1))
          request
        }
        @host.checked(() => {
          staged = absent
          staged
        })
        |> ignore
        @host.checked(() => put(apply_value, "disabled", v(true))) |> ignore
        @host.checked(() => put(preview, "textContent", v(""))) |> ignore
        let file = optional_lookup(prop(input, "files"), v(0))
        if truthy(v(!truthy(file))) {
          @host.checked(() => {
            put(status, "textContent", v("No route CSV staged."))
          })
          |> ignore
          return undef()
        }
        @host.checked(() => {
          put(status, "textContent", v("Reading route CSV for review…"))
        })
        |> ignore
        let attempted = wrap_async(() => {
          if truthy(
              @host.checked(() => {
                fallback(
                  fallback(
                    v(
                      !truthy(
                        call(global_value("Number"), "isFinite", [
                          prop(file, "size"),
                        ]),
                      ),
                    ),
                    () => v(number(prop(file, "size")) < 0.0),
                  ),
                  () => v(number(prop(file, "size")) > 16384.0),
                )
              }),
            ) {
            return @host.reject(
              make(global_value("Error"), [v("Route CSV exceeds 16 KiB")]),
            )
          }
          let bytes = wait(() => call(file, "text", []))
          if truthy(
              @host.checked(() => {
                fallback(v(!truthy(invoke(live, []))), () => {
                  v(!same(token, request))
                })
              }),
            ) {
            return undef()
          }
          @host.checked(() => {
            staged = read_route_c_s_v(bytes)
            staged
          })
          |> ignore
          @host.checked(() => update()) |> ignore
          fallthrough
        })
        match attempted {
          Ok(value) => if !same(value, fallthrough) { return value }
          Err(thrown) => {
            let error_value = thrown
            if truthy(
                @host.checked(() => {
                  then_value(invoke(live, []), () => v(same(token, request)))
                }),
              ) {
              @host.checked(() => {
                put(
                  status,
                  "textContent",
                  v(
                    "CSV not staged: " +
                    string(prop(error_value, "message")) +
                    ". Current route unchanged.",
                  ),
                )
              })
              |> ignore
            }
          }
        }
        undef()
      })
    }),
  ])
  |> ignore
  call(mode, "addEventListener", [
    v("change"),
    v(() => {
      if truthy(invoke(live, [])) {
        update() |> ignore
      }
      undef()
    }),
  ])
  |> ignore
  call(apply_value, "addEventListener", [
    v("click"),
    v(() => {
      if truthy(
          fallback(
            fallback(v(!truthy(invoke(live, []))), () => v(!truthy(staged))),
            () => prop(apply_value, "disabled"),
          ),
        ) {
        return undef()
      }
      let cells = if truthy(v(same(prop(mode, "value"), v("append")))) {
        sequence(
          spread([
            v(call(global_value("Array"), "from", [current])),
            v(call(global_value("Array"), "from", [staged])),
          ]).cast(),
        )
      } else {
        staged
      }
      invoke(commit, [cells]) |> ignore
      undef()
    }),
  ])
  |> ignore
  call(download, "addEventListener", [
    v("click"),
    v(() => {
      if truthy(
          fallback(v(!truthy(invoke(live, []))), () => {
            prop(download, "disabled")
          }),
        ) {
        return undef()
      }
      let url = call(global_value("URL"), "createObjectURL", [
        make(global_value("Blob"), [
          sequence([write_route_c_s_v(text)]),
          obj([("type", v("text/csv;charset=utf-8"))]),
        ]),
      ])
      let attempted = wrap_exception(() => {
        let link = call(document, "createElement", [v("a")])
        put(link, "href", url) |> ignore
        put(link, "download", v("moonmoon-draft-route.csv")) |> ignore
        call(link, "click", []) |> ignore
        put(
          status,
          "textContent",
          v(
            "Downloaded selected route indices only. Retain the full draft JSON separately for source identity and assumptions.",
          ),
        )
        |> ignore
        fallthrough
      })
      call(global_value("URL"), "revokeObjectURL", [url]) |> ignore
      match attempted {
        Ok(value) => if !same(value, fallthrough) { return value }
        Err(thrown) => return throw_value(thrown)
      }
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
  obj([
    ("readRouteCSV", v(read_route_c_s_v)),
    ("writeRouteCSV", v(write_route_c_s_v)),
    ("bindRouteCSV", v(bind_route_c_s_v)),
  ])
}
