///|
using @host {
  type V,
  v,
  prop,
  global_value,
  undef,
  call,
  make,
  lookup,
  truthy,
  string,
  number,
  same,
  obj,
  merge,
  sequence,
  fallback,
  coalesce,
  then_value,
  default_value,
  scalar,
  throw_value,
}

///|
let api_bindings : V = obj([])

///|
let k_noetix_visual_rig : Ref[V] = Ref(undef())

///|
let k_noetix_urdf_limit_source : Ref[V] = Ref(undef())

///|
let k_noetix_hinge_motor_joints : Ref[V] = Ref(undef())

///|
let k_noetix_walk_clip : Ref[V] = Ref(undef())

///|
let k_foot_phase_sequence : Ref[V] = Ref(undef())

///|
fn visual_mesh_asset(link_id : V) -> V {
  return call(prop(k_noetix_visual_rig.val, "visualMeshAssets"), "find", [
    v((asset : V) => v(same(prop(asset, "link_id"), link_id))),
  ])
}

///|
fn cycle01(value : V) -> V {
  return v(number(value) - number(call(global_value("Math"), "floor", [value])))
}

///|
fn clamp(value : V, min : V, max : V) -> V {
  return call(global_value("Math"), "max", [
    min,
    call(global_value("Math"), "min", [max, value]),
  ])
}

///|
fn smoothstep(value : V) -> V {
  let t = clamp(value, v(0), v(1))
  return v(number(t) * number(t) * (3.0 - 2.0 * number(t)))
}

///|
fn mix(a : V, b : V, t : V) -> V {
  return v(number(a) + (number(b) - number(a)) * number(t))
}

///|
fn near(a : V, b : V, tolerance : V) -> V {
  return v(
    number(call(global_value("Math"), "abs", [v(number(a) - number(b))])) <=
    number(tolerance),
  )
}

///|
fn foot_role(foot_phase : V) -> V {
  return prop(foot_phase_spec(foot_phase), "role")
}

///|
fn foot_role_color(role : V) -> V {
  if truthy(v(same(role, v("contact")))) {
    return sequence([v(0.38), v(0.92), v(0.7)])
  }
  if truthy(v(same(role, v("loading")))) {
    return sequence([v(0.78), v(0.86), v(0.44)])
  }
  if truthy(v(same(role, v("stance")))) {
    return sequence([v(0.42), v(0.68), v(0.92)])
  }
  if truthy(v(same(role, v("passing")))) {
    return sequence([v(0.88), v(0.62), v(0.34)])
  }
  if truthy(v(same(role, v("swing")))) {
    return sequence([v(0.86), v(0.5), v(0.78)])
  }
  return sequence([v(0.92), v(0.78), v(0.38)])
}

///|
fn foot_lock(foot_phase : V) -> V {
  return v(number(foot_lock_weight(foot_phase)) > 0.95)
}

///|
fn foot_lock_weight(foot_phase : V) -> V {
  if truthy(v(number(foot_phase) < 0.1)) {
    return v(number(smoothstep(v(number(foot_phase) / 0.1))) * 0.12)
  }
  if truthy(v(number(foot_phase) < 0.3)) {
    return mix(v(0.12), v(1), smoothstep(v((number(foot_phase) - 0.1) / 0.2)))
  }
  if truthy(v(number(foot_phase) < 0.34)) {
    return v(1)
  }
  if truthy(v(number(foot_phase) < 0.5)) {
    return mix(v(1), v(0), smoothstep(v((number(foot_phase) - 0.34) / 0.16)))
  }
  return v(0)
}

///|
fn foot_support(foot_phase : V) -> V {
  return prop(foot_phase_spec(foot_phase), "support")
}

///|
fn foot_phase_spec(foot_phase : V) -> V {
  let phase = cycle01(foot_phase)
  return coalesce(
    call(
      prop(
        prop(prop(api_bindings, "dependency_0"), "MOONROBO_NOETIX_WALK_CLIP"),
        "foot_phase_specs",
      ),
      "find",
      [
        v((spec : V) => {
          if truthy(v(number(prop(spec, "phase_end")) >= 1.0)) {
            return then_value(
              v(number(phase) >= number(prop(spec, "phase_start"))),
              () => v(number(phase) <= number(prop(spec, "phase_end"))),
            )
          }
          return then_value(
            v(number(phase) >= number(prop(spec, "phase_start"))),
            () => v(number(phase) < number(prop(spec, "phase_end"))),
          )
        }),
      ],
    ),
    () => {
      lookup(
        prop(
          prop(prop(api_bindings, "dependency_0"), "MOONROBO_NOETIX_WALK_CLIP"),
          "foot_phase_specs",
        ),
        v(0),
      )
    },
  )
}

///|
fn support_mass_transfer_x(clip : V) -> V {
  return if truthy(v(same(prop(clip, "supportFoot"), v("left")))) {
    v(0.06)
  } else {
    v(-0.08)
  }
}

///|
fn walk_clip_sample(time : V, arg_1 : V) -> V {
  let options = default_value(arg_1, () => obj([]))
  let phase = cycle01(
    v(number(time) * number(prop(k_noetix_visual_rig.val, "cycleHz"))),
  )
  let motion = authored_motion_sample_at_phase(phase)
  let left_stance = v(number(phase) < 0.5)
  let left_phase = phase
  let right_phase = cycle01(v(number(phase) + 0.5))
  let foot_channels = obj([
    (
      "left",
      obj([
        ("phase", left_phase),
        ("role", foot_role(left_phase)),
        ("locked", foot_lock(left_phase)),
        ("lockWeight", foot_lock_weight(left_phase)),
        ("supporting", foot_support(left_phase)),
        ("rollPitch", prop(motion, "left_foot_roll_pitch_rad")),
      ]),
    ),
    (
      "right",
      obj([
        ("phase", right_phase),
        ("role", foot_role(right_phase)),
        ("locked", foot_lock(right_phase)),
        ("lockWeight", foot_lock_weight(right_phase)),
        ("supporting", foot_support(right_phase)),
        ("rollPitch", prop(motion, "right_foot_roll_pitch_rad")),
      ]),
    ),
  ])
  let support_foot = if truthy(left_stance) { v("left") } else { v("right") }
  let swing_foot = if truthy(left_stance) { v("right") } else { v("left") }
  return obj([
    ("phase", phase),
    ("leftPhase", left_phase),
    ("rightPhase", right_phase),
    (
      "phaseLabel",
      if truthy(left_stance) {
        v("left-stance-right-swing")
      } else {
        v("right-stance-left-swing")
      },
    ),
    (
      "gaitPhaseLabel",
      v(
        string(support_foot) +
        "-" +
        string(prop(lookup(foot_channels, support_foot), "role")) +
        "/" +
        string(swing_foot) +
        "-" +
        string(prop(lookup(foot_channels, swing_foot), "role")),
      ),
    ),
    ("supportFoot", support_foot),
    ("swingFoot", swing_foot),
    (
      "rootDistanceM",
      v(number(time) * number(prop(k_noetix_visual_rig.val, "rootSpeedMps"))),
    ),
    (
      "terrainReliefScale",
      coalesce(prop(options, "terrainReliefScale"), () => v(1)),
    ),
    (
      "strideM",
      prop(
        prop(prop(api_bindings, "dependency_0"), "MOONROBO_NOETIX_WALK_CLIP"),
        "stride_m",
      ),
    ),
    ("bob", prop(motion, "root_bob_m")),
    ("sway", prop(motion, "root_sway_m")),
    ("torsoCounterRotation", prop(motion, "torso_counter_rotation_rad")),
    ("authoredMotion", motion),
    ("footChannels", foot_channels),
  ])
}

///|
fn interp(a : V, b : V, t : V) -> V {
  return v(number(a) + (number(b) - number(a)) * number(t))
}

///|
fn authored_sample_at_phase(phase : V) -> V {
  let samples = prop(
    prop(prop(api_bindings, "dependency_0"), "MOONROBO_NOETIX_WALK_CLIP"),
    "authored_joint_samples",
  )
  if truthy(
      fallback(v(!truthy(call(global_value("Array"), "isArray", [samples]))), () => {
        v(same(prop(samples, "length"), v(0)))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo Noetix walk clip is missing authored joint samples"),
      ]),
    )
  }
  let normalized = cycle01(phase)
  let scaled = v(number(normalized) * scalar(samples, "length"))
  let base_index = call(global_value("Math"), "floor", [scaled])
  let next_index = v((number(base_index) + 1.0).mod(scalar(samples, "length")))
  let t = v(number(scaled) - number(base_index))
  let a = lookup(samples, v(number(base_index).mod(scalar(samples, "length"))))
  let b = lookup(samples, next_index)
  return obj([
    ("phase", normalized),
    (
      "left_hip_rad",
      interp(prop(a, "left_hip_rad"), prop(b, "left_hip_rad"), t),
    ),
    (
      "left_knee_rad",
      interp(prop(a, "left_knee_rad"), prop(b, "left_knee_rad"), t),
    ),
    (
      "left_ankle_rad",
      interp(prop(a, "left_ankle_rad"), prop(b, "left_ankle_rad"), t),
    ),
    (
      "left_shoulder_rad",
      interp(prop(a, "left_shoulder_rad"), prop(b, "left_shoulder_rad"), t),
    ),
    (
      "left_elbow_rad",
      interp(prop(a, "left_elbow_rad"), prop(b, "left_elbow_rad"), t),
    ),
    (
      "right_hip_rad",
      interp(prop(a, "right_hip_rad"), prop(b, "right_hip_rad"), t),
    ),
    (
      "right_knee_rad",
      interp(prop(a, "right_knee_rad"), prop(b, "right_knee_rad"), t),
    ),
    (
      "right_ankle_rad",
      interp(prop(a, "right_ankle_rad"), prop(b, "right_ankle_rad"), t),
    ),
    (
      "right_shoulder_rad",
      interp(prop(a, "right_shoulder_rad"), prop(b, "right_shoulder_rad"), t),
    ),
    (
      "right_elbow_rad",
      interp(prop(a, "right_elbow_rad"), prop(b, "right_elbow_rad"), t),
    ),
  ])
}

///|
fn authored_motion_sample_at_phase(phase : V) -> V {
  let samples = prop(
    prop(prop(api_bindings, "dependency_0"), "MOONROBO_NOETIX_WALK_CLIP"),
    "authored_motion_samples",
  )
  if truthy(
      fallback(v(!truthy(call(global_value("Array"), "isArray", [samples]))), () => {
        v(same(prop(samples, "length"), v(0)))
      }),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v("MoonRobo Noetix walk clip is missing authored motion samples"),
      ]),
    )
  }
  let normalized = cycle01(phase)
  let scaled = v(number(normalized) * scalar(samples, "length"))
  let base_index = call(global_value("Math"), "floor", [scaled])
  let next_index = v((number(base_index) + 1.0).mod(scalar(samples, "length")))
  let t = v(number(scaled) - number(base_index))
  let a = lookup(samples, v(number(base_index).mod(scalar(samples, "length"))))
  let b = lookup(samples, next_index)
  return obj([
    ("phase", normalized),
    (
      "root_cycle_forward_m",
      v(
        number(normalized) *
        number(
          prop(
            prop(
              prop(api_bindings, "dependency_0"),
              "MOONROBO_NOETIX_WALK_CLIP",
            ),
            "stride_m",
          ),
        ),
      ),
    ),
    ("root_sway_m", interp(prop(a, "root_sway_m"), prop(b, "root_sway_m"), t)),
    ("root_bob_m", interp(prop(a, "root_bob_m"), prop(b, "root_bob_m"), t)),
    (
      "torso_counter_rotation_rad",
      interp(
        prop(a, "torso_counter_rotation_rad"),
        prop(b, "torso_counter_rotation_rad"),
        t,
      ),
    ),
    (
      "left_foot_x_m",
      interp(prop(a, "left_foot_x_m"), prop(b, "left_foot_x_m"), t),
    ),
    (
      "left_foot_y_m",
      interp(prop(a, "left_foot_y_m"), prop(b, "left_foot_y_m"), t),
    ),
    (
      "left_foot_z_m",
      interp(prop(a, "left_foot_z_m"), prop(b, "left_foot_z_m"), t),
    ),
    (
      "left_foot_roll_pitch_rad",
      interp(
        prop(a, "left_foot_roll_pitch_rad"),
        prop(b, "left_foot_roll_pitch_rad"),
        t,
      ),
    ),
    (
      "right_foot_x_m",
      interp(prop(a, "right_foot_x_m"), prop(b, "right_foot_x_m"), t),
    ),
    (
      "right_foot_y_m",
      interp(prop(a, "right_foot_y_m"), prop(b, "right_foot_y_m"), t),
    ),
    (
      "right_foot_z_m",
      interp(prop(a, "right_foot_z_m"), prop(b, "right_foot_z_m"), t),
    ),
    (
      "right_foot_roll_pitch_rad",
      interp(
        prop(a, "right_foot_roll_pitch_rad"),
        prop(b, "right_foot_roll_pitch_rad"),
        t,
      ),
    ),
  ])
}

///|
fn authored_motion_sample(clip : V) -> V {
  return coalesce(prop(clip, "authoredMotion"), () => {
    authored_motion_sample_at_phase(prop(clip, "phase"))
  })
}

///|
fn side_joint_sample(sample : V, side : V) -> V {
  return obj([
    ("hip", lookup(sample, v(string(side) + "_hip_rad"))),
    ("knee", lookup(sample, v(string(side) + "_knee_rad"))),
    ("ankle", lookup(sample, v(string(side) + "_ankle_rad"))),
    ("shoulder", lookup(sample, v(string(side) + "_shoulder_rad"))),
    ("elbow", lookup(sample, v(string(side) + "_elbow_rad"))),
  ])
}

///|
fn joint_samples(clip : V) -> V {
  let sample = authored_sample_at_phase(prop(clip, "phase"))
  return obj([
    ("left", side_joint_sample(sample, v("left"))),
    ("right", side_joint_sample(sample, v("right"))),
  ])
}

///|
fn clone_joint_samples(joints : V) -> V {
  return obj([
    ("left", merge([obj([]), prop(joints, "left"), obj([])])),
    ("right", merge([obj([]), prop(joints, "right"), obj([])])),
  ])
}

///|
fn empty_joint_corrections() -> V {
  return obj([
    ("left", obj([("hip", v(0)), ("knee", v(0)), ("ankle", v(0))])),
    ("right", obj([("hip", v(0)), ("knee", v(0)), ("ankle", v(0))])),
  ])
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  k_noetix_visual_rig.val = obj([
    ("robotId", v("noetix-e1-lab-01")),
    (
      "source",
      prop(
        prop(prop(api_bindings, "dependency_0"), "MOONROBO_NOETIX_WALK_CLIP"),
        "source",
      ),
    ),
    ("rootLink", v("base_link")),
    ("linkCount", v(15)),
    (
      "visualMeshAssets",
      coalesce(
        prop(
          prop(prop(api_bindings, "dependency_0"), "MOONROBO_NOETIX_WALK_CLIP"),
          "visual_mesh_assets",
        ),
        () => sequence([]),
      ),
    ),
    (
      "meshAssetStatus",
      if truthy(
          call(
            coalesce(
              prop(
                prop(
                  prop(api_bindings, "dependency_0"),
                  "MOONROBO_NOETIX_WALK_CLIP",
                ),
                "visual_mesh_assets",
              ),
              () => sequence([]),
            ),
            "some",
            [v((asset : V) => v(same(prop(asset, "link_id"), v("base_link"))))],
          ),
        ) {
        v("moonrobo-noetix-mesh-assets-ready")
      } else {
        v("moonrobo-noetix-mesh-assets-missing")
      },
    ),
    ("estimatedMassKg", v(54)),
    (
      "cycleHz",
      prop(
        prop(prop(api_bindings, "dependency_0"), "MOONROBO_NOETIX_WALK_CLIP"),
        "cycle_hz",
      ),
    ),
    (
      "rootSpeedMps",
      prop(
        prop(prop(api_bindings, "dependency_0"), "MOONROBO_NOETIX_WALK_CLIP"),
        "root_speed_mps",
      ),
    ),
    ("targetFkMaxM", v(0.025)),
    ("lockedTargetFkMaxM", v(0.01)),
    ("stanceFootWorldStepMaxM", v(0.03)),
    ("footWorldStepMaxM", v(0.035)),
    ("rootCorrectionStepMaxM", v(0.05)),
    ("flatTerrainHeightRangeMaxM", v(0.000001)),
    ("flatTerrainContactPatchMaxRangeM", v(0.000001)),
    ("flatTerrainSolePitchMaxM", v(0.02)),
    ("centerOfMassVelocityScale", v(0.12)),
    ("footLockRootCorrectionMaxM", v(0.22)),
    ("kneeContrastMin", v(0.25)),
    ("armCounterSwingMin", v(0.08)),
    ("toeRollMinRad", v(0.22)),
    ("torsoCounterRotationMinRad", v(0.1)),
    ("swingFootClearanceMinM", v(0)),
    ("swingFootClearancePhaseMin", v(0.54)),
    ("legForwardBendMinM", v(0.025)),
    ("armForwardBendMinM", v(0.015)),
    ("limbBackFoldToleranceM", v(-0.004)),
    ("supportTargetClearanceM", v(0.006)),
    ("supportSolePitchToleranceM", v(0.02)),
    ("jointClearanceToleranceM", v(0.0025)),
    ("pelvisCorrectionMaxM", v(0.18)),
    ("supportClearanceMaxM", v(0.014)),
    ("terrainReliefMaxM", v(0.032)),
    ("contactPatchMaxRangeM", v(0.014)),
    (
      "jointCorrectionMaxRad",
      obj([("hip", v(0.04)), ("knee", v(0.14)), ("ankle", v(0.18))]),
    ),
    (
      "lengths",
      obj([
        ("upperLeg", v(0.3)),
        ("lowerLeg", v(0.31)),
        ("upperArm", v(0.25)),
        ("lowerArm", v(0.23)),
      ]),
    ),
  ])
  k_noetix_urdf_limit_source.val = obj([
    ("robot_profile_path", v("../moonrobo/examples/noetix-e1/robot.json")),
    ("urdf_path", v("../moonrobo/examples/noetix-e1/model/robot.urdf")),
    ("robot_name", v("noetix_e1_lab_01")),
    ("imported_by", v("moonrobo-urdf-model")),
  ])
  k_noetix_hinge_motor_joints.val = sequence([
    obj([
      ("joint_id", v("leg_l1_joint")),
      ("side", v("left")),
      ("field", v("hip")),
      ("parent_link", v("base_link")),
      ("child_link", v("left_leg_1")),
      ("axis", v("0 1 0")),
      ("min", v(-1.2)),
      ("max", v(1.2)),
      ("max_velocity", v(3)),
      ("max_torque", v(90)),
      ("stiffness", v(18)),
      ("damping", v(0.8)),
    ]),
    obj([
      ("joint_id", v("leg_l4_joint")),
      ("side", v("left")),
      ("field", v("knee")),
      ("parent_link", v("left_leg_3")),
      ("child_link", v("left_leg_4")),
      ("axis", v("0 1 0")),
      ("min", v(-1.8)),
      ("max", v(1.8)),
      ("max_velocity", v(3)),
      ("max_torque", v(100)),
      ("stiffness", v(18)),
      ("damping", v(0.8)),
    ]),
    obj([
      ("joint_id", v("leg_l6_joint")),
      ("side", v("left")),
      ("field", v("ankle")),
      ("parent_link", v("left_leg_5")),
      ("child_link", v("left_foot")),
      ("axis", v("0 1 0")),
      ("min", v(-0.8)),
      ("max", v(0.8)),
      ("max_velocity", v(3)),
      ("max_torque", v(80)),
      ("stiffness", v(14)),
      ("damping", v(0.6)),
    ]),
    obj([
      ("joint_id", v("leg_r1_joint")),
      ("side", v("right")),
      ("field", v("hip")),
      ("parent_link", v("base_link")),
      ("child_link", v("right_leg_1")),
      ("axis", v("0 1 0")),
      ("min", v(-1.2)),
      ("max", v(1.2)),
      ("max_velocity", v(3)),
      ("max_torque", v(90)),
      ("stiffness", v(18)),
      ("damping", v(0.8)),
    ]),
    obj([
      ("joint_id", v("leg_r4_joint")),
      ("side", v("right")),
      ("field", v("knee")),
      ("parent_link", v("right_leg_3")),
      ("child_link", v("right_leg_4")),
      ("axis", v("0 1 0")),
      ("min", v(-1.8)),
      ("max", v(1.8)),
      ("max_velocity", v(3)),
      ("max_torque", v(100)),
      ("stiffness", v(18)),
      ("damping", v(0.8)),
    ]),
    obj([
      ("joint_id", v("leg_r6_joint")),
      ("side", v("right")),
      ("field", v("ankle")),
      ("parent_link", v("right_leg_5")),
      ("child_link", v("right_foot")),
      ("axis", v("0 1 0")),
      ("min", v(-0.8)),
      ("max", v(0.8)),
      ("max_velocity", v(3)),
      ("max_torque", v(80)),
      ("stiffness", v(14)),
      ("damping", v(0.6)),
    ]),
    obj([
      ("joint_id", v("arm_l1_joint")),
      ("side", v("left")),
      ("field", v("shoulder")),
      ("parent_link", v("chest_link")),
      ("child_link", v("left_arm_1")),
      ("axis", v("0 1 0")),
      ("min", v(-1.8)),
      ("max", v(1.8)),
      ("max_velocity", v(3)),
      ("max_torque", v(45)),
      ("stiffness", v(8)),
      ("damping", v(0.4)),
    ]),
    obj([
      ("joint_id", v("arm_l4_joint")),
      ("side", v("left")),
      ("field", v("elbow")),
      ("parent_link", v("left_arm_3")),
      ("child_link", v("left_arm_4")),
      ("axis", v("0 1 0")),
      ("min", v(-1.6)),
      ("max", v(1.6)),
      ("max_velocity", v(3)),
      ("max_torque", v(30)),
      ("stiffness", v(8)),
      ("damping", v(0.4)),
    ]),
    obj([
      ("joint_id", v("arm_r1_joint")),
      ("side", v("right")),
      ("field", v("shoulder")),
      ("parent_link", v("chest_link")),
      ("child_link", v("right_arm_1")),
      ("axis", v("0 1 0")),
      ("min", v(-1.8)),
      ("max", v(1.8)),
      ("max_velocity", v(3)),
      ("max_torque", v(45)),
      ("stiffness", v(8)),
      ("damping", v(0.4)),
    ]),
    obj([
      ("joint_id", v("arm_r4_joint")),
      ("side", v("right")),
      ("field", v("elbow")),
      ("parent_link", v("right_arm_3")),
      ("child_link", v("right_arm_4")),
      ("axis", v("0 1 0")),
      ("min", v(-1.6)),
      ("max", v(1.6)),
      ("max_velocity", v(3)),
      ("max_torque", v(30)),
      ("stiffness", v(8)),
      ("damping", v(0.4)),
    ]),
  ])
  k_noetix_walk_clip.val = prop(
    prop(api_bindings, "dependency_0"),
    "MOONROBO_NOETIX_WALK_CLIP",
  )
  k_foot_phase_sequence.val = prop(
    prop(prop(api_bindings, "dependency_0"), "MOONROBO_NOETIX_WALK_CLIP"),
    "foot_phase_sequence",
  )
  obj([
    ("NOETIX_VISUAL_RIG", k_noetix_visual_rig.val),
    ("NOETIX_URDF_LIMIT_SOURCE", k_noetix_urdf_limit_source.val),
    ("NOETIX_HINGE_MOTOR_JOINTS", k_noetix_hinge_motor_joints.val),
    ("NOETIX_WALK_CLIP", k_noetix_walk_clip.val),
    ("FOOT_PHASE_SEQUENCE", k_foot_phase_sequence.val),
    ("visualMeshAsset", v(visual_mesh_asset)),
    ("cycle01", v(cycle01)),
    ("near", v(near)),
    ("footRoleColor", v(foot_role_color)),
    ("supportMassTransferX", v(support_mass_transfer_x)),
    ("walkClipSample", v(walk_clip_sample)),
    ("authoredMotionSample", v(authored_motion_sample)),
    ("jointSamples", v(joint_samples)),
    ("cloneJointSamples", v(clone_joint_samples)),
    ("emptyJointCorrections", v(empty_joint_corrections)),
  ])
}
