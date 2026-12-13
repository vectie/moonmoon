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
  spread,
  fallback,
  then_value,
  optional_lookup,
  type_name,
  wait,
  promise,
  scalar,
  throw_value,
  wrap_async,
  fallthrough,
  absent,
}

///|
let k_study_archive_limit_bytes : V = v(32.0 * 1024.0 * 1024.0)

///|
let encoder : V = make(global_value("TextEncoder"), [])

///|
let need : V = v((ok : V, message : V) => {
  if truthy(v(!truthy(ok))) {
    return throw_value(invoke(global_value("Error"), [message]))
  }
  undef()
})

///|
let contract : V = v("moonmoon.reviewed-study-archive.v1")

///|
fn create_study_archive(record_text : V, read_record : V, hash : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [
        then_value(v(same(v(type_name(record_text)), v("string"))), () => {
          v(
            scalar(call(encoder, "encode", [record_text]), "length") <=
            24.0 * 1024.0 * 1024.0,
          )
        }),
        v(
          "Saved record exceeds the 24 MiB archive record limit; keep the original browser record",
        ),
      ])
    })
    |> ignore
    let loaded = wait(() => invoke(read_record, [record_text]))
    let text = call(global_value("JSON"), "stringify", [
      obj([
        ("contract_id", contract),
        ("authority", v("digital-only")),
        ("physical_readiness", v(false)),
        ("reviewer_identity", v("unverified")),
        ("study_id", prop(prop(prop(loaded, "study"), "dossier"), "study_id")),
        ("revision", prop(prop(prop(loaded, "study"), "dossier"), "revision")),
        (
          "dossier_digest",
          prop(prop(prop(loaded, "study"), "envelope"), "dossier_digest"),
        ),
        ("record_digest", wait(() => invoke(hash, [record_text]))),
        ("record_text", record_text),
      ]),
    ])
    @host.checked(() => {
      invoke(need, [
        v(
          scalar(call(encoder, "encode", [text]), "length") <=
          number(k_study_archive_limit_bytes),
        ),
        v(
          "Archive exceeds the 32 MiB transfer limit; keep the original browser record",
        ),
      ])
    })
    |> ignore
    return text
  })
}

///|
fn read_study_archive(text : V, read_record : V, hash : V) -> V {
  promise(() => {
    @host.checked(() => {
      invoke(need, [
        then_value(v(same(v(type_name(text)), v("string"))), () => {
          v(
            scalar(call(encoder, "encode", [text]), "length") <=
            number(k_study_archive_limit_bytes),
          )
        }),
        v("Choose a reviewed-study archive of at most 32 MiB"),
      ])
    })
    |> ignore
    let archive = @host.checked(() => {
      call(global_value("JSON"), "parse", [text])
    })
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(
            then_value(v(same(opt(archive, "contract_id"), contract)), () => {
              v(same(prop(archive, "authority"), v("digital-only")))
            }),
            () => v(same(prop(archive, "physical_readiness"), v(false))),
          ),
          () => v(same(prop(archive, "reviewer_identity"), v("unverified"))),
        ),
        v("Unsupported archive or non-digital authority"),
      ])
    })
    |> ignore
    @host.checked(() => {
      invoke(need, [
        then_value(
          v(same(v(type_name(prop(archive, "record_text"))), v("string"))),
          () => {
            v(
              scalar(
                call(encoder, "encode", [prop(archive, "record_text")]),
                "length",
              ) <=
              24.0 * 1024.0 * 1024.0,
            )
          },
        ),
        v("Archived record exceeds the 24 MiB record limit"),
      ])
    })
    |> ignore
    ({
      let arguments : FixedArray[V] = [
        v(
          same(
            wait(() => invoke(hash, [prop(archive, "record_text")])),
            prop(archive, "record_digest"),
          ),
        ),
        v("Archived record digest changed"),
      ]
      @host.checked(() => invoke(need, arguments))
    })
    |> ignore
    let loaded = wait(() => invoke(read_record, [prop(archive, "record_text")]))
    @host.checked(() => {
      invoke(need, [
        then_value(
          then_value(
            v(
              same(
                prop(archive, "study_id"),
                prop(prop(prop(loaded, "study"), "dossier"), "study_id"),
              ),
            ),
            () => {
              v(
                same(
                  prop(archive, "revision"),
                  prop(prop(prop(loaded, "study"), "dossier"), "revision"),
                ),
              )
            },
          ),
          () => {
            v(
              same(
                prop(archive, "dossier_digest"),
                prop(prop(prop(loaded, "study"), "envelope"), "dossier_digest"),
              ),
            )
          },
        ),
        v("Archive identity differs from its frozen dossier"),
      ])
    })
    |> ignore
    return merge([
      obj([]),
      loaded,
      obj([
        ("archive", archive),
        ("archiveDigest", wait(() => invoke(hash, [text]))),
      ]),
    ])
  })
}

///|
fn bind_study_archive(document : V, panel : V, actions : V) -> V {
  let element = v((tag : V, text : V, suffix : V) => {
    let node = call(document, "createElement", [tag])
    if truthy(v(!same(text, undef()))) {
      put(node, "textContent", text) |> ignore
    }
    if truthy(suffix) {
      put(node, "id", combine(v("study-archive-"), suffix)) |> ignore
    }
    return node
  })
  let host = invoke(element, [v("section"), undef(), v("panel")])
  call(host, "appendChild", [
    invoke(element, [v("h3"), v("Move a reviewed study between browsers")]),
  ])
  |> ignore
  call(host, "appendChild", [
    invoke(element, [
      v("p"),
      v(
        "Download the saved dossier, digital review and review history together. Inspect a local archive before restoring its exact study/revision into an unused browser slot. Reviewer names are unauthenticated claims; no simulation or physical authority is transferred.",
      ),
    ]),
  ])
  |> ignore
  let download = invoke(element, [
    v("button"),
    v("Download saved reviewed-study archive"),
    v("download"),
  ])
  put(download, "type", v("button")) |> ignore
  call(host, "appendChild", [download]) |> ignore
  let label = invoke(element, [
    v("label"),
    v("Local reviewed-study archive JSON (up to 32 MiB)"),
  ])
  let file = invoke(element, [v("input"), undef(), v("file")])
  put(file, "type", v("file")) |> ignore
  put(file, "accept", v(".json,application/json")) |> ignore
  call(label, "appendChild", [file]) |> ignore
  call(host, "appendChild", [label]) |> ignore
  let preview = invoke(element, [v("pre"), v(""), v("preview")])
  call(host, "appendChild", [preview]) |> ignore
  let restore = invoke(element, [
    v("button"),
    v("Restore reviewed archive into unused slot"),
    v("restore"),
  ])
  put(restore, "type", v("button")) |> ignore
  put(restore, "disabled", v(true)) |> ignore
  call(host, "appendChild", [restore]) |> ignore
  let clear = invoke(element, [
    v("button"),
    v("Clear archive preview"),
    v("clear"),
  ])
  put(clear, "type", v("button")) |> ignore
  call(host, "appendChild", [clear]) |> ignore
  let status = invoke(element, [
    v("p"),
    v("No archive selected. Downloads and restores require an explicit action."),
    v("status"),
  ])
  put(status, "role", v("status")) |> ignore
  put(status, "ariaLive", v("polite")) |> ignore
  call(host, "appendChild", [status]) |> ignore
  call(panel, "appendChild", [host]) |> ignore
  let mut staged = absent
  let mut generation = v(0)
  let mut exporting = v(false)
  let mut restoring = v(false)
  let reset = v(() => {
    ({
      let prior = generation
      ({
        generation = combine(generation, v(1))
        generation
      })
      |> ignore
      prior
    })
    |> ignore
    ({
      staged = absent
      staged
    })
    |> ignore
    put(preview, "textContent", v("")) |> ignore
    put(restore, "disabled", v(true)) |> ignore
    put(file, "value", v("")) |> ignore
    undef()
  })
  call(clear, "addEventListener", [
    v("click"),
    v(() => {
      if truthy(restoring) {
        return undef()
      }
      invoke(reset, []) |> ignore
      put(
        status,
        "textContent",
        v(
          "Archive preview cleared. Open study and saved evidence are unchanged.",
        ),
      )
      |> ignore
      undef()
    }),
  ])
  |> ignore
  call(file, "addEventListener", [
    v("change"),
    v(() => {
      promise(() => {
        if truthy(restoring) {
          return undef()
        }
        let chosen = optional_lookup(prop(file, "files"), v(0))
        @host.checked(() => invoke(reset, [])) |> ignore
        let token = generation
        let attempted = wrap_async(() => {
          @host.checked(() => {
            invoke(need, [
              then_value(chosen, () => {
                v(
                  number(prop(chosen, "size")) <=
                  number(k_study_archive_limit_bytes),
                )
              }),
              v("Choose a local reviewed-study archive JSON of at most 32 MiB"),
            ])
          })
          |> ignore
          @host.checked(() => {
            put(
              status,
              "textContent",
              v(
                "Checking retained dossier, review history and exact archive identity…",
              ),
            )
          })
          |> ignore
          let text = wait(() => call(chosen, "text", []))
          let checked = wait(() => call(actions, "inspect", [text]))
          if truthy(v(!same(token, generation))) {
            return undef()
          }
          @host.checked(() => {
            staged = obj([("text", text), ("checked", checked)])
            staged
          })
          |> ignore
          @host.checked(() => put(restore, "disabled", v(false))) |> ignore
          let review = prop(checked, "review")
          @host.checked(() => {
            put(
              preview,
              "textContent",
              call(
                sequence(
                  spread([
                    sequence([
                      v(
                        "Study " +
                        string(
                          prop(
                            prop(prop(checked, "study"), "dossier"),
                            "study_id",
                          ),
                        ) +
                        " / " +
                        string(
                          prop(
                            prop(prop(checked, "study"), "dossier"),
                            "revision",
                          ),
                        ),
                      ),
                    ]),
                    sequence([
                      v(
                        "Archive bytes: " +
                        string(prop(checked, "archiveDigest")),
                      ),
                    ]),
                    sequence([
                      v(
                        "Record bytes: " +
                        string(prop(prop(checked, "archive"), "record_digest")),
                      ),
                    ]),
                    sequence([
                      v(
                        "Frozen dossier: " +
                        string(
                          prop(
                            prop(prop(checked, "study"), "envelope"),
                            "dossier_digest",
                          ),
                        ),
                      ),
                    ]),
                    sequence([
                      v(
                        "Site " +
                        string(
                          prop(
                            prop(
                              prop(prop(checked, "study"), "dossier"),
                              "site",
                            ),
                            "site_id",
                          ),
                        ) +
                        "; frame " +
                        string(
                          prop(
                            prop(
                              prop(prop(checked, "study"), "dossier"),
                              "site",
                            ),
                            "frame",
                          ),
                        ) +
                        "; coverage " +
                        string(
                          prop(
                            prop(
                              prop(prop(checked, "study"), "dossier"),
                              "site",
                            ),
                            "coverage",
                          ),
                        ) +
                        "; uncertainty " +
                        string(
                          prop(
                            prop(
                              prop(prop(checked, "study"), "dossier"),
                              "site",
                            ),
                            "uncertainty",
                          ),
                        ),
                      ),
                    ]),
                    sequence([
                      v(
                        string(
                          prop(
                            prop(prop(checked, "study"), "alternatives"),
                            "length",
                          ),
                        ) +
                        " alternatives; " +
                        string(prop(prop(checked, "reviewHistory"), "length")) +
                        " earlier review claims",
                      ),
                    ]),
                    sequence([
                      if truthy(review) {
                        v(
                          "Current digital review claim: " +
                          string(prop(review, "reviewer")) +
                          "\nChoice: " +
                          string(prop(review, "choice")) +
                          "\nReason: " +
                          string(prop(review, "rationale")),
                        )
                      } else {
                        v("No current named review; review remains required.")
                      },
                    ]),
                    sequence([
                      v(
                        "Earlier review claims (retained order): " +
                        string(
                          call(global_value("JSON"), "stringify", [
                            prop(checked, "reviewHistory"),
                            absent,
                            v(2),
                          ]),
                        ),
                      ),
                    ]),
                    v(
                      call(global_value("Array"), "from", [
                        call(
                          prop(prop(checked, "study"), "alternatives"),
                          "map",
                          [
                            v((item : V) => {
                              v(
                                string(prop(item, "session_id")) +
                                ": " +
                                string(prop(prop(item, "result"), "result")) +
                                "; energy margin " +
                                string(
                                  prop(
                                    prop(prop(item, "result"), "energy"),
                                    "margin_wh",
                                  ),
                                ) +
                                " Wh; blockers: " +
                                string(
                                  fallback(
                                    call(
                                      prop(prop(item, "result"), "blockers"),
                                      "join",
                                      [v("; ")],
                                    ),
                                    () => v("none in this bounded simulation"),
                                  ),
                                ),
                              )
                            }),
                          ],
                        ),
                      ]),
                    ),
                    sequence([
                      v(
                        "Integrity checked only. Reviewer identity is unverified. Missing coverage and negative-energy blockers remain. Restore does not rerun, approve or replace the open study.",
                      ),
                    ]),
                  ]).cast(),
                ),
                "join",
                [v("\n\n")],
              ),
            )
          })
          |> ignore
          @host.checked(() => {
            put(
              status,
              "textContent",
              v(
                "Archive inspected. Review the identity and named claims, then restore explicitly. Existing study/revision slots cannot be overwritten or merged.",
              ),
            )
          })
          |> ignore
          fallthrough
        })
        match attempted {
          Ok(value) => if !same(value, fallthrough) { return value }
          Err(thrown) => {
            let error_value = thrown
            if truthy(v(same(token, generation))) {
              @host.checked(() => {
                put(
                  status,
                  "textContent",
                  v(
                    "Archive unavailable: " +
                    string(prop(error_value, "message")) +
                    ". No stored evidence changed.",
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
  call(download, "addEventListener", [
    v("click"),
    v(() => {
      promise(() => {
        if truthy(fallback(exporting, () => restoring)) {
          return undef()
        }
        @host.checked(() => {
          exporting = v(true)
          exporting
        })
        |> ignore
        @host.checked(() => put(download, "disabled", v(true))) |> ignore
        let attempted = wrap_async(() => {
          let result_value = wait(() => call(actions, "export", []))
          let url = @host.checked(() => {
            call(global_value("URL"), "createObjectURL", [
              make(global_value("Blob"), [
                sequence([prop(result_value, "text")]),
                obj([("type", v("application/json"))]),
              ]),
            ])
          })
          let attempted = wrap_async(() => {
            let link = @host.checked(() => {
              call(document, "createElement", [v("a")])
            })
            @host.checked(() => put(link, "href", url)) |> ignore
            @host.checked(() => {
              put(link, "download", prop(result_value, "filename"))
            })
            |> ignore
            @host.checked(() => call(link, "click", [])) |> ignore
            fallthrough
          })
          @host.checked(() => {
            call(global_value("URL"), "revokeObjectURL", [url])
          })
          |> ignore
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => return throw_value(thrown)
          }
          @host.checked(() => {
            put(
              status,
              "textContent",
              v(
                "Prepared reviewed-study archive download. It includes all frozen sources and private review text; choose recipients yourself. Download completion and receiving-browser persistence are not confirmed.",
              ),
            )
          })
          |> ignore
          fallthrough
        })
        {
          defer {
            @host.checked(() => {
              exporting = v(false)
              exporting
            })
            |> ignore
            @host.checked(() => put(download, "disabled", v(false))) |> ignore
          }
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => {
              let error_value = thrown
              @host.checked(() => {
                put(
                  status,
                  "textContent",
                  v(
                    "Archive download unavailable: " +
                    string(prop(error_value, "message")),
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
  call(restore, "addEventListener", [
    v("click"),
    v(() => {
      promise(() => {
        if truthy(
            fallback(fallback(v(!truthy(staged)), () => restoring), () =>
              exporting),
          ) {
          return undef()
        }
        let selected = staged
        @host.checked(() => {
          restoring = v(true)
          restoring
        })
        |> ignore
        @host.checked(() => put(restore, "disabled", v(true))) |> ignore
        @host.checked(() => put(clear, "disabled", v(true))) |> ignore
        @host.checked(() => put(file, "disabled", v(true))) |> ignore
        let attempted = wrap_async(() => {
          let identity = wait(() => {
            call(actions, "restore", [prop(selected, "text")])
          })
          @host.checked(() => invoke(reset, [])) |> ignore
          @host.checked(() => {
            put(
              status,
              "textContent",
              v(
                "Restored and read back " +
                string(identity) +
                ", including the exact digital review history. Use Find saved studies to open it. The current study is unchanged; reviewer identity remains unverified.",
              ),
            )
          })
          |> ignore
          fallthrough
        })
        {
          defer {
            @host.checked(() => {
              restoring = v(false)
              restoring
            })
            |> ignore
            @host.checked(() => put(restore, "disabled", v(!truthy(staged))))
            |> ignore
            @host.checked(() => put(clear, "disabled", v(false))) |> ignore
            @host.checked(() => put(file, "disabled", v(false))) |> ignore
          }
          match attempted {
            Ok(value) => if !same(value, fallthrough) { return value }
            Err(thrown) => {
              let error_value = thrown
              @host.checked(() => {
                put(
                  status,
                  "textContent",
                  v(
                    "Archive restore not confirmed: " +
                    string(prop(error_value, "message")) +
                    ". Keep the archive. If a save journal remains, reconcile the previewed identity before retrying. For a different identity than the open study, preserve open work and reload first, then enter its Study ID and Revision and choose Reconcile interrupted save. No existing record was intentionally replaced.",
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
  undef()
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  @host.set_thrower(prop(bindings, "throwValue"))
  obj([
    ("STUDY_ARCHIVE_LIMIT_BYTES", k_study_archive_limit_bytes),
    ("createStudyArchive", v(create_study_archive)),
    ("readStudyArchive", v(read_study_archive)),
    ("bindStudyArchive", v(bind_study_archive)),
  ])
}
