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
  string,
  number,
  same,
  obj,
  merge,
  sequence,
  entries,
  fallback,
  coalesce,
  then_value,
  type_name,
  throw_value,
}

///|
let api_bindings : V = obj([])

///|
let moonrobo_root : Ref[V] = Ref(undef())

///|
let moon_bin : Ref[V] = Ref(undef())

///|
fn run_live_evidence() -> V {
  let result_value = invoke(
    prop(prop(api_bindings, "dependency_0"), "spawnSync"),
    [
      moon_bin.val,
      sequence([
        v("run"),
        v("cmd/moonmoon_suite_evidence"),
        v("--target"),
        v("native"),
      ]),
      obj([("cwd", moonrobo_root.val), ("encoding", v("utf8"))]),
    ],
  )
  if truthy(prop(result_value, "error")) {
    return throw_value(prop(result_value, "error"))
  }
  if truthy(v(!same(prop(result_value, "status"), v(0)))) {
    return throw_value(
      make(global_value("Error"), [
        call(
          call(
            sequence([
              v("MoonRobo live suite evidence export failed"),
              prop(result_value, "stdout"),
              prop(result_value, "stderr"),
            ]),
            "filter",
            [global_value("Boolean")],
          ),
          "join",
          [v("\n")],
        ),
      ]),
    )
  }
  return call(global_value("JSON"), "parse", [prop(result_value, "stdout")])
}

///|
fn require_field(value : V, field : V, type_value : V) -> V {
  if truthy(v(!same(v(type_name(lookup(value, field))), type_value))) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live MoonRobo suite evidence field " +
          string(field) +
          " must be " +
          string(type_value),
        ),
      ]),
    )
  }
  undef()
}

///|
fn validate_live_evidence(evidence : V) -> V {
  for
    field in entries(
      sequence([
        v("evidence_id"),
        v("regeneration_mode"),
        v("contract_id"),
        v("robot_id"),
        v("walk_clip_id"),
        v("source"),
        v("status"),
      ]),
    ) {
    require_field(evidence, field, v("string")) |> ignore
  }
  for
    field in entries(
      sequence([
        v("sample_count"),
        v("profile_joint_count"),
        v("required_motion_joint_count"),
        v("authored_joint_sample_count"),
        v("authored_motion_sample_count"),
        v("authored_contact_frame_count"),
        v("authored_motor_frame_count"),
        v("active_contact_frame_count"),
        v("loaded_contact_count"),
        v("driven_motor_frame_count"),
        v("motor_review_count"),
        v("contact_review_count"),
        v("blocker_count"),
      ]),
    ) {
    require_field(evidence, field, v("number")) |> ignore
  }
  require_field(evidence, v("ready"), v("boolean")) |> ignore
  if truthy(
      v(
        !truthy(
          call(global_value("Array"), "isArray", [prop(evidence, "blockers")]),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("live MoonRobo suite evidence blockers must be an array"),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(evidence, "regeneration_mode"),
          v("live-moonrobo-typed-adapter"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "unexpected live MoonRobo regeneration mode: " +
          string(prop(evidence, "regeneration_mode")),
        ),
      ]),
    )
  }
  if truthy(
      fallback(v(!truthy(prop(evidence, "ready"))), () => {
        v(
          !same(
            prop(evidence, "status"),
            v("moonmoon-noetix-live-suite-evidence-ready"),
          ),
        )
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live MoonRobo suite evidence is not ready: " +
          string(prop(evidence, "status")),
        ),
      ]),
    )
  }
  if truthy(
      fallback(v(!same(prop(evidence, "blocker_count"), v(0))), () => {
        v(!same(prop(prop(evidence, "blockers"), "length"), v(0)))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live MoonRobo suite evidence reported blockers: " +
          string(call(prop(evidence, "blockers"), "join", [v(", ")])),
        ),
      ]),
    )
  }
  if truthy(v(!same(prop(evidence, "sample_count"), v(24)))) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live MoonRobo suite evidence sample_count must be 24, got " +
          string(prop(evidence, "sample_count")),
        ),
      ]),
    )
  }
  if truthy(
      fallback(
        fallback(
          fallback(
            v(
              !same(
                prop(evidence, "authored_joint_sample_count"),
                prop(evidence, "sample_count"),
              ),
            ),
            () => {
              v(
                !same(
                  prop(evidence, "authored_motion_sample_count"),
                  prop(evidence, "sample_count"),
                ),
              )
            },
          ),
          () => {
            v(
              !same(
                prop(evidence, "authored_contact_frame_count"),
                prop(evidence, "sample_count"),
              ),
            )
          },
        ),
        () => {
          v(
            !same(
              prop(evidence, "authored_motor_frame_count"),
              prop(evidence, "sample_count"),
            ),
          )
        },
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("live MoonRobo suite evidence sample tables are not aligned"),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(evidence, "active_contact_frame_count"),
          prop(evidence, "sample_count"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("live MoonRobo suite evidence did not keep every frame supported"),
      ]),
    )
  }
  if truthy(
      v(
        number(prop(evidence, "loaded_contact_count")) <
        number(prop(evidence, "sample_count")),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("live MoonRobo suite evidence did not load enough active contacts"),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(evidence, "driven_motor_frame_count"),
          prop(evidence, "sample_count"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("live MoonRobo suite evidence did not drive every motor frame"),
      ]),
    )
  }
  if truthy(
      fallback(v(!same(prop(evidence, "motor_review_count"), v(0))), () => {
        v(!same(prop(evidence, "contact_review_count"), v(0)))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("live MoonRobo suite evidence reported contact or motor reviews"),
      ]),
    )
  }
  undef()
}

///|
fn validate_against_runtime_bridge(evidence : V) -> V {
  if truthy(
      v(
        !same(
          prop(
            prop(
              prop(api_bindings, "dependency_3"),
              "MOONROBO_NOETIX_LIVE_SUITE_EVIDENCE",
            ),
            "regeneration_mode",
          ),
          v("live-moonrobo-typed-adapter"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("runtime MoonRobo bridge did not carry live suite evidence"),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(evidence, "walk_clip_id"),
          prop(
            prop(
              prop(api_bindings, "dependency_3"),
              "MOONROBO_NOETIX_WALK_CLIP",
            ),
            "clip_id",
          ),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("runtime MoonRobo clip id does not match live suite evidence"),
      ]),
    )
  }
  if truthy(
      v(
        !truthy(
          call(
            prop(
              prop(
                prop(api_bindings, "dependency_3"),
                "MOONROBO_NOETIX_WALK_CLIP",
              ),
              "source",
            ),
            "endsWith",
            [v("#live-runtime")],
          ),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("runtime MoonRobo clip source does not mark live runtime generation"),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(evidence, "sample_count"),
          prop(
            prop(
              prop(api_bindings, "dependency_3"),
              "MOONROBO_NOETIX_WALK_CLIP",
            ),
            "sample_count",
          ),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("runtime MoonRobo sample count does not match live suite evidence"),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(evidence, "required_motion_joint_count"),
          prop(
            prop(
              prop(
                prop(api_bindings, "dependency_3"),
                "MOONROBO_NOETIX_WALK_CLIP",
              ),
              "required_joint_ids",
            ),
            "length",
          ),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "runtime MoonRobo required joint count does not match live suite evidence",
        ),
      ]),
    )
  }
  if truthy(
      fallback(
        fallback(
          fallback(
            v(
              !same(
                prop(evidence, "authored_joint_sample_count"),
                prop(
                  prop(
                    prop(
                      prop(api_bindings, "dependency_3"),
                      "MOONROBO_NOETIX_WALK_CLIP",
                    ),
                    "authored_joint_samples",
                  ),
                  "length",
                ),
              ),
            ),
            () => {
              v(
                !same(
                  prop(evidence, "authored_motion_sample_count"),
                  prop(
                    prop(
                      prop(
                        prop(api_bindings, "dependency_3"),
                        "MOONROBO_NOETIX_WALK_CLIP",
                      ),
                      "authored_motion_samples",
                    ),
                    "length",
                  ),
                ),
              )
            },
          ),
          () => {
            v(
              !same(
                prop(evidence, "authored_contact_frame_count"),
                prop(
                  prop(
                    prop(
                      prop(api_bindings, "dependency_3"),
                      "MOONROBO_NOETIX_WALK_CLIP",
                    ),
                    "authored_contact_frames",
                  ),
                  "length",
                ),
              ),
            )
          },
        ),
        () => {
          v(
            !same(
              prop(evidence, "authored_motor_frame_count"),
              prop(
                prop(
                  prop(
                    prop(api_bindings, "dependency_3"),
                    "MOONROBO_NOETIX_WALK_CLIP",
                  ),
                  "authored_motor_frames",
                ),
                "length",
              ),
            ),
          )
        },
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "runtime MoonRobo authored sample tables do not match live suite evidence",
        ),
      ]),
    )
  }
  validate_mesh_assets(
    prop(prop(api_bindings, "dependency_3"), "MOONROBO_NOETIX_WALK_CLIP"),
    v("runtime MoonRobo"),
  )
  |> ignore
  undef()
}

///|
fn validate_against_generated_bridge(evidence : V) -> V {
  if truthy(
      v(
        !same(
          prop(evidence, "walk_clip_id"),
          prop(
            prop(
              prop(api_bindings, "dependency_2"),
              "MOONROBO_NOETIX_WALK_CLIP",
            ),
            "clip_id",
          ),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("generated MoonRobo clip id does not match live suite evidence"),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(evidence, "sample_count"),
          prop(
            prop(
              prop(api_bindings, "dependency_2"),
              "MOONROBO_NOETIX_WALK_CLIP",
            ),
            "sample_count",
          ),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("generated MoonRobo sample count does not match live suite evidence"),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(evidence, "required_motion_joint_count"),
          prop(
            prop(
              prop(
                prop(api_bindings, "dependency_2"),
                "MOONROBO_NOETIX_WALK_CLIP",
              ),
              "required_joint_ids",
            ),
            "length",
          ),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "generated MoonRobo required joint count does not match live suite evidence",
        ),
      ]),
    )
  }
  if truthy(
      fallback(
        fallback(
          fallback(
            v(
              !same(
                prop(evidence, "authored_joint_sample_count"),
                prop(
                  prop(
                    prop(
                      prop(api_bindings, "dependency_2"),
                      "MOONROBO_NOETIX_WALK_CLIP",
                    ),
                    "authored_joint_samples",
                  ),
                  "length",
                ),
              ),
            ),
            () => {
              v(
                !same(
                  prop(evidence, "authored_motion_sample_count"),
                  prop(
                    prop(
                      prop(
                        prop(api_bindings, "dependency_2"),
                        "MOONROBO_NOETIX_WALK_CLIP",
                      ),
                      "authored_motion_samples",
                    ),
                    "length",
                  ),
                ),
              )
            },
          ),
          () => {
            v(
              !same(
                prop(evidence, "authored_contact_frame_count"),
                prop(
                  prop(
                    prop(
                      prop(api_bindings, "dependency_2"),
                      "MOONROBO_NOETIX_WALK_CLIP",
                    ),
                    "authored_contact_frames",
                  ),
                  "length",
                ),
              ),
            )
          },
        ),
        () => {
          v(
            !same(
              prop(evidence, "authored_motor_frame_count"),
              prop(
                prop(
                  prop(
                    prop(api_bindings, "dependency_2"),
                    "MOONROBO_NOETIX_WALK_CLIP",
                  ),
                  "authored_motor_frames",
                ),
                "length",
              ),
            ),
          )
        },
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "generated MoonRobo authored sample tables do not match live suite evidence",
        ),
      ]),
    )
  }
  validate_mesh_assets(
    prop(prop(api_bindings, "dependency_2"), "MOONROBO_NOETIX_WALK_CLIP"),
    v("generated MoonRobo"),
  )
  |> ignore
  undef()
}

///|
fn validate_mesh_assets(clip : V, label : V) -> V {
  if truthy(
      fallback(
        v(
          !truthy(
            call(global_value("Array"), "isArray", [
              prop(clip, "visual_mesh_assets"),
            ]),
          ),
        ),
        () => v(same(prop(prop(clip, "visual_mesh_assets"), "length"), v(0))),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(string(label) + " bridge did not carry visual_mesh_assets"),
      ]),
    )
  }
  let base_mesh = call(prop(clip, "visual_mesh_assets"), "find", [
    v((asset : V) => v(same(prop(asset, "link_id"), v("base_link")))),
  ])
  if truthy(v(!truthy(base_mesh))) {
    return throw_value(
      make(global_value("Error"), [
        v(string(label) + " bridge did not carry base_link mesh asset"),
      ]),
    )
  }
  if truthy(
      v(
        !truthy(
          call(prop(base_mesh, "local_path"), "endsWith", [
            v("examples/noetix-e1/e1_asm_251028/meshes/base_link.STL"),
          ]),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          string(label) +
          " bridge carried unexpected base_link mesh path: " +
          string(prop(base_mesh, "local_path")),
        ),
      ]),
    )
  }
  if truthy(
      fallback(
        fallback(v(!same(prop(base_mesh, "format"), v("stl"))), () => {
          v(!same(prop(base_mesh, "status"), v("moonrobo-stl-mesh-referenced")))
        }),
        () => v(number(prop(base_mesh, "byte_length")) <= 0.0),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          string(label) +
          " bridge carried an invalid base_link STL mesh reference",
        ),
      ]),
    )
  }
  if truthy(
      fallback(
        v(
          !truthy(
            call(
              sequence([v("moonrobo-repository"), v("moonsuite-input-cache")]),
              "includes",
              [prop(base_mesh, "resolved_from")],
            ),
          ),
        ),
        () => {
          then_value(
            v(
              !truthy(
                call(prop(base_mesh, "moonrobo_path"), "startsWith", [
                  v("moonrobo://"),
                ]),
              ),
            ),
            () => {
              v(
                !truthy(
                  call(prop(base_mesh, "moonrobo_path"), "startsWith", [
                    v("moonsuite-input://"),
                  ]),
                ),
              )
            },
          )
        },
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          string(label) +
          " bridge carried an unqualified base_link asset identity",
        ),
      ]),
    )
  }
  if truthy(
      fallback(
        v(!same(prop(prop(clip, "visual_mesh_assets"), "length"), v(25))),
        () => {
          call(prop(clip, "visual_mesh_assets"), "some", [
            v((asset : V) => {
              fallback(
                fallback(
                  fallback(
                    fallback(v(!same(prop(asset, "format"), v("stl"))), () => {
                      v(
                        !same(
                          prop(asset, "status"),
                          v("moonrobo-stl-mesh-referenced"),
                        ),
                      )
                    }),
                    () => {
                      call(prop(asset, "moonrobo_path"), "startsWith", [v("/")])
                    },
                  ),
                  () => {
                    call(prop(asset, "moonrobo_path"), "includes", [
                      v("/Workspace/"),
                    ])
                  },
                ),
                () => {
                  call(prop(asset, "moonrobo_path"), "includes", [
                    v("/Downloads/"),
                  ])
                },
              )
            }),
          ])
        },
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(string(label) + " bridge must carry 25 referenced E1 STL mesh assets"),
      ]),
    )
  }
  undef()
}

///|
let evidence : Ref[V] = Ref(undef())

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  moonrobo_root.val = invoke(
    prop(prop(api_bindings, "dependency_1"), "fileURLToPath"),
    [
      make(global_value("URL"), [
        v("../../../moonrobo"),
        prop(prop(api_bindings, "meta"), "url"),
      ]),
    ],
  )
  moon_bin.val = coalesce(
    prop(prop(global_value("process"), "env"), "MOON_BIN"),
    () => v("moon"),
  )
  evidence.val = run_live_evidence()
  validate_live_evidence(evidence.val) |> ignore
  validate_against_runtime_bridge(evidence.val) |> ignore
  validate_against_generated_bridge(evidence.val) |> ignore
  call(global_value("console"), "log", [
    v(
      "Live MoonRobo suite evidence check passed: " +
      string(prop(evidence.val, "sample_count")) +
      " samples, " +
      string(prop(evidence.val, "loaded_contact_count")) +
      " loaded contacts, " +
      string(prop(evidence.val, "driven_motor_frame_count")) +
      " driven motor frames",
    ),
  ])
  |> ignore
  obj([])
}
