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
  lookup,
  truthy,
  string,
  same,
  obj,
  merge,
  sequence,
  entries,
  fallback,
  coalesce,
  optional_lookup,
  type_name,
  throw_value,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let target_path : Ref[V] = Ref(undef())

///|
let moon_bin : Ref[V] = Ref(undef())

///|
fn run_moonrobo_json(command : V) -> V {
  let result_value = invoke(
    prop(prop(api_bindings, "dependency_0"), "spawnSync"),
    [
      moon_bin.val,
      sequence([
        v("run"),
        command,
        v("--frozen"),
        v("--target"),
        v("native"),
        v("--strip"),
        v("-j"),
        v("1"),
      ]),
      obj([
        ("cwd", prop(prop(api_bindings, "dependency_3"), "moonroboRoot")),
        ("encoding", v("utf8")),
      ]),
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
              v("MoonRobo live command failed: " + string(command)),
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
fn require_array(value : V, field : V) -> V {
  if truthy(
      v(!truthy(call(global_value("Array"), "isArray", [lookup(value, field)]))),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo live clip field " + string(field) + " must be an array"),
      ]),
    )
  }
  undef()
}

///|
fn validate_contract(contract : V) -> V {
  if truthy(
      fallback(v(!truthy(prop(contract, "ready"))), () => {
        v(
          !same(
            prop(contract, "status"),
            v("moonmoon-noetix-locomotion-contract-ready"),
          ),
        )
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo live contract is not ready: " +
          string(prop(contract, "status")),
        ),
      ]),
    )
  }
  if truthy(
      fallback(v(!truthy(prop(contract, "walk_clip"))), () => {
        v(!same(v(type_name(prop(contract, "walk_clip"))), v("object")))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo live contract did not include walk_clip"),
      ]),
    )
  }
  let clip = prop(contract, "walk_clip")
  if truthy(
      fallback(v(!truthy(prop(clip, "ready"))), () => {
        v(!same(prop(clip, "status"), v("moonmoon-noetix-walk-clip-ready")))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo live walk clip is not ready: " +
          string(prop(clip, "status")),
        ),
      ]),
    )
  }
  if truthy(v(!same(prop(clip, "sample_count"), v(24)))) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo live walk clip sample_count must be 24, got " +
          string(prop(clip, "sample_count")),
        ),
      ]),
    )
  }
  for
    field in entries(
      sequence([
        v("foot_phase_sequence"),
        v("phase_labels"),
        v("foot_phase_specs"),
        v("required_joint_ids"),
        v("joint_anchors"),
        v("joint_curve_params"),
        v("authored_joint_samples"),
        v("authored_motion_samples"),
        v("authored_contact_frames"),
        v("authored_motor_frames"),
      ]),
    ) {
    require_array(clip, field) |> ignore
  }
  for
    field in entries(
      sequence([
        v("authored_joint_samples"),
        v("authored_motion_samples"),
        v("authored_contact_frames"),
        v("authored_motor_frames"),
      ]),
    ) {
    if truthy(
        v(
          !same(prop(lookup(clip, field), "length"), prop(clip, "sample_count")),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "MoonRobo live walk clip " +
            string(field) +
            " length does not match sample_count",
          ),
        ]),
      )
    }
  }
  return clip
}

///|
fn validate_evidence(evidence : V, clip : V) -> V {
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
          "MoonRobo live suite evidence is not ready: " +
          string(prop(evidence, "status")),
        ),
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
          "MoonRobo live suite evidence used unexpected mode: " +
          string(prop(evidence, "regeneration_mode")),
        ),
      ]),
    )
  }
  if truthy(v(!same(prop(evidence, "walk_clip_id"), prop(clip, "clip_id")))) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo live suite evidence clip id does not match live clip"),
      ]),
    )
  }
  if truthy(
      fallback(
        fallback(
          fallback(
            fallback(
              v(
                !same(
                  prop(evidence, "sample_count"),
                  prop(clip, "sample_count"),
                ),
              ),
              () => {
                v(
                  !same(
                    prop(evidence, "authored_joint_sample_count"),
                    prop(prop(clip, "authored_joint_samples"), "length"),
                  ),
                )
              },
            ),
            () => {
              v(
                !same(
                  prop(evidence, "authored_motion_sample_count"),
                  prop(prop(clip, "authored_motion_samples"), "length"),
                ),
              )
            },
          ),
          () => {
            v(
              !same(
                prop(evidence, "authored_contact_frame_count"),
                prop(prop(clip, "authored_contact_frames"), "length"),
              ),
            )
          },
        ),
        () => {
          v(
            !same(
              prop(evidence, "authored_motor_frame_count"),
              prop(prop(clip, "authored_motor_frames"), "length"),
            ),
          )
        },
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo live suite evidence counts do not match live clip"),
      ]),
    )
  }
  if truthy(
      fallback(
        fallback(
          fallback(
            fallback(v(!same(prop(evidence, "blocker_count"), v(0))), () => {
              v(!same(prop(evidence, "motor_review_count"), v(0)))
            }),
            () => v(!same(prop(evidence, "contact_review_count"), v(0))),
          ),
          () => {
            v(
              !same(
                prop(evidence, "active_contact_frame_count"),
                prop(clip, "sample_count"),
              ),
            )
          },
        ),
        () => {
          v(
            !same(
              prop(evidence, "driven_motor_frame_count"),
              prop(clip, "sample_count"),
            ),
          )
        },
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo live suite evidence did not clear review gates"),
      ]),
    )
  }
  undef()
}

///|
let contract : Ref[V] = Ref(undef())

///|
let evidence : Ref[V] = Ref(undef())

///|
let clip : Ref[V] = Ref(undef())

///|
let runtime_clip : Ref[V] = Ref(undef())

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  target_path.val = invoke(
    prop(prop(api_bindings, "dependency_2"), "fileURLToPath"),
    [
      make(global_value("URL"), [
        v("./.generated/live-moonrobo-noetix-clip.js"),
        prop(prop(api_bindings, "meta"), "url"),
      ]),
    ],
  )
  moon_bin.val = coalesce(
    prop(prop(global_value("process"), "env"), "MOON_BIN"),
    () => v("moon"),
  )
  contract.val = run_moonrobo_json(v("cmd/moonmoon_contract"))
  evidence.val = run_moonrobo_json(v("cmd/moonmoon_suite_evidence"))
  clip.val = validate_contract(contract.val)
  validate_evidence(evidence.val, clip.val) |> ignore
  runtime_clip.val = obj([
    ("clip_id", prop(clip.val, "clip_id")),
    ("source", v(string(prop(clip.val, "source")) + "#live-runtime")),
    (
      "contract_source",
      coalesce(
        opt(
          optional_lookup(prop(contract.val, "source_refs"), v(0)),
          "local_path",
        ),
        () => v("examples/noetix-e1/robot.json"),
      ),
    ),
    ("cycle_hz", prop(clip.val, "cycle_hz")),
    ("root_speed_mps", prop(clip.val, "root_speed_mps")),
    ("stride_m", prop(clip.val, "stride_m")),
    ("sample_count", prop(clip.val, "sample_count")),
    ("foot_phase_sequence", prop(clip.val, "foot_phase_sequence")),
    ("phase_labels", prop(clip.val, "phase_labels")),
    ("foot_phase_specs", prop(clip.val, "foot_phase_specs")),
    ("required_joint_ids", prop(clip.val, "required_joint_ids")),
    ("joint_anchors", prop(clip.val, "joint_anchors")),
    ("joint_curve_params", prop(clip.val, "joint_curve_params")),
    ("authored_joint_samples", prop(clip.val, "authored_joint_samples")),
    ("authored_motion_samples", prop(clip.val, "authored_motion_samples")),
    ("authored_contact_frames", prop(clip.val, "authored_contact_frames")),
    ("authored_motor_frames", prop(clip.val, "authored_motor_frames")),
    (
      "visual_mesh_assets",
      invoke(prop(prop(api_bindings, "dependency_3"), "visualMeshAssets"), [
        contract.val,
      ]),
    ),
    ("ready", prop(clip.val, "ready")),
    ("status", v("moonrobo-live-runtime-clip-ready")),
  ])
  invoke(prop(prop(api_bindings, "dependency_1"), "mkdirSync"), [
    invoke(prop(prop(api_bindings, "dependency_2"), "fileURLToPath"), [
      make(global_value("URL"), [
        v("./.generated"),
        prop(prop(api_bindings, "meta"), "url"),
      ]),
    ]),
    obj([("recursive", v(true))]),
  ])
  |> ignore
  invoke(prop(prop(api_bindings, "dependency_1"), "writeFileSync"), [
    target_path.val,
    v(
      "// Generated by ui/rabbita-moon/prepare-live-moonrobo-clip.mjs.\n// Do not edit this file by hand.\n// Generated from MoonRobo live typed adapter commands.\n\nexport const MOONROBO_NOETIX_LIVE_SUITE_EVIDENCE = " +
      string(
        call(global_value("JSON"), "stringify", [evidence.val, absent, v(2)]),
      ) +
      "\n\nexport const MOONROBO_NOETIX_WALK_CLIP = " +
      string(
        call(global_value("JSON"), "stringify", [runtime_clip.val, absent, v(2)]),
      ) +
      "\n",
    ),
  ])
  |> ignore
  call(global_value("console"), "log", [v("wrote " + string(target_path.val))])
  |> ignore
  obj([])
}
