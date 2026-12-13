///|
using @host {
  type V,
  v,
  prop,
  undef,
  call,
  invoke,
  put,
  truthy,
  string,
  same,
  combine,
  obj,
  entries,
  fallback,
  wait,
  promise,
  wrap_async,
  fallthrough,
}

///|
fn bind_study_library(document : V, panel : V, arg_2 : V) -> V {
  let group_204 = arg_2
  let catalogue = prop(group_204, "catalogue")
  let open_value = prop(group_204, "open")
  let element = v((tag : V, text : V) => {
    let node = call(document, "createElement", [tag])
    if truthy(v(!same(text, undef()))) {
      put(node, "textContent", text) |> ignore
    }
    return node
  })
  let host = invoke(element, [v("section")])
  put(host, "id", v("study-library")) |> ignore
  let heading = invoke(element, [v("h3"), v("Saved studies in this browser")])
  let refresh = invoke(element, [v("button"), v("Find saved studies")])
  put(refresh, "id", v("study-library-refresh")) |> ignore
  put(refresh, "type", v("button")) |> ignore
  let status = invoke(element, [
    v("p"),
    v(
      "Find previously saved dossiers and their exact digital reviews. This list does not run a simulation.",
    ),
  ])
  put(status, "id", v("study-library-status")) |> ignore
  put(status, "role", v("status")) |> ignore
  put(status, "ariaLive", v("polite")) |> ignore
  let rows = invoke(element, [v("div")])
  put(rows, "id", v("study-library-rows")) |> ignore
  call(host, "appendChild", [heading]) |> ignore
  call(host, "appendChild", [refresh]) |> ignore
  call(host, "appendChild", [status]) |> ignore
  call(host, "appendChild", [rows]) |> ignore
  call(panel, "appendChild", [host]) |> ignore
  let mut generation = v(0)
  let mut loading = v(false)
  let mut opening = v(false)
  call(refresh, "addEventListener", [
    v("click"),
    v(() => {
      promise(() => {
        if truthy(fallback(loading, () => opening)) {
          return undef()
        }
        let token = {
          generation = combine(generation, v(1))
          generation
        }
        @host.checked(() => {
          loading = v(true)
          loading
        })
        |> ignore
        @host.checked(() => put(refresh, "disabled", v(true))) |> ignore
        @host.checked(() => call(rows, "replaceChildren", [])) |> ignore
        @host.checked(() => {
          put(
            status,
            "textContent",
            v("Checking saved study identities and evidence…"),
          )
        })
        |> ignore
        let attempted = wrap_async(() => {
          let result_value = wait(() => invoke(catalogue, []))
          if truthy(v(!same(token, generation))) {
            return undef()
          }
          for entry in entries(prop(result_value, "entries")) {
            let row = @host.checked(() => invoke(element, [v("div")]))
            @host.checked(() => put(row, "className", v("study-comparison")))
            |> ignore
            @host.checked(() => {
              call(row, "appendChild", [
                invoke(element, [
                  v("p"),
                  v(
                    string(prop(entry, "id")) +
                    " / " +
                    string(prop(entry, "revision")) +
                    " · " +
                    string(prop(entry, "state")) +
                    "\n" +
                    string(prop(entry, "message")),
                  ),
                ]),
              ])
            })
            |> ignore
            if truthy(v(same(prop(entry, "state"), v("verified")))) {
              let button = @host.checked(() => {
                invoke(element, [
                  v("button"),
                  v(
                    "Open " +
                    string(prop(entry, "id")) +
                    " / " +
                    string(prop(entry, "revision")),
                  ),
                ])
              })
              @host.checked(() => put(button, "type", v("button"))) |> ignore
              call(button, "addEventListener", [
                v("click"),
                v(() => {
                  promise(() => {
                    if truthy(
                        fallback(fallback(loading, () => opening), () => {
                          v(!same(token, generation))
                        }),
                      ) {
                      return undef()
                    }
                    @host.checked(() => {
                      opening = v(true)
                      opening
                    })
                    |> ignore
                    @host.checked(() => put(refresh, "disabled", v(true)))
                    |> ignore
                    @host.checked(() => put(button, "disabled", v(true)))
                    |> ignore
                    let attempted = wrap_async(() => {
                      wait(() => invoke(open_value, [entry])) |> ignore
                      @host.checked(() => {
                        put(
                          status,
                          "textContent",
                          v(
                            "Opened " +
                            string(prop(entry, "id")) +
                            " / " +
                            string(prop(entry, "revision")) +
                            ". Exact saved digital evidence and its own review restored.",
                          ),
                        )
                      })
                      |> ignore
                      fallthrough
                    })
                    {
                      defer {
                        @host.checked(() => {
                          opening = v(false)
                          opening
                        })
                        |> ignore
                        @host.checked(() => put(refresh, "disabled", v(false)))
                        |> ignore
                        @host.checked(() => put(button, "disabled", v(false)))
                        |> ignore
                      }
                      match attempted {
                        Ok(value) =>
                          if !same(value, fallthrough) {
                            return value
                          }
                        Err(thrown) => {
                          let error_value = thrown
                          @host.checked(() => {
                            put(
                              status,
                              "textContent",
                              v(
                                string(prop(error_value, "message")) +
                                " Your current study and edits were kept.",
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
              @host.checked(() => call(row, "appendChild", [button])) |> ignore
            }
            @host.checked(() => call(rows, "appendChild", [row])) |> ignore
          }
          @host.checked(() => {
            put(
              status,
              "textContent",
              v(
                string(prop(prop(result_value, "entries"), "length")) +
                " saved identit" +
                string(
                  if truthy(
                      v(
                        same(
                          prop(prop(result_value, "entries"), "length"),
                          v(1),
                        ),
                      ),
                    ) {
                    v("y")
                  } else {
                    v("ies")
                  },
                ) +
                " shown. " +
                string(
                  if truthy(prop(result_value, "inventoryChanged")) {
                    v(
                      "Browser storage inventory changed during inspection; this list may be incomplete. Refresh to discover the current saved studies.",
                    )
                  } else if truthy(prop(result_value, "truncated")) {
                    v(
                      "Inspection limit reached; more saved studies may exist. Use exact-ID controls for omitted revisions.",
                    )
                  } else if truthy(
                      prop(prop(result_value, "entries"), "length"),
                    ) {
                    v("Only verified revisions can be opened here.")
                  } else {
                    v("No saved study revisions found.")
                  },
                ) +
                string(
                  if truthy(prop(result_value, "invalidKeys")) {
                    v(
                      " " +
                      string(prop(result_value, "invalidKeys")) +
                      " malformed study storage key(s) were left untouched.",
                    )
                  } else {
                    v("")
                  },
                ) +
                " Interrupted saves require the existing explicit reconciliation controls; no stored data was changed.",
              ),
            )
          })
          |> ignore
          fallthrough
        })
        {
          defer {
            @host.checked(() => {
              loading = v(false)
              loading
            })
            |> ignore
            @host.checked(() => put(refresh, "disabled", v(false))) |> ignore
          }
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => {
              let error_value = thrown
              if truthy(v(same(token, generation))) {
                @host.checked(() => call(rows, "replaceChildren", [])) |> ignore
                @host.checked(() => {
                  put(
                    status,
                    "textContent",
                    v(
                      "Saved-study library unavailable: " +
                      string(prop(error_value, "message")) +
                      ". Existing exact-ID controls remain available; nothing was changed.",
                    ),
                  )
                })
                |> ignore
              }
            }
          }
        }
        undef()
      })
    }),
  ])
  |> ignore
  return host
}

///|
#export_name("initialize")
pub fn initialize(_bindings : V) -> V {
  obj([("bindStudyLibrary", v(bind_study_library))])
}
