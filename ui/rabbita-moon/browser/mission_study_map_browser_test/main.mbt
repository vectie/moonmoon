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
  lookup,
  truthy,
  same,
  combine,
  obj,
  merge,
  sequence,
  then_value,
  optional_method,
  wait,
  promise,
  scalar,
  wrap_async,
  fallthrough,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let enabled : Ref[V] = Ref(undef())

///|
async fn wait_for_text(page : V, selector : String, text : String) -> Unit {
  let element = call(page, "locator", [v(selector), obj([("hasText", v(text))])])
  wait(() => {
    call(element, "waitFor", [
      obj([("state", v("attached")), ("timeout", v(5000))]),
    ])
  })
  |> ignore
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  promise(() => {
    enabled.val = then_value(
      then_value(
        then_value(
          prop(prop(global_value("process"), "env"), "MOONMOON_BROWSER_MODULE"),
          () => {
            prop(prop(global_value("process"), "env"), "MOONMOON_BROWSER_EXE")
          },
        ),
        () => prop(prop(global_value("process"), "env"), "MOONMOON_NATIVE_CLI"),
      ),
      () => prop(prop(global_value("process"), "env"), "MOONMOON_BUILD_DIST"),
    )
    invoke(prop(prop(api_bindings, "dependency_1"), "default"), [
      v(
        "served production app shows frozen route extension and keyboard details without execution or review mutation",
      ),
      obj([("skip", v(!truthy(enabled.val))), ("timeout", v(60000))]),
      v(() => {
        promise(() => {
          let group_957 = wait(() => {
            invoke(prop(api_bindings, "loadModule"), [
              prop(
                invoke(
                  prop(prop(api_bindings, "dependency_5"), "pathToFileURL"),
                  [
                    prop(
                      prop(global_value("process"), "env"),
                      "MOONMOON_BROWSER_MODULE",
                    ),
                  ],
                ),
                "href",
              ),
            ])
          })
          let chromium = prop(group_957, "chromium")
          let root = wait(() => {
            invoke(prop(prop(api_bindings, "dependency_2"), "mkdtemp"), [
              invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                invoke(prop(prop(api_bindings, "dependency_3"), "tmpdir"), []),
                v("moonmoon-map-browser-"),
              ]),
            ])
          })
          let host = wait(() => {
            invoke(
              prop(prop(api_bindings, "dependency_6"), "createMissionHost"),
              [
                obj([
                  (
                    "cliPath",
                    prop(
                      prop(global_value("process"), "env"),
                      "MOONMOON_NATIVE_CLI",
                    ),
                  ),
                  ("root", root),
                  (
                    "staticRoot",
                    prop(
                      prop(global_value("process"), "env"),
                      "MOONMOON_BUILD_DIST",
                    ),
                  ),
                  ("port", v(0)),
                ]),
              ],
            )
          })
          let mut browser = undef()
          let attempted = wrap_async(() => {
            ({
              browser = wait(() => {
                call(chromium, "launch", [
                  obj([
                    (
                      "executablePath",
                      prop(
                        prop(global_value("process"), "env"),
                        "MOONMOON_BROWSER_EXE",
                      ),
                    ),
                    ("headless", v(true)),
                    ("timeout", v(15000)),
                    (
                      "args",
                      sequence([
                        v("--no-sandbox"),
                        v("--disable-dev-shm-usage"),
                        v("--use-angle=swiftshader"),
                        v("--enable-unsafe-swiftshader"),
                      ]),
                    ),
                  ]),
                ])
              })
              browser
            })
            |> ignore
            let page = wait(() => {
              call(browser, "newPage", [
                obj([
                  ("viewport", obj([("width", v(1280)), ("height", v(1000))])),
                  ("reducedMotion", v("reduce")),
                ]),
              ])
            })
            let external = sequence([])
            let mutations = sequence([])
            let errors = sequence([])
            @host.checked(() => {
              call(page, "on", [
                v("pageerror"),
                v((error_value : V) => {
                  call(errors, "push", [prop(error_value, "message")])
                }),
              ])
            })
            |> ignore
            wait(() => {
              call(page, "route", [
                v("**/*"),
                v((route : V) => {
                  let request = call(route, "request", [])
                  let url = call(request, "url", [])
                  if truthy(
                      then_value(
                        then_value(
                          v(
                            !truthy(
                              call(url, "startsWith", [
                                combine(prop(host, "origin"), v("/")),
                              ]),
                            ),
                          ),
                          () => {
                            v(!truthy(call(url, "startsWith", [v("data:")])))
                          },
                        ),
                        () => v(!truthy(call(url, "startsWith", [v("blob:")]))),
                      ),
                    ) {
                    call(external, "push", [url]) |> ignore
                    return call(route, "abort", [])
                  }
                  if truthy(v(!same(call(request, "method", []), v("GET")))) {
                    call(mutations, "push", [
                      obj([
                        ("url", url),
                        ("method", call(request, "method", [])),
                      ]),
                    ])
                    |> ignore
                  }
                  return call(route, "continue", [])
                }),
              ])
            })
            |> ignore
            wait(() => call(page, "goto", [prop(host, "origin")])) |> ignore
            wait(() => {
              call(
                call(page, "locator", [v("#mission-study-panel > summary")]),
                "click",
                [],
              )
            })
            |> ignore
            let fixture = @host.checked(() => {
              invoke(
                prop(prop(api_bindings, "dependency_5"), "fileURLToPath"),
                [
                  make(global_value("URL"), [
                    v("./fixtures/mission-study-local.json"),
                    prop(prop(api_bindings, "meta"), "url"),
                  ]),
                ],
              )
            })
            wait(() => {
              call(call(page, "locator", [v("#study-file")]), "setInputFiles", [
                fixture,
              ])
            })
            |> ignore
            wait(() => {
              call(
                call(page, "locator", [v("#study-map-session")]),
                "waitFor",
                [],
              )
            })
            |> ignore
            wait(() => {
              call(call(page, "locator", [v("#study-save")]), "click", [])
            })
            |> ignore
            wait_for_text(page, "#study-status", "Saved and read back")
            let context = call(page, "context", [])
            let storage_before = wait(() => call(context, "storageState", []))
            wait(() => {
              call(
                call(page, "locator", [v("#study-map-session")]),
                "selectOption",
                [v("1")],
              )
            })
            |> ignore
            wait(() => {
              call(call(page, "locator", [v("#study-map-overlay")]), "check", [])
            })
            |> ignore
            wait(() => {
              call(
                call(page, "locator", [v("#study-map-detail-selection")]),
                "selectOption",
                [v("cell:4")],
              )
            })
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              wait(() => {
                call(
                  call(page, "locator", [v("#study-map-detail")]),
                  "textContent",
                  [],
                )
              }),
              make(global_value("RegExp"), [
                v("q11-b.*Cell 5 END.*\\[4,3\\].*row offset 80 m.*UNKNOWN"),
                v(""),
              ]),
            ])
            |> ignore
            let endpoint = @host.checked(() => {
              call(page, "locator", [
                v("#study-route-map circle[aria-label*=\"Cell 5\"]"),
              ])
            })
            wait(() => call(endpoint, "focus", [])) |> ignore
            wait(() => call(prop(page, "keyboard"), "press", [v("Enter")]))
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              wait(() => {
                call(
                  call(page, "locator", [v("#study-map-detail")]),
                  "textContent",
                  [],
                )
              }),
              make(global_value("RegExp"), [v("Cell 5 END"), v("")]),
            ])
            |> ignore
            let line = @host.checked(() => {
              call(page, "locator", [
                v("#study-route-map line[aria-label*=\"Segment 4\"]"),
              ])
            })
            wait(() => call(line, "focus", [])) |> ignore
            wait(() => call(prop(page, "keyboard"), "press", [v("Space")]))
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "match", [
              wait(() => {
                call(
                  call(page, "locator", [v("#study-map-detail")]),
                  "textContent",
                  [],
                )
              }),
              make(global_value("RegExp"), [
                v("UNKNOWN.*slope, distance and acceptance unknown"),
                v(""),
              ]),
            ])
            |> ignore
            let rendered = wait(() => {
              call(
                call(page, "locator", [v("#study-route-map")]),
                "textContent",
                [],
              )
            })
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  rendered,
                  make(global_value("RegExp"), [
                    v("Frozen terrain: terrain\\/route.csv"),
                    v(""),
                  ]),
                ],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "match",
                [
                  rendered,
                  make(global_value("RegExp"), [
                    v("Declared frame: local-test-grid row\\/column"),
                    v(""),
                  ]),
                ],
              )
            })
            |> ignore
            let positions = sequence([])
            let circles = call(page, "locator", [
              v("#study-route-map circle[aria-label]"),
            ])
            let count = wait(() => call(circles, "count", []))
            for i in 0..<@host.number(count).to_int() {
              let node = call(circles, "nth", [v(i)])
              let name = wait(() => {
                call(node, "getAttribute", [v("aria-label")])
              })
              let x = wait(() => call(node, "getAttribute", [v("cx")]))
              let y = wait(() => call(node, "getAttribute", [v("cy")]))
              call(positions, "push", [
                obj([
                  ("name", name),
                  ("x", v(@host.number(x))),
                  ("y", v(@host.number(y))),
                ]),
              ])
              |> ignore
            }
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "equal",
                [prop(positions, "length"), v(5)],
              )
            })
            |> ignore
            @host.checked(() => {
              call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
                v(
                  scalar(lookup(positions, v(4)), "y") >
                  scalar(lookup(positions, v(3)), "y"),
                ),
              ])
            })
            |> ignore
            @host.checked(() => {
              call(prop(prop(api_bindings, "dependency_0"), "default"), "ok", [
                call(positions, "every", [
                  v((point : V) => {
                    v(
                      same(prop(point, "x"), prop(lookup(positions, v(0)), "x")),
                    )
                  }),
                ]),
              ])
            })
            |> ignore
            let storage_after = wait(() => call(context, "storageState", []))
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [storage_after, storage_before],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [mutations, sequence([])],
              )
            })
            |> ignore
            wait(() => {
              call(
                call(page, "locator", [v("#study-export-session")]),
                "fill",
                [v("q11-b")],
              )
            })
            |> ignore
            let download_promise = @host.checked(() => {
              call(page, "waitForEvent", [v("download")])
            })
            wait(() => {
              call(call(page, "locator", [v("#study-export")]), "click", [])
            })
            |> ignore
            let download = wait(() => download_promise)
            let download_path = @host.checked(() => {
              invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                root,
                v("exact-result.json"),
              ])
            })
            wait(() => call(download, "saveAs", [download_path])) |> ignore
            let study = {
              let pending_item = invoke(
                prop(prop(api_bindings, "dependency_7"), "readStudy"),
                [
                  wait(() => {
                    invoke(
                      prop(prop(api_bindings, "dependency_2"), "readFile"),
                      [fixture, v("utf8")],
                    )
                  }),
                ],
              )
              wait(() => pending_item)
            }
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
                  download_path,
                  v("utf8"),
                ])
              }),
              prop(lookup(prop(study, "alternatives"), v(1)), "resultText"),
            ])
            |> ignore
            wait(() => {
              call(call(page, "locator", [v("#study-file")]), "setInputFiles", [
                obj([
                  ("name", v("invalid.json")),
                  ("mimeType", v("application/json")),
                  (
                    "buffer",
                    call(global_value("Buffer"), "from", [v("{broken")]),
                  ),
                ]),
              ])
            })
            |> ignore
            wait_for_text(page, "#study-status", "JSON")
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              wait(() => {
                call(
                  call(page, "locator", [v("#study-map-session")]),
                  "inputValue",
                  [],
                )
              }),
              v("1"),
            ])
            |> ignore
            wait(() => {
              call(call(page, "locator", [v("#study-reviewer")]), "fill", [
                v("Unsaved reviewer"),
              ])
            })
            |> ignore
            // Upload the same file twice. Chromium can suppress the second change
            // event for repeated filesystem paths. Each selection needs its own File.
            let revised_bytes = wait(() => {
              invoke(prop(prop(api_bindings, "dependency_2"), "readFile"), [
                make(global_value("URL"), [
                  v("./fixtures/mission-study-revised.json"),
                  prop(prop(api_bindings, "meta"), "url"),
                ]),
              ])
            })
            let revised = obj([
              ("name", v("mission-study-revised.json")),
              ("mimeType", v("application/json")),
              ("buffer", revised_bytes),
            ])
            wait(() => {
              call(call(page, "locator", [v("#study-file")]), "setInputFiles", [
                revised,
              ])
            })
            |> ignore
            wait_for_text(page, "#study-status", "Save or explicitly discard")
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              wait(() => {
                call(
                  call(page, "locator", [v("#study-reviewer")]),
                  "inputValue",
                  [],
                )
              }),
              v("Unsaved reviewer"),
            ])
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              wait(() => {
                call(
                  call(page, "locator", [v("#study-map-session")]),
                  "inputValue",
                  [],
                )
              }),
              v("1"),
            ])
            |> ignore
            if truthy(
                prop(
                  prop(global_value("process"), "env"),
                  "MOONMOON_BROWSER_PROOF_DIR",
                ),
              ) {
              let out_value = prop(
                prop(global_value("process"), "env"),
                "MOONMOON_BROWSER_PROOF_DIR",
              )
              wait(() => {
                invoke(prop(prop(api_bindings, "dependency_2"), "mkdir"), [
                  out_value,
                  obj([("recursive", v(true))]),
                ])
              })
              |> ignore
              wait(() => {
                call(
                  call(page, "locator", [v("#study-route-map")]),
                  "screenshot",
                  [
                    obj([
                      (
                        "path",
                        invoke(
                          prop(prop(api_bindings, "dependency_4"), "join"),
                          [
                            out_value,
                            v("frozen-route-map-unknown-extension.png"),
                          ],
                        ),
                      ),
                    ]),
                  ],
                )
              })
              |> ignore
              ({
                let pending_item = invoke(
                  prop(prop(api_bindings, "dependency_2"), "writeFile"),
                  [
                    invoke(prop(prop(api_bindings, "dependency_4"), "join"), [
                      out_value,
                      v("served-browser-proof.json"),
                    ]),
                    combine(
                      call(global_value("JSON"), "stringify", [
                        obj([
                          ("origin", prop(host, "origin")),
                          ("rendered_text", rendered),
                          ("positions", positions),
                          (
                            "study_digest",
                            prop(prop(study, "envelope"), "dossier_digest"),
                          ),
                          (
                            "exported_result_digest",
                            {
                              let pending_item = invoke(
                                prop(
                                  prop(api_bindings, "dependency_7"),
                                  "sha256",
                                ),
                                [
                                  wait(() => {
                                    invoke(
                                      prop(
                                        prop(api_bindings, "dependency_2"),
                                        "readFile",
                                      ),
                                      [download_path, v("utf8")],
                                    )
                                  }),
                                ],
                              )
                              wait(() => pending_item)
                            },
                          ),
                          ("storage_unchanged_by_map", v(true)),
                          ("map_execution_requests", mutations),
                          ("external_requests_blocked", external),
                          ("page_errors", errors),
                        ]),
                        absent,
                        v(2),
                      ]),
                      v("\n"),
                    ),
                  ],
                )
                wait(() => pending_item)
              })
              |> ignore
            }
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [external, sequence([])],
              )
            })
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [errors, sequence([])],
              )
            })
            |> ignore
            wait(() => {
              call(call(page, "locator", [v("#study-discard")]), "click", [])
            })
            |> ignore
            wait_for_text(page, "#study-status", "Reopened the exact")
            wait(() => {
              call(call(page, "locator", [v("#study-file")]), "setInputFiles", [
                revised,
              ])
            })
            |> ignore
            wait_for_text(page, "#study-route-map", "local-study / r2")
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              wait(() => {
                call(
                  call(page, "locator", [v("#study-map-session")]),
                  "inputValue",
                  [],
                )
              }),
              v("0"),
            ])
            |> ignore
            call(prop(prop(api_bindings, "dependency_0"), "default"), "equal", [
              wait(() => {
                call(
                  call(page, "locator", [v("#study-map-overlay")]),
                  "isChecked",
                  [],
                )
              }),
              v(false),
            ])
            |> ignore
            @host.checked(() => {
              call(
                prop(prop(api_bindings, "dependency_0"), "default"),
                "deepEqual",
                [mutations, sequence([])],
              )
            })
            |> ignore
            fallthrough
          })
          wait(() => optional_method(browser, "close", [])) |> ignore
          wait(() => call(host, "close", [])) |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => return @host.reject(thrown)
          }
          undef()
        })
      }),
    ])
    |> ignore
    obj([])
  })
}
