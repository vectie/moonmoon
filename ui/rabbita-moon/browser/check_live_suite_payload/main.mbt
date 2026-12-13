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
  default_value,
  type_name,
  throw_value,
}

///|
let api_bindings : V = obj([])

///|
let repo_root : Ref[V] = Ref(undef())

///|
let moonrobo_root : Ref[V] = Ref(undef())

///|
let generated_dir : Ref[V] = Ref(undef())

///|
let contract_path : Ref[V] = Ref(undef())

///|
let payload_path : Ref[V] = Ref(undef())

///|
let moon_bin : Ref[V] = Ref(undef())

///|
fn run_moon(cwd : V, args : V, label : V) -> V {
  let result_value = invoke(
    prop(prop(api_bindings, "dependency_0"), "spawnSync"),
    [
      moon_bin.val,
      args,
      obj([
        ("cwd", cwd),
        ("encoding", v("utf8")),
        ("maxBuffer", v(32.0 * 1024.0 * 1024.0)),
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
              v(string(label) + " failed"),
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
  return prop(result_value, "stdout")
}

///|
fn require_field(value : V, field : V, type_value : V, arg_3 : V) -> V {
  let label = default_value(arg_3, () => v("payload"))
  if truthy(v(!same(v(type_name(lookup(value, field))), type_value))) {
    return throw_value(
      make(global_value("Error"), [
        v(
          string(label) +
          " field " +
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
fn require_array(value : V, field : V, arg_2 : V) -> V {
  let label = default_value(arg_2, () => v("payload"))
  if truthy(
      v(!truthy(call(global_value("Array"), "isArray", [lookup(value, field)]))),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(string(label) + " field " + string(field) + " must be an array"),
      ]),
    )
  }
  undef()
}

///|
fn source_ref(payload : V, family : V) -> V {
  return call(prop(payload, "source_refs"), "find", [
    v((source : V) => v(same(prop(source, "source_family"), family))),
  ])
}

///|
let contract_json : Ref[V] = Ref(undef())

///|
let payload_json : Ref[V] = Ref(undef())

///|
let payload : Ref[V] = Ref(undef())

///|
let evidence : Ref[V] = Ref(undef())

///|
let contract_ref : Ref[V] = Ref(undef())

///|
let contact_ref : Ref[V] = Ref(undef())

///|
let live_evidence_ref : Ref[V] = Ref(undef())

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  repo_root.val = invoke(
    prop(prop(api_bindings, "dependency_2"), "fileURLToPath"),
    [
      make(global_value("URL"), [
        v("../.."),
        prop(prop(api_bindings, "meta"), "url"),
      ]),
    ],
  )
  moonrobo_root.val = invoke(
    prop(prop(api_bindings, "dependency_2"), "fileURLToPath"),
    [
      make(global_value("URL"), [
        v("../../../moonrobo"),
        prop(prop(api_bindings, "meta"), "url"),
      ]),
    ],
  )
  generated_dir.val = invoke(
    prop(prop(api_bindings, "dependency_2"), "fileURLToPath"),
    [
      make(global_value("URL"), [
        v("./.generated/"),
        prop(prop(api_bindings, "meta"), "url"),
      ]),
    ],
  )
  contract_path.val = invoke(
    prop(prop(api_bindings, "dependency_2"), "fileURLToPath"),
    [
      make(global_value("URL"), [
        v("./.generated/live-moonrobo-contract.json"),
        prop(prop(api_bindings, "meta"), "url"),
      ]),
    ],
  )
  payload_path.val = invoke(
    prop(prop(api_bindings, "dependency_2"), "fileURLToPath"),
    [
      make(global_value("URL"), [
        v("./.generated/live-suite-preview-payload.json"),
        prop(prop(api_bindings, "meta"), "url"),
      ]),
    ],
  )
  moon_bin.val = coalesce(
    prop(prop(global_value("process"), "env"), "MOON_BIN"),
    () => v("moon"),
  )
  invoke(prop(prop(api_bindings, "dependency_1"), "mkdirSync"), [
    generated_dir.val,
    obj([("recursive", v(true))]),
  ])
  |> ignore
  contract_json.val = run_moon(
    moonrobo_root.val,
    sequence([v("run"), v("cmd/moonmoon_contract"), v("--target"), v("native")]),
    v("MoonRobo live contract export"),
  )
  invoke(prop(prop(api_bindings, "dependency_1"), "writeFileSync"), [
    contract_path.val,
    contract_json.val,
  ])
  |> ignore
  payload_json.val = run_moon(
    repo_root.val,
    sequence([
      v("run"),
      v("cmd/suite_preview"),
      v("--target"),
      v("native"),
      v("--"),
      v("--contract-json"),
      contract_path.val,
    ]),
    v("MoonMoon live suite-preview payload command"),
  )
  invoke(prop(prop(api_bindings, "dependency_1"), "writeFileSync"), [
    payload_path.val,
    payload_json.val,
  ])
  |> ignore
  payload.val = call(global_value("JSON"), "parse", [
    invoke(prop(prop(api_bindings, "dependency_1"), "readFileSync"), [
      payload_path.val,
      v("utf8"),
    ]),
  ])
  for
    field in entries(
      sequence([
        v("payload_id"),
        v("robot_id"),
        v("walk_clip_id"),
        v("evidence_source"),
        v("review_status"),
        v("status"),
      ]),
    ) {
    require_field(payload.val, field, v("string"), undef()) |> ignore
  }
  for
    field in entries(
      sequence([v("walk_sample_count"), v("frame_count"), v("blocker_count")]),
    ) {
    require_field(payload.val, field, v("number"), undef()) |> ignore
  }
  require_field(payload.val, v("ready"), v("boolean"), undef()) |> ignore
  require_array(payload.val, v("authored_joint_samples"), undef()) |> ignore
  require_array(payload.val, v("authored_motion_samples"), undef()) |> ignore
  require_array(payload.val, v("authored_contact_frames"), undef()) |> ignore
  require_array(payload.val, v("authored_motor_frames"), undef()) |> ignore
  require_array(payload.val, v("source_refs"), undef()) |> ignore
  require_array(payload.val, v("blockers"), undef()) |> ignore
  if truthy(
      fallback(v(!truthy(prop(payload.val, "ready"))), () => {
        v(
          !same(
            prop(payload.val, "status"),
            v("moonrobo-noetix-live-suite-payload-ready"),
          ),
        )
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live suite-preview payload is not ready: " +
          string(prop(payload.val, "status")),
        ),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(payload.val, "review_status"),
          v("moonrobo-noetix-live-review-ready"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live suite-preview payload review is not ready: " +
          string(prop(payload.val, "review_status")),
        ),
      ]),
    )
  }
  if truthy(
      fallback(v(!same(prop(payload.val, "blocker_count"), v(0))), () => {
        v(!same(prop(prop(payload.val, "blockers"), "length"), v(0)))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live suite-preview payload reported blockers: " +
          string(call(prop(payload.val, "blockers"), "join", [v(", ")])),
        ),
      ]),
    )
  }
  if truthy(
      fallback(v(!same(prop(payload.val, "walk_sample_count"), v(24))), () => {
        v(!same(prop(payload.val, "frame_count"), v(24)))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live suite-preview payload expected 24 samples/frames, got " +
          string(prop(payload.val, "walk_sample_count")) +
          "/" +
          string(prop(payload.val, "frame_count")),
        ),
      ]),
    )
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
          !same(
            prop(lookup(payload.val, field), "length"),
            prop(payload.val, "walk_sample_count"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "live suite-preview payload " +
            string(field) +
            " length does not match walk_sample_count",
          ),
        ]),
      )
    }
  }
  evidence.val = prop(payload.val, "live_suite_evidence")
  if truthy(
      fallback(v(!truthy(evidence.val)), () => {
        v(!same(v(type_name(evidence.val)), v("object")))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("live suite-preview payload must carry live_suite_evidence"),
      ]),
    )
  }
  for
    field in entries(
      sequence([
        v("sample_count"),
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
    require_field(evidence.val, field, v("number"), v("live suite evidence"))
    |> ignore
  }
  require_field(
    evidence.val,
    v("ready"),
    v("boolean"),
    v("live suite evidence"),
  )
  |> ignore
  require_field(
    evidence.val,
    v("regeneration_mode"),
    v("string"),
    v("live suite evidence"),
  )
  |> ignore
  require_field(
    evidence.val,
    v("status"),
    v("string"),
    v("live suite evidence"),
  )
  |> ignore
  if truthy(
      fallback(v(!truthy(prop(evidence.val, "ready"))), () => {
        v(
          !same(
            prop(evidence.val, "status"),
            v("moonmoon-noetix-live-suite-evidence-ready"),
          ),
        )
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live suite evidence is not ready: " +
          string(prop(evidence.val, "status")),
        ),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(evidence.val, "regeneration_mode"),
          v("live-moonrobo-typed-adapter"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live suite evidence used unexpected regeneration mode: " +
          string(prop(evidence.val, "regeneration_mode")),
        ),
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
                  prop(evidence.val, "sample_count"),
                  prop(payload.val, "walk_sample_count"),
                ),
              ),
              () => {
                v(
                  !same(
                    prop(evidence.val, "authored_joint_sample_count"),
                    prop(prop(payload.val, "authored_joint_samples"), "length"),
                  ),
                )
              },
            ),
            () => {
              v(
                !same(
                  prop(evidence.val, "authored_motion_sample_count"),
                  prop(prop(payload.val, "authored_motion_samples"), "length"),
                ),
              )
            },
          ),
          () => {
            v(
              !same(
                prop(evidence.val, "authored_contact_frame_count"),
                prop(prop(payload.val, "authored_contact_frames"), "length"),
              ),
            )
          },
        ),
        () => {
          v(
            !same(
              prop(evidence.val, "authored_motor_frame_count"),
              prop(prop(payload.val, "authored_motor_frames"), "length"),
            ),
          )
        },
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live suite evidence counts do not match the suite-preview payload tables",
        ),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(evidence.val, "active_contact_frame_count"),
          prop(payload.val, "walk_sample_count"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("live suite evidence did not keep every frame contact-supported"),
      ]),
    )
  }
  if truthy(
      v(
        number(prop(evidence.val, "loaded_contact_count")) <=
        number(prop(payload.val, "walk_sample_count")),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("live suite evidence did not report multi-contact load evidence"),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(evidence.val, "driven_motor_frame_count"),
          prop(payload.val, "walk_sample_count"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("live suite evidence did not drive every authored motor frame"),
      ]),
    )
  }
  if truthy(
      fallback(
        fallback(v(!same(prop(evidence.val, "motor_review_count"), v(0))), () => {
          v(!same(prop(evidence.val, "contact_review_count"), v(0)))
        }),
        () => v(!same(prop(evidence.val, "blocker_count"), v(0))),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("live suite evidence reported motor/contact reviews or blockers"),
      ]),
    )
  }
  contract_ref.val = source_ref(
    payload.val,
    v("moonrobo.moonmoon-adapter-contract"),
  )
  if truthy(
      fallback(v(!truthy(contract_ref.val)), () => {
        v(!same(prop(contract_ref.val, "status"), v("live-typed-source")))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live suite-preview payload did not cite the live MoonRobo contract source",
        ),
      ]),
    )
  }
  contact_ref.val = source_ref(
    payload.val,
    v("moonrobo.moonmoon-adapter-contact-evidence"),
  )
  if truthy(
      fallback(v(!truthy(contact_ref.val)), () => {
        v(!same(prop(contact_ref.val, "status"), v("live-typed-source")))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live suite-preview payload did not cite live MoonRobo contact evidence",
        ),
      ]),
    )
  }
  live_evidence_ref.val = source_ref(
    payload.val,
    v("moonrobo.moonmoon-live-suite-evidence"),
  )
  if truthy(
      fallback(v(!truthy(live_evidence_ref.val)), () => {
        v(!same(prop(live_evidence_ref.val, "status"), v("live-typed-source")))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live suite-preview payload did not cite live MoonRobo suite evidence",
        ),
      ]),
    )
  }
  if truthy(source_ref(payload.val, v("moonmoon.rabbita.generated-evidence"))) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "live suite-preview payload must not depend on Rabbita generated evidence",
        ),
      ]),
    )
  }
  call(global_value("console"), "log", [
    v(
      "Live suite payload command check passed: " +
      string(prop(payload.val, "walk_sample_count")) +
      " samples, " +
      string(prop(prop(payload.val, "authored_contact_frames"), "length")) +
      " contact frames, " +
      string(prop(prop(payload.val, "authored_motor_frames"), "length")) +
      " motor frames",
    ),
  ])
  |> ignore
  obj([])
}
