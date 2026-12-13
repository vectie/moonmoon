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
  same,
  combine,
  obj,
  merge,
  sequence,
  fallback,
  then_value,
  default_value,
  optional_method,
  wait,
  promise,
  throw_value,
  wrap_exception,
  wrap_async,
  fallthrough,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let need : V = v((ok : V, message : V) => {
  if truthy(v(!truthy(ok))) {
    return throw_value(make(global_value("Error"), [message]))
  }
  undef()
})

///|
let pending : V = v((state : V) => {
  call(
    sequence([
      v("queued"),
      v("starting"),
      v("running"),
      v("verifying"),
      v("cancelling"),
    ]),
    "includes",
    [state],
  )
})

///|
let key : V = v("moonmoon.local-run.last.v1")

///|
let valid_id : V = v((id : V) => {
  call(make(global_value("RegExp"), [v("^run-[a-f0-9]{64}$"), v("")]), "test", [
    id,
  ])
})

///|
#export_name("ctor__MissionRunClient__Object__1")
pub fn mission_run_client_init(receiver : V, input_0 : V) -> V {
  let fetcher = default_value(input_0, () => {
    call(prop(global_value("globalThis"), "fetch"), "bind", [
      global_value("globalThis"),
    ])
  })
  put(receiver, "fetcher", fetcher) |> ignore
  undef()
}

///|
#export_name("method__MissionRunClient__request__3")
pub fn mission_run_client_request(
  receiver : V,
  input_0 : V,
  input_1 : V,
  body : V,
) -> V {
  promise(() => {
    let path = default_value(input_0, () => v(""))
    let method_value = default_value(input_1, () => v("GET"))
    let response = wait(() => {
      call(receiver, "fetcher", [
        combine(v("/api/mission-runs"), path),
        obj([
          ("method", method_value),
          (
            "headers",
            merge([
              obj([("X-MoonMoon-Local", v("1"))]),
              if truthy(v(same(body, undef()))) {
                obj([])
              } else {
                obj([("Content-Type", v("application/json"))])
              },
              obj([]),
            ]),
          ),
          (
            "body",
            if truthy(v(same(body, undef()))) {
              undef()
            } else {
              call(global_value("JSON"), "stringify", [body])
            },
          ),
          ("cache", v("no-store")),
          ("credentials", v("omit")),
        ]),
      ])
    })
    let text = wait(() => call(response, "text", []))
    let mut value = undef()
    let attempted = wrap_async(() => {
      @host.checked(() => {
        value = call(global_value("JSON"), "parse", [text])
        value
      })
      |> ignore
      fallthrough
    })
    match attempted {
      Ok(value) => if !same(value, fallthrough) { return value }
      Err(thrown) => {
        ignore(thrown)
        return @host.reject(
          make(global_value("Error"), [
            v(
              "Local simulation host is unavailable. Launch the supported local host and reopen this UI",
            ),
          ]),
        )
      }
    }
    if truthy(v(!truthy(prop(response, "ok")))) {
      return @host.reject(
        make(global_value("Error"), [
          fallback(prop(value, "error"), () => v("Local host request failed")),
        ]),
      )
    }
    return obj([("value", value), ("text", text)])
  })
}

///|
#export_name("method__MissionRunClient__start__1")
pub fn mission_run_client_start(receiver : V, text : V) -> V {
  promise(() => {
    return prop(
      wait(() => {
        call(receiver, "request", [
          v(""),
          v("POST"),
          obj([("draft_text", text)]),
        ])
      }),
      "value",
    )
  })
}

///|
#export_name("method__MissionRunClient__list__0")
pub fn mission_run_client_list(receiver : V) -> V {
  promise(() => {
    return prop(
      prop(wait(() => call(receiver, "request", [])), "value"),
      "runs",
    )
  })
}

///|
#export_name("method__MissionRunClient__get__1")
pub fn mission_run_client_get_value(receiver : V, id : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [
        invoke(valid_id, [id]),
        v("Choose an exact retained run ID"),
      ])
    })
    |> ignore
    return prop(
      wait(() => call(receiver, "request", [combine(v("/"), id)])),
      "value",
    )
  })
}

///|
#export_name("method__MissionRunClient__result__1")
pub fn mission_run_client_result_value(receiver : V, id : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [invoke(valid_id, [id]), v("Invalid retained run ID")])
    })
    |> ignore
    return prop(
      wait(() => {
        call(receiver, "request", [combine(combine(v("/"), id), v("/result"))])
      }),
      "text",
    )
  })
}

///|
#export_name("method__MissionRunClient__draft__1")
pub fn mission_run_client_draft(receiver : V, id : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [invoke(valid_id, [id]), v("Invalid retained run ID")])
    })
    |> ignore
    return prop(
      wait(() => {
        call(receiver, "request", [combine(combine(v("/"), id), v("/draft"))])
      }),
      "text",
    )
  })
}

///|
#export_name("method__MissionRunClient__cancel__1")
pub fn mission_run_client_cancel(receiver : V, id : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [invoke(valid_id, [id]), v("Invalid retained run ID")])
    })
    |> ignore
    return prop(
      wait(() => {
        call(receiver, "request", [
          combine(combine(v("/"), id), v("/cancel")),
          v("POST"),
          obj([]),
        ])
      }),
      "value",
    )
  })
}

///|
#export_name("method__MissionRunClient__reconcile__1")
pub fn mission_run_client_reconcile(receiver : V, id : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [invoke(valid_id, [id]), v("Invalid retained run ID")])
    })
    |> ignore
    return prop(
      wait(() => {
        call(receiver, "request", [
          combine(combine(v("/"), id), v("/reconcile")),
          v("POST"),
          obj([]),
        ])
      }),
      "value",
    )
  })
}

///|
#export_name("ctor__MissionRunController__Object__1")
pub fn mission_run_controller_init(receiver : V, input_0 : V) -> V {
  let group_2047 = input_0
  let client = prop(group_2047, "client")
  let storage = prop(group_2047, "storage")
  let context = prop(group_2047, "context")
  let deliver = prop(group_2047, "deliver")
  let update = prop(group_2047, "update")
  call(global_value("Object"), "assign", [
    receiver,
    obj([
      ("client", client),
      ("storage", storage),
      ("context", context),
      ("deliver", deliver),
      ("update", update),
    ]),
  ])
  |> ignore
  put(receiver, "current", absent) |> ignore
  put(receiver, "stamp", absent) |> ignore
  put(receiver, "imported", absent) |> ignore
  put(receiver, "starting", v(false)) |> ignore
  put(receiver, "refreshing", v(false)) |> ignore
  put(
    receiver,
    "persistenceAvailable",
    invoke(global_value("Boolean"), [storage]),
  )
  |> ignore
  put(receiver, "lastId", v("")) |> ignore
  let attempted = wrap_exception(() => {
    put(
      receiver,
      "lastId",
      fallback(optional_method(storage, "getItem", [key]), () => v("")),
    )
    |> ignore
    fallthrough
  })
  match attempted {
    Ok(value) => if !same(value, fallthrough) { return value }
    Err(thrown) => {
      ignore(thrown)
      put(receiver, "storage", absent) |> ignore
      put(receiver, "persistenceAvailable", v(false)) |> ignore
    }
  }
  undef()
}

///|
#export_name("method__MissionRunController__remember__1")
pub fn mission_run_controller_remember(receiver : V, id : V) -> V {
  put(receiver, "lastId", id) |> ignore
  let attempted = wrap_exception(() => {
    optional_method(prop(receiver, "storage"), "setItem", [key, id]) |> ignore
    fallthrough
  })
  match attempted {
    Ok(value) => if !same(value, fallthrough) { return value }
    Err(thrown) => {
      ignore(thrown)
      put(receiver, "persistenceAvailable", v(false)) |> ignore
    }
  }
  undef()
}

///|
#export_name("method__MissionRunController__start__1")
pub fn mission_run_controller_start(receiver : V, text : V) -> V {
  promise(() => {
    if truthy(prop(receiver, "starting")) {
      return prop(receiver, "current")
    }
    @host.checked(() => put(receiver, "starting", v(true))) |> ignore
    let stamp = @host.checked(() => call(receiver, "context", []))
    let attempted = wrap_async(() => {
      let id = combine(
        v("run-"),
        call(
          wait(() => {
            invoke(prop(prop(api_bindings, "dependency_0"), "sha256"), [text])
          }),
          "slice",
          [v(7)],
        ),
      )
      if truthy(
          @host.checked(() => {
            invoke(pending, [opt(prop(receiver, "current"), "state")])
          }),
        ) {
        @host.checked(() => {
          invoke(need, [
            v(same(prop(prop(receiver, "current"), "run_id"), id)),
            v(
              "Wait for the current native run or cancel it before submitting different inputs",
            ),
          ])
        })
        |> ignore
        return prop(receiver, "current")
      }
      @host.checked(() => put(receiver, "stamp", stamp)) |> ignore
      @host.checked(() => put(receiver, "imported", absent)) |> ignore
      @host.checked(() => call(receiver, "remember", [id])) |> ignore
      put(
        receiver,
        "current",
        wait(() => call(prop(receiver, "client"), "start", [text])),
      )
      |> ignore
      @host.checked(() => call(receiver, "update", [prop(receiver, "current")]))
      |> ignore
      return prop(receiver, "current")
    })
    @host.checked(() => put(receiver, "starting", v(false))) |> ignore
    match attempted {
      Ok(value) => return value
      Err(thrown) => return @host.reject(thrown)
    }
  })
}

///|
#export_name("method__MissionRunController__reconnect__1")
pub fn mission_run_controller_reconnect(receiver : V, input_0 : V) -> V {
  promise(() => {
    let id = default_value(input_0, () => prop(receiver, "lastId"))
    @host.checked(() => {
      invoke(need, [invoke(valid_id, [id]), v("No retained run selected yet")])
    })
    |> ignore
    @host.checked(() => call(receiver, "remember", [id])) |> ignore
    put(
      receiver,
      "current",
      wait(() => call(prop(receiver, "client"), "get", [id])),
    )
    |> ignore
    @host.checked(() => put(receiver, "stamp", absent)) |> ignore
    @host.checked(() => put(receiver, "imported", absent)) |> ignore
    @host.checked(() => call(receiver, "update", [prop(receiver, "current")]))
    |> ignore
    return prop(receiver, "current")
  })
}

///|
#export_name("method__MissionRunController__refresh__1")
pub fn mission_run_controller_refresh(receiver : V, input_0 : V) -> V {
  promise(() => {
    let group_3650 = default_value(input_0, () => obj([]))
    let explicitly_open = default_value(prop(group_3650, "explicitlyOpen"), () => {
      v(false)
    })
    if truthy(
        fallback(prop(receiver, "refreshing"), () => {
          v(!truthy(prop(receiver, "lastId")))
        }),
      ) {
      return undef()
    }
    @host.checked(() => put(receiver, "refreshing", v(true))) |> ignore
    let attempted = wrap_async(() => {
      let id = prop(receiver, "lastId")
      let run = wait(() => call(prop(receiver, "client"), "get", [id]))
      if truthy(v(!same(id, prop(receiver, "lastId")))) {
        return undef()
      }
      @host.checked(() => put(receiver, "current", run)) |> ignore
      @host.checked(() => call(receiver, "update", [run])) |> ignore
      if truthy(
          fallback(v(!same(prop(run, "state"), v("completed"))), () => {
            then_value(v(!truthy(explicitly_open)), () => {
              v(same(prop(receiver, "imported"), prop(run, "run_id")))
            })
          }),
        ) {
        return undef()
      }
      if truthy(
          @host.checked(() => {
            then_value(v(!truthy(explicitly_open)), () => {
              fallback(v(same(prop(receiver, "stamp"), absent)), () => {
                v(!same(prop(receiver, "stamp"), call(receiver, "context", [])))
              })
            })
          }),
        ) {
        return undef()
      }
      let stamp = @host.checked(() => call(receiver, "context", []))
      let text = wait(() => call(prop(receiver, "client"), "result", [id]))
      let checked = wait(() => {
        invoke(prop(prop(api_bindings, "dependency_0"), "readStudy"), [text])
      })
      @host.checked(() => {
        invoke(need, [
          then_value(v(same(id, prop(receiver, "lastId"))), () => {
            v(same(stamp, call(receiver, "context", [])))
          }),
          v(
            "View or edits changed while fetching the result; reopen this retained result explicitly",
          ),
        ])
      })
      |> ignore
      @host.checked(() => {
        invoke(need, [
          then_value(
            then_value(
              then_value(
                v(
                  same(
                    prop(prop(checked, "envelope"), "dossier_digest"),
                    prop(run, "dossier_digest"),
                  ),
                ),
                () => {
                  v(
                    same(
                      prop(prop(checked, "dossier"), "parent_digest"),
                      prop(run, "parent_digest"),
                    ),
                  )
                },
              ),
              () => {
                v(
                  same(
                    prop(prop(checked, "dossier"), "study_id"),
                    prop(run, "study_id"),
                  ),
                )
              },
            ),
            () => {
              v(
                same(
                  prop(prop(checked, "dossier"), "revision"),
                  prop(run, "revision"),
                ),
              )
            },
          ),
          v("Returned dossier does not match its retained run receipt"),
        ])
      })
      |> ignore
      wait(() => call(receiver, "deliver", [checked])) |> ignore
      @host.checked(() => put(receiver, "imported", id)) |> ignore
      @host.checked(() => call(receiver, "update", [run, v(true)])) |> ignore
      fallthrough
    })
    @host.checked(() => put(receiver, "refreshing", v(false))) |> ignore
    match attempted {
      Ok(value) => if !same(value, fallthrough) { return value }
      Err(thrown) => return @host.reject(thrown)
    }
    undef()
  })
}

///|
#export_name("method__MissionRunController__cancel__0")
pub fn mission_run_controller_cancel(receiver : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [prop(receiver, "lastId"), v("No run selected")])
    })
    |> ignore
    put(
      receiver,
      "current",
      wait(() => {
        call(prop(receiver, "client"), "cancel", [prop(receiver, "lastId")])
      }),
    )
    |> ignore
    @host.checked(() => call(receiver, "update", [prop(receiver, "current")]))
    |> ignore
    undef()
  })
}

///|
#export_name("method__MissionRunController__reconcile__0")
pub fn mission_run_controller_reconcile(receiver : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [prop(receiver, "lastId"), v("No run selected")])
    })
    |> ignore
    put(
      receiver,
      "current",
      wait(() => {
        call(prop(receiver, "client"), "reconcile", [prop(receiver, "lastId")])
      }),
    )
    |> ignore
    @host.checked(() => call(receiver, "update", [prop(receiver, "current")]))
    |> ignore
    undef()
  })
}

///|
fn bind_mission_run(document : V, arg_1 : V) -> V {
  let group_5085 = arg_1
  let freeze = prop(group_5085, "freeze")
  let context = prop(group_5085, "context")
  let deliver = prop(group_5085, "deliver")
  let restore = prop(group_5085, "restore")
  let submitted = prop(group_5085, "submitted")
  let storage_factory = default_value(prop(group_5085, "storageFactory"), () => {
    v(() => prop(global_value("globalThis"), "localStorage"))
  })
  let client = default_value(prop(group_5085, "client"), () => {
    make(prop(api_bindings, "MissionRunClient"), [])
  })
  let by_id = v((name : V) => {
    call(document, "getElementById", [combine(v("study-run-"), name)])
  })
  let button = invoke(by_id, [v("start")])
  if truthy(
      fallback(v(!truthy(button)), () => prop(prop(button, "dataset"), "bound")),
    ) {
    return undef()
  }
  put(prop(button, "dataset"), "bound", v("true")) |> ignore
  let connected = v(() => {
    then_value(
      v(same(call(document, "getElementById", [v("study-run-start")]), button)),
      () => v(!same(prop(button, "isConnected"), v(false))),
    )
  })
  let mut location = undef()
  location = v(() => {
    fallback(opt(prop(document, "location"), "href"), () => v(""))
  })
  let status = v((message : V) => {
    if truthy(invoke(connected, [])) {
      put(invoke(by_id, [v("status")]), "textContent", message) |> ignore
    }
    undef()
  })
  let persistence_notice = v(
    "Browser run-ID storage is unavailable. Keep the exact run ID or use List retained runs after reload; host evidence remains retained.",
  )
  let mut storage = undef()
  let attempted = wrap_exception(() => {
    ({
      storage = invoke(storage_factory, [])
      storage
    })
    |> ignore
    fallthrough
  })
  match attempted {
    Ok(value) => if !same(value, fallthrough) { return value }
    Err(thrown) => {
      ignore(thrown)
      ({
        storage = absent
        storage
      })
      |> ignore
    }
  }
  let mut controller = undef()
  controller = make(prop(api_bindings, "MissionRunController"), [
    obj([
      ("client", client),
      ("storage", storage),
      (
        "context",
        v(() => {
          call(global_value("JSON"), "stringify", [
            sequence([
              invoke(connected, []),
              invoke(location, []),
              invoke(context, []),
            ]),
          ])
        }),
      ),
      ("deliver", deliver),
      (
        "update",
        v((run : V, arg_1 : V) => {
          let imported = default_value(arg_1, () => v(false))
          if truthy(v(!truthy(invoke(connected, [])))) {
            return undef()
          }
          put(invoke(by_id, [v("id")]), "value", prop(run, "run_id")) |> ignore
          put(button, "disabled", invoke(pending, [prop(run, "state")]))
          |> ignore
          put(
            invoke(by_id, [v("cancel")]),
            "disabled",
            v(!truthy(invoke(pending, [prop(run, "state")]))),
          )
          |> ignore
          put(
            invoke(by_id, [v("open")]),
            "disabled",
            v(!same(prop(run, "state"), v("completed"))),
          )
          |> ignore
          put(
            invoke(by_id, [v("reconcile")]),
            "disabled",
            v(!same(prop(run, "state"), v("interrupted"))),
          )
          |> ignore
          invoke(status, [
            v(
              string(prop(run, "study_id")) +
              "/" +
              string(prop(run, "revision")) +
              " · " +
              string(prop(run, "state")) +
              "\n" +
              string(prop(run, "message")) +
              "\nAccepted draft " +
              string(prop(run, "draft_digest")) +
              string(
                if truthy(prop(run, "dossier_digest")) {
                  combine(v("\nReturned dossier "), prop(run, "dossier_digest"))
                } else {
                  v("")
                },
              ) +
              "\n" +
              string(
                if truthy(imported) {
                  v(
                    "Actual result opened in the comparison below. A new digital review is required.",
                  )
                } else if truthy(v(same(prop(run, "state"), v("completed")))) {
                  v(
                    "Retained result available. Open it when ready if the current view or edits changed.",
                  )
                } else {
                  v("Digital simulation only; no physical authority.")
                },
              ) +
              string(
                if truthy(prop(controller, "persistenceAvailable")) {
                  v("")
                } else {
                  combine(v("\n"), persistence_notice)
                },
              ),
            ),
          ])
          |> ignore
          undef()
        }),
      ),
    ]),
  ])
  let mut busy = v(false)
  let mut timer = absent
  let mut poll = undef()
  poll = v(() => {
    if truthy(
        fallback(
          fallback(v(!truthy(invoke(connected, []))), () => {
            v(
              !truthy(
                invoke(pending, [opt(prop(controller, "current"), "state")]),
              ),
            )
          }),
          () => timer,
        ),
      ) {
      return undef()
    }
    ({
      timer = invoke(global_value("setTimeout"), [
        v(() => {
          promise(() => {
            @host.checked(() => {
              timer = absent
              timer
            })
            |> ignore
            if truthy(@host.checked(() => v(!truthy(invoke(connected, []))))) {
              return undef()
            }
            let attempted = wrap_async(() => {
              wait(() => call(controller, "refresh", [])) |> ignore
              @host.checked(() => invoke(poll, [])) |> ignore
              fallthrough
            })
            match attempted {
              Ok(value) => if !same(value, fallthrough) { return value }
              Err(thrown) => {
                let error_value = thrown
                @host.checked(() => {
                  invoke(status, [
                    combine(
                      prop(error_value, "message"),
                      v(
                        "\nConnection lost; execution outcome is unknown. Use Reconnect to read the retained run. No rerun was sent",
                      ),
                    ),
                  ])
                })
                |> ignore
              }
            }
            undef()
          })
        }),
        v(400),
      ])
      timer
    })
    |> ignore
    optional_method(timer, "unref", []) |> ignore
    undef()
  })
  let action = v((fn_value : V) => {
    v(() => {
      promise(() => {
        if truthy(busy) {
          return undef()
        }
        @host.checked(() => {
          busy = v(true)
          busy
        })
        |> ignore
        let attempted = wrap_async(() => {
          wait(() => invoke(fn_value, [])) |> ignore
          @host.checked(() => invoke(poll, [])) |> ignore
          fallthrough
        })
        {
          defer @host.checked(() => {
              busy = v(false)
              busy
            })
            |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => {
              let error_value = thrown
              @host.checked(() => {
                invoke(status, [
                  combine(
                    prop(error_value, "message"),
                    v(
                      "\nExact accepted runs remain on the local host. No completed result is invented",
                    ),
                  ),
                ])
              })
              |> ignore
            }
          }
        }
        undef()
      })
    })
  })
  call(button, "addEventListener", [
    v("click"),
    invoke(action, [
      v(() => {
        promise(() => {
          let text = wait(() => invoke(freeze, []))
          wait(() => call(controller, "start", [text])) |> ignore
          wait(() => invoke(submitted, [text])) |> ignore
          wait(() => call(controller, "refresh", [])) |> ignore
          undef()
        })
      }),
    ]),
  ])
  |> ignore
  call(invoke(by_id, [v("cancel")]), "addEventListener", [
    v("click"),
    invoke(action, [v(() => call(controller, "cancel", []))]),
  ])
  |> ignore
  call(invoke(by_id, [v("reconnect")]), "addEventListener", [
    v("click"),
    invoke(action, [
      v(() => {
        promise(() => {
          wait(() => {
            call(controller, "reconnect", [
              fallback(
                call(prop(invoke(by_id, [v("id")]), "value"), "trim", []),
                () => prop(controller, "lastId"),
              ),
            ])
          })
          |> ignore
          wait(() => call(controller, "refresh", [])) |> ignore
          undef()
        })
      }),
    ]),
  ])
  |> ignore
  call(invoke(by_id, [v("open")]), "addEventListener", [
    v("click"),
    invoke(action, [
      v(() => call(controller, "refresh", [obj([("explicitlyOpen", v(true))])])),
    ]),
  ])
  |> ignore
  call(invoke(by_id, [v("reconcile")]), "addEventListener", [
    v("click"),
    invoke(action, [v(() => call(controller, "reconcile", []))]),
  ])
  |> ignore
  call(invoke(by_id, [v("restore")]), "addEventListener", [
    v("click"),
    invoke(action, [
      v(() => {
        promise(() => {
          ({
            let pending_item = invoke(restore, [
              wait(() => {
                call(client, "draft", [
                  fallback(
                    call(prop(invoke(by_id, [v("id")]), "value"), "trim", []),
                    () => prop(controller, "lastId"),
                  ),
                ])
              }),
            ])
            wait(() => pending_item)
          })
          |> ignore
          undef()
        })
      }),
    ]),
  ])
  |> ignore
  call(invoke(by_id, [v("list")]), "addEventListener", [
    v("click"),
    invoke(action, [
      v(() => {
        promise(() => {
          let runs = wait(() => call(client, "list", []))
          @host.checked(() => {
            put(
              invoke(by_id, [v("retained")]),
              "textContent",
              if truthy(prop(runs, "length")) {
                call(
                  call(runs, "map", [
                    v((run : V) => {
                      v(
                        string(prop(run, "study_id")) +
                        "/" +
                        string(prop(run, "revision")) +
                        " · " +
                        string(prop(run, "state")) +
                        "\n" +
                        string(prop(run, "run_id")),
                      )
                    }),
                  ]),
                  "join",
                  [v("\n\n")],
                )
              } else {
                v("No retained runs on this local host")
              },
            )
          })
          |> ignore
          undef()
        })
      }),
    ]),
  ])
  |> ignore
  if truthy(prop(controller, "lastId")) {
    put(invoke(by_id, [v("id")]), "value", prop(controller, "lastId")) |> ignore
    ({
      invoke(
        invoke(action, [
          v(() => {
            promise(() => {
              wait(() => call(controller, "reconnect", [])) |> ignore
              @host.checked(() => invoke(poll, [])) |> ignore
              undef()
            })
          }),
        ]),
        [],
      )
      |> ignore
      undef()
    })
    |> ignore
  } else if truthy(v(!truthy(prop(controller, "persistenceAvailable")))) {
    invoke(status, [persistence_notice]) |> ignore
  }
  return controller
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  obj([("bindMissionRun", v(bind_mission_run))])
}
