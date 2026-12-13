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
  truthy,
  string,
  same,
  obj,
  merge,
  sequence,
  fallback,
  coalesce,
  default_value,
  optional_method,
  wait,
  promise,
  throw_value,
  wrap_exception,
}

///|
let api_bindings : V = obj([])

///|
let diagnostics : Ref[V] = Ref(undef())

///|
let target_url : Ref[V] = Ref(undef())

///|
let target_path : Ref[V] = Ref(undef())

///|
let repo_root : Ref[V] = Ref(undef())

///|
let check_only : Ref[V] = Ref(undef())

///|
let sample_count : Ref[V] = Ref(undef())

///|
let motion_trace : Ref[V] = Ref(undef())

///|
let hinge_trace : Ref[V] = Ref(undef())

///|
let motion_hinge_review : Ref[V] = Ref(undef())

///|
fn mb_string(value : V) -> V {
  return call(global_value("JSON"), "stringify", [value])
}

///|
fn mb_bool(value : V) -> V {
  return if truthy(value) { v("true") } else { v("false") }
}

///|
fn mb_double(value : V) -> V {
  if truthy(v(!truthy(call(global_value("Number"), "isFinite", [value])))) {
    return throw_value(
      make(global_value("Error"), [
        v("Cannot emit non-finite MoonBit number: " + string(value)),
      ]),
    )
  }
  let rounded = invoke(global_value("Number"), [call(value, "toFixed", [v(6)])])
  if truthy(call(global_value("Object"), "is", [rounded, v(-0.0)])) {
    return v("0.0")
  }
  if truthy(call(global_value("Number"), "isInteger", [rounded])) {
    return v(string(rounded) + ".0")
  }
  return invoke(global_value("String"), [rounded])
}

///|
fn mb_vec3(value : V) -> V {
  return v(
    "{ x: " +
    string(mb_double(prop(value, "x"))) +
    ", y: " +
    string(mb_double(prop(value, "y"))) +
    ", z: " +
    string(mb_double(prop(value, "z"))) +
    " }",
  )
}

///|
fn indent(text : V, arg_1 : V) -> V {
  let spaces = default_value(arg_1, () => v(2))
  let prefix = call(v(" "), "repeat", [spaces])
  return call(
    call(call(text, "split", [v("\n")]), "map", [
      v((line : V) => {
        if truthy(line) {
          v(string(prefix) + string(line))
        } else {
          line
        }
      }),
    ]),
    "join",
    [v("\n")],
  )
}

///|
fn mb_array(items : V, render : V) -> V {
  if truthy(v(same(prop(items, "length"), v(0)))) {
    return v("[]")
  }
  return v(
    "[\n" +
    string(
      call(
        call(items, "map", [
          v((item : V) => indent(invoke(render, [item]), v(2))),
        ]),
        "join",
        [v(",\n")],
      ),
    ) +
    ",\n]",
  )
}

///|
fn mb_probe(sample : V) -> V {
  return v(
    "{\n  probe_id: " +
    string(mb_string(prop(sample, "probe_id"))) +
    ",\n  position: " +
    string(mb_vec3(prop(sample, "position"))) +
    ",\n  surface_elevation_m: " +
    string(mb_double(prop(sample, "surface_elevation_m"))) +
    ",\n  surface_normal: " +
    string(mb_vec3(prop(sample, "surface_normal"))) +
    ",\n  clearance_m: " +
    string(mb_double(prop(sample, "clearance_m"))) +
    ",\n  in_contact: " +
    string(mb_bool(prop(sample, "in_contact"))) +
    ",\n  local_grade: " +
    string(mb_double(prop(sample, "local_grade"))) +
    ",\n  status: " +
    string(mb_string(prop(sample, "status"))) +
    ",\n}",
  )
}

///|
fn mb_footprint(footprint : V) -> V {
  return v(
    "{\n  footprint_id: " +
    string(mb_string(prop(footprint, "footprint_id"))) +
    ",\n  center: " +
    string(mb_vec3(prop(footprint, "center"))) +
    ",\n  half_length_m: " +
    string(mb_double(prop(footprint, "half_length_m"))) +
    ",\n  half_width_m: " +
    string(mb_double(prop(footprint, "half_width_m"))) +
    ",\n  active: " +
    string(mb_bool(prop(footprint, "active"))) +
    ",\n}",
  )
}

///|
fn mb_patch(patch : V) -> V {
  return v(
    "{\n  patch_id: " +
    string(mb_string(prop(patch, "patch_id"))) +
    ",\n  center: " +
    string(mb_vec3(prop(patch, "center"))) +
    ",\n  half_length_m: " +
    string(mb_double(prop(patch, "half_length_m"))) +
    ",\n  half_width_m: " +
    string(mb_double(prop(patch, "half_width_m"))) +
    ",\n  sample_count: " +
    string(prop(patch, "sample_count")) +
    ",\n  contact_count: " +
    string(prop(patch, "contact_count")) +
    ",\n  min_clearance_m: " +
    string(mb_double(prop(patch, "min_clearance_m"))) +
    ",\n  max_clearance_m: " +
    string(mb_double(prop(patch, "max_clearance_m"))) +
    ",\n  average_surface_elevation_m: " +
    string(mb_double(prop(patch, "average_surface_elevation_m"))) +
    ",\n  average_surface_normal: " +
    string(mb_vec3(prop(patch, "average_surface_normal"))) +
    ",\n  samples: " +
    string(mb_array(prop(patch, "samples"), v(mb_probe))) +
    ",\n  status: " +
    string(mb_string(prop(patch, "status"))) +
    ",\n}",
  )
}

///|
fn mb_contact(contact : V) -> V {
  return v(
    "{\n  contact_id: " +
    string(mb_string(prop(contact, "contact_id"))) +
    ",\n  footprint: " +
    string(mb_footprint(prop(contact, "footprint"))) +
    ",\n  patch: " +
    string(mb_patch(prop(contact, "patch"))) +
    ",\n  applied_force_n: " +
    string(mb_vec3(prop(contact, "applied_force_n"))) +
    ",\n}",
  )
}

///|
fn mb_motion_frame(frame : V) -> V {
  return v(
    "{\n  time_s: " +
    string(mb_double(prop(frame, "time_s"))) +
    ",\n  phase_label: " +
    string(mb_string(prop(frame, "phase_label"))) +
    ",\n  support_foot: " +
    string(mb_string(prop(frame, "support_foot"))) +
    ",\n  review_id: " +
    string(mb_string(prop(prop(frame, "review"), "review_id"))) +
    ",\n  center_of_mass: " +
    string(mb_vec3(prop(prop(frame, "review"), "center_of_mass"))) +
    ",\n  center_of_mass_velocity: " +
    string(mb_vec3(prop(prop(frame, "review"), "center_of_mass_velocity"))) +
    ",\n  total_mass_kg: " +
    string(mb_double(prop(prop(frame, "review"), "total_mass_kg"))) +
    ",\n  contacts: " +
    string(mb_array(prop(prop(frame, "review"), "contacts"), v(mb_contact))) +
    ",\n}",
  )
}

///|
fn mb_hinge_step(step : V) -> V {
  return v(
    "{\n  joint_id: " +
    string(mb_string(prop(step, "joint_id"))) +
    ",\n  before_position_rad: " +
    string(mb_double(prop(step, "before_position_rad"))) +
    ",\n  target_position_rad: " +
    string(mb_double(prop(step, "target_position_rad"))) +
    ",\n  target_velocity_rad_s: " +
    string(mb_double(prop(step, "target_velocity_rad_s"))) +
    ",\n  min_position_rad: " +
    string(mb_double(prop(prop(step, "limit"), "min_position_rad"))) +
    ",\n  max_position_rad: " +
    string(mb_double(prop(prop(step, "limit"), "max_position_rad"))) +
    ",\n  max_velocity_rad_s: " +
    string(mb_double(prop(prop(step, "limit"), "max_velocity_rad_s"))) +
    ",\n  max_torque_nm: " +
    string(mb_double(prop(prop(step, "limit"), "max_torque_nm"))) +
    ",\n  stiffness_nm_per_rad: " +
    string(mb_double(prop(step, "stiffness_nm_per_rad"))) +
    ",\n  damping_nm_s_per_rad: " +
    string(mb_double(prop(step, "damping_nm_s_per_rad"))) +
    ",\n}",
  )
}

///|
fn mb_hinge_frame(frame : V) -> V {
  return v(
    "{\n  frame_index: " +
    string(prop(frame, "frame_index")) +
    ",\n  time_s: " +
    string(mb_double(prop(frame, "time_s"))) +
    ",\n  dt_s: " +
    string(mb_double(prop(frame, "dt_s"))) +
    ",\n  steps: " +
    string(mb_array(prop(frame, "steps"), v(mb_hinge_step))) +
    ",\n}",
  )
}

///|
let content : Ref[V] = Ref(undef())

///|
fn moon_fmt(path : V) -> V {
  let result_value = invoke(
    prop(prop(api_bindings, "dependency_0"), "spawnSync"),
    [
      coalesce(prop(prop(global_value("process"), "env"), "MOON_BIN"), () => {
        v("moon")
      }),
      sequence([v("fmt"), path]),
      obj([("cwd", repo_root.val), ("encoding", v("utf8"))]),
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
              v("moon fmt failed for " + string(path)),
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
  undef()
}

///|
fn formatted_moon_bit(content : V) -> V {
  let temp_path = invoke(
    prop(prop(api_bindings, "dependency_2"), "fileURLToPath"),
    [
      make(global_value("URL"), [
        v(
          "../../src/suite_adapter_preview/generated_rabbita_noetix_evidence_check.mbt",
        ),
        prop(prop(api_bindings, "meta"), "url"),
      ]),
    ],
  )
  invoke(prop(prop(api_bindings, "dependency_1"), "writeFileSync"), [
    temp_path, content,
  ])
  |> ignore
  let attempted = wrap_exception(() => {
    moon_fmt(temp_path) |> ignore
    return invoke(prop(prop(api_bindings, "dependency_1"), "readFileSync"), [
      temp_path,
      v("utf8"),
    ])
  })
  invoke(prop(prop(api_bindings, "dependency_1"), "unlinkSync"), [temp_path])
  |> ignore
  match attempted {
    Ok(value) => return value
    Err(thrown) => return throw_value(thrown)
  }
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  promise(() => {
    wait(() => {
      invoke(prop(api_bindings, "loadModule"), [
        prop(
          make(global_value("URL"), [
            v("./scene3d.js"),
            prop(prop(api_bindings, "meta"), "url"),
          ]),
          "href",
        ),
      ])
    })
    |> ignore
    wait(() => {
      optional_method(
        global_value("globalThis"),
        "__moonmoonLoadAdapterRuntime",
        [],
      )
    })
    |> ignore
    diagnostics.val = prop(
      global_value("globalThis"),
      "__moonmoonGaitDiagnostics",
    )
    if truthy(
        fallback(
          v(!truthy(opt(diagnostics.val, "moonphysReviewTraceEvidence"))),
          () => {
            v(!truthy(opt(diagnostics.val, "moonphysHingeMotorReplayEvidence")))
          },
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v("scene3d.js did not expose Rabbita gait evidence exporters"),
        ]),
      )
    }
    target_url.val = make(global_value("URL"), [
      v("../../src/suite_adapter_preview/generated_rabbita_noetix_evidence.mbt"),
      prop(prop(api_bindings, "meta"), "url"),
    ])
    target_path.val = invoke(
      prop(prop(api_bindings, "dependency_2"), "fileURLToPath"),
      [target_url.val],
    )
    repo_root.val = invoke(
      prop(prop(api_bindings, "dependency_2"), "fileURLToPath"),
      [
        make(global_value("URL"), [
          v("../.."),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
      ],
    )
    check_only.val = call(prop(global_value("process"), "argv"), "includes", [
      v("--check"),
    ])
    sample_count.val = v(24)
    motion_trace.val = call(diagnostics.val, "moonphysReviewTraceEvidence", [
      sample_count.val,
    ])
    hinge_trace.val = call(
      diagnostics.val,
      "moonphysHingeMotorReplayEvidence",
      [sample_count.val],
    )
    motion_hinge_review.val = call(
      diagnostics.val,
      "moonphysMotionHingeReviewEvidence",
      [sample_count.val],
    )
    content.val = v(
      "///| Generated by ui/rabbita-moon/export-rabbita-gait-evidence.mjs.\n///| Do not edit this file by hand.\n///| Generated from ui/rabbita-moon/scene3d.js#__moonmoonGaitDiagnostics.\n\n///|\n#warnings(\"-unused_value\")\nfn generated_rabbita_noetix_evidence_source() -> String {\n  \"ui/rabbita-moon/scene3d.js#__moonmoonGaitDiagnostics\"\n}\n\n///|\nfn generated_rabbita_noetix_motion_trace_id() -> String {\n  " +
      string(mb_string(prop(motion_trace.val, "trace_id"))) +
      "\n}\n\n///|\nfn generated_rabbita_noetix_hinge_trace_id() -> String {\n  " +
      string(mb_string(prop(hinge_trace.val, "trace_id"))) +
      "\n}\n\n///|\nfn generated_rabbita_noetix_combined_review_id() -> String {\n  " +
      string(mb_string(prop(motion_hinge_review.val, "review_id"))) +
      "\n}\n\n///|\nfn generated_rabbita_noetix_motion_frames() -> Array[\n  RabbitaNoetixGeneratedMotionFrame,\n] {\n  " +
      string(
        call(
          indent(
            mb_array(prop(motion_trace.val, "frames"), v(mb_motion_frame)),
            v(2),
          ),
          "trimStart",
          [],
        ),
      ) +
      "\n}\n\n///|\nfn generated_rabbita_noetix_hinge_frames() -> Array[\n  RabbitaNoetixGeneratedHingeFrame,\n] {\n  " +
      string(
        call(
          indent(
            mb_array(prop(hinge_trace.val, "frames"), v(mb_hinge_frame)),
            v(2),
          ),
          "trimStart",
          [],
        ),
      ) +
      "\n}\n",
    )
    if truthy(check_only.val) {
      let formatted = formatted_moon_bit(content.val)
      let current = invoke(
        prop(prop(api_bindings, "dependency_1"), "readFileSync"),
        [target_path.val, v("utf8")],
      )
      if truthy(v(!same(current, formatted))) {
        return throw_value(
          make(global_value("Error"), [
            v(
              string(target_path.val) +
              " is stale; run npm run export:gait-evidence",
            ),
          ]),
        )
      }
    } else {
      invoke(prop(prop(api_bindings, "dependency_1"), "writeFileSync"), [
        target_path.val,
        content.val,
      ])
      |> ignore
      moon_fmt(target_path.val) |> ignore
      call(global_value("console"), "log", [
        v("wrote " + string(target_path.val)),
      ])
      |> ignore
    }
    obj([])
  })
}
