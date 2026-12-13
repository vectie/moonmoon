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
  type_name,
  scalar,
  throw_value,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let js_target_path : Ref[V] = Ref(undef())

///|
let check_only : Ref[V] = Ref(undef())

///|
let moon_bin : Ref[V] = Ref(undef())

///|
fn run_moonrobo_json(command : V) -> V {
  let result_value = invoke(
    prop(prop(api_bindings, "dependency_0"), "spawnSync"),
    [
      moon_bin.val,
      sequence([v("run"), command, v("--target"), v("native")]),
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
              v("MoonRobo export failed: " + string(command)),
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
fn run_moonrobo_contract() -> V {
  return run_moonrobo_json(v("cmd/moonmoon_contract"))
}

///|
fn run_moonrobo_live_evidence() -> V {
  return run_moonrobo_json(v("cmd/moonmoon_suite_evidence"))
}

///|
fn require_field(value : V, field : V, type_value : V) -> V {
  if truthy(v(!same(v(type_name(lookup(value, field))), type_value))) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo contract field " +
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
fn require_array(value : V, field : V) -> V {
  if truthy(
      v(!truthy(call(global_value("Array"), "isArray", [lookup(value, field)]))),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo contract field " + string(field) + " must be an array"),
      ]),
    )
  }
  undef()
}

///|
fn validate_contract(contract : V) -> V {
  for
    field in entries(
      sequence([
        v("contract_id"),
        v("target_payload_type"),
        v("robot_id"),
        v("robot_label"),
        v("platform"),
        v("profile_path"),
        v("urdf_path"),
        v("status"),
      ]),
    ) {
    require_field(contract, field, v("string")) |> ignore
  }
  require_field(contract, v("expected_profile_joint_count"), v("number"))
  |> ignore
  require_field(contract, v("blocker_count"), v("number")) |> ignore
  require_field(contract, v("ready"), v("boolean")) |> ignore
  for
    field in entries(
      sequence([
        v("mesh_paths"),
        v("profile_joint_ids"),
        v("required_motion_joint_ids"),
        v("source_refs"),
        v("blockers"),
      ]),
    ) {
    require_array(contract, field) |> ignore
  }
  if truthy(
      fallback(v(!truthy(prop(contract, "walk_clip"))), () => {
        v(!same(v(type_name(prop(contract, "walk_clip"))), v("object")))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo contract must include walk_clip"),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(contract, "target_payload_type"),
          v(
            "vectie/moonmoon/src/suite_adapter_preview.NoetixSuiteAdapterPayload",
          ),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo contract targets unexpected payload type: " +
          string(prop(contract, "target_payload_type")),
        ),
      ]),
    )
  }
  if truthy(v(!same(prop(contract, "platform"), v("noetix-e1")))) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo contract targets unexpected platform: " +
          string(prop(contract, "platform")),
        ),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(contract, "expected_profile_joint_count"),
          prop(prop(contract, "profile_joint_ids"), "length"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo contract profile joint count does not match profile_joint_ids",
        ),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(contract, "blocker_count"),
          prop(prop(contract, "blockers"), "length"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo contract blocker count does not match blockers"),
      ]),
    )
  }
  for joint_id in entries(prop(contract, "required_motion_joint_ids")) {
    if truthy(
        v(
          !truthy(
            call(prop(contract, "profile_joint_ids"), "includes", [joint_id]),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "MoonRobo contract requires joint outside profile: " +
            string(joint_id),
          ),
        ]),
      )
    }
  }
  for source in entries(prop(contract, "source_refs")) {
    for
      field in entries(
        sequence([
          v("source_id"),
          v("source_family"),
          v("local_path"),
          v("role"),
          v("status"),
        ]),
      ) {
      require_field(source, field, v("string")) |> ignore
    }
  }
  validate_walk_clip(
    prop(contract, "walk_clip"),
    prop(contract, "required_motion_joint_ids"),
  )
  |> ignore
  undef()
}

///|
fn validate_live_evidence(evidence : V, contract : V) -> V {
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
  require_array(evidence, v("blockers")) |> ignore
  if truthy(
      v(!same(prop(evidence, "contract_id"), prop(contract, "contract_id"))),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo live suite evidence contract_id does not match contract"),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(evidence, "walk_clip_id"),
          prop(prop(contract, "walk_clip"), "clip_id"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo live suite evidence walk_clip_id does not match contract"),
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
      fallback(v(!same(prop(evidence, "blocker_count"), v(0))), () => {
        v(!same(prop(prop(evidence, "blockers"), "length"), v(0)))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo live suite evidence reported blockers: " +
          string(call(prop(evidence, "blockers"), "join", [v(", ")])),
        ),
      ]),
    )
  }
  if truthy(
      fallback(
        fallback(
          fallback(
            fallback(
              fallback(
                fallback(
                  v(
                    !same(
                      prop(evidence, "sample_count"),
                      prop(prop(contract, "walk_clip"), "sample_count"),
                    ),
                  ),
                  () => {
                    v(
                      !same(
                        prop(evidence, "profile_joint_count"),
                        prop(prop(contract, "profile_joint_ids"), "length"),
                      ),
                    )
                  },
                ),
                () => {
                  v(
                    !same(
                      prop(evidence, "required_motion_joint_count"),
                      prop(
                        prop(contract, "required_motion_joint_ids"),
                        "length",
                      ),
                    ),
                  )
                },
              ),
              () => {
                v(
                  !same(
                    prop(evidence, "authored_joint_sample_count"),
                    prop(
                      prop(
                        prop(contract, "walk_clip"),
                        "authored_joint_samples",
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
                  prop(evidence, "authored_motion_sample_count"),
                  prop(
                    prop(prop(contract, "walk_clip"), "authored_motion_samples"),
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
                  prop(prop(contract, "walk_clip"), "authored_contact_frames"),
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
                prop(prop(contract, "walk_clip"), "authored_motor_frames"),
                "length",
              ),
            ),
          )
        },
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo live suite evidence counts do not match contract payload"),
      ]),
    )
  }
  undef()
}

///|
fn validate_walk_clip(clip : V, required_joint_ids : V) -> V {
  for field in entries(sequence([v("clip_id"), v("source"), v("status")])) {
    require_field(clip, field, v("string")) |> ignore
  }
  for
    field in entries(
      sequence([v("cycle_hz"), v("root_speed_mps"), v("stride_m")]),
    ) {
    require_field(clip, field, v("number")) |> ignore
  }
  require_field(clip, v("sample_count"), v("number")) |> ignore
  require_field(clip, v("blocker_count"), v("number")) |> ignore
  require_field(clip, v("ready"), v("boolean")) |> ignore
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
        v("blockers"),
      ]),
    ) {
    require_array(clip, field) |> ignore
  }
  if truthy(
      v(
        !same(
          prop(clip, "blocker_count"),
          prop(prop(clip, "blockers"), "length"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo walk clip blocker count does not match blockers"),
      ]),
    )
  }
  if truthy(v(!same(prop(clip, "sample_count"), v(24)))) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo walk clip sample_count must be 24, got " +
          string(prop(clip, "sample_count")),
        ),
      ]),
    )
  }
  for joint_id in entries(required_joint_ids) {
    if truthy(
        v(
          !truthy(
            call(prop(clip, "required_joint_ids"), "includes", [joint_id]),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v("MoonRobo walk clip omits required joint " + string(joint_id)),
        ]),
      )
    }
    if truthy(
        v(
          !truthy(
            call(prop(clip, "joint_anchors"), "some", [
              v((anchor : V) => v(same(prop(anchor, "joint_id"), joint_id))),
            ]),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v("MoonRobo walk clip omits joint anchor " + string(joint_id)),
        ]),
      )
    }
  }
  for spec in entries(prop(clip, "foot_phase_specs")) {
    for field in entries(sequence([v("role")])) {
      require_field(spec, field, v("string")) |> ignore
    }
    for field in entries(sequence([v("phase_start"), v("phase_end")])) {
      require_field(spec, field, v("number")) |> ignore
    }
    require_field(spec, v("support"), v("boolean")) |> ignore
    require_field(spec, v("lock_window"), v("boolean")) |> ignore
  }
  for anchor in entries(prop(clip, "joint_anchors")) {
    for field in entries(sequence([v("joint_id"), v("side"), v("field")])) {
      require_field(anchor, field, v("string")) |> ignore
    }
    for field in entries(sequence([v("phase"), v("position_rad")])) {
      require_field(anchor, field, v("number")) |> ignore
    }
  }
  for param in entries(prop(clip, "joint_curve_params")) {
    require_field(param, v("name"), v("string")) |> ignore
    require_field(param, v("value"), v("number")) |> ignore
  }
  if truthy(
      v(
        !same(
          prop(prop(clip, "authored_joint_samples"), "length"),
          prop(clip, "sample_count"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo walk clip authored_joint_samples length must match sample_count",
        ),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(prop(clip, "authored_motion_samples"), "length"),
          prop(clip, "sample_count"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo walk clip authored_motion_samples length must match sample_count",
        ),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(prop(clip, "authored_contact_frames"), "length"),
          prop(clip, "sample_count"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo walk clip authored_contact_frames length must match sample_count",
        ),
      ]),
    )
  }
  if truthy(
      v(
        !same(
          prop(prop(clip, "authored_motor_frames"), "length"),
          prop(clip, "sample_count"),
        ),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo walk clip authored_motor_frames length must match sample_count",
        ),
      ]),
    )
  }
  for sample in entries(prop(clip, "authored_joint_samples")) {
    for
      field in entries(
        sequence([
          v("phase"),
          v("left_hip_rad"),
          v("left_knee_rad"),
          v("left_ankle_rad"),
          v("left_shoulder_rad"),
          v("left_elbow_rad"),
          v("right_hip_rad"),
          v("right_knee_rad"),
          v("right_ankle_rad"),
          v("right_shoulder_rad"),
          v("right_elbow_rad"),
        ]),
      ) {
      require_field(sample, field, v("number")) |> ignore
    }
    if truthy(
        fallback(v(number(prop(sample, "left_knee_rad")) > 0.0), () => {
          v(number(prop(sample, "right_knee_rad")) > 0.0)
        }),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "MoonRobo walk clip authored sample has backward knee sign at phase " +
            string(prop(sample, "phase")),
          ),
        ]),
      )
    }
  }
  for sample in entries(prop(clip, "authored_motion_samples")) {
    for
      field in entries(
        sequence([
          v("phase"),
          v("root_cycle_forward_m"),
          v("root_sway_m"),
          v("root_bob_m"),
          v("torso_counter_rotation_rad"),
          v("left_foot_x_m"),
          v("left_foot_y_m"),
          v("left_foot_z_m"),
          v("left_foot_roll_pitch_rad"),
          v("right_foot_x_m"),
          v("right_foot_y_m"),
          v("right_foot_z_m"),
          v("right_foot_roll_pitch_rad"),
        ]),
      ) {
      require_field(sample, field, v("number")) |> ignore
    }
    if truthy(
        fallback(v(number(prop(sample, "left_foot_x_m")) < 0.0), () => {
          v(number(prop(sample, "right_foot_x_m")) > 0.0)
        }),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "MoonRobo walk clip authored foot sample has wrong side sign at phase " +
            string(prop(sample, "phase")),
          ),
        ]),
      )
    }
  }
  for frame in entries(prop(clip, "authored_contact_frames")) {
    for
      field in entries(
        sequence([
          v("frame_index"),
          v("contact_count"),
          v("active_footprint_count"),
        ]),
      ) {
      require_field(frame, field, v("number")) |> ignore
    }
    for
      field in entries(sequence([v("time_s"), v("phase"), v("total_mass_kg")])) {
      require_field(frame, field, v("number")) |> ignore
    }
    for
      field in entries(
        sequence([
          v("phase_label"),
          v("support_foot"),
          v("review_id"),
          v("status"),
        ]),
      ) {
      require_field(frame, field, v("string")) |> ignore
    }
    validate_vec3(
      prop(frame, "center_of_mass"),
      v(
        "contact frame " +
        string(prop(frame, "frame_index")) +
        " center_of_mass",
      ),
    )
    |> ignore
    validate_vec3(
      prop(frame, "center_of_mass_velocity"),
      v(
        "contact frame " +
        string(prop(frame, "frame_index")) +
        " center_of_mass_velocity",
      ),
    )
    |> ignore
    require_array(frame, v("contacts")) |> ignore
    if truthy(v(!same(prop(prop(frame, "contacts"), "length"), v(2)))) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "MoonRobo contact frame " +
            string(prop(frame, "frame_index")) +
            " must include both feet",
          ),
        ]),
      )
    }
    if truthy(
        fallback(v(number(prop(frame, "active_footprint_count")) <= 0.0), () => {
          call(prop(frame, "status"), "includes", [v("review")])
        }),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "MoonRobo contact frame " +
            string(prop(frame, "frame_index")) +
            " is not support-ready: " +
            string(prop(frame, "status")),
          ),
        ]),
      )
    }
    for contact in entries(prop(frame, "contacts")) {
      validate_contact(contact, prop(frame, "frame_index")) |> ignore
    }
  }
  for frame in entries(prop(clip, "authored_motor_frames")) {
    for
      field in entries(
        sequence([
          v("frame_index"),
          v("joint_count"),
          v("driven_joint_count"),
          v("review_count"),
        ]),
      ) {
      require_field(frame, field, v("number")) |> ignore
    }
    for
      field in entries(
        sequence([
          v("time_s"),
          v("dt_s"),
          v("phase_start"),
          v("phase_end"),
          v("max_abs_angle_delta_rad"),
          v("max_abs_velocity_rad_s"),
          v("max_abs_commanded_torque_nm"),
          v("total_absolute_work_j"),
        ]),
      ) {
      require_field(frame, field, v("number")) |> ignore
    }
    for
      field in entries(
        sequence([v("phase_label"), v("support_foot"), v("status")]),
      ) {
      require_field(frame, field, v("string")) |> ignore
    }
    require_array(frame, v("steps")) |> ignore
    if truthy(
        v(
          !same(
            prop(prop(frame, "steps"), "length"),
            prop(required_joint_ids, "length"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "MoonRobo motor frame " +
            string(prop(frame, "frame_index")) +
            " has wrong step count",
          ),
        ]),
      )
    }
    if truthy(
        fallback(v(!same(prop(frame, "review_count"), v(0))), () => {
          call(prop(frame, "status"), "includes", [v("review")])
        }),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "MoonRobo motor frame " +
            string(prop(frame, "frame_index")) +
            " is not command-ready: " +
            string(prop(frame, "status")),
          ),
        ]),
      )
    }
    for step in entries(prop(frame, "steps")) {
      for
        field in entries(
          sequence([
            v("joint_id"),
            v("parent_link"),
            v("child_link"),
            v("side"),
            v("field"),
            v("status"),
          ]),
        ) {
        require_field(step, field, v("string")) |> ignore
      }
      for
        field in entries(
          sequence([
            v("before_position_rad"),
            v("target_position_rad"),
            v("target_velocity_rad_s"),
            v("bounded_velocity_rad_s"),
            v("angle_delta_rad"),
            v("commanded_torque_nm"),
            v("work_j"),
            v("min_position_rad"),
            v("max_position_rad"),
            v("max_velocity_rad_s"),
            v("max_torque_nm"),
            v("stiffness_nm_per_rad"),
            v("damping_nm_s_per_rad"),
          ]),
        ) {
        require_field(step, field, v("number")) |> ignore
      }
      for
        field in entries(
          sequence([
            v("position_within_limits"),
            v("velocity_within_limits"),
            v("torque_saturated"),
          ]),
        ) {
        require_field(step, field, v("boolean")) |> ignore
      }
      if truthy(
          fallback(
            fallback(v(!truthy(prop(step, "position_within_limits"))), () => {
              v(!truthy(prop(step, "velocity_within_limits")))
            }),
            () => prop(step, "torque_saturated"),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "MoonRobo motor step " +
              string(prop(step, "joint_id")) +
              " failed limits at frame " +
              string(prop(frame, "frame_index")),
            ),
          ]),
        )
      }
    }
  }
  for
    required in entries(
      sequence([
        v("hip_swing_start_rad"),
        v("hip_swing_end_rad"),
        v("knee_base_rad"),
        v("knee_swing_lift_rad"),
        v("ankle_stance_start_rad"),
        v("ankle_stance_end_rad"),
        v("arm_phase_lag"),
        v("shoulder_hip_scale"),
        v("elbow_base_rad"),
      ]),
    ) {
    if truthy(
        v(
          !truthy(
            call(prop(clip, "joint_curve_params"), "some", [
              v((param : V) => v(same(prop(param, "name"), required))),
            ]),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "MoonRobo walk clip omits joint curve parameter " + string(required),
          ),
        ]),
      )
    }
  }
  undef()
}

///|
fn validate_vec3(value : V, label : V) -> V {
  if truthy(
      fallback(v(!truthy(value)), () => {
        v(!same(v(type_name(value)), v("object")))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo " + string(label) + " must be an object"),
      ]),
    )
  }
  for field in entries(sequence([v("x"), v("y"), v("z")])) {
    require_field(value, field, v("number")) |> ignore
  }
  undef()
}

///|
fn validate_contact(contact : V, frame_index : V) -> V {
  require_field(contact, v("contact_id"), v("string")) |> ignore
  validate_vec3(
    prop(contact, "applied_force_n"),
    v("contact " + string(prop(contact, "contact_id")) + " applied_force_n"),
  )
  |> ignore
  if truthy(
      fallback(v(!truthy(prop(contact, "footprint"))), () => {
        v(!same(v(type_name(prop(contact, "footprint"))), v("object")))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo contact " +
          string(prop(contact, "contact_id")) +
          " in frame " +
          string(frame_index) +
          " needs a footprint",
        ),
      ]),
    )
  }
  require_field(prop(contact, "footprint"), v("footprint_id"), v("string"))
  |> ignore
  validate_vec3(
    prop(prop(contact, "footprint"), "center"),
    v("contact " + string(prop(contact, "contact_id")) + " footprint center"),
  )
  |> ignore
  for field in entries(sequence([v("half_length_m"), v("half_width_m")])) {
    require_field(prop(contact, "footprint"), field, v("number")) |> ignore
  }
  require_field(prop(contact, "footprint"), v("active"), v("boolean")) |> ignore
  if truthy(
      fallback(v(!truthy(prop(contact, "patch"))), () => {
        v(!same(v(type_name(prop(contact, "patch"))), v("object")))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo contact " +
          string(prop(contact, "contact_id")) +
          " in frame " +
          string(frame_index) +
          " needs a patch",
        ),
      ]),
    )
  }
  require_field(prop(contact, "patch"), v("patch_id"), v("string")) |> ignore
  validate_vec3(
    prop(prop(contact, "patch"), "center"),
    v("contact " + string(prop(contact, "contact_id")) + " patch center"),
  )
  |> ignore
  for
    field in entries(
      sequence([
        v("half_length_m"),
        v("half_width_m"),
        v("sample_count"),
        v("contact_count"),
        v("min_clearance_m"),
        v("max_clearance_m"),
        v("average_surface_elevation_m"),
      ]),
    ) {
    require_field(prop(contact, "patch"), field, v("number")) |> ignore
  }
  validate_vec3(
    prop(prop(contact, "patch"), "average_surface_normal"),
    v("contact " + string(prop(contact, "contact_id")) + " patch normal"),
  )
  |> ignore
  require_field(prop(contact, "patch"), v("status"), v("string")) |> ignore
  require_array(prop(contact, "patch"), v("samples")) |> ignore
  if truthy(
      v(!same(prop(prop(prop(contact, "patch"), "samples"), "length"), v(4))),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo contact " +
          string(prop(contact, "contact_id")) +
          " in frame " +
          string(frame_index) +
          " must have four patch samples",
        ),
      ]),
    )
  }
  if truthy(prop(prop(contact, "footprint"), "active")) {
    if truthy(
        fallback(
          v(
            !same(
              prop(prop(contact, "patch"), "contact_count"),
              prop(prop(prop(contact, "patch"), "samples"), "length"),
            ),
          ),
          () => {
            v(!same(prop(prop(contact, "patch"), "status"), v("patch-contact")))
          },
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "MoonRobo active contact " +
            string(prop(contact, "contact_id")) +
            " in frame " +
            string(frame_index) +
            " is not patch-contact",
          ),
        ]),
      )
    }
    if truthy(v(scalar(prop(contact, "applied_force_n"), "z") <= 0.0)) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "MoonRobo active contact " +
            string(prop(contact, "contact_id")) +
            " in frame " +
            string(frame_index) +
            " has no normal load",
          ),
        ]),
      )
    }
  }
  for sample in entries(prop(prop(contact, "patch"), "samples")) {
    require_field(sample, v("probe_id"), v("string")) |> ignore
    validate_vec3(
      prop(sample, "position"),
      v("contact " + string(prop(contact, "contact_id")) + " probe position"),
    )
    |> ignore
    validate_vec3(
      prop(sample, "surface_normal"),
      v("contact " + string(prop(contact, "contact_id")) + " probe normal"),
    )
    |> ignore
    for
      field in entries(
        sequence([v("surface_elevation_m"), v("clearance_m"), v("local_grade")]),
      ) {
      require_field(sample, field, v("number")) |> ignore
    }
    require_field(sample, v("in_contact"), v("boolean")) |> ignore
    require_field(sample, v("status"), v("string")) |> ignore
  }
  undef()
}

///|
fn generated_js_content(contract : V, live_evidence : V) -> V {
  let clip = prop(contract, "walk_clip")
  let runtime_clip = obj([
    ("clip_id", prop(clip, "clip_id")),
    ("source", prop(clip, "source")),
    ("cycle_hz", prop(clip, "cycle_hz")),
    ("root_speed_mps", prop(clip, "root_speed_mps")),
    ("stride_m", prop(clip, "stride_m")),
    ("sample_count", prop(clip, "sample_count")),
    ("foot_phase_sequence", prop(clip, "foot_phase_sequence")),
    ("phase_labels", prop(clip, "phase_labels")),
    ("foot_phase_specs", prop(clip, "foot_phase_specs")),
    ("required_joint_ids", prop(clip, "required_joint_ids")),
    ("joint_anchors", prop(clip, "joint_anchors")),
    ("joint_curve_params", prop(clip, "joint_curve_params")),
    ("authored_joint_samples", prop(clip, "authored_joint_samples")),
    ("authored_motion_samples", prop(clip, "authored_motion_samples")),
    ("authored_contact_frames", prop(clip, "authored_contact_frames")),
    ("authored_motor_frames", prop(clip, "authored_motor_frames")),
    (
      "visual_mesh_assets",
      invoke(prop(prop(api_bindings, "dependency_3"), "visualMeshAssets"), [
        contract,
      ]),
    ),
    ("live_suite_evidence", live_evidence),
    ("ready", prop(clip, "ready")),
    ("status", prop(clip, "status")),
  ])
  return v(
    "// Generated by ui/rabbita-moon/export-moonrobo-contract.mjs.\n// Do not edit this file by hand.\n// Generated from ../moonrobo/src/moonmoon_adapter/noetix_contract.mbt.\n\nexport const MOONROBO_NOETIX_WALK_CLIP = " +
    string(
      call(global_value("JSON"), "stringify", [runtime_clip, absent, v(2)]),
    ) +
    "\n",
  )
}

///|
let contract : Ref[V] = Ref(undef())

///|
let live_evidence : Ref[V] = Ref(undef())

///|
let js_content : Ref[V] = Ref(undef())

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  js_target_path.val = invoke(
    prop(prop(api_bindings, "dependency_2"), "fileURLToPath"),
    [
      make(global_value("URL"), [
        v("./generated-moonrobo-noetix-clip.js"),
        prop(prop(api_bindings, "meta"), "url"),
      ]),
    ],
  )
  check_only.val = call(prop(global_value("process"), "argv"), "includes", [
    v("--check"),
  ])
  moon_bin.val = coalesce(
    prop(prop(global_value("process"), "env"), "MOON_BIN"),
    () => v("moon"),
  )
  contract.val = run_moonrobo_contract()
  live_evidence.val = run_moonrobo_live_evidence()
  validate_contract(contract.val) |> ignore
  validate_live_evidence(live_evidence.val, contract.val) |> ignore
  js_content.val = generated_js_content(contract.val, live_evidence.val)
  if truthy(check_only.val) {
    let current_js = invoke(
      prop(prop(api_bindings, "dependency_1"), "readFileSync"),
      [js_target_path.val, v("utf8")],
    )
    if truthy(v(!same(current_js, js_content.val))) {
      return throw_value(
        make(global_value("Error"), [
          v(
            string(js_target_path.val) +
            " is stale; run npm run export:moonrobo-contract",
          ),
        ]),
      )
    }
  } else {
    invoke(prop(prop(api_bindings, "dependency_1"), "writeFileSync"), [
      js_target_path.val,
      js_content.val,
    ])
    |> ignore
    call(global_value("console"), "log", [
      v("wrote " + string(js_target_path.val)),
    ])
    |> ignore
  }
  obj([])
}
