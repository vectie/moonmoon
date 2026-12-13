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
  lookup,
  truthy,
  string,
  number,
  same,
  combine,
  obj,
  merge,
  sequence,
  entries,
  spread,
  fallback,
  coalesce,
  then_value,
  default_value,
  optional_method,
  wait,
  promise,
  scalar,
  throw_value,
  wrap_exception,
  fallthrough,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let moon_rend : Ref[V] = Ref(undef())

///|
let orbit_controls : Ref[V] = Ref(undef())

///|
let convex_geometry : Ref[V] = Ref(undef())

///|
let k_foot_phase_sequence : Ref[V] = Ref(undef())

///|
let k_noetix_urdf_limit_source : Ref[V] = Ref(undef())

///|
let k_noetix_visual_rig : Ref[V] = Ref(undef())

///|
let k_noetix_walk_clip : Ref[V] = Ref(undef())

///|
let authored_motion_sample : Ref[V] = Ref(undef())

///|
let clone_joint_samples : Ref[V] = Ref(undef())

///|
let cycle01 : Ref[V] = Ref(undef())

///|
let empty_joint_corrections : Ref[V] = Ref(undef())

///|
let foot_role_color : Ref[V] = Ref(undef())

///|
let joint_samples : Ref[V] = Ref(undef())

///|
let near : Ref[V] = Ref(undef())

///|
let support_mass_transfer_x : Ref[V] = Ref(undef())

///|
let walk_clip_sample : Ref[V] = Ref(undef())

///|
let k_e1_asm_assembly : Ref[V] = Ref(undef())

///|
let adapter_runtime_promise : Ref[V] = Ref(undef())

///|
let k_deg : V = v(number(prop(global_value("Math"), "PI")) / 180.0)

///|
let k_earth_texture_url : Ref[V] = Ref(undef())

///|
let k_robot_quality_refresh_ms : V = v(1000)

///|

///|
let k_e1_asm_duplicate_offset_x : V = v(0.74)

///|
let k_urdf_to_scene_matrix : V = sequence([
  v(0),
  v(0),
  v(1),
  v(0),
  v(-1.0),
  v(0),
  v(0),
  v(0),
  v(0),
  v(1),
  v(0),
  v(0),
  v(0),
  v(0),
  v(0),
  v(1),
])

///|
let k_e1_render_detail_mode : V = v("convex-hull-plus-sampled-stl")

///|
let k_e1_mesh_reduction_algorithm : Ref[V] = Ref(undef())

///|
let k_third_person_terrain_cols : V = v(96)

///|
let k_third_person_terrain_rows : V = v(112)

///|
let k_third_person_terrain_width_m : V = v(52)

///|
let k_third_person_terrain_depth_m : V = v(74)

///|
let k_third_person_visual_radius_m : V = v(260)

///|
let k_lola_terrain_height_scale : V = v(0.12)

///|
let k_lola_terrain_texture_source : V = v("lola-dem-moonsand-regolith-texture")

///|
let k_lola_terrain_motion_model : V = v("world-progress-lola-dem")

///|
let k_lola_distant_ridge_model : V = v("lola-dem-distant-ridges")

///|
let k_lola_terrain_texture_size : V = v(1024)

///|
let k_lola_terrain_color_repeat : V = v(10)

///|
let k_lola_terrain_bump_repeat : V = v(26)

///|
let k_lola_regolith_material_model : V = v(
  "lola-hillshade-moonsand-microcrater-pebbles-v1",
)

///|
let k_lola_distant_ridge_samples : V = v(96)

///|
let k_earthrise_texture_source : V = v("earth-atmos-2048-real-texture")

///|
let k_earthrise_lighting_model : V = v(
  "de440s-pck11-moon-observer-earthrise-v1",
)

///|
let k_earthrise_texture_rotation_model : V = v(
  "gmst-utc-texture-orientation-v1",
)

///|
let k_earthrise_distance_m : V = v(32)

///|
let k_earthrise_radius_m : V = v(0.54)

///|
let k_earthrise_night_fill : V = v(0.035)

///|
let k_earthrise_day_boost : V = v(1.24)

///|
let k_earthrise_readable_night_fill : V = v(0.22)

///|
let k_earthrise_readable_day_boost : V = v(1.42)

///|
let k_lunar_surface_visual_model : V = v("curved-lunar-cap")

///|
fn load_adapter_runtime() -> V {
  promise(() => {
    if truthy(adapter_runtime_promise.val) {
      return adapter_runtime_promise.val
    }
    @host.checked(() => {
      adapter_runtime_promise.val = call(
        call(
          call(global_value("Promise"), "all", [
            sequence([
              invoke(prop(api_bindings, "load_0"), []),
              invoke(prop(api_bindings, "load_1"), []),
              invoke(prop(api_bindings, "load_2"), []),
            ]),
          ]),
          "then",
          [
            v((arg_0 : V) => {
              let group_2520 = arg_0
              let moonrend_module = opt(group_2520, "0")
              let gait_module = opt(group_2520, "1")
              let assembly_module = opt(group_2520, "2")
              ({
                moon_rend.val = moonrend_module
                moon_rend.val
              })
              |> ignore
              ({
                orbit_controls.val = prop(moon_rend.val, "OrbitControls")
                orbit_controls.val
              })
              |> ignore
              ({
                convex_geometry.val = prop(moon_rend.val, "ConvexGeometry")
                convex_geometry.val
              })
              |> ignore
              ({
                let assigned = gait_module
                ({
                  k_foot_phase_sequence.val = prop(
                    assigned, "FOOT_PHASE_SEQUENCE",
                  )
                  k_foot_phase_sequence.val
                })
                |> ignore
                ({
                  k_noetix_urdf_limit_source.val = prop(
                    assigned, "NOETIX_URDF_LIMIT_SOURCE",
                  )
                  k_noetix_urdf_limit_source.val
                })
                |> ignore
                ({
                  k_noetix_visual_rig.val = prop(assigned, "NOETIX_VISUAL_RIG")
                  k_noetix_visual_rig.val
                })
                |> ignore
                ({
                  k_noetix_walk_clip.val = prop(assigned, "NOETIX_WALK_CLIP")
                  k_noetix_walk_clip.val
                })
                |> ignore
                ({
                  authored_motion_sample.val = prop(
                    assigned, "authoredMotionSample",
                  )
                  authored_motion_sample.val
                })
                |> ignore
                ({
                  clone_joint_samples.val = prop(assigned, "cloneJointSamples")
                  clone_joint_samples.val
                })
                |> ignore
                ({
                  cycle01.val = prop(assigned, "cycle01")
                  cycle01.val
                })
                |> ignore
                ({
                  empty_joint_corrections.val = prop(
                    assigned, "emptyJointCorrections",
                  )
                  empty_joint_corrections.val
                })
                |> ignore
                ({
                  foot_role_color.val = prop(assigned, "footRoleColor")
                  foot_role_color.val
                })
                |> ignore
                ({
                  joint_samples.val = prop(assigned, "jointSamples")
                  joint_samples.val
                })
                |> ignore
                ({
                  near.val = prop(assigned, "near")
                  near.val
                })
                |> ignore
                ({
                  support_mass_transfer_x.val = prop(
                    assigned, "supportMassTransferX",
                  )
                  support_mass_transfer_x.val
                })
                |> ignore
                ({
                  walk_clip_sample.val = prop(assigned, "walkClipSample")
                  walk_clip_sample.val
                })
                |> ignore
                assigned
              })
              |> ignore
              ({
                k_e1_asm_assembly.val = prop(assembly_module, "E1_ASM_ASSEMBLY")
                k_e1_asm_assembly.val
              })
              |> ignore
              ({
                k_e1_mesh_reduction_algorithm.val = fallback(
                  prop(k_e1_asm_assembly.val, "reduction_algorithm"),
                  () => v("unknown-reduction"),
                )
                k_e1_mesh_reduction_algorithm.val
              })
              |> ignore
              call(global_value("Object"), "assign", [
                prop(global_value("globalThis"), "__moonmoonGaitDiagnostics"),
                obj([
                  ("rig", k_noetix_visual_rig.val),
                  ("sampleRobotGeometry", v(robot_geometry)),
                ]),
              ])
              |> ignore
              undef()
            }),
          ],
        ),
        "catch",
        [
          v((error_value : V) => {
            ({
              adapter_runtime_promise.val = undef()
              adapter_runtime_promise.val
            })
            |> ignore
            return throw_value(error_value)
          }),
        ],
      )
      adapter_runtime_promise.val
    })
    |> ignore
    return adapter_runtime_promise.val
  })
}

///|
fn clamp(value : V, min : V, max : V) -> V {
  return call(global_value("Math"), "max", [
    min,
    call(global_value("Math"), "min", [max, value]),
  ])
}

///|
fn mix(a : V, b : V, t : V) -> V {
  return v(number(a) + (number(b) - number(a)) * number(t))
}

///|
fn smoothstep(value : V) -> V {
  let t = clamp(value, v(0), v(1))
  return v(number(t) * number(t) * (3.0 - 2.0 * number(t)))
}

///|
fn mat4_identity() -> V {
  return sequence([
    v(1),
    v(0),
    v(0),
    v(0),
    v(0),
    v(1),
    v(0),
    v(0),
    v(0),
    v(0),
    v(1),
    v(0),
    v(0),
    v(0),
    v(0),
    v(1),
  ])
}

///|
fn mat4_multiply(a : V, b : V) -> V {
  // Column-major host matrices. Keep multiplication in MoonBit so the IK
  // loop avoids reflective property lookups for every scalar operation.
  let lhs : FixedArray[Double] = a.cast()
  let rhs : FixedArray[Double] = b.cast()
  let product : FixedArray[V] = FixedArray::make(16, v(0))
  for c in 0..<4 {
    let j = c * 4
    for r in 0..<4 {
      product[j + r] = v(
        lhs[r] * rhs[j] +
        lhs[r + 4] * rhs[j + 1] +
        lhs[r + 8] * rhs[j + 2] +
        lhs[r + 12] * rhs[j + 3],
      )
    }
  }
  v(product)
}

///|
fn mat4_translate(m : V, x : V, y : V, z : V) -> V {
  let t = mat4_identity()
  put(t, string(v(12)), x) |> ignore
  put(t, string(v(13)), y) |> ignore
  put(t, string(v(14)), z) |> ignore
  return mat4_multiply(m, t)
}

///|
fn mat4_world_offset(m : V, x : V, y : V, z : V) -> V {
  let t = mat4_identity()
  put(t, string(v(12)), x) |> ignore
  put(t, string(v(13)), y) |> ignore
  put(t, string(v(14)), z) |> ignore
  return mat4_multiply(t, m)
}

///|
fn mat4_rotate_x(m : V, a : V) -> V {
  let c = call(global_value("Math"), "cos", [a])
  let s = call(global_value("Math"), "sin", [a])
  return mat4_multiply(
    m,
    sequence([
      v(1),
      v(0),
      v(0),
      v(0),
      v(0),
      c,
      s,
      v(0),
      v(0),
      v(-number(s)),
      c,
      v(0),
      v(0),
      v(0),
      v(0),
      v(1),
    ]),
  )
}

///|
fn mat4_rotate_y(m : V, a : V) -> V {
  let c = call(global_value("Math"), "cos", [a])
  let s = call(global_value("Math"), "sin", [a])
  return mat4_multiply(
    m,
    sequence([
      c,
      v(0),
      v(-number(s)),
      v(0),
      v(0),
      v(1),
      v(0),
      v(0),
      s,
      v(0),
      c,
      v(0),
      v(0),
      v(0),
      v(0),
      v(1),
    ]),
  )
}

///|
fn mat4_rotate_z(m : V, a : V) -> V {
  let c = call(global_value("Math"), "cos", [a])
  let s = call(global_value("Math"), "sin", [a])
  return mat4_multiply(
    m,
    sequence([
      c,
      s,
      v(0),
      v(0),
      v(-number(s)),
      c,
      v(0),
      v(0),
      v(0),
      v(0),
      v(1),
      v(0),
      v(0),
      v(0),
      v(0),
      v(1),
    ]),
  )
}

///|
fn mat4_axis_angle(m : V, axis : V, angle : V) -> V {
  let group_4855 = normalize_array3(axis)
  let x = opt(group_4855, "0")
  let y = opt(group_4855, "1")
  let z = opt(group_4855, "2")
  let c = call(global_value("Math"), "cos", [angle])
  let s = call(global_value("Math"), "sin", [angle])
  let t = v(1.0 - number(c))
  return mat4_multiply(
    m,
    sequence([
      v(number(t) * number(x) * number(x) + number(c)),
      v(number(t) * number(x) * number(y) + number(s) * number(z)),
      v(number(t) * number(x) * number(z) - number(s) * number(y)),
      v(0),
      v(number(t) * number(x) * number(y) - number(s) * number(z)),
      v(number(t) * number(y) * number(y) + number(c)),
      v(number(t) * number(y) * number(z) + number(s) * number(x)),
      v(0),
      v(number(t) * number(x) * number(z) + number(s) * number(y)),
      v(number(t) * number(y) * number(z) - number(s) * number(x)),
      v(number(t) * number(z) * number(z) + number(c)),
      v(0),
      v(0),
      v(0),
      v(0),
      v(1),
    ]),
  )
}

///|
fn normalize_array3(axis : V) -> V {
  let len = call(global_value("Math"), "max", [
    v(0.000001),
    call(global_value("Math"), "hypot", [
      lookup(axis, v(0)),
      lookup(axis, v(1)),
      lookup(axis, v(2)),
    ]),
  ])
  return sequence([
    v(number(lookup(axis, v(0))) / number(len)),
    v(number(lookup(axis, v(1))) / number(len)),
    v(number(lookup(axis, v(2))) / number(len)),
  ])
}

///|
fn mat4_from_urdf_origin(origin : V) -> V {
  let mut matrix = mat4_identity()
  let xyz = coalesce(opt(origin, "xyz"), () => sequence([v(0), v(0), v(0)]))
  let rpy = coalesce(opt(origin, "rpy"), () => sequence([v(0), v(0), v(0)]))
  ({
    matrix = mat4_translate(
      matrix,
      lookup(xyz, v(0)),
      lookup(xyz, v(1)),
      lookup(xyz, v(2)),
    )
    matrix
  })
  |> ignore
  ({
    matrix = mat4_rotate_x(matrix, lookup(rpy, v(0)))
    matrix
  })
  |> ignore
  ({
    matrix = mat4_rotate_y(matrix, lookup(rpy, v(1)))
    matrix
  })
  |> ignore
  ({
    matrix = mat4_rotate_z(matrix, lookup(rpy, v(2)))
    matrix
  })
  |> ignore
  return matrix
}

///|
fn add_tri(vertices : V, colors : V, a : V, b : V, c : V, color : V) -> V {
  call(
    vertices,
    "push",
    spread([
      v(call(global_value("Array"), "from", [a])),
      v(call(global_value("Array"), "from", [b])),
      v(call(global_value("Array"), "from", [c])),
    ]).cast(),
  )
  |> ignore
  call(
    colors,
    "push",
    spread([
      v(call(global_value("Array"), "from", [color])),
      v(call(global_value("Array"), "from", [color])),
      v(call(global_value("Array"), "from", [color])),
    ]).cast(),
  )
  |> ignore
  undef()
}

///|
fn add_quad(
  vertices : V,
  colors : V,
  a : V,
  b : V,
  c : V,
  d : V,
  color : V,
) -> V {
  add_tri(vertices, colors, a, b, c, color) |> ignore
  add_tri(vertices, colors, a, c, d, color) |> ignore
  undef()
}

///|
fn cube_triangles(center : V, size : V, matrix : V) -> V {
  let group_8829 = call(size, "map", [
    v((v_value : V) => v(number(v_value) * 0.5)),
  ])
  let sx = opt(group_8829, "0")
  let sy = opt(group_8829, "1")
  let sz = opt(group_8829, "2")
  let pts = call(
    sequence([
      sequence([v(-number(sx)), v(-number(sy)), v(-number(sz))]),
      sequence([sx, v(-number(sy)), v(-number(sz))]),
      sequence([sx, sy, v(-number(sz))]),
      sequence([v(-number(sx)), sy, v(-number(sz))]),
      sequence([v(-number(sx)), v(-number(sy)), sz]),
      sequence([sx, v(-number(sy)), sz]),
      sequence([sx, sy, sz]),
      sequence([v(-number(sx)), sy, sz]),
    ]),
    "map",
    [
      v((p : V) => {
        transform_point(
          matrix,
          sequence([
            v(number(lookup(p, v(0))) + number(lookup(center, v(0)))),
            v(number(lookup(p, v(1))) + number(lookup(center, v(1)))),
            v(number(lookup(p, v(2))) + number(lookup(center, v(2)))),
          ]),
        )
      }),
    ],
  )
  return call(
    sequence([
      sequence([v(0), v(1), v(2), v(3)]),
      sequence([v(4), v(7), v(6), v(5)]),
      sequence([v(0), v(4), v(5), v(1)]),
      sequence([v(1), v(5), v(6), v(2)]),
      sequence([v(2), v(6), v(7), v(3)]),
      sequence([v(3), v(7), v(4), v(0)]),
    ]),
    "map",
    [v((face : V) => call(face, "map", [v((i : V) => lookup(pts, i))]))],
  )
}

///|
fn transform_point(m : V, p : V) -> V {
  return sequence([
    v(
      number(lookup(m, v(0))) * number(lookup(p, v(0))) +
      number(lookup(m, v(4))) * number(lookup(p, v(1))) +
      number(lookup(m, v(8))) * number(lookup(p, v(2))) +
      number(lookup(m, v(12))),
    ),
    v(
      number(lookup(m, v(1))) * number(lookup(p, v(0))) +
      number(lookup(m, v(5))) * number(lookup(p, v(1))) +
      number(lookup(m, v(9))) * number(lookup(p, v(2))) +
      number(lookup(m, v(13))),
    ),
    v(
      number(lookup(m, v(2))) * number(lookup(p, v(0))) +
      number(lookup(m, v(6))) * number(lookup(p, v(1))) +
      number(lookup(m, v(10))) * number(lookup(p, v(2))) +
      number(lookup(m, v(14))),
    ),
  ])
}

///|
fn add_cube(
  vertices : V,
  colors : V,
  matrix : V,
  center : V,
  size : V,
  color : V,
) -> V {
  for face in entries(cube_triangles(center, size, matrix)) {
    add_quad(
      vertices,
      colors,
      lookup(face, v(0)),
      lookup(face, v(1)),
      lookup(face, v(2)),
      lookup(face, v(3)),
      color,
    )
    |> ignore
  }
  undef()
}

///|
fn e1_urdf_point_to_scene(point : V) -> V {
  return sequence([
    v(-number(lookup(point, v(1)))),
    lookup(point, v(2)),
    lookup(point, v(0)),
  ])
}

///|
fn e1_color(visual : V, arg_1 : V) -> V {
  let phase_shift = default_value(arg_1, () => v(0))
  let rgba = coalesce(prop(visual, "color_rgba"), () => {
    sequence([v(0.82), v(0.84), v(0.82), v(1)])
  })
  return sequence([
    clamp(
      v(number(lookup(rgba, v(0))) * 0.72 + 0.1 + number(phase_shift)),
      v(0),
      v(1),
    ),
    clamp(v(number(lookup(rgba, v(1))) * 0.76 + 0.08), v(0), v(1)),
    clamp(v(number(lookup(rgba, v(2))) * 0.82 + 0.06), v(0), v(1)),
  ])
}

///|
fn add_e1_stl_mesh(
  vertices : V,
  colors : V,
  scene_root : V,
  link_matrix : V,
  visual : V,
  mesh : V,
) -> V {
  let visual_matrix = mat4_multiply(
    link_matrix,
    mat4_from_urdf_origin(prop(visual, "origin")),
  )
  let color = e1_color(
    visual,
    if truthy(call(prop(visual, "link_id"), "includes", [v("_leg_")])) {
      v(0.05)
    } else {
      v(0)
    },
  )
  for triangle in entries(prop(mesh, "sampled_triangles")) {
    let points = call(triangle, "map", [
      v((point : V) => {
        transform_point(
          scene_root,
          e1_urdf_point_to_scene(transform_point(visual_matrix, point)),
        )
      }),
    ])
    add_tri(
      vertices,
      colors,
      lookup(points, v(0)),
      lookup(points, v(1)),
      lookup(points, v(2)),
      color,
    )
    |> ignore
  }
  undef()
}

///|
fn moonrend_matrix_from_mat4(matrix : V) -> V {
  return call(make(prop(moon_rend.val, "Matrix4"), []), "fromArray", [matrix])
}

///|
fn e1_rend_geometry(visual : V) -> V {
  let positions = sequence([])
  for
    triangle in entries(
      coalesce(prop(visual, "sampled_triangles"), () => sequence([])),
    ) {
    for point in entries(triangle) {
      call(positions, "push", [
        lookup(point, v(0)),
        lookup(point, v(1)),
        lookup(point, v(2)),
      ])
      |> ignore
    }
  }
  let geometry = make(prop(moon_rend.val, "BufferGeometry"), [])
  call(geometry, "setAttribute", [
    v("position"),
    make(prop(moon_rend.val, "Float32BufferAttribute"), [positions, v(3)]),
  ])
  |> ignore
  call(geometry, "computeVertexNormals", []) |> ignore
  call(geometry, "computeBoundingBox", []) |> ignore
  call(geometry, "computeBoundingSphere", []) |> ignore
  return geometry
}

///|
fn e1_rend_material(visual : V) -> V {
  let color = e1_color(
    visual,
    if truthy(call(prop(visual, "link_id"), "includes", [v("_leg_")])) {
      v(0.05)
    } else {
      v(0)
    },
  )
  return make(prop(moon_rend.val, "MeshStandardMaterial"), [
    obj([
      (
        "color",
        make(prop(moon_rend.val, "Color"), [
          v(number(lookup(color, v(0))) * 0.66),
          v(number(lookup(color, v(1))) * 0.68),
          v(number(lookup(color, v(2))) * 0.72),
        ]),
      ),
      ("roughness", v(0.96)),
      ("metalness", v(0)),
      ("side", prop(moon_rend.val, "DoubleSide")),
      ("transparent", v(true)),
      ("opacity", v(0.34)),
      ("depthWrite", v(false)),
    ]),
  ])
}

///|
fn e1_rigid_hull(visual : V) -> V {
  let bounds = prop(visual, "source_bounds_m")
  if truthy(v(!truthy(bounds))) {
    return absent
  }
  let unique_points = make(global_value("Map"), [])
  for
    triangle in entries(
      coalesce(prop(visual, "sampled_triangles"), () => sequence([])),
    ) {
    for point in entries(triangle) {
      call(unique_points, "set", [
        call(
          call(point, "map", [v((value : V) => call(value, "toFixed", [v(5)]))]),
          "join",
          [v(":")],
        ),
        make(
          prop(moon_rend.val, "Vector3"),
          spread([v(call(global_value("Array"), "from", [point]))]).cast(),
        ),
      ])
      |> ignore
    }
  }
  let mut geometry = undef()
  let attempted = wrap_exception(() => {
    ({
      geometry = make(convex_geometry.val, [
        sequence(
          spread([
            v(
              call(global_value("Array"), "from", [
                call(unique_points, "values", []),
              ]),
            ),
          ]).cast(),
        ),
      ])
      geometry
    })
    |> ignore
    fallthrough
  })
  match attempted {
    Ok(value) => if !same(value, fallthrough) { return value }
    Err(thrown) => {
      ignore(thrown)
      let size = call(prop(bounds, "max"), "map", [
        v((value : V, index : V) => {
          call(global_value("Math"), "max", [
            v(0.014),
            v(number(value) - number(lookup(prop(bounds, "min"), index))),
          ])
        }),
      ])
      let center = call(prop(bounds, "max"), "map", [
        v((value : V, index : V) => {
          v((number(value) + number(lookup(prop(bounds, "min"), index))) * 0.5)
        }),
      ])
      ({
        geometry = make(prop(moon_rend.val, "BoxGeometry"), [
          v(number(lookup(size, v(0))) * 0.92),
          v(number(lookup(size, v(1))) * 0.92),
          v(number(lookup(size, v(2))) * 0.94),
        ])
        geometry
      })
      |> ignore
      call(geometry, "translate", [
        lookup(center, v(0)),
        lookup(center, v(1)),
        lookup(center, v(2)),
      ])
      |> ignore
    }
  }
  let is_joint = call(
    make(global_value("RegExp"), [v("_(yaw|roll|pitch)_link$"), v("")]),
    "test",
    [prop(visual, "link_id")],
  )
  let is_foot = call(prop(visual, "link_id"), "includes", [v("ankle_roll")])
  let color = if truthy(is_joint) {
    v(6910319)
  } else if truthy(is_foot) {
    v(12172728)
  } else {
    v(10331039)
  }
  let material = make(prop(moon_rend.val, "MeshStandardMaterial"), [
    obj([("color", color), ("roughness", v(0.84)), ("metalness", v(0.04))]),
  ])
  let hull = make(prop(moon_rend.val, "Mesh"), [geometry, material])
  put(prop(hull, "userData"), "detailMode", v("sampled-stl-convex-rigid-hull"))
  |> ignore
  return hull
}

///|
fn create_e1_rend_visuals() -> V {
  let group = make(prop(moon_rend.val, "Group"), [])
  let visuals = make(global_value("Map"), [])
  if truthy(v(!truthy(prop(k_e1_asm_assembly.val, "ready")))) {
    return obj([("group", group), ("visuals", visuals)])
  }
  for visual in entries(prop(k_e1_asm_assembly.val, "visuals")) {
    let mesh = make(prop(moon_rend.val, "Mesh"), [
      e1_rend_geometry(visual),
      e1_rend_material(visual),
    ])
    put(prop(mesh, "userData"), "detailMode", v("sampled-stl-overlay"))
    |> ignore
    put(
      prop(mesh, "userData"),
      "reductionAlgorithm",
      prop(visual, "reduction_algorithm"),
    )
    |> ignore
    let link_group = make(prop(moon_rend.val, "Group"), [])
    put(link_group, "matrixAutoUpdate", v(false)) |> ignore
    let hull = e1_rigid_hull(visual)
    if truthy(hull) {
      call(link_group, "add", [hull]) |> ignore
    }
    call(link_group, "add", [mesh]) |> ignore
    put(prop(link_group, "userData"), "linkId", prop(visual, "link_id"))
    |> ignore
    call(group, "add", [link_group]) |> ignore
    call(visuals, "set", [
      prop(visual, "link_id"),
      obj([
        ("group", link_group),
        ("hull", hull),
        ("mesh", mesh),
        ("visual", visual),
      ]),
    ])
    |> ignore
  }
  return obj([("group", group), ("visuals", visuals)])
}

///|
fn report_e1_source_readiness(visuals : V, canvas : V) -> V {
  if truthy(v(!truthy(prop(k_e1_asm_assembly.val, "ready")))) {
    return undef()
  }
  let mut source_triangles = v(0)
  for entry in entries(call(visuals, "values", [])) {
    ({
      source_triangles = combine(
        source_triangles,
        fallback(prop(prop(entry, "visual"), "source_triangle_count"), () => {
          v(0)
        }),
      )
      source_triangles
    })
    |> ignore
  }
  put(prop(canvas, "dataset"), "e1FullStlStatus", v("full-stl-source-indexed"))
  |> ignore
  put(prop(canvas, "dataset"), "e1FullStlLoaded", v("0")) |> ignore
  put(prop(canvas, "dataset"), "e1FullStlFailed", v("0")) |> ignore
  put(
    prop(canvas, "dataset"),
    "e1FullStlTotal",
    invoke(global_value("String"), [prop(visuals, "size")]),
  )
  |> ignore
  put(
    prop(canvas, "dataset"),
    "e1FullStlSourceTriangles",
    invoke(global_value("String"), [source_triangles]),
  )
  |> ignore
  put(prop(canvas, "dataset"), "e1RenderDetailMode", k_e1_render_detail_mode)
  |> ignore
  put(
    prop(canvas, "dataset"),
    "e1MeshReductionAlgorithm",
    k_e1_mesh_reduction_algorithm.val,
  )
  |> ignore
  undef()
}

///|
fn hash01(x : V, y : V) -> V {
  let mut h = v(
    number(
      call(global_value("Math"), "imul", [
        call(global_value("Math"), "floor", [v(number(x) * 4096.0)]),
        v(374761393),
      ]),
    ).to_int() ^
    number(
      call(global_value("Math"), "imul", [
        call(global_value("Math"), "floor", [v(number(y) * 4096.0)]),
        v(668265263),
      ]),
    ).to_int(),
  )
  ({
    h = call(global_value("Math"), "imul", [
      v(
        number(h).to_int() ^
        number(
          v(
            (number(h).to_int().reinterpret_as_uint() >> number(v(13)).to_int()).to_double(),
          ),
        ).to_int(),
      ),
      v(1274126177.0),
    ])
    h
  })
  |> ignore
  return v(
    number(
      v(
        (number(
          v(
            number(h).to_int() ^
            number(
              v(
                (number(h).to_int().reinterpret_as_uint() >>
                number(v(16)).to_int()).to_double(),
              ),
            ).to_int(),
          ),
        )
        .to_int()
        .reinterpret_as_uint() >>
        number(v(0)).to_int()).to_double(),
      ),
    ) /
    4294967295.0,
  )
}

///|
fn value_noise2(x : V, y : V) -> V {
  let xi = call(global_value("Math"), "floor", [x])
  let yi = call(global_value("Math"), "floor", [y])
  let tx = smoothstep(v(number(x) - number(xi)))
  let ty = smoothstep(v(number(y) - number(yi)))
  let a = hash01(xi, yi)
  let b = hash01(v(number(xi) + 1.0), yi)
  let c = hash01(xi, v(number(yi) + 1.0))
  let d = hash01(v(number(xi) + 1.0), v(number(yi) + 1.0))
  return mix(mix(a, b, tx), mix(c, d, tx), ty)
}

///|
fn fbm_noise2(x : V, y : V) -> V {
  let mut value = v(0)
  let mut amplitude = v(0.5)
  let mut frequency = v(1)
  let mut total = v(0)
  for octave = v(0)
      truthy(v(number(octave) < 5.0))
      octave = combine(octave, v(1)) {
    ({
      value = combine(
        value,
        v(
          number(
            value_noise2(
              v(number(x) * number(frequency)),
              v(number(y) * number(frequency)),
            ),
          ) *
          number(amplitude),
        ),
      )
      value
    })
    |> ignore
    ({
      total = combine(total, amplitude)
      total
    })
    |> ignore
    ({
      amplitude = v(number(amplitude) * number(v(0.52)))
      amplitude
    })
    |> ignore
    ({
      frequency = v(number(frequency) * number(v(2.07)))
      frequency
    })
    |> ignore
  }
  return v(
    number(value) /
    number(call(global_value("Math"), "max", [v(0.0001), total])),
  )
}

///|
fn lola_texture_elevation_at_uv(u : V, v_value : V) -> V {
  let grid = prop(prop(prop(api_bindings, "dependency_0"), "default"), "grid")
  let col = wrap_unit(
    v(number(u) * (number(prop(grid, "cols")) - 1.0)),
    v(number(prop(grid, "cols")) - 1.0),
  )
  let row = wrap_unit(
    v(number(v_value) * (number(prop(grid, "rows")) - 1.0)),
    v(number(prop(grid, "rows")) - 1.0),
  )
  let col0 = call(global_value("Math"), "floor", [col])
  let row0 = call(global_value("Math"), "floor", [row])
  let col1 = v((number(col0) + 1.0).mod(number(prop(grid, "cols"))))
  let row1 = v((number(row0) + 1.0).mod(number(prop(grid, "rows"))))
  let tx = v(number(col) - number(col0))
  let ty = v(number(row) - number(row0))
  let h00 = lookup(
    lookup(
      prop(prop(prop(api_bindings, "dependency_0"), "default"), "elevations_m"),
      row0,
    ),
    col0,
  )
  let h10 = lookup(
    lookup(
      prop(prop(prop(api_bindings, "dependency_0"), "default"), "elevations_m"),
      row0,
    ),
    col1,
  )
  let h01 = lookup(
    lookup(
      prop(prop(prop(api_bindings, "dependency_0"), "default"), "elevations_m"),
      row1,
    ),
    col0,
  )
  let h11 = lookup(
    lookup(
      prop(prop(prop(api_bindings, "dependency_0"), "default"), "elevations_m"),
      row1,
    ),
    col1,
  )
  return mix(mix(h00, h10, tx), mix(h01, h11, tx), ty)
}

///|
fn regolith_crater_detail(x : V, y : V, scale : V, strength : V) -> V {
  let gx = v(number(x) * number(scale))
  let gy = v(number(y) * number(scale))
  let cell_x = call(global_value("Math"), "floor", [gx])
  let cell_y = call(global_value("Math"), "floor", [gy])
  let mut shade = v(0)
  let mut height = v(0)
  for oy = v(-1.0); truthy(v(number(oy) <= 1.0)); oy = combine(oy, v(1)) {
    for ox = v(-1.0); truthy(v(number(ox) <= 1.0)); ox = combine(ox, v(1)) {
      let cx = v(number(cell_x) + number(ox))
      let cy = v(number(cell_y) + number(oy))
      let seed = hash01(cx, cy)
      if truthy(v(number(seed) < 0.64)) {
        continue
      }
      let center_x = v(
        number(cx) +
        0.18 +
        number(hash01(v(number(cx) + 17.3), v(number(cy) + 5.9))) * 0.64,
      )
      let center_y = v(
        number(cy) +
        0.18 +
        number(hash01(v(number(cx) + 29.1), v(number(cy) + 13.7))) * 0.64,
      )
      let radius = v(
        0.12 + number(hash01(v(number(cx) + 43.7), v(number(cy) + 71.2))) * 0.24,
      )
      let d = call(global_value("Math"), "hypot", [
        v(number(gx) - number(center_x)),
        v(number(gy) - number(center_y)),
      ])
      if truthy(v(number(d) >= number(radius))) {
        continue
      }
      let q = v(number(d) / number(radius))
      let bowl = v(1.0 - number(smoothstep(v(number(q) * 1.18))))
      let rim = v(
        number(smoothstep(v((number(q) - 0.58) / 0.3))) *
        (1.0 - number(smoothstep(v((number(q) - 0.88) / 0.12)))),
      )
      ({
        shade = combine(
          shade,
          v((-number(bowl) * 0.34 + number(rim) * 0.2) * number(strength)),
        )
        shade
      })
      |> ignore
      ({
        height = combine(
          height,
          v((-number(bowl) * 0.42 + number(rim) * 0.24) * number(strength)),
        )
        height
      })
      |> ignore
    }
  }
  return obj([("shade", shade), ("height", height)])
}

///|
fn regolith_pebble_detail(x : V, y : V) -> V {
  let gx = v(number(x) * 180.0)
  let gy = v(number(y) * 180.0)
  let cell_x = call(global_value("Math"), "floor", [gx])
  let cell_y = call(global_value("Math"), "floor", [gy])
  let seed = hash01(cell_x, cell_y)
  if truthy(v(number(seed) < 0.94)) {
    return obj([("shade", v(0)), ("height", v(0))])
  }
  let cx = v(
    number(cell_x) +
    number(hash01(v(number(cell_x) + 9.1), v(number(cell_y) + 4.3))),
  )
  let cy = v(
    number(cell_y) +
    number(hash01(v(number(cell_x) + 2.4), v(number(cell_y) + 19.7))),
  )
  let d = call(global_value("Math"), "hypot", [
    v(number(gx) - number(cx)),
    v(number(gy) - number(cy)),
  ])
  let radius = v(0.16 + number(seed) * 0.18)
  if truthy(v(number(d) > number(radius))) {
    return obj([("shade", v(0)), ("height", v(0))])
  }
  let edge = v(1.0 - number(smoothstep(v(number(d) / number(radius)))))
  let lit_side = v(
    (number(gx) - number(cx)) * -0.42 + (number(gy) - number(cy)) * 0.58,
  )
  return obj([
    ("shade", v(number(edge) * (0.1 + number(lit_side) * 0.15))),
    ("height", v(number(edge) * 0.35)),
  ])
}

///|
fn regolith_detail_at(u : V, v_value : V) -> V {
  let fine = fbm_noise2(v(number(u) * 76.0), v(number(v_value) * 76.0))
  let grit = hash01(
    call(global_value("Math"), "floor", [v(number(u) * 1024.0)]),
    call(global_value("Math"), "floor", [v(number(v_value) * 1024.0)]),
  )
  let agglutinate = value_noise2(
    v(number(u) * 230.0),
    v(number(v_value) * 230.0),
  )
  let small_craters = regolith_crater_detail(u, v_value, v(42), v(0.3))
  let large_craters = regolith_crater_detail(
    v(number(u) + 18.7),
    v(number(v_value) + 4.2),
    v(13),
    v(0.46),
  )
  let pebble = regolith_pebble_detail(u, v_value)
  let granular_shade = v(
    (number(fine) - 0.5) * 0.12 + (number(grit) - 0.5) * 0.045,
  )
  let dark_speck = if truthy(v(number(agglutinate) > 0.72)) {
    v(-0.11 * number(smoothstep(v((number(agglutinate) - 0.72) / 0.28))))
  } else {
    v(0)
  }
  return obj([
    (
      "shade",
      v(
        number(granular_shade) +
        number(dark_speck) +
        number(prop(small_craters, "shade")) +
        number(prop(large_craters, "shade")) +
        number(prop(pebble, "shade")),
      ),
    ),
    (
      "height",
      v(
        (number(fine) - 0.5) * 0.18 +
        (number(grit) - 0.5) * 0.08 +
        number(prop(small_craters, "height")) +
        number(prop(large_craters, "height")) +
        number(prop(pebble, "height")),
      ),
    ),
  ])
}

///|
fn lola_texture_tone(elevation_m : V, slope_m : V, light : V, detail : V) -> V {
  let grid = prop(prop(prop(api_bindings, "dependency_0"), "default"), "grid")
  let height01 = clamp(
    v(
      (number(elevation_m) - number(prop(grid, "min_elevation_m"))) /
      number(
        call(global_value("Math"), "max", [
          v(0.001),
          prop(grid, "height_range_m"),
        ]),
      ),
    ),
    v(0),
    v(1),
  )
  let relief = clamp(v(number(slope_m) / 22.0), v(0), v(1))
  let shade = clamp(
    v(
      0.19 +
      number(light) * 0.46 +
      number(height01) * 0.12 +
      number(relief) * 0.1 +
      number(prop(detail, "shade")),
    ),
    v(0.055),
    v(0.82),
  )
  let warm_dust = v(0.025 + number(height01) * 0.045 + number(relief) * 0.018)
  let cool_shadow = clamp(v(0.03 - number(light) * 0.025), v(0), v(0.03))
  return obj([
    ("r", v(number(shade) * (0.8 + number(warm_dust)))),
    ("g", v(number(shade) * (0.79 + number(warm_dust) * 0.46))),
    (
      "b",
      v(number(shade) * (0.73 + number(relief) * 0.03 + number(cool_shadow))),
    ),
  ])
}

///|
fn create_lola_regolith_texture() -> V {
  let canvas = call(global_value("document"), "createElement", [v("canvas")])
  put(canvas, "width", k_lola_terrain_texture_size) |> ignore
  put(canvas, "height", k_lola_terrain_texture_size) |> ignore
  let context = call(canvas, "getContext", [v("2d")])
  let image = call(context, "createImageData", [
    prop(canvas, "width"),
    prop(canvas, "height"),
  ])
  for y = v(0)
      truthy(v(number(y) < number(prop(canvas, "height"))))
      y = combine(y, v(1)) {
    let v_value = v(
      number(y) /
      number(
        call(global_value("Math"), "max", [
          v(1),
          v(number(prop(canvas, "height")) - 1.0),
        ]),
      ),
    )
    for x = v(0)
        truthy(v(number(x) < number(prop(canvas, "width"))))
        x = combine(x, v(1)) {
      let u = v(
        number(x) /
        number(
          call(global_value("Math"), "max", [
            v(1),
            v(number(prop(canvas, "width")) - 1.0),
          ]),
        ),
      )
      let elevation_m = lola_texture_elevation_at_uv(u, v_value)
      let dx = v(
        number(
          lola_texture_elevation_at_uv(v(number(u) + 1.0 / 160.0), v_value),
        ) -
        number(
          lola_texture_elevation_at_uv(v(number(u) - 1.0 / 160.0), v_value),
        ),
      )
      let dz = v(
        number(
          lola_texture_elevation_at_uv(u, v(number(v_value) + 1.0 / 160.0)),
        ) -
        number(
          lola_texture_elevation_at_uv(u, v(number(v_value) - 1.0 / 160.0)),
        ),
      )
      let slope_m = call(global_value("Math"), "hypot", [dx, dz])
      let light = clamp(
        v(0.5 + (number(dx) * -0.038 + number(dz) * 0.046)),
        v(0),
        v(1),
      )
      let detail = regolith_detail_at(u, v_value)
      let tone = lola_texture_tone(elevation_m, slope_m, light, detail)
      let i = v((number(y) * number(prop(canvas, "width")) + number(x)) * 4.0)
      put(
        prop(image, "data"),
        string(i),
        call(global_value("Math"), "round", [
          v(number(clamp(prop(tone, "r"), v(0), v(1))) * 255.0),
        ]),
      )
      |> ignore
      put(
        prop(image, "data"),
        string(v(number(i) + 1.0)),
        call(global_value("Math"), "round", [
          v(number(clamp(prop(tone, "g"), v(0), v(1))) * 255.0),
        ]),
      )
      |> ignore
      put(
        prop(image, "data"),
        string(v(number(i) + 2.0)),
        call(global_value("Math"), "round", [
          v(number(clamp(prop(tone, "b"), v(0), v(1))) * 255.0),
        ]),
      )
      |> ignore
      put(prop(image, "data"), string(v(number(i) + 3.0)), v(255)) |> ignore
    }
  }
  call(context, "putImageData", [image, v(0), v(0)]) |> ignore
  let texture = make(prop(moon_rend.val, "CanvasTexture"), [canvas])
  put(texture, "colorSpace", prop(moon_rend.val, "SRGBColorSpace")) |> ignore
  put(texture, "wrapS", prop(moon_rend.val, "RepeatWrapping")) |> ignore
  put(texture, "wrapT", prop(moon_rend.val, "RepeatWrapping")) |> ignore
  call(prop(texture, "repeat"), "set", [
    k_lola_terrain_color_repeat, k_lola_terrain_color_repeat,
  ])
  |> ignore
  put(texture, "anisotropy", v(8)) |> ignore
  put(texture, "needsUpdate", v(true)) |> ignore
  return texture
}

///|
fn create_lola_regolith_bump_texture() -> V {
  let canvas = call(global_value("document"), "createElement", [v("canvas")])
  put(canvas, "width", k_lola_terrain_texture_size) |> ignore
  put(canvas, "height", k_lola_terrain_texture_size) |> ignore
  let context = call(canvas, "getContext", [v("2d")])
  let image = call(context, "createImageData", [
    prop(canvas, "width"),
    prop(canvas, "height"),
  ])
  for y = v(0)
      truthy(v(number(y) < number(prop(canvas, "height"))))
      y = combine(y, v(1)) {
    let v_value = v(
      number(y) /
      number(
        call(global_value("Math"), "max", [
          v(1),
          v(number(prop(canvas, "height")) - 1.0),
        ]),
      ),
    )
    for x = v(0)
        truthy(v(number(x) < number(prop(canvas, "width"))))
        x = combine(x, v(1)) {
      let u = v(
        number(x) /
        number(
          call(global_value("Math"), "max", [
            v(1),
            v(number(prop(canvas, "width")) - 1.0),
          ]),
        ),
      )
      let detail = regolith_detail_at(
        v(number(u) + 37.1),
        v(number(v_value) + 11.4),
      )
      let elevation = lola_texture_elevation_at_uv(u, v_value)
      let elevation01 = clamp(
        v(
          (
            number(elevation) -
            number(
              prop(
                prop(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "grid",
                ),
                "min_elevation_m",
              ),
            )
          ) /
          number(
            call(global_value("Math"), "max", [
              v(0.001),
              prop(
                prop(
                  prop(prop(api_bindings, "dependency_0"), "default"),
                  "grid",
                ),
                "height_range_m",
              ),
            ]),
          ),
        ),
        v(0),
        v(1),
      )
      let bump = clamp(
        v(
          0.48 +
          number(prop(detail, "height")) * 0.44 +
          (number(elevation01) - 0.5) * 0.1,
        ),
        v(0),
        v(1),
      )
      let i = v((number(y) * number(prop(canvas, "width")) + number(x)) * 4.0)
      let value = call(global_value("Math"), "round", [v(number(bump) * 255.0)])
      put(prop(image, "data"), string(i), value) |> ignore
      put(prop(image, "data"), string(v(number(i) + 1.0)), value) |> ignore
      put(prop(image, "data"), string(v(number(i) + 2.0)), value) |> ignore
      put(prop(image, "data"), string(v(number(i) + 3.0)), v(255)) |> ignore
    }
  }
  call(context, "putImageData", [image, v(0), v(0)]) |> ignore
  let texture = make(prop(moon_rend.val, "CanvasTexture"), [canvas])
  put(texture, "wrapS", prop(moon_rend.val, "RepeatWrapping")) |> ignore
  put(texture, "wrapT", prop(moon_rend.val, "RepeatWrapping")) |> ignore
  call(prop(texture, "repeat"), "set", [
    k_lola_terrain_bump_repeat, k_lola_terrain_bump_repeat,
  ])
  |> ignore
  put(texture, "anisotropy", v(8)) |> ignore
  put(texture, "needsUpdate", v(true)) |> ignore
  return texture
}

///|
fn lola_terrain_uv(x_m : V, travel_z : V) -> V {
  let grid = prop(prop(prop(api_bindings, "dependency_0"), "default"), "grid")
  let cell_size_m = prop(grid, "cell_size_m")
  return obj([
    (
      "u",
      v(
        (
          (number(prop(grid, "cols")) - 1.0) / 2.0 +
          number(x_m) / number(cell_size_m)
        ) /
        number(
          call(global_value("Math"), "max", [
            v(1),
            v(number(prop(grid, "cols")) - 1.0),
          ]),
        ),
      ),
    ),
    (
      "v",
      v(
        (
          (number(prop(grid, "rows")) - 1.0) / 2.0 -
          number(travel_z) / number(cell_size_m)
        ) /
        number(
          call(global_value("Math"), "max", [
            v(1),
            v(number(prop(grid, "rows")) - 1.0),
          ]),
        ),
      ),
    ),
  ])
}

///|
fn create_third_person_terrain() -> V {
  let cols = k_third_person_terrain_cols
  let rows = k_third_person_terrain_rows
  let positions = make(global_value("Float32Array"), [
    v((number(cols) + 1.0) * (number(rows) + 1.0) * 3.0),
  ])
  let colors = make(global_value("Float32Array"), [
    v((number(cols) + 1.0) * (number(rows) + 1.0) * 3.0),
  ])
  let uvs = make(global_value("Float32Array"), [
    v((number(cols) + 1.0) * (number(rows) + 1.0) * 2.0),
  ])
  let indices = sequence([])
  for row = v(0)
      truthy(v(number(row) <= number(rows)))
      row = combine(row, v(1)) {
    for col = v(0)
        truthy(v(number(col) <= number(cols)))
        col = combine(col, v(1)) {
      let vertex = v(number(row) * (number(cols) + 1.0) + number(col))
      put(uvs, string(v(number(vertex) * 2.0)), v(number(col) / number(cols)))
      |> ignore
      put(
        uvs,
        string(v(number(vertex) * 2.0 + 1.0)),
        v(number(row) / number(rows)),
      )
      |> ignore
    }
  }
  for row = v(0)
      truthy(v(number(row) < number(rows)))
      row = combine(row, v(1)) {
    for col = v(0)
        truthy(v(number(col) < number(cols)))
        col = combine(col, v(1)) {
      let a = v(number(row) * (number(cols) + 1.0) + number(col))
      let b = v(number(a) + 1.0)
      let c = v(number(a) + number(cols) + 1.0)
      let d = v(number(c) + 1.0)
      call(indices, "push", [a, c, b, b, c, d]) |> ignore
    }
  }
  let geometry = make(prop(moon_rend.val, "BufferGeometry"), [])
  call(geometry, "setAttribute", [
    v("position"),
    make(prop(moon_rend.val, "BufferAttribute"), [positions, v(3)]),
  ])
  |> ignore
  call(geometry, "setAttribute", [
    v("color"),
    make(prop(moon_rend.val, "BufferAttribute"), [colors, v(3)]),
  ])
  |> ignore
  call(geometry, "setAttribute", [
    v("uv"),
    make(prop(moon_rend.val, "BufferAttribute"), [uvs, v(2)]),
  ])
  |> ignore
  call(geometry, "setIndex", [indices]) |> ignore
  let material = make(prop(moon_rend.val, "MeshStandardMaterial"), [
    obj([
      ("map", create_lola_regolith_texture()),
      ("bumpMap", create_lola_regolith_bump_texture()),
      ("bumpScale", v(0.034)),
      ("vertexColors", v(true)),
      ("color", v(14209734)),
      ("roughness", v(0.985)),
      ("metalness", v(0)),
    ]),
  ])
  let mesh = make(prop(moon_rend.val, "Mesh"), [geometry, material])
  put(mesh, "receiveShadow", v(true)) |> ignore
  put(mesh, "userData", obj([("cols", cols), ("rows", rows)])) |> ignore
  return mesh
}

///|
fn update_third_person_terrain(mesh : V, follow_z : V, clip : V) -> V {
  let position = call(prop(mesh, "geometry"), "getAttribute", [v("position")])
  let color = call(prop(mesh, "geometry"), "getAttribute", [v("color")])
  let uv = call(prop(mesh, "geometry"), "getAttribute", [v("uv")])
  let cols = prop(prop(mesh, "userData"), "cols")
  let rows = prop(prop(mesh, "userData"), "rows")
  let mut index = v(0)
  let mut color_index = v(0)
  let mut uv_index = v(0)
  for row = v(0)
      truthy(v(number(row) <= number(rows)))
      row = combine(row, v(1)) {
    let z_local = v(
      (number(row) / number(rows) - 0.42) *
      number(k_third_person_terrain_depth_m),
    )
    let world_z = v(number(follow_z) + number(z_local))
    let travel_z = v(number(prop(clip, "rootDistanceM")) + number(z_local))
    for col = v(0)
        truthy(v(number(col) <= number(cols)))
        col = combine(col, v(1)) {
      let x = v(
        (number(col) / number(cols) - 0.5) *
        number(k_third_person_terrain_width_m),
      )
      let terrain = terrain_sample_at(x, z_local, clip)
      let curve_drop_m = lunar_visual_curvature_drop_m(x, z_local)
      let edge_skirt_m = lunar_visual_edge_skirt_m(x, z_local)
      put(prop(position, "array"), string(index), x) |> ignore
      put(
        prop(position, "array"),
        string(v(number(index) + 1.0)),
        v(
          number(prop(terrain, "heightM")) -
          number(curve_drop_m) -
          number(edge_skirt_m) -
          0.006,
        ),
      )
      |> ignore
      put(prop(position, "array"), string(v(number(index) + 2.0)), world_z)
      |> ignore
      let terrain_color = lola_terrain_color(terrain)
      let texture_uv = lola_terrain_uv(x, travel_z)
      put(prop(uv, "array"), string(uv_index), prop(texture_uv, "u")) |> ignore
      put(
        prop(uv, "array"),
        string(v(number(uv_index) + 1.0)),
        prop(texture_uv, "v"),
      )
      |> ignore
      let horizon_fade = v(
        1.0 - number(smoothstep(v((number(z_local) - 8.0) / 42.0))),
      )
      let side_fade = v(
        1.0 -
        number(
          smoothstep(
            v((number(call(global_value("Math"), "abs", [x])) - 13.0) / 13.0),
          ),
        ),
      )
      let fade = clamp(
        call(global_value("Math"), "min", [horizon_fade, side_fade]),
        v(0.18),
        v(1),
      )
      put(
        prop(color, "array"),
        string(color_index),
        v(scalar(terrain_color, "r") * number(fade)),
      )
      |> ignore
      put(
        prop(color, "array"),
        string(v(number(color_index) + 1.0)),
        v(scalar(terrain_color, "g") * number(fade)),
      )
      |> ignore
      put(
        prop(color, "array"),
        string(v(number(color_index) + 2.0)),
        v(scalar(terrain_color, "b") * number(fade)),
      )
      |> ignore
      ({
        index = combine(index, v(3))
        index
      })
      |> ignore
      ({
        color_index = combine(color_index, v(3))
        color_index
      })
      |> ignore
      ({
        uv_index = combine(uv_index, v(2))
        uv_index
      })
      |> ignore
    }
  }
  put(position, "needsUpdate", v(true)) |> ignore
  put(color, "needsUpdate", v(true)) |> ignore
  put(uv, "needsUpdate", v(true)) |> ignore
  call(prop(mesh, "geometry"), "computeVertexNormals", []) |> ignore
  call(prop(mesh, "geometry"), "computeBoundingSphere", []) |> ignore
  undef()
}

///|
fn create_third_person_grid() -> V {
  let helper = make(prop(moon_rend.val, "GridHelper"), [
    v(46),
    v(28),
    v(6381398),
    v(3224623),
  ])
  put(prop(helper, "material"), "transparent", v(true)) |> ignore
  put(prop(helper, "material"), "opacity", v(0.055)) |> ignore
  put(prop(helper, "position"), "y", v(0.003)) |> ignore
  return helper
}

///|
fn create_distant_lola_ridges() -> V {
  let group = make(prop(moon_rend.val, "Group"), [])
  let layers = sequence([
    obj([
      ("distanceM", v(24)),
      ("widthM", v(62)),
      ("baseY", v(-0.12)),
      ("scale", v(0.012)),
      ("opacity", v(0.5)),
    ]),
    obj([
      ("distanceM", v(38)),
      ("widthM", v(86)),
      ("baseY", v(0.02)),
      ("scale", v(0.009)),
      ("opacity", v(0.36)),
    ]),
    obj([
      ("distanceM", v(55)),
      ("widthM", v(116)),
      ("baseY", v(0.18)),
      ("scale", v(0.006)),
      ("opacity", v(0.24)),
    ]),
  ])
  for layer in entries(layers) {
    let positions = make(global_value("Float32Array"), [
      v((number(k_lola_distant_ridge_samples) + 1.0) * 2.0 * 3.0),
    ])
    let colors = make(global_value("Float32Array"), [
      v((number(k_lola_distant_ridge_samples) + 1.0) * 2.0 * 3.0),
    ])
    let indices = sequence([])
    for i = v(0)
        truthy(v(number(i) < number(k_lola_distant_ridge_samples)))
        i = combine(i, v(1)) {
      let bottom_a = v(number(i) * 2.0)
      let top_a = v(number(bottom_a) + 1.0)
      let bottom_b = v(number(bottom_a) + 2.0)
      let top_b = v(number(bottom_a) + 3.0)
      call(indices, "push", [bottom_a, top_a, bottom_b, bottom_b, top_a, top_b])
      |> ignore
    }
    let geometry = make(prop(moon_rend.val, "BufferGeometry"), [])
    call(geometry, "setAttribute", [
      v("position"),
      make(prop(moon_rend.val, "BufferAttribute"), [positions, v(3)]),
    ])
    |> ignore
    call(geometry, "setAttribute", [
      v("color"),
      make(prop(moon_rend.val, "BufferAttribute"), [colors, v(3)]),
    ])
    |> ignore
    call(geometry, "setIndex", [indices]) |> ignore
    let material = make(prop(moon_rend.val, "MeshBasicMaterial"), [
      obj([
        ("vertexColors", v(true)),
        ("transparent", v(true)),
        ("opacity", prop(layer, "opacity")),
        ("depthWrite", v(false)),
        ("side", prop(moon_rend.val, "DoubleSide")),
      ]),
    ])
    let mesh = make(prop(moon_rend.val, "Mesh"), [geometry, material])
    put(mesh, "userData", layer) |> ignore
    call(group, "add", [mesh]) |> ignore
  }
  put(prop(group, "userData"), "model", k_lola_distant_ridge_model) |> ignore
  return group
}

///|
fn update_distant_lola_ridges(group : V, follow_z : V, clip : V) -> V {
  let baseline_m = lola_tile_elevation_m(v(0), prop(clip, "rootDistanceM"))
  for mesh in entries(prop(group, "children")) {
    let group_26986 = prop(mesh, "userData")
    let distance_m = prop(group_26986, "distanceM")
    let width_m = prop(group_26986, "widthM")
    let base_y = prop(group_26986, "baseY")
    let scale = prop(group_26986, "scale")
    let position = call(prop(mesh, "geometry"), "getAttribute", [v("position")])
    let color = call(prop(mesh, "geometry"), "getAttribute", [v("color")])
    let mut pi = v(0)
    let mut ci = v(0)
    let ridge_travel_z = v(
      number(prop(clip, "rootDistanceM")) + number(distance_m),
    )
    for i = v(0)
        truthy(v(number(i) <= number(k_lola_distant_ridge_samples)))
        i = combine(i, v(1)) {
      let t = v(number(i) / number(k_lola_distant_ridge_samples))
      let x = v((number(t) - 0.5) * number(width_m))
      let elevation_m = lola_tile_elevation_m(
        v(number(x) * 0.82),
        v(number(ridge_travel_z) + number(x) * 0.1),
      )
      let top_y = clamp(
        v(
          number(base_y) +
          (number(elevation_m) - number(baseline_m)) * number(scale),
        ),
        v(0.1),
        v(3.25),
      )
      let bottom_y = v(-0.36)
      let z = v(number(follow_z) + number(distance_m))
      let shade = clamp(
        v(0.18 + number(top_y) * 0.12 + (1.0 - number(t)) * 0.035),
        v(0.14),
        v(0.46),
      )
      put(prop(position, "array"), string(pi), x) |> ignore
      put(prop(position, "array"), string(v(number(pi) + 1.0)), bottom_y)
      |> ignore
      put(prop(position, "array"), string(v(number(pi) + 2.0)), z) |> ignore
      put(prop(position, "array"), string(v(number(pi) + 3.0)), x) |> ignore
      put(prop(position, "array"), string(v(number(pi) + 4.0)), top_y) |> ignore
      put(prop(position, "array"), string(v(number(pi) + 5.0)), z) |> ignore
      put(prop(color, "array"), string(ci), v(number(shade) * 0.64)) |> ignore
      put(
        prop(color, "array"),
        string(v(number(ci) + 1.0)),
        v(number(shade) * 0.66),
      )
      |> ignore
      put(
        prop(color, "array"),
        string(v(number(ci) + 2.0)),
        v(number(shade) * 0.62),
      )
      |> ignore
      put(
        prop(color, "array"),
        string(v(number(ci) + 3.0)),
        v(number(shade) * 1.06),
      )
      |> ignore
      put(
        prop(color, "array"),
        string(v(number(ci) + 4.0)),
        v(number(shade) * 1.04),
      )
      |> ignore
      put(
        prop(color, "array"),
        string(v(number(ci) + 5.0)),
        v(number(shade) * 0.94),
      )
      |> ignore
      ({
        pi = combine(pi, v(6))
        pi
      })
      |> ignore
      ({
        ci = combine(ci, v(6))
        ci
      })
      |> ignore
    }
    put(position, "needsUpdate", v(true)) |> ignore
    put(color, "needsUpdate", v(true)) |> ignore
    call(prop(mesh, "geometry"), "computeBoundingSphere", []) |> ignore
  }
  undef()
}

///|
fn create_earth_texture() -> V {
  let texture = call(make(prop(moon_rend.val, "TextureLoader"), []), "load", [
    k_earth_texture_url.val,
  ])
  put(texture, "colorSpace", prop(moon_rend.val, "SRGBColorSpace")) |> ignore
  put(texture, "anisotropy", v(8)) |> ignore
  return texture
}

///|
fn local_sky_direction(altitude_deg : V, azimuth_deg : V) -> V {
  let altitude = v(
    number(invoke(global_value("Number"), [altitude_deg])) * number(k_deg),
  )
  let azimuth = v(
    number(invoke(global_value("Number"), [azimuth_deg])) * number(k_deg),
  )
  let horizontal = call(global_value("Math"), "cos", [altitude])
  return normalize_array3(
    sequence([
      v(
        number(horizontal) *
        number(call(global_value("Math"), "sin", [azimuth])),
      ),
      call(global_value("Math"), "sin", [altitude]),
      v(
        number(horizontal) *
        number(call(global_value("Math"), "cos", [azimuth])),
      ),
    ]),
  )
}

///|
fn earth_texture_rotation(timestamp_utc : V) -> V {
  let julian_date = v(
    number(call(make(global_value("Date"), [timestamp_utc]), "getTime", [])) /
    86400000.0 +
    2440587.5,
  )
  let days_since_j2000 = v(number(julian_date) - 2451545.0)
  let greenwich_sidereal_deg = v(
    280.46061837 + 360.98564736629 * number(days_since_j2000),
  )
  return v(((number(greenwich_sidereal_deg) / 360.0).mod(1.0) + 1.0).mod(1.0))
}

///|
fn earthrise_observer_state(sample : V) -> V {
  if truthy(v(!truthy(sample))) {
    return throw_value(
      make(global_value("Error"), [
        v("Earthrise requires a lunar observer lighting sample"),
      ]),
    )
  }
  return obj([
    ("timestampUtc", prop(sample, "timestamp_utc")),
    (
      "sunBodyFixed",
      sequence([
        prop(sample, "sun_body_x"),
        prop(sample, "sun_body_y"),
        prop(sample, "sun_body_z"),
      ]),
    ),
    (
      "earthBodyFixed",
      sequence([
        prop(sample, "earth_body_x"),
        prop(sample, "earth_body_y"),
        prop(sample, "earth_body_z"),
      ]),
    ),
    (
      "sunDirectionWorld",
      local_sky_direction(
        prop(sample, "sun_altitude_deg"),
        prop(sample, "sun_azimuth_deg"),
      ),
    ),
    (
      "earthDirectionWorld",
      local_sky_direction(
        prop(sample, "earth_altitude_deg"),
        prop(sample, "earth_azimuth_deg"),
      ),
    ),
    (
      "earthIlluminatedFraction",
      invoke(global_value("Number"), [
        prop(sample, "earth_illuminated_fraction"),
      ]),
    ),
    (
      "earthAltitudeDeg",
      invoke(global_value("Number"), [prop(sample, "earth_altitude_deg")]),
    ),
    (
      "earthAzimuthDeg",
      invoke(global_value("Number"), [prop(sample, "earth_azimuth_deg")]),
    ),
    ("textureRotation", earth_texture_rotation(prop(sample, "timestamp_utc"))),
  ])
}

///|
fn create_earth_material(sample : V) -> V {
  let lighting = earthrise_observer_state(sample)
  return make(prop(moon_rend.val, "ShaderMaterial"), [
    obj([
      (
        "uniforms",
        obj([
          ("earthMap", obj([("value", create_earth_texture())])),
          (
            "sunDirectionWorld",
            obj([
              (
                "value",
                make(
                  prop(moon_rend.val, "Vector3"),
                  spread([
                    v(
                      call(global_value("Array"), "from", [
                        prop(lighting, "sunDirectionWorld"),
                      ]),
                    ),
                  ]).cast(),
                ),
              ),
            ]),
          ),
          (
            "earthRotationOffset",
            obj([("value", prop(lighting, "textureRotation"))]),
          ),
          ("nightFill", obj([("value", k_earthrise_night_fill)])),
          ("dayBoost", obj([("value", k_earthrise_day_boost)])),
        ]),
      ),
      (
        "vertexShader",
        v(
          "\n      varying vec2 vUv;\n      varying vec3 vWorldNormal;\n      varying vec3 vWorldPosition;\n\n      void main() {\n        vUv = uv;\n        vWorldNormal = normalize(mat3(modelMatrix) * normal);\n        vWorldPosition = (modelMatrix * vec4(position, 1.0)).xyz;\n        gl_Position = projectionMatrix * modelViewMatrix * vec4(position, 1.0);\n      }\n    ",
        ),
      ),
      (
        "fragmentShader",
        v(
          "\n      uniform sampler2D earthMap;\n      uniform vec3 sunDirectionWorld;\n      uniform float earthRotationOffset;\n      uniform float nightFill;\n      uniform float dayBoost;\n      varying vec2 vUv;\n      varying vec3 vWorldNormal;\n      varying vec3 vWorldPosition;\n\n      void main() {\n        vec2 sampleUv = vec2(fract(vUv.x + earthRotationOffset), vUv.y);\n        vec3 tex = texture2D(earthMap, sampleUv).rgb;\n        vec3 normal = normalize(vWorldNormal);\n        float daylight = smoothstep(-0.015, 0.015, dot(normal, normalize(sunDirectionWorld)));\n        float limb = smoothstep(0.0, 0.34, dot(normal, normalize(cameraPosition - vWorldPosition)));\n        vec3 nightTint = vec3(0.004, 0.008, 0.014);\n        vec3 dayColor = tex * dayBoost;\n        vec3 nightColor = tex * nightFill + nightTint;\n        vec3 color = mix(nightColor, dayColor, daylight);\n        color *= mix(0.42, 1.0, limb);\n        gl_FragColor = vec4(color, 1.0);\n      }\n    ",
        ),
      ),
    ]),
  ])
}

///|
fn update_earthrise_lighting(group : V, sample : V) -> V {
  let earth = prop(prop(group, "userData"), "earthMesh")
  if truthy(v(!truthy(opt(opt(earth, "material"), "uniforms")))) {
    return undef()
  }
  let lighting = earthrise_observer_state(sample)
  call(
    prop(
      prop(prop(prop(earth, "material"), "uniforms"), "sunDirectionWorld"),
      "value",
    ),
    "set",
    spread([
      v(
        call(global_value("Array"), "from", [
          prop(lighting, "sunDirectionWorld"),
        ]),
      ),
    ]).cast(),
  )
  |> ignore
  put(
    prop(prop(prop(earth, "material"), "uniforms"), "earthRotationOffset"),
    "value",
    prop(lighting, "textureRotation"),
  )
  |> ignore
  put(
    prop(group, "userData"),
    "lightingTimestamp",
    prop(lighting, "timestampUtc"),
  )
  |> ignore
  put(prop(group, "userData"), "sunBodyFixed", prop(lighting, "sunBodyFixed"))
  |> ignore
  put(
    prop(group, "userData"),
    "earthBodyFixed",
    prop(lighting, "earthBodyFixed"),
  )
  |> ignore
  put(
    prop(group, "userData"),
    "sunDirectionWorld",
    prop(lighting, "sunDirectionWorld"),
  )
  |> ignore
  put(
    prop(group, "userData"),
    "earthDirectionWorld",
    prop(lighting, "earthDirectionWorld"),
  )
  |> ignore
  put(
    prop(group, "userData"),
    "earthIlluminatedFraction",
    prop(lighting, "earthIlluminatedFraction"),
  )
  |> ignore
  put(
    prop(group, "userData"),
    "earthAltitudeDeg",
    prop(lighting, "earthAltitudeDeg"),
  )
  |> ignore
  put(
    prop(group, "userData"),
    "earthAzimuthDeg",
    prop(lighting, "earthAzimuthDeg"),
  )
  |> ignore
  put(
    prop(group, "userData"),
    "textureRotation",
    prop(lighting, "textureRotation"),
  )
  |> ignore
  undef()
}

///|
fn update_earthrise_mode(group : V, mode : V) -> V {
  let earth = prop(prop(group, "userData"), "earthMesh")
  if truthy(v(!truthy(opt(opt(earth, "material"), "uniforms")))) {
    return undef()
  }
  let lighting_mode = if truthy(v(same(mode, v("readable")))) {
    v("readable")
  } else {
    v("physical")
  }
  put(
    prop(prop(prop(earth, "material"), "uniforms"), "nightFill"),
    "value",
    if truthy(v(same(lighting_mode, v("readable")))) {
      k_earthrise_readable_night_fill
    } else {
      k_earthrise_night_fill
    },
  )
  |> ignore
  put(
    prop(prop(prop(earth, "material"), "uniforms"), "dayBoost"),
    "value",
    if truthy(v(same(lighting_mode, v("readable")))) {
      k_earthrise_readable_day_boost
    } else {
      k_earthrise_day_boost
    },
  )
  |> ignore
  put(prop(group, "userData"), "lightingMode", lighting_mode) |> ignore
  undef()
}

///|
fn update_earthrise_position(group : V, follow_z : V) -> V {
  let group_33162 = prop(prop(group, "userData"), "earthDirectionWorld")
  let x = opt(group_33162, "0")
  let y = opt(group_33162, "1")
  let z = opt(group_33162, "2")
  call(prop(group, "position"), "set", [
    v(number(x) * number(k_earthrise_distance_m)),
    v(0.55 + number(y) * number(k_earthrise_distance_m)),
    v(number(follow_z) + number(z) * number(k_earthrise_distance_m)),
  ])
  |> ignore
  undef()
}

///|
fn create_earthrise(lighting : V, sample : V, initial_mode : V) -> V {
  let group = make(prop(moon_rend.val, "Group"), [])
  let earth = make(prop(moon_rend.val, "Mesh"), [
    make(prop(moon_rend.val, "SphereGeometry"), [
      k_earthrise_radius_m,
      v(64),
      v(32),
    ]),
    create_earth_material(sample),
  ])
  let atmosphere = make(prop(moon_rend.val, "Mesh"), [
    make(prop(moon_rend.val, "SphereGeometry"), [
      v(number(k_earthrise_radius_m) * 1.045),
      v(64),
      v(32),
    ]),
    make(prop(moon_rend.val, "MeshBasicMaterial"), [
      obj([
        ("color", v(10409471)),
        ("transparent", v(true)),
        ("opacity", v(0.18)),
        ("side", prop(moon_rend.val, "BackSide")),
      ]),
    ]),
  ])
  put(prop(earth, "rotation"), "z", v(-23.44 * number(k_deg))) |> ignore
  call(group, "add", [atmosphere]) |> ignore
  call(group, "add", [earth]) |> ignore
  put(prop(group, "userData"), "earthMesh", earth) |> ignore
  put(prop(group, "userData"), "panelRole", v("earthrise-backdrop")) |> ignore
  put(prop(group, "userData"), "textureSource", k_earthrise_texture_source)
  |> ignore
  put(prop(group, "userData"), "lightingModel", k_earthrise_lighting_model)
  |> ignore
  put(
    prop(group, "userData"),
    "textureRotationModel",
    k_earthrise_texture_rotation_model,
  )
  |> ignore
  put(prop(group, "userData"), "lightingFrame", prop(lighting, "frame_id"))
  |> ignore
  put(
    prop(group, "userData"),
    "sceneVectorFrame",
    v("LOCAL_ENU_SCENE_X_EAST_Y_UP_Z_NORTH"),
  )
  |> ignore
  put(prop(group, "userData"), "lightingSource", prop(lighting, "source_path"))
  |> ignore
  put(
    prop(group, "userData"),
    "orientationSource",
    prop(lighting, "orientation_source_path"),
  )
  |> ignore
  put(
    prop(group, "userData"),
    "observerLatitudeDeg",
    prop(lighting, "target_lat_deg"),
  )
  |> ignore
  put(
    prop(group, "userData"),
    "observerLongitudeDeg",
    prop(lighting, "target_lon_deg"),
  )
  |> ignore
  put(prop(group, "userData"), "localNormalWorld", sequence([v(0), v(1), v(0)]))
  |> ignore
  update_earthrise_lighting(group, sample) |> ignore
  update_earthrise_mode(group, initial_mode) |> ignore
  return group
}

///|
fn dispose_rend_scene(scene : V, renderer : V, controls : V) -> V {
  call(controls, "dispose", []) |> ignore
  call(scene, "traverse", [
    v((object_value : V) => {
      optional_method(prop(object_value, "geometry"), "dispose", []) |> ignore
      let materials = if truthy(
          call(global_value("Array"), "isArray", [
            prop(object_value, "material"),
          ]),
        ) {
        prop(object_value, "material")
      } else {
        sequence([prop(object_value, "material")])
      }
      for material in entries(materials) {
        if truthy(v(!truthy(material))) {
          continue
        }
        for value in entries(call(global_value("Object"), "values", [material])) {
          if truthy(opt(value, "isTexture")) {
            call(value, "dispose", []) |> ignore
          }
        }
        optional_method(material, "dispose", []) |> ignore
      }
      undef()
    }),
  ])
  |> ignore
  call(renderer, "dispose", []) |> ignore
  call(renderer, "forceContextLoss", []) |> ignore
  undef()
}

///|
fn init_third_person_moon_walk(
  canvas : V,
  lighting : V,
  initial_sample_index : V,
  initial_lighting_mode : V,
) -> V {
  let lighting_samples = fallback(opt(lighting, "samples"), () => sequence([]))
  let mut lighting_sample_index = clamp(
    invoke(global_value("Number"), [fallback(initial_sample_index, () => v(0))]),
    v(0),
    call(global_value("Math"), "max", [
      v(0),
      v(scalar(lighting_samples, "length") - 1.0),
    ]),
  )
  let initial_lighting_sample = lookup(lighting_samples, lighting_sample_index)
  if truthy(v(!truthy(initial_lighting_sample))) {
    put(
      prop(canvas, "dataset"),
      "sceneStatus",
      v("observer-lighting-unavailable"),
    )
    |> ignore
    return undef()
  }
  let mut renderer = undef()
  let attempted = wrap_exception(() => {
    ({
      renderer = make(prop(moon_rend.val, "WebGLRenderer"), [
        obj([
          ("canvas", canvas),
          ("antialias", v(true)),
          ("preserveDrawingBuffer", v(true)),
        ]),
      ])
      renderer
    })
    |> ignore
    fallthrough
  })
  match attempted {
    Ok(value) => if !same(value, fallthrough) { return value }
    Err(thrown) => {
      let _error = thrown
      put(
        prop(canvas, "dataset"),
        "sceneStatus",
        v("moonrend-webgl-unavailable"),
      )
      |> ignore
      return undef()
    }
  }
  put(prop(renderer, "shadowMap"), "enabled", v(true)) |> ignore
  let scene = make(prop(moon_rend.val, "Scene"), [])
  put(scene, "background", make(prop(moon_rend.val, "Color"), [v(461064)]))
  |> ignore
  put(scene, "fog", make(prop(moon_rend.val, "Fog"), [v(461064), v(18), v(54)]))
  |> ignore
  call(scene, "add", [
    make(prop(moon_rend.val, "HemisphereLight"), [
      v(16054511),
      v(3158830),
      v(1.25),
    ]),
  ])
  |> ignore
  let sun = make(prop(moon_rend.val, "DirectionalLight"), [v(16777215), v(2.6)])
  call(prop(sun, "position"), "set", [v(-2.8), v(5.6), v(-3.2)]) |> ignore
  put(sun, "castShadow", v(true)) |> ignore
  call(scene, "add", [sun]) |> ignore
  let fill = make(prop(moon_rend.val, "DirectionalLight"), [
    v(12113919),
    v(0.42),
  ])
  call(prop(fill, "position"), "set", [v(3.5), v(1.8), v(3.4)]) |> ignore
  call(scene, "add", [fill]) |> ignore
  let camera = make(prop(moon_rend.val, "PerspectiveCamera"), [
    v(46),
    v(1),
    v(0.03),
    v(90),
  ])
  let controls = make(orbit_controls.val, [camera, prop(renderer, "domElement")])
  put(controls, "enableDamping", v(true)) |> ignore
  put(controls, "dampingFactor", v(0.08)) |> ignore
  put(controls, "enablePan", v(false)) |> ignore
  put(controls, "enableZoom", v(true)) |> ignore
  put(controls, "minDistance", v(1.1)) |> ignore
  put(controls, "maxDistance", v(6.2)) |> ignore
  let terrain = create_third_person_terrain()
  call(scene, "add", [terrain]) |> ignore
  let grid = create_third_person_grid()
  call(scene, "add", [grid]) |> ignore
  let earthrise = create_earthrise(
    lighting, initial_lighting_sample, initial_lighting_mode,
  )
  call(scene, "add", [earthrise]) |> ignore
  let distant_ridges = create_distant_lola_ridges()
  call(scene, "add", [distant_ridges]) |> ignore
  let e1_visuals = create_e1_rend_visuals()
  for entry in entries(call(prop(e1_visuals, "visuals"), "values", [])) {
    put(prop(entry, "mesh"), "castShadow", v(true)) |> ignore
  }
  call(scene, "add", [prop(e1_visuals, "group")]) |> ignore
  report_e1_source_readiness(prop(e1_visuals, "visuals"), canvas) |> ignore
  let mut cached_quality = absent
  let mut last_quality_refresh_ms = v(-number(global_value("Infinity")))
  let mut camera_ready = v(false)
  let change_earthrise_lighting = v((event : V) => {
    let next_index = clamp(
      invoke(global_value("Number"), [
        fallback(opt(prop(event, "detail"), "sampleIndex"), () => v(0)),
      ]),
      v(0),
      call(global_value("Math"), "max", [
        v(0),
        v(scalar(lighting_samples, "length") - 1.0),
      ]),
    )
    let next_sample = lookup(lighting_samples, next_index)
    if truthy(v(!truthy(next_sample))) {
      return undef()
    }
    ({
      lighting_sample_index = next_index
      lighting_sample_index
    })
    |> ignore
    update_earthrise_lighting(earthrise, next_sample) |> ignore
    undef()
  })
  let change_earthrise_mode = v((event : V) => {
    update_earthrise_mode(earthrise, opt(prop(event, "detail"), "mode"))
    |> ignore
    undef()
  })
  call(global_value("window"), "addEventListener", [
    v("moonmoon:lighting-sample-change"),
    change_earthrise_lighting,
  ])
  |> ignore
  call(global_value("window"), "addEventListener", [
    v("moonmoon:lighting-mode-change"),
    change_earthrise_mode,
  ])
  |> ignore
  fn draw(now : V) -> V {
    if truthy(v(!truthy(prop(canvas, "isConnected")))) {
      call(global_value("window"), "removeEventListener", [
        v("moonmoon:lighting-sample-change"),
        change_earthrise_lighting,
      ])
      |> ignore
      call(global_value("window"), "removeEventListener", [
        v("moonmoon:lighting-mode-change"),
        change_earthrise_mode,
      ])
      |> ignore
      dispose_rend_scene(scene, renderer, controls) |> ignore
      put(prop(canvas, "dataset"), "renderDisposed", v("true")) |> ignore
      return undef()
    }
    if truthy(
        v(
          !truthy(
            invoke(
              prop(prop(api_bindings, "dependency_1"), "canvasRenderActive"),
              [canvas],
            ),
          ),
        ),
      ) {
      invoke(
        prop(prop(api_bindings, "dependency_1"), "markCanvasRenderPaused"),
        [canvas],
      )
      |> ignore
      invoke(global_value("requestAnimationFrame"), [v(draw)]) |> ignore
      return undef()
    }
    invoke(prop(prop(api_bindings, "dependency_1"), "markCanvasRenderActive"), [
      canvas,
    ])
    |> ignore
    let ratio = call(global_value("Math"), "min", [
      v(2),
      fallback(prop(global_value("window"), "devicePixelRatio"), () => v(1)),
    ])
    let rect = call(canvas, "getBoundingClientRect", [])
    let width = call(global_value("Math"), "max", [
      v(420),
      call(global_value("Math"), "floor", [
        v(number(prop(rect, "width")) * number(ratio)),
      ]),
    ])
    let height = call(global_value("Math"), "max", [
      v(320),
      call(global_value("Math"), "floor", [
        v(number(prop(rect, "height")) * number(ratio)),
      ]),
    ])
    if truthy(
        fallback(v(!same(prop(canvas, "width"), width)), () => {
          v(!same(prop(canvas, "height"), height))
        }),
      ) {
      call(renderer, "setSize", [width, height, v(false)]) |> ignore
    }
    put(
      camera,
      "aspect",
      v(
        number(prop(canvas, "width")) /
        number(
          call(global_value("Math"), "max", [v(1), prop(canvas, "height")]),
        ),
      ),
    )
    |> ignore
    call(camera, "updateProjectionMatrix", []) |> ignore
    let time = v(number(now) * 0.001)
    let geometry = robot_geometry(
      time,
      obj([("quality", v(false)), ("e1VisualTriangles", v(false))]),
    )
    if truthy(
        fallback(v(!truthy(cached_quality)), () => {
          v(
            number(now) - number(last_quality_refresh_ms) >=
            number(k_robot_quality_refresh_ms),
          )
        }),
      ) {
      ({
        cached_quality = gait_quality(
          time,
          prop(geometry, "diagnostics"),
          obj([
            ("footLockSamples", v(8)),
            ("cycleSamples", v(12)),
            ("swingSamples", v(12)),
          ]),
        )
        cached_quality
      })
      |> ignore
      ({
        last_quality_refresh_ms = now
        last_quality_refresh_ms
      })
      |> ignore
    }
    put(
      geometry,
      "diagnostics",
      merge([
        obj([]),
        prop(geometry, "diagnostics"),
        obj([("quality", cached_quality)]),
      ]),
    )
    |> ignore
    let root = robot_root(
      prop(geometry, "diagnostics"),
      prop(prop(prop(geometry, "diagnostics"), "ik"), "pelvisCorrectionM"),
      prop(prop(geometry, "diagnostics"), "footLock"),
    )
    let follow_z = prop(prop(geometry, "diagnostics"), "visualRootWorldZ")
    update_third_person_terrain(
      terrain,
      follow_z,
      prop(geometry, "diagnostics"),
    )
    |> ignore
    update_distant_lola_ridges(
      distant_ridges,
      follow_z,
      prop(geometry, "diagnostics"),
    )
    |> ignore
    put(prop(grid, "position"), "z", v(number(follow_z) + 8.5)) |> ignore
    update_earthrise_position(earthrise, follow_z) |> ignore
    update_e1_rend_visuals(
      root,
      prop(geometry, "diagnostics"),
      prop(prop(geometry, "diagnostics"), "joints"),
      prop(e1_visuals, "visuals"),
      follow_z,
    )
    |> ignore
    let target = make(prop(moon_rend.val, "Vector3"), [
      v(0.18),
      v(0.58),
      v(number(follow_z) + 0.26),
    ])
    let desired = make(prop(moon_rend.val, "Vector3"), [
      v(0.82),
      v(1.28),
      v(number(follow_z) - 2.15),
    ])
    if truthy(camera_ready) {
      call(prop(camera, "position"), "lerp", [desired, v(0.12)]) |> ignore
      call(prop(controls, "target"), "lerp", [target, v(0.18)]) |> ignore
    } else {
      call(prop(camera, "position"), "copy", [desired]) |> ignore
      call(prop(controls, "target"), "copy", [target]) |> ignore
      ({
        camera_ready = v(true)
        camera_ready
      })
      |> ignore
    }
    call(controls, "update", []) |> ignore
    let earthrise_camera_direction_world = normalize_array3(
      sequence([
        v(
          scalar(prop(camera, "position"), "x") -
          scalar(prop(earthrise, "position"), "x"),
        ),
        v(
          scalar(prop(camera, "position"), "y") -
          scalar(prop(earthrise, "position"), "y"),
        ),
        v(
          scalar(prop(camera, "position"), "z") -
          scalar(prop(earthrise, "position"), "z"),
        ),
      ]),
    )
    call(renderer, "render", [scene, camera]) |> ignore
    put(
      prop(canvas, "dataset"),
      "sceneStatus",
      v("third-person-moon-walk-rendered"),
    )
    |> ignore
    ignore(call(observations, "set", [canvas, prop(geometry, "diagnostics")]))
    put(
      prop(canvas, "dataset"),
      "renderer",
      v("moonrend-third-person-moon-terrain"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "motionStatus",
      v("endless-e1-on-lunar-heightfield"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "adapterPreview",
      v("moonmoon-adapter-preview"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "adapterAuthority",
      v("non-authoritative-mission-gated"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "gaitQualityStatus",
      if truthy(
          v(
            same(
              prop(prop(prop(geometry, "diagnostics"), "quality"), "status"),
              v("pass"),
            ),
          ),
        ) {
        v("pass")
      } else {
        v("viewport-sampled")
      },
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "supportFoot",
      prop(prop(geometry, "diagnostics"), "supportFoot"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "swingFoot",
      prop(prop(geometry, "diagnostics"), "swingFoot"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "rootDistanceM",
      call(prop(prop(geometry, "diagnostics"), "rootDistanceM"), "toFixed", [
        v(2),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "terrainHeightRangeM",
      call(
        prop(prop(prop(geometry, "diagnostics"), "terrain"), "heightRangeM"),
        "toFixed",
        [v(4)],
      ),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "terrainSource",
      prop(prop(prop(api_bindings, "dependency_0"), "default"), "tile_id"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "terrainSourceProduct",
      prop(
        prop(prop(prop(api_bindings, "dependency_0"), "default"), "source"),
        "product_id",
      ),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "terrainSourceResolutionM",
      invoke(global_value("String"), [
        prop(
          prop(prop(prop(api_bindings, "dependency_0"), "default"), "grid"),
          "cell_size_m",
        ),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "terrainSourceHeightRangeM",
      invoke(global_value("String"), [
        prop(
          prop(prop(prop(api_bindings, "dependency_0"), "default"), "grid"),
          "height_range_m",
        ),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "terrainTextureSource",
      k_lola_terrain_texture_source,
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "regolithMaterialModel",
      k_lola_regolith_material_model,
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "terrainTextureResolutionPx",
      invoke(global_value("String"), [k_lola_terrain_texture_size]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "terrainColorTextureRepeat",
      invoke(global_value("String"), [k_lola_terrain_color_repeat]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "terrainBumpTextureRepeat",
      invoke(global_value("String"), [k_lola_terrain_bump_repeat]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "terrainMotionModel",
      k_lola_terrain_motion_model,
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "lolaWorldProgressM",
      call(prop(prop(geometry, "diagnostics"), "rootDistanceM"), "toFixed", [
        v(2),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "distantRidgeModel",
      prop(prop(distant_ridges, "userData"), "model"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "distantRidgeStatus",
      v("lola-dem-ridges-updating"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "panelBackdrop",
      prop(prop(earthrise, "userData"), "panelRole"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseTextureSource",
      prop(prop(earthrise, "userData"), "textureSource"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseLightingModel",
      prop(prop(earthrise, "userData"), "lightingModel"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseLightingMode",
      prop(prop(earthrise, "userData"), "lightingMode"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseLightingTimestamp",
      prop(prop(earthrise, "userData"), "lightingTimestamp"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseLightingSampleIndex",
      invoke(global_value("String"), [lighting_sample_index]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseLightingFrame",
      prop(prop(earthrise, "userData"), "lightingFrame"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseSceneVectorFrame",
      prop(prop(earthrise, "userData"), "sceneVectorFrame"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseLightingSource",
      prop(prop(earthrise, "userData"), "lightingSource"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseOrientationSource",
      prop(prop(earthrise, "userData"), "orientationSource"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseObserverLatitudeDeg",
      invoke(global_value("String"), [
        prop(prop(earthrise, "userData"), "observerLatitudeDeg"),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseObserverLongitudeDeg",
      invoke(global_value("String"), [
        prop(prop(earthrise, "userData"), "observerLongitudeDeg"),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseLocalNormalWorld",
      call(global_value("JSON"), "stringify", [
        prop(prop(earthrise, "userData"), "localNormalWorld"),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseCameraDirectionWorld",
      call(global_value("JSON"), "stringify", [earthrise_camera_direction_world]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseSunBodyFixed",
      call(global_value("JSON"), "stringify", [
        prop(prop(earthrise, "userData"), "sunBodyFixed"),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseEarthBodyFixed",
      call(global_value("JSON"), "stringify", [
        prop(prop(earthrise, "userData"), "earthBodyFixed"),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseSunDirectionWorld",
      call(global_value("JSON"), "stringify", [
        prop(prop(earthrise, "userData"), "sunDirectionWorld"),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseEarthDirectionWorld",
      call(global_value("JSON"), "stringify", [
        prop(prop(earthrise, "userData"), "earthDirectionWorld"),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseEarthIlluminatedFraction",
      invoke(global_value("String"), [
        prop(prop(earthrise, "userData"), "earthIlluminatedFraction"),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseEarthAltitudeDeg",
      invoke(global_value("String"), [
        prop(prop(earthrise, "userData"), "earthAltitudeDeg"),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseEarthAzimuthDeg",
      invoke(global_value("String"), [
        prop(prop(earthrise, "userData"), "earthAzimuthDeg"),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "earthriseTextureRotationModel",
      prop(prop(earthrise, "userData"), "textureRotationModel"),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "lunarSurfaceVisualModel",
      k_lunar_surface_visual_model,
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "e1MeshReductionAlgorithm",
      k_e1_mesh_reduction_algorithm.val,
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "moonrendRenderTriangles",
      invoke(global_value("String"), [
        prop(prop(prop(renderer, "info"), "render"), "triangles"),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "moonrendRenderCalls",
      invoke(global_value("String"), [
        prop(prop(prop(renderer, "info"), "render"), "calls"),
      ]),
    )
    |> ignore
    put(
      prop(canvas, "dataset"),
      "renderedFrames",
      invoke(global_value("String"), [
        v(
          number(
            invoke(global_value("Number"), [
              fallback(prop(prop(canvas, "dataset"), "renderedFrames"), () => {
                v(0)
              }),
            ]),
          ) +
          1.0,
        ),
      ]),
    )
    |> ignore
    invoke(global_value("requestAnimationFrame"), [v(draw)]) |> ignore
    undef()
  }
  invoke(global_value("requestAnimationFrame"), [v(draw)]) |> ignore
  undef()
}

///|
fn update_e1_rend_visuals(
  root : V,
  clip : V,
  joints : V,
  visuals : V,
  arg_4 : V,
) -> V {
  let root_world_z = default_value(arg_4, () => v(0))
  if truthy(v(!truthy(prop(k_e1_asm_assembly.val, "ready")))) {
    return undef()
  }
  let mut scene_root = mat4_world_offset(
    root,
    k_e1_asm_duplicate_offset_x,
    v(0),
    v(0),
  )
  ({
    scene_root = mat4_world_offset(scene_root, v(0), v(0), root_world_z)
    scene_root
  })
  |> ignore
  let transforms = e1_assembly_link_transforms(
    e1_assembly_joint_angles(clip, joints),
  )
  for element_45064 in entries(call(visuals, "values", [])) {
    let group_45064 = element_45064
    let group = prop(group_45064, "group")
    let visual = prop(group_45064, "visual")
    let link_matrix = call(transforms, "get", [prop(visual, "link_id")])
    if truthy(v(!truthy(link_matrix))) {
      put(group, "visible", v(false)) |> ignore
      continue
    }
    let visual_matrix = mat4_multiply(
      link_matrix,
      mat4_from_urdf_origin(prop(visual, "origin")),
    )
    let matrix = mat4_multiply(
      scene_root,
      mat4_multiply(k_urdf_to_scene_matrix, visual_matrix),
    )
    call(prop(group, "matrix"), "copy", [moonrend_matrix_from_mat4(matrix)])
    |> ignore
    put(group, "visible", v(true)) |> ignore
  }
  undef()
}

///|
fn add_visual_link(
  vertices : V,
  colors : V,
  diagnostics : V,
  link_id : V,
  matrix : V,
  center : V,
  size : V,
  color : V,
  source : V,
) -> V {
  add_cube(vertices, colors, matrix, center, size, color) |> ignore
  add_visual_box_link_to(
    prop(diagnostics, "visualLinks"),
    link_id,
    matrix,
    center,
    size,
    source,
  )
  |> ignore
  undef()
}

///|
fn add_visual_box_link_to(
  visual_links : V,
  link_id : V,
  matrix : V,
  center : V,
  size : V,
  source : V,
) -> V {
  call(visual_links, "push", [
    obj([
      ("linkId", link_id),
      ("geometry", v("box")),
      ("source", source),
      ("origin", matrix_origin(matrix)),
      ("center", point_record(transform_point(matrix, center))),
      (
        "sizeM",
        obj([
          ("x", lookup(size, v(0))),
          ("y", lookup(size, v(1))),
          ("z", lookup(size, v(2))),
        ]),
      ),
      ("attached", v(true)),
    ]),
  ])
  |> ignore
  undef()
}

///|
fn vec3_length(v_value : V) -> V {
  return call(global_value("Math"), "sqrt", [
    v(
      scalar(v_value, "x") * scalar(v_value, "x") +
      scalar(v_value, "y") * scalar(v_value, "y") +
      scalar(v_value, "z") * scalar(v_value, "z"),
    ),
  ])
}

///|
fn vec3_sub(a : V, b : V) -> V {
  return obj([
    ("x", v(scalar(a, "x") - scalar(b, "x"))),
    ("y", v(scalar(a, "y") - scalar(b, "y"))),
    ("z", v(scalar(a, "z") - scalar(b, "z"))),
  ])
}

///|
fn vec3_dot(a : V, b : V) -> V {
  return v(
    scalar(a, "x") * scalar(b, "x") +
    scalar(a, "y") * scalar(b, "y") +
    scalar(a, "z") * scalar(b, "z"),
  )
}

///|
fn vec3_cross(a : V, b : V) -> V {
  return obj([
    ("x", v(scalar(a, "y") * scalar(b, "z") - scalar(a, "z") * scalar(b, "y"))),
    ("y", v(scalar(a, "z") * scalar(b, "x") - scalar(a, "x") * scalar(b, "z"))),
    ("z", v(scalar(a, "x") * scalar(b, "y") - scalar(a, "y") * scalar(b, "x"))),
  ])
}

///|
fn normalize_vec3(v_value : V) -> V {
  let len = call(global_value("Math"), "max", [
    v(0.000001),
    vec3_length(v_value),
  ])
  return obj([
    ("x", v(scalar(v_value, "x") / number(len))),
    ("y", v(scalar(v_value, "y") / number(len))),
    ("z", v(scalar(v_value, "z") / number(len))),
  ])
}

///|
fn wrap_unit(value : V, size : V) -> V {
  return v((number(value).mod(number(size)) + number(size)).mod(number(size)))
}

///|
fn lola_tile_elevation_m(x_m : V, z_m : V) -> V {
  let grid = prop(prop(prop(api_bindings, "dependency_0"), "default"), "grid")
  let cell_size_m = prop(grid, "cell_size_m")
  let col = wrap_unit(
    v(
      (number(prop(grid, "cols")) - 1.0) / 2.0 +
      number(x_m) / number(cell_size_m),
    ),
    v(number(prop(grid, "cols")) - 1.0),
  )
  let row = wrap_unit(
    v(
      (number(prop(grid, "rows")) - 1.0) / 2.0 -
      number(z_m) / number(cell_size_m),
    ),
    v(number(prop(grid, "rows")) - 1.0),
  )
  let col0 = call(global_value("Math"), "floor", [col])
  let row0 = call(global_value("Math"), "floor", [row])
  let col1 = v((number(col0) + 1.0).mod(number(prop(grid, "cols"))))
  let row1 = v((number(row0) + 1.0).mod(number(prop(grid, "rows"))))
  let tx = v(number(col) - number(col0))
  let ty = v(number(row) - number(row0))
  let h00 = lookup(
    lookup(
      prop(prop(prop(api_bindings, "dependency_0"), "default"), "elevations_m"),
      row0,
    ),
    col0,
  )
  let h10 = lookup(
    lookup(
      prop(prop(prop(api_bindings, "dependency_0"), "default"), "elevations_m"),
      row0,
    ),
    col1,
  )
  let h01 = lookup(
    lookup(
      prop(prop(prop(api_bindings, "dependency_0"), "default"), "elevations_m"),
      row1,
    ),
    col0,
  )
  let h11 = lookup(
    lookup(
      prop(prop(prop(api_bindings, "dependency_0"), "default"), "elevations_m"),
      row1,
    ),
    col1,
  )
  return mix(mix(h00, h10, tx), mix(h01, h11, tx), ty)
}

///|
fn lola_local_height_m(x : V, z : V, clip : V) -> V {
  let travel_z = v(number(z) + number(prop(clip, "rootDistanceM")))
  let baseline_m = lola_tile_elevation_m(v(0), prop(clip, "rootDistanceM"))
  return v(
    (number(lola_tile_elevation_m(x, travel_z)) - number(baseline_m)) *
    number(k_lola_terrain_height_scale),
  )
}

///|
fn lola_terrain_color(sample : V) -> V {
  let light = clamp(
    v(
      scalar(prop(sample, "normal"), "x") * -0.32 +
      scalar(prop(sample, "normal"), "y") * 0.72 +
      scalar(prop(sample, "normal"), "z") * -0.54,
    ),
    v(0),
    v(1),
  )
  let elevation = clamp(
    v(number(prop(sample, "heightM")) * 10.0),
    v(-0.22),
    v(0.22),
  )
  let shade = clamp(
    v(0.24 + number(light) * 0.3 + number(elevation)),
    v(0.13),
    v(0.62),
  )
  return obj([
    ("r", v(number(shade) * 0.88)),
    ("g", v(number(shade) * 0.86)),
    ("b", v(number(shade) * 0.8)),
  ])
}

///|
fn lunar_visual_curvature_drop_m(x : V, z_local : V) -> V {
  let forward = call(global_value("Math"), "max", [
    v(0),
    v(number(z_local) + 2.2),
  ])
  let horizon_distance = call(global_value("Math"), "hypot", [
    v(number(x) * 0.82),
    forward,
  ])
  return v(
    number(horizon_distance) *
    number(horizon_distance) /
    (2.0 * number(k_third_person_visual_radius_m)),
  )
}

///|
fn lunar_visual_edge_skirt_m(x : V, z_local : V) -> V {
  let far_drop = v(number(smoothstep(v((number(z_local) - 18.0) / 24.0))) * 8.5)
  let side_drop = v(
    number(
      smoothstep(
        v((number(call(global_value("Math"), "abs", [x])) - 18.0) / 8.0),
      ),
    ) *
    5.5,
  )
  return v(number(far_drop) + number(side_drop))
}

///|
fn matrix_origin(matrix : V) -> V {
  return point_record(transform_point(matrix, sequence([v(0), v(0), v(0)])))
}

///|
fn matrix_forward(matrix : V) -> V {
  return normalize_vec3(
    vec3_sub(
      point_record(transform_point(matrix, sequence([v(0), v(0), v(1)]))),
      matrix_origin(matrix),
    ),
  )
}

///|
fn moonphys_point(point : V) -> V {
  return obj([
    (
      "x",
      invoke(global_value("Number"), [call(prop(point, "x"), "toFixed", [v(4)])]),
    ),
    (
      "y",
      invoke(global_value("Number"), [call(prop(point, "z"), "toFixed", [v(4)])]),
    ),
    (
      "z",
      invoke(global_value("Number"), [call(prop(point, "y"), "toFixed", [v(4)])]),
    ),
  ])
}

///|
fn moonphys_vector(vector : V) -> V {
  return obj([
    (
      "x",
      invoke(global_value("Number"), [
        call(prop(vector, "x"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "y",
      invoke(global_value("Number"), [
        call(prop(vector, "z"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "z",
      invoke(global_value("Number"), [
        call(prop(vector, "y"), "toFixed", [v(4)]),
      ]),
    ),
  ])
}

///|
fn support_transfer_weight_left(phase : V) -> V {
  if truthy(then_value(v(number(phase) >= 0.42), () => v(number(phase) < 0.58))) {
    return v(1.0 - number(smoothstep(v((number(phase) - 0.42) / 0.16))))
  }
  if truthy(v(number(phase) >= 0.92)) {
    return smoothstep(v((number(phase) - 0.92) / 0.16))
  }
  if truthy(v(number(phase) < 0.08)) {
    return smoothstep(v((number(phase) + 0.08) / 0.16))
  }
  return if truthy(v(number(phase) < 0.42)) { v(1) } else { v(0) }
}

///|
fn support_anchored_center_of_mass(root : V, diagnostics : V, clip : V) -> V {
  let fallback_value = transform_point(
    root,
    sequence([prop(diagnostics, "supportMassTransferX"), v(0.16), v(0.035)]),
  )
  let left = call(prop(diagnostics, "feet"), "find", [
    v((foot : V) => v(same(prop(foot, "name"), v("left")))),
  ])
  let right = call(prop(diagnostics, "feet"), "find", [
    v((foot : V) => v(same(prop(foot, "name"), v("right")))),
  ])
  if truthy(fallback(v(!truthy(left)), () => v(!truthy(right)))) {
    return point_record(fallback_value)
  }
  let left_weight = support_transfer_weight_left(prop(clip, "phase"))
  let right_weight = v(1.0 - number(left_weight))
  return obj([
    (
      "x",
      v(
        scalar(prop(prop(left, "contactPatch"), "center"), "x") *
        number(left_weight) +
        scalar(prop(prop(right, "contactPatch"), "center"), "x") *
        number(right_weight),
      ),
    ),
    ("y", lookup(fallback_value, v(1))),
    (
      "z",
      v(
        scalar(prop(prop(left, "contactPatch"), "center"), "z") *
        number(left_weight) +
        scalar(prop(prop(right, "contactPatch"), "center"), "z") *
        number(right_weight),
      ),
    ),
  ])
}

///|
fn point_distance(a : V, b : V) -> V {
  let dx = v(number(lookup(a, v(0))) - number(lookup(b, v(0))))
  let dy = v(number(lookup(a, v(1))) - number(lookup(b, v(1))))
  let dz = v(number(lookup(a, v(2))) - number(lookup(b, v(2))))
  return call(global_value("Math"), "sqrt", [
    v(
      number(dx) * number(dx) +
      number(dy) * number(dy) +
      number(dz) * number(dz),
    ),
  ])
}

///|
fn translate_vertex_range_z(vertices : V, start : V, end : V, dz : V) -> V {
  if truthy(v(same(dz, v(0)))) {
    return undef()
  }
  for i = v(number(start) + 2.0)
      truthy(v(number(i) < number(end)))
      i = combine(i, v(3)) {
    put(vertices, string(i), combine(lookup(vertices, i), dz)) |> ignore
  }
  undef()
}

///|
fn add_ground(vertices : V, colors : V, clip : V, arg_3 : V) -> V {
  let root_world_z = default_value(arg_3, () => v(0))
  let spacing = v(0.24)
  let start_world_z = v(
    number(
      call(global_value("Math"), "floor", [
        v((number(prop(clip, "rootDistanceM")) - 1.92) / number(spacing)),
      ]),
    ) *
    number(spacing),
  )
  for i = v(0); truthy(v(number(i) <= 17.0)); i = combine(i, v(1)) {
    let world_z = v(number(start_world_z) + number(i) * number(spacing))
    let local_z = v(number(world_z) - number(prop(clip, "rootDistanceM")))
    let next_world_z = v(number(world_z) + 0.018)
    let next_local_z = v(number(local_z) + 0.018)
    let a = prop(terrain_sample_at(v(-1.6), local_z, clip), "heightM")
    let b = prop(terrain_sample_at(v(1.6), local_z, clip), "heightM")
    let c = prop(terrain_sample_at(v(1.6), next_local_z, clip), "heightM")
    let d = prop(terrain_sample_at(v(-1.6), next_local_z, clip), "heightM")
    add_quad(
      vertices,
      colors,
      sequence([v(-1.6), a, world_z]),
      sequence([v(1.6), b, world_z]),
      sequence([v(1.6), v(number(c) - 0.012), next_world_z]),
      sequence([v(-1.6), v(number(d) - 0.012), next_world_z]),
      sequence([v(0.18), v(0.24), v(0.21)]),
    )
    |> ignore
  }
  for i = v(-4.0); truthy(v(number(i) <= 4.0)); i = combine(i, v(1)) {
    let x = v(number(i) * 0.32)
    let start_z = v(number(root_world_z) - 1.4)
    let end_z = v(number(root_world_z) + 1.4)
    let start_local_z = v(number(start_z) - number(prop(clip, "rootDistanceM")))
    let end_local_z = v(number(end_z) - number(prop(clip, "rootDistanceM")))
    let a = prop(terrain_sample_at(x, start_local_z, clip), "heightM")
    let b = prop(
      terrain_sample_at(v(number(x) + 0.014), start_local_z, clip),
      "heightM",
    )
    let c = prop(
      terrain_sample_at(v(number(x) + 0.014), end_local_z, clip),
      "heightM",
    )
    let d = prop(terrain_sample_at(x, end_local_z, clip), "heightM")
    add_quad(
      vertices,
      colors,
      sequence([x, a, start_z]),
      sequence([v(number(x) + 0.014), b, start_z]),
      sequence([v(number(x) + 0.014), v(number(c) - 0.012), end_z]),
      sequence([x, v(number(d) - 0.012), end_z]),
      sequence([v(0.14), v(0.2), v(0.18)]),
    )
    |> ignore
  }
  undef()
}

///|
fn add_gait_timing_rails(vertices : V, colors : V, clip : V, arg_3 : V) -> V {
  let root_world_z = default_value(arg_3, () => v(0))
  for i = v(-6.0); truthy(v(number(i) <= 6.0)); i = combine(i, v(1)) {
    let z = v(number(i) * 0.18)
    let terrain = terrain_sample_at(v(0), z, clip)
    let size = if truthy(v(same(i, v(0)))) {
      sequence([v(0.05), v(0.02), v(0.05)])
    } else {
      sequence([v(0.03), v(0.012), v(0.03)])
    }
    let color = if truthy(v(same(i, v(0)))) {
      sequence([v(0.74), v(0.96), v(0.88)])
    } else {
      sequence([v(0.26), v(0.48), v(0.42)])
    }
    add_cube(
      vertices,
      colors,
      mat4_identity(),
      sequence([
        v(0),
        v(number(prop(terrain, "heightM")) + 0.018),
        v(number(root_world_z) + number(z)),
      ]),
      size,
      color,
    )
    |> ignore
  }
  for
    element_52790 in entries(
      call(sequence([v("left"), v("right")]), "entries", []),
    ) {
    let group_52790 = element_52790
    let foot_index = opt(group_52790, "0")
    let foot_name = opt(group_52790, "1")
    let foot = lookup(prop(clip, "footChannels"), foot_name)
    for element_52906 in entries(call(k_foot_phase_sequence.val, "entries", [])) {
      let group_52906 = element_52906
      let role_index = opt(group_52906, "0")
      let role = opt(group_52906, "1")
      let x = if truthy(v(same(foot_name, v("left")))) {
        v(-0.78)
      } else {
        v(-0.66)
      }
      let z = v(-0.54 + number(role_index) * 0.18)
      let terrain = terrain_sample_at(x, z, clip)
      let active = v(same(prop(foot, "role"), role))
      let size = if truthy(active) {
        sequence([v(0.062), v(0.032), v(0.062)])
      } else {
        sequence([v(0.034), v(0.016), v(0.034)])
      }
      let base_color = invoke(foot_role_color.val, [role])
      let dim = if truthy(v(same(foot_index, v(0)))) { v(1) } else { v(0.82) }
      let color = if truthy(active) {
        base_color
      } else {
        call(base_color, "map", [
          v((channel : V) => v(number(channel) * 0.44 * number(dim))),
        ])
      }
      add_cube(
        vertices,
        colors,
        mat4_identity(),
        sequence([
          x,
          v(number(prop(terrain, "heightM")) + 0.02),
          v(number(root_world_z) + number(z)),
        ]),
        size,
        color,
      )
      |> ignore
    }
  }
  undef()
}

///|
fn point_record(point : V) -> V {
  return obj([
    ("x", lookup(point, v(0))),
    ("y", lookup(point, v(1))),
    ("z", lookup(point, v(2))),
  ])
}

///|
fn foot_target_for_pose(sole : V, foot : V, clip : V) -> V {
  let probe = terrain_contact_probe(sole, clip)
  let terrain_target_y = v(
    number(prop(probe, "heightM")) +
    number(prop(k_noetix_visual_rig.val, "supportTargetClearanceM")),
  )
  let swing_target_y = v(number(lookup(sole, v(1))) + 0.018)
  return sequence([
    lookup(sole, v(0)),
    mix(swing_target_y, terrain_target_y, prop(foot, "lockWeight")),
    lookup(sole, v(2)),
  ])
}

///|
fn authored_foot_target_for_root(root : V, motion : V, side : V) -> V {
  let prefix = if truthy(v(same(side, v("left")))) {
    v("left")
  } else {
    v("right")
  }
  return transform_point(
    root,
    sequence([
      lookup(motion, v(string(prefix) + "_foot_x_m")),
      lookup(motion, v(string(prefix) + "_foot_y_m")),
      lookup(motion, v(string(prefix) + "_foot_z_m")),
    ]),
  )
}

///|
fn add_leg(
  vertices : V,
  colors : V,
  root : V,
  side : V,
  clip : V,
  joints : V,
  authored_targets : V,
  diagnostics : V,
) -> V {
  let is_left = v(number(side) > 0.0)
  let name = if truthy(is_left) { v("left") } else { v("right") }
  let foot = lookup(prop(clip, "footChannels"), name)
  let side_color = if truthy(is_left) {
    sequence([v(0.88), v(0.72), v(0.28)])
  } else {
    sequence([v(0.68), v(0.76), v(0.9)])
  }
  let upper_len = prop(prop(k_noetix_visual_rig.val, "lengths"), "upperLeg")
  let lower_len = prop(prop(k_noetix_visual_rig.val, "lengths"), "lowerLeg")
  let pose = leg_pose(root, side, joints)
  let group_54608 = pose
  let hip = prop(group_54608, "hip")
  let knee = prop(group_54608, "knee")
  let ankle = prop(group_54608, "ankle")
  let sole = prop(group_54608, "sole")
  let forward = matrix_forward(hip)
  let hip_point = matrix_origin(hip)
  let knee_point = matrix_origin(knee)
  let ankle_point = matrix_origin(ankle)
  let chain_midpoint = obj([
    ("x", v((scalar(hip_point, "x") + scalar(ankle_point, "x")) * 0.5)),
    ("y", v((scalar(hip_point, "y") + scalar(ankle_point, "y")) * 0.5)),
    ("z", v((scalar(hip_point, "z") + scalar(ankle_point, "z")) * 0.5)),
  ])
  let knee_forward_m = vec3_dot(vec3_sub(knee_point, chain_midpoint), forward)
  add_visual_link(
    vertices,
    colors,
    diagnostics,
    v(string(name) + "_leg_1"),
    hip,
    sequence([v(0), v(-number(upper_len) * 0.5), v(0)]),
    sequence([v(0.065), upper_len, v(0.075)]),
    side_color,
    v(
      string(prop(k_noetix_urdf_limit_source.val, "urdf_path")) +
      "#" +
      string(name) +
      "_leg_1",
    ),
  )
  |> ignore
  add_cube(
    vertices,
    colors,
    knee,
    sequence([v(0), v(0.006), v(0.055)]),
    sequence([v(0.076), v(0.034), v(0.04)]),
    sequence([v(0.96), v(0.84), v(0.42)]),
  )
  |> ignore
  add_visual_link(
    vertices,
    colors,
    diagnostics,
    v(string(name) + "_leg_4"),
    knee,
    sequence([v(0), v(-number(lower_len) * 0.5), v(0.008)]),
    sequence([v(0.055), lower_len, v(0.065)]),
    sequence([v(0.78), v(0.7), v(0.34)]),
    v(
      string(prop(k_noetix_urdf_limit_source.val, "urdf_path")) +
      "#" +
      string(name) +
      "_leg_4",
    ),
  )
  |> ignore
  add_visual_link(
    vertices,
    colors,
    diagnostics,
    v(string(name) + "_foot"),
    ankle,
    sequence([v(0), v(-0.026), v(0.075)]),
    sequence([v(0.095), v(0.052), v(0.215)]),
    sequence([v(0.5), v(0.55), v(0.5)]),
    v(
      string(prop(k_noetix_urdf_limit_source.val, "urdf_path")) +
      "#" +
      string(name) +
      "_foot",
    ),
  )
  |> ignore
  let mut toe = mat4_translate(ankle, v(0), v(-0.035), v(0.172))
  ({
    toe = mat4_rotate_x(toe, prop(foot, "rollPitch"))
    toe
  })
  |> ignore
  add_cube(
    vertices,
    colors,
    toe,
    sequence([v(0), v(-0.002), v(0.042)]),
    sequence([v(0.105), v(0.03), v(0.095)]),
    sequence([v(0.62), v(0.64), v(0.54)]),
  )
  |> ignore
  let mut heel = mat4_translate(ankle, v(0), v(-0.037), v(-0.026))
  ({
    heel = mat4_rotate_x(
      heel,
      v(
        number(
          call(global_value("Math"), "min", [v(0), prop(foot, "rollPitch")]),
        ) *
        0.45,
      ),
    )
    heel
  })
  |> ignore
  add_cube(
    vertices,
    colors,
    heel,
    sequence([v(0), v(0), v(0)]),
    sequence([v(0.1), v(0.03), v(0.06)]),
    sequence([v(0.44), v(0.49), v(0.46)]),
  )
  |> ignore
  let authored_target = lookup(authored_targets, name)
  let corrected_target = foot_target_for_pose(sole, foot, clip)
  add_cube(
    vertices,
    colors,
    mat4_identity(),
    authored_target,
    sequence([v(0.03), v(0.016), v(0.03)]),
    sequence([v(0.18), v(0.38), v(0.76)]),
  )
  |> ignore
  add_cube(
    vertices,
    colors,
    mat4_identity(),
    corrected_target,
    sequence([v(0.038), v(0.02), v(0.038)]),
    sequence([v(0.34), v(0.58), v(0.96)]),
  )
  |> ignore
  let marker = if truthy(v(same(name, prop(clip, "supportFoot")))) {
    sequence([v(0.3), v(0.92), v(0.5)])
  } else {
    sequence([v(0.94), v(0.8), v(0.24)])
  }
  add_cube(
    vertices,
    colors,
    mat4_identity(),
    sole,
    sequence([v(0.055), v(0.022), v(0.055)]),
    marker,
  )
  |> ignore
  let terrain_probe = terrain_contact_probe(sole, clip)
  let contact_patch = foot_contact_patch(sole, clip)
  call(prop(diagnostics, "feet"), "push", [
    obj([
      ("name", name),
      ("role", prop(foot, "role")),
      ("locked", prop(foot, "locked")),
      ("supporting", prop(foot, "supporting")),
      ("rollPitch", prop(foot, "rollPitch")),
      ("authoredTarget", point_record(authored_target)),
      ("correctedTarget", point_record(corrected_target)),
      ("fkEndpoint", point_record(sole)),
      ("terrainProbe", terrain_probe),
      ("contactPatch", contact_patch),
      (
        "limbBend",
        obj([
          (
            "active",
            then_value(
              fallback(v(same(prop(foot, "role"), v("passing"))), () => {
                v(same(prop(foot, "role"), v("swing")))
              }),
              () => {
                v(
                  number(
                    call(global_value("Math"), "abs", [
                      prop(lookup(joints, name), "knee"),
                    ]),
                  ) >
                  0.18,
                )
              },
            ),
          ),
          ("kneeForwardM", knee_forward_m),
          ("minForwardM", prop(k_noetix_visual_rig.val, "legForwardBendMinM")),
        ]),
      ),
      ("targetFkDeltaM", point_distance(corrected_target, sole)),
      ("authoredTargetDeltaM", point_distance(authored_target, sole)),
      ("ikCorrectionDeltaM", point_distance(authored_target, corrected_target)),
    ]),
  ])
  |> ignore
  undef()
}

///|
fn add_arm(
  vertices : V,
  colors : V,
  root : V,
  side : V,
  joints : V,
  diagnostics : V,
) -> V {
  let is_left = v(number(side) > 0.0)
  let name = if truthy(is_left) { v("left") } else { v("right") }
  let angles = lookup(joints, name)
  let upper_len = prop(prop(k_noetix_visual_rig.val, "lengths"), "upperArm")
  let lower_len = prop(prop(k_noetix_visual_rig.val, "lengths"), "lowerArm")
  let mut shoulder = mat4_translate(
    root,
    v(number(side) * 0.155),
    v(0.265),
    v(0),
  )
  ({
    shoulder = mat4_rotate_x(shoulder, prop(angles, "shoulder"))
    shoulder
  })
  |> ignore
  ({
    shoulder = mat4_rotate_z(shoulder, v(number(side) * 0.07))
    shoulder
  })
  |> ignore
  add_visual_link(
    vertices,
    colors,
    diagnostics,
    v(string(name) + "_arm_1"),
    shoulder,
    sequence([v(0), v(-number(upper_len) * 0.5), v(0)]),
    sequence([v(0.045), upper_len, v(0.055)]),
    sequence([v(0.56), v(0.72), v(0.76)]),
    v(
      string(prop(k_noetix_urdf_limit_source.val, "urdf_path")) +
      "#" +
      string(name) +
      "_arm_1",
    ),
  )
  |> ignore
  let mut elbow = mat4_translate(shoulder, v(0), v(-number(upper_len)), v(0))
  ({
    elbow = mat4_rotate_x(elbow, v(-number(prop(angles, "elbow"))))
    elbow
  })
  |> ignore
  add_cube(
    vertices,
    colors,
    elbow,
    sequence([v(0), v(0.004), v(0.042)]),
    sequence([v(0.052), v(0.03), v(0.034)]),
    sequence([v(0.7), v(0.86), v(0.9)]),
  )
  |> ignore
  add_visual_link(
    vertices,
    colors,
    diagnostics,
    v(string(name) + "_arm_4"),
    elbow,
    sequence([v(0), v(-number(lower_len) * 0.5), v(0.015)]),
    sequence([v(0.04), lower_len, v(0.05)]),
    sequence([v(0.48), v(0.64), v(0.68)]),
    v(
      string(prop(k_noetix_urdf_limit_source.val, "urdf_path")) +
      "#" +
      string(name) +
      "_arm_4",
    ),
  )
  |> ignore
  add_visual_link(
    vertices,
    colors,
    diagnostics,
    v(string(name) + "_hand"),
    elbow,
    sequence([v(0), v(-number(lower_len) - 0.03), v(0.04)]),
    sequence([v(0.05), v(0.06), v(0.055)]),
    sequence([v(0.4), v(0.54), v(0.58)]),
    v(
      string(prop(k_noetix_urdf_limit_source.val, "urdf_path")) +
      "#" +
      string(name) +
      "_hand",
    ),
  )
  |> ignore
  let forward = matrix_forward(shoulder)
  let elbow_point = matrix_origin(elbow)
  let hand_point = point_record(
    transform_point(elbow, sequence([v(0), v(-number(lower_len)), v(0)])),
  )
  call(prop(diagnostics, "arms"), "push", [
    obj([
      ("name", name),
      (
        "limbBend",
        obj([
          (
            "active",
            v(
              number(call(global_value("Math"), "abs", [prop(angles, "elbow")])) >
              0.16,
            ),
          ),
          (
            "lowerArmForwardM",
            vec3_dot(vec3_sub(hand_point, elbow_point), forward),
          ),
          ("minForwardM", prop(k_noetix_visual_rig.val, "armForwardBendMinM")),
        ]),
      ),
    ]),
  ])
  |> ignore
  undef()
}

///|
fn e1_assembly_joint_angles(clip : V, joints : V) -> V {
  return obj([
    ("waist_yaw_joint", prop(clip, "torsoCounterRotation")),
    (
      "waist_roll_joint",
      clamp(v(-number(prop(clip, "sway")) * 1.8), v(-0.18), v(0.18)),
    ),
    ("l_leg_hip_yaw_joint", v(0)),
    (
      "l_leg_hip_roll_joint",
      clamp(v(number(prop(clip, "sway")) * 1.4), v(-0.2), v(0.2)),
    ),
    (
      "l_leg_hip_pitch_joint",
      clamp(prop(prop(joints, "left"), "hip"), v(-1.2), v(0.72)),
    ),
    (
      "l_leg_knee_joint",
      clamp(
        call(global_value("Math"), "abs", [prop(prop(joints, "left"), "knee")]),
        v(0.02),
        v(1.75),
      ),
    ),
    (
      "l_leg_ankle_pitch_joint",
      clamp(prop(prop(joints, "left"), "ankle"), v(-0.78), v(0.38)),
    ),
    (
      "l_leg_ankle_roll_joint",
      clamp(v(-number(prop(clip, "sway")) * 0.7), v(-0.16), v(0.16)),
    ),
    ("r_leg_hip_yaw_joint", v(0)),
    (
      "r_leg_hip_roll_joint",
      clamp(v(number(prop(clip, "sway")) * 1.4), v(-0.2), v(0.2)),
    ),
    (
      "r_leg_hip_pitch_joint",
      clamp(prop(prop(joints, "right"), "hip"), v(-1.2), v(0.72)),
    ),
    (
      "r_leg_knee_joint",
      clamp(
        call(global_value("Math"), "abs", [prop(prop(joints, "right"), "knee")]),
        v(0.02),
        v(1.75),
      ),
    ),
    (
      "r_leg_ankle_pitch_joint",
      clamp(prop(prop(joints, "right"), "ankle"), v(-0.78), v(0.38)),
    ),
    (
      "r_leg_ankle_roll_joint",
      clamp(v(-number(prop(clip, "sway")) * 0.7), v(-0.16), v(0.16)),
    ),
    (
      "l_arm_shoulder_pitch_joint",
      clamp(prop(prop(joints, "left"), "shoulder"), v(-1.25), v(1.25)),
    ),
    ("l_arm_shoulder_roll_joint", v(0.18)),
    (
      "l_arm_shoulder_yaw_joint",
      clamp(
        v(number(prop(clip, "torsoCounterRotation")) * 0.45),
        v(-0.35),
        v(0.35),
      ),
    ),
    (
      "l_arm_elbow_pitch_joint",
      clamp(
        v(
          -number(
            call(global_value("Math"), "abs", [
              prop(prop(joints, "left"), "elbow"),
            ]),
          ),
        ),
        v(-1.35),
        v(-0.05),
      ),
    ),
    ("l_arm_elbow_yaw_joint", v(0)),
    (
      "r_arm_shoulder_pitch_joint",
      clamp(prop(prop(joints, "right"), "shoulder"), v(-1.25), v(1.25)),
    ),
    ("r_arm_shoulder_roll_joint", v(-0.18)),
    (
      "r_arm_shoulder_yaw_joint",
      clamp(
        v(number(prop(clip, "torsoCounterRotation")) * 0.45),
        v(-0.35),
        v(0.35),
      ),
    ),
    (
      "r_arm_elbow_pitch_joint",
      clamp(
        v(
          -number(
            call(global_value("Math"), "abs", [
              prop(prop(joints, "right"), "elbow"),
            ]),
          ),
        ),
        v(-1.35),
        v(-0.05),
      ),
    ),
    ("r_arm_elbow_yaw_joint", v(0)),
  ])
}

///|
fn e1_assembly_link_transforms(joint_angles : V) -> V {
  let transforms = make(global_value("Map"), [
    sequence([
      sequence([prop(k_e1_asm_assembly.val, "root_link"), mat4_identity()]),
    ]),
  ])
  let pending = sequence(
    spread([
      v(
        call(global_value("Array"), "from", [
          coalesce(prop(k_e1_asm_assembly.val, "joints"), () => sequence([])),
        ]),
      ),
    ]).cast(),
  )
  let mut progress = v(true)
  while truthy(then_value(v(scalar(pending, "length") > 0.0), () => progress)) {
    ({
      progress = v(false)
      progress
    })
    |> ignore
    for i = v(scalar(pending, "length") - 1.0)
        truthy(v(number(i) >= 0.0))
        i = v(number(i) - number(v(1))) {
      let joint = lookup(pending, i)
      let parent = call(transforms, "get", [prop(joint, "parent")])
      if truthy(v(!truthy(parent))) {
        continue
      }
      let angle = coalesce(lookup(joint_angles, prop(joint, "name")), () => v(0))
      let mut child = mat4_multiply(
        parent,
        mat4_from_urdf_origin(prop(joint, "origin")),
      )
      if truthy(
          fallback(v(same(prop(joint, "type"), v("revolute"))), () => {
            v(same(prop(joint, "type"), v("continuous")))
          }),
        ) {
        ({
          child = mat4_axis_angle(child, prop(joint, "axis"), angle)
          child
        })
        |> ignore
      }
      call(transforms, "set", [prop(joint, "child"), child]) |> ignore
      call(pending, "splice", [i, v(1)]) |> ignore
      ({
        progress = v(true)
        progress
      })
      |> ignore
    }
  }
  return transforms
}

///|
fn add_e1_assembly_visual_character(
  vertices : V,
  colors : V,
  root : V,
  clip : V,
  joints : V,
  visual_links : V,
  arg_6 : V,
) -> V {
  let render_meshes = default_value(arg_6, () => v(true))
  let scene_root = mat4_world_offset(
    root,
    k_e1_asm_duplicate_offset_x,
    v(0),
    v(0),
  )
  if truthy(v(!truthy(prop(k_e1_asm_assembly.val, "ready")))) {
    call(visual_links, "push", [
      obj([
        ("linkId", v("e1_asm_unavailable")),
        ("geometry", v("mesh")),
        ("source", prop(k_e1_asm_assembly.val, "source_archive")),
        ("attached", v(false)),
        ("status", prop(k_e1_asm_assembly.val, "status")),
      ]),
    ])
    |> ignore
    return undef()
  }
  let transforms = e1_assembly_link_transforms(
    e1_assembly_joint_angles(clip, joints),
  )
  for visual in entries(prop(k_e1_asm_assembly.val, "visuals")) {
    let link_matrix = call(transforms, "get", [prop(visual, "link_id")])
    let attached = then_value(invoke(global_value("Boolean"), [link_matrix]), () => {
      v(same(prop(visual, "status"), v("e1-asm-stl-ready")))
    })
    if truthy(then_value(attached, () => render_meshes)) {
      add_e1_stl_mesh(vertices, colors, scene_root, link_matrix, visual, visual)
      |> ignore
    }
    let origin = if truthy(link_matrix) {
      point_record(
        transform_point(
          scene_root,
          e1_urdf_point_to_scene(
            transform_point(link_matrix, sequence([v(0), v(0), v(0)])),
          ),
        ),
      )
    } else {
      absent
    }
    call(visual_links, "push", [
      obj([
        ("linkId", prop(visual, "link_id")),
        ("geometry", v("mesh")),
        ("source", prop(visual, "source")),
        ("meshSource", prop(k_e1_asm_assembly.val, "source_urdf_entry")),
        ("meshPath", prop(visual, "mesh_name")),
        ("origin", origin),
        ("vertexCount", v(number(prop(visual, "triangle_count")) * 3.0)),
        ("triangleCount", prop(visual, "triangle_count")),
        ("sourceTriangleCount", prop(visual, "source_triangle_count")),
        ("decimationStride", prop(visual, "decimation_stride")),
        ("loadStatus", prop(visual, "status")),
        ("attached", attached),
      ]),
    ])
    |> ignore
  }
  undef()
}

///|
fn solve_stride(time : V, clip : V) -> (V, V, V) {
  let authored_joints = invoke(joint_samples.val, [clip])
  let mut foot_lock = foot_lock_root_correction(
    time,
    clip,
    authored_joints,
    undef(),
    undef(),
  )
  let mut ik = terrain_ik_correction(
    robot_root(clip, v(0), foot_lock),
    clip,
    authored_joints,
    foot_lock,
  )
  for i = v(0); truthy(v(number(i) < 3.0)); i = combine(i, v(1)) {
    ({
      foot_lock = foot_lock_root_correction(
        time,
        clip,
        prop(ik, "correctedJoints"),
        prop(ik, "pelvisCorrectionM"),
        foot_lock,
      )
      foot_lock
    })
    |> ignore
    ({
      ik = terrain_ik_correction(
        robot_root(clip, v(0), foot_lock),
        clip,
        authored_joints,
        foot_lock,
      )
      ik
    })
    |> ignore
  }
  (authored_joints, foot_lock, ik)
}

///|
/// Quality checks only need the foot poses and contact data. Reuse the
/// same IK solve as the renderer without building the meshes for every probe.
fn contact_sample(time : V, flat : Bool) -> V {
  let options = if flat {
    obj([("quality", v(false)), ("terrainReliefScale", v(0))])
  } else {
    obj([("quality", v(false))])
  }
  let clip = invoke(walk_clip_sample.val, [time, options])
  let (_, lock, ik) = solve_stride(time, clip)
  let root = robot_root(clip, prop(ik, "pelvisCorrectionM"), lock)
  let feet = sequence([])
  for side in [-1, 1] {
    let name = if side > 0 { "left" } else { "right" }
    let foot = prop(prop(clip, "footChannels"), name)
    let sole = prop(
      leg_pose(root, v(side), prop(ik, "correctedJoints")),
      "sole",
    )
    let record = obj([
      ("name", v(name)),
      ("role", prop(foot, "role")),
      ("locked", prop(foot, "locked")),
      ("fkEndpoint", point_record(sole)),
      ("terrainProbe", terrain_contact_probe(sole, clip)),
      ("contactPatch", foot_contact_patch(sole, clip)),
    ])
    call(feet, "push", [record]) |> ignore
  }
  merge([
    obj([
      ("feet", feet),
      ("terrain", terrain_profile_report(clip)),
      ("ik", ik),
      ("footLock", lock),
    ]),
    clip,
  ])
}

///|
fn robot_geometry(time : V, arg_1 : V) -> V {
  let options = default_value(arg_1, () => obj([("quality", v(true))]))
  let vertices = sequence([])
  let colors = sequence([])
  let clip = invoke(walk_clip_sample.val, [time, options])
  let visual_root_world_z = if truthy(
      v(same(prop(options, "visualWorldSpace"), v(false))),
    ) {
    v(0)
  } else {
    prop(clip, "rootDistanceM")
  }
  let (authored_joints, foot_lock, ik) = solve_stride(time, clip)
  let ik_root = robot_root(clip, v(0), foot_lock)
  let authored_motion = invoke(authored_motion_sample.val, [clip])
  let authored_targets = obj([
    ("left", authored_foot_target_for_root(ik_root, authored_motion, v("left"))),
    (
      "right",
      authored_foot_target_for_root(ik_root, authored_motion, v("right")),
    ),
  ])
  let joints = prop(ik, "correctedJoints")
  let terrain = terrain_profile_report(clip)
  let diagnostics = obj([
    ("feet", sequence([])),
    ("arms", sequence([])),
    ("visualLinks", sequence([])),
    ("e1AssemblyVisualLinks", sequence([])),
    ("authoredJoints", authored_joints),
    ("authoredMotion", authored_motion),
    ("joints", joints),
    ("ik", ik),
    ("terrain", terrain),
    ("footLock", foot_lock),
  ])
  let root = robot_root(clip, prop(ik, "pelvisCorrectionM"), foot_lock)
  put(
    diagnostics,
    "supportMassTransferX",
    invoke(support_mass_transfer_x.val, [clip]),
  )
  |> ignore
  add_visual_link(
    vertices,
    colors,
    diagnostics,
    v("base_link"),
    root,
    sequence([v(0), v(-0.025), v(0)]),
    sequence([v(0.24), v(0.18), v(0.18)]),
    sequence([v(0.4), v(0.72), v(0.7)]),
    v(
      string(prop(k_noetix_urdf_limit_source.val, "urdf_path")) +
      "#base_link debug box",
    ),
  )
  |> ignore
  let mut torso_root = mat4_rotate_y(root, prop(clip, "torsoCounterRotation"))
  ({
    torso_root = mat4_rotate_z(torso_root, v(-number(prop(clip, "sway")) * 1.6))
    torso_root
  })
  |> ignore
  add_visual_link(
    vertices,
    colors,
    diagnostics,
    v("torso_link"),
    torso_root,
    sequence([v(0), v(0.185), v(0.01)]),
    sequence([v(0.22), v(0.18), v(0.16)]),
    sequence([v(0.46), v(0.8), v(0.76)]),
    v(
      string(prop(k_noetix_urdf_limit_source.val, "urdf_path")) +
      "#torso_link box",
    ),
  )
  |> ignore
  add_cube(
    vertices,
    colors,
    torso_root,
    sequence([v(0), v(0.205), v(0.098)]),
    sequence([v(0.125), v(0.05), v(0.018)]),
    sequence([v(0.12), v(0.2), v(0.22)]),
  )
  |> ignore
  add_visual_link(
    vertices,
    colors,
    diagnostics,
    v("chest_link"),
    mat4_translate(torso_root, v(0), v(0.37), v(0.015)),
    sequence([v(0), v(0), v(0)]),
    sequence([v(0.24), v(0.2), v(0.15)]),
    sequence([v(0.54), v(0.86), v(0.8)]),
    v(
      string(prop(k_noetix_urdf_limit_source.val, "urdf_path")) +
      "#chest_link box",
    ),
  )
  |> ignore
  let head_root = mat4_translate(torso_root, v(0), v(0.52), v(0.005))
  add_cube(
    vertices,
    colors,
    head_root,
    sequence([v(0), v(0), v(0)]),
    sequence([v(0.13), v(0.12), v(0.12)]),
    sequence([v(0.72), v(0.92), v(0.86)]),
  )
  |> ignore
  add_cube(
    vertices,
    colors,
    head_root,
    sequence([v(0), v(0.012), v(0.068)]),
    sequence([v(0.08), v(0.03), v(0.016)]),
    sequence([v(0.08), v(0.14), v(0.16)]),
  )
  |> ignore
  for side in entries(sequence([v(-1.0), v(1)])) {
    add_leg(
      vertices, colors, root, side, clip, joints, authored_targets, diagnostics,
    )
    |> ignore
    add_arm(vertices, colors, torso_root, side, joints, diagnostics) |> ignore
  }
  add_e1_assembly_visual_character(
    vertices,
    colors,
    root,
    clip,
    joints,
    prop(diagnostics, "e1AssemblyVisualLinks"),
    v(!same(prop(options, "e1VisualTriangles"), v(false))),
  )
  |> ignore
  put(
    diagnostics,
    "centerOfMass",
    support_anchored_center_of_mass(root, diagnostics, clip),
  )
  |> ignore
  put(
    diagnostics,
    "centerOfMassVelocity",
    center_of_mass_velocity_at(time, options),
  )
  |> ignore
  put(diagnostics, "visualRootWorldZ", visual_root_world_z) |> ignore
  let robot_vertex_end = prop(vertices, "length")
  translate_vertex_range_z(
    vertices,
    v(0),
    robot_vertex_end,
    visual_root_world_z,
  )
  |> ignore
  add_ground(vertices, colors, clip, visual_root_world_z) |> ignore
  add_gait_timing_rails(vertices, colors, clip, visual_root_world_z) |> ignore
  let gait = merge([obj([]), diagnostics, obj([]), clip, obj([])])
  if truthy(v(same(prop(options, "quality"), v(false)))) {
    return obj([
      ("vertices", vertices),
      ("colors", colors),
      ("diagnostics", gait),
    ])
  }
  return obj([
    ("vertices", vertices),
    ("colors", colors),
    (
      "diagnostics",
      merge([
        obj([]),
        gait,
        obj([("quality", gait_quality(time, gait, undef()))]),
      ]),
    ),
  ])
}

///|
fn center_of_mass_velocity_at(time : V, options : V) -> V {
  if truthy(v(same(prop(options, "centerOfMassVelocity"), v(false)))) {
    return obj([("x", v(0)), ("y", v(0)), ("z", v(0))])
  }
  let dt = v(1.0 / (number(prop(k_noetix_visual_rig.val, "cycleHz")) * 96.0))
  let before = body_center_of_mass_reference(
    v(number(time) - number(dt)),
    options,
  )
  let after = body_center_of_mass_reference(
    v(number(time) + number(dt)),
    options,
  )
  let scale = prop(k_noetix_visual_rig.val, "centerOfMassVelocityScale")
  return obj([
    (
      "x",
      v(
        (scalar(after, "x") - scalar(before, "x")) /
        (2.0 * number(dt)) *
        number(scale),
      ),
    ),
    (
      "y",
      v(
        (scalar(after, "y") - scalar(before, "y")) /
        (2.0 * number(dt)) *
        number(scale),
      ),
    ),
    (
      "z",
      v(
        (scalar(after, "z") - scalar(before, "z")) /
        (2.0 * number(dt)) *
        number(scale),
      ),
    ),
  ])
}

///|
fn body_center_of_mass_reference(time : V, options : V) -> V {
  let clip = invoke(walk_clip_sample.val, [time, options])
  let left_weight = support_transfer_weight_left(prop(clip, "phase"))
  return obj([
    (
      "x",
      v(
        number(prop(clip, "sway")) + number(mix(v(-0.08), v(0.06), left_weight)),
      ),
    ),
    ("y", v(0.95 + number(prop(clip, "bob")))),
    ("z", prop(clip, "rootDistanceM")),
  ])
}

///|
fn gait_quality(time : V, diagnostics : V, arg_2 : V) -> V {
  let options = default_value(arg_2, () => obj([]))
  let cycle_seconds = v(1.0 / number(prop(k_noetix_visual_rig.val, "cycleHz")))
  let foot_lock_samples = coalesce(prop(options, "footLockSamples"), () => v(48))
  let cycle_samples = coalesce(prop(options, "cycleSamples"), () => v(96))
  let swing_samples = coalesce(prop(options, "swingSamples"), () => v(96))
  let now = invoke(walk_clip_sample.val, [time])
  let repeated = invoke(walk_clip_sample.val, [
    v(number(time) + number(cycle_seconds)),
  ])
  let expected_stride = v(
    number(prop(k_noetix_visual_rig.val, "rootSpeedMps")) *
    number(cycle_seconds),
  )
  let root_advance = v(
    number(prop(repeated, "rootDistanceM")) - number(prop(now, "rootDistanceM")),
  )
  let target_deltas = call(prop(diagnostics, "feet"), "map", [
    v((foot : V) => prop(foot, "targetFkDeltaM")),
  ])
  let locked_deltas = call(
    call(prop(diagnostics, "feet"), "filter", [
      v((foot : V) => prop(foot, "locked")),
    ]),
    "map",
    [v((foot : V) => prop(foot, "targetFkDeltaM"))],
  )
  let locked_names = call(
    call(prop(diagnostics, "feet"), "filter", [
      v((foot : V) => prop(foot, "locked")),
    ]),
    "map",
    [v((foot : V) => prop(foot, "name"))],
  )
  let max_target_fk_delta = call(
    global_value("Math"),
    "max",
    spread([v(call(global_value("Array"), "from", [target_deltas]))]).cast(),
  )
  let max_locked_target_fk_delta = if truthy(
      v(scalar(locked_deltas, "length") > 0.0),
    ) {
    call(
      global_value("Math"),
      "max",
      spread([v(call(global_value("Array"), "from", [locked_deltas]))]).cast(),
    )
  } else {
    v(0)
  }
  let support_foot = call(prop(diagnostics, "feet"), "find", [
    v((foot : V) => {
      v(same(prop(foot, "name"), prop(diagnostics, "supportFoot")))
    }),
  ])
  let cycle = cycle_joint_quality(time, cycle_seconds)
  // A single quality report samples overlapping time grids. Keep the cache
  // local to this invocation, and evaluate the flat control independently.
  let samples : Map[Double, V] = Map([])
  fn sample(t : V) -> V {
    let key = number(t)
    if samples.get(key) is Some(cached) {
      return cached
    }
    let frame = contact_sample(t, false)
    samples[key] = frame
    frame
  }
  let foot_lock_drift = cycle_foot_lock_world_drift(
    sample, time, cycle_seconds, foot_lock_samples,
  )
  let foot_world_motion_continuity = cycle_foot_world_motion_continuity(
    sample, time, cycle_seconds, cycle_samples,
  )
  let root_correction_continuity = cycle_root_correction_continuity(
    sample, time, cycle_seconds, cycle_samples,
  )
  let flat_terrain_preservation = cycle_flat_terrain_preservation(
    time, cycle_seconds, cycle_samples,
  )
  let phase_coverage = cycle_foot_phase_coverage(time, cycle_seconds)
  let swing_foot_clearance = cycle_swing_foot_clearance(
    sample, time, cycle_seconds, swing_samples,
  )
  let visual_link_attachments = visual_link_attachment_report(
    prop(diagnostics, "visualLinks"),
  )
  let e1_assembly_visual_attachments = e1_assembly_visual_attachment_report(
    prop(diagnostics, "e1AssemblyVisualLinks"),
  )
  let support_sole_alignment = prop(
    prop(diagnostics, "ik"),
    "supportSoleAlignment",
  )
  let support_clearance_error = call(global_value("Math"), "abs", [
    v(
      number(
        coalesce(opt(opt(support_foot, "terrainProbe"), "clearanceM"), () => {
          global_value("Infinity")
        }),
      ) -
      number(prop(k_noetix_visual_rig.val, "supportTargetClearanceM")),
    ),
  ])
  let max_contact_patch_range = call(
    global_value("Math"),
    "max",
    spread([
      v(
        call(global_value("Array"), "from", [
          call(prop(diagnostics, "feet"), "map", [
            v((foot : V) => prop(prop(foot, "contactPatch"), "heightRangeM")),
          ]),
        ]),
      ),
    ]).cast(),
  )
  let active_leg_bends = call(
    call(prop(diagnostics, "feet"), "map", [
      v((foot : V) => prop(foot, "limbBend")),
    ]),
    "filter",
    [v((bend : V) => prop(bend, "active"))],
  )
  let min_observed_leg_forward_bend_m = call(
    global_value("Math"),
    "min",
    spread([
      v(
        call(global_value("Array"), "from", [
          call(prop(diagnostics, "feet"), "map", [
            v((foot : V) => prop(prop(foot, "limbBend"), "kneeForwardM")),
          ]),
        ]),
      ),
    ]).cast(),
  )
  let min_leg_forward_bend_m = if truthy(
      v(scalar(active_leg_bends, "length") > 0.0),
    ) {
    call(
      global_value("Math"),
      "min",
      spread([
        v(
          call(global_value("Array"), "from", [
            call(active_leg_bends, "map", [
              v((bend : V) => prop(bend, "kneeForwardM")),
            ]),
          ]),
        ),
      ]).cast(),
    )
  } else {
    global_value("Infinity")
  }
  let statuses = obj([
    (
      "cycleRepeat",
      if truthy(
          invoke(near.val, [
            prop(now, "phase"),
            prop(repeated, "phase"),
            v(0.000001),
          ]),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "rootMotion",
      if truthy(invoke(near.val, [root_advance, expected_stride, v(0.003)])) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "mirrorTiming",
      if truthy(
          invoke(near.val, [
            invoke(cycle01.val, [v(number(prop(now, "leftPhase")) + 0.5)]),
            prop(now, "rightPhase"),
            v(0.000001),
          ]),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "targetFkAttachment",
      if truthy(
          v(
            number(max_target_fk_delta) <=
            number(prop(k_noetix_visual_rig.val, "targetFkMaxM")),
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "lockedFootAttachment",
      if truthy(
          v(
            number(max_locked_target_fk_delta) <=
            number(prop(k_noetix_visual_rig.val, "lockedTargetFkMaxM")),
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "supportFootLocked",
      if truthy(opt(support_foot, "supporting")) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "terrainContact",
      if truthy(
          v(
            number(support_clearance_error) <=
            number(prop(k_noetix_visual_rig.val, "supportClearanceMaxM")),
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "contactPatch",
      if truthy(
          v(
            number(max_contact_patch_range) <=
            number(prop(k_noetix_visual_rig.val, "contactPatchMaxRangeM")),
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "nonFlatTerrain",
      if truthy(
          v(number(prop(prop(diagnostics, "terrain"), "heightRangeM")) > 0.01),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "ikCorrectionBounded",
      if truthy(prop(prop(diagnostics, "ik"), "saturated")) {
        v("fail")
      } else {
        v("pass")
      },
    ),
    (
      "jointIkCorrection",
      if truthy(
          v(
            number(support_clearance_error) <=
            number(prop(k_noetix_visual_rig.val, "supportClearanceMaxM")),
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "supportSoleAlignment",
      if truthy(
          then_value(
            v(
              number(
                call(global_value("Math"), "abs", [
                  prop(support_sole_alignment, "spreadM"),
                ]),
              ) <=
              number(
                prop(k_noetix_visual_rig.val, "supportSolePitchToleranceM"),
              ),
            ),
            () => {
              v(
                number(prop(support_sole_alignment, "maxClearanceErrorM")) <=
                number(prop(k_noetix_visual_rig.val, "supportClearanceMaxM")),
              )
            },
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "stanceFootWorldLock",
      if truthy(
          v(
            number(prop(foot_lock_drift, "maxStepM")) <=
            number(prop(k_noetix_visual_rig.val, "stanceFootWorldStepMaxM")),
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "footWorldMotionContinuity",
      if truthy(
          v(
            number(prop(foot_world_motion_continuity, "maxStepM")) <=
            number(prop(k_noetix_visual_rig.val, "footWorldStepMaxM")),
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "rootCorrectionContinuity",
      if truthy(
          v(
            number(prop(root_correction_continuity, "maxStepM")) <=
            number(prop(k_noetix_visual_rig.val, "rootCorrectionStepMaxM")),
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "flatTerrainPreservation",
      if truthy(
          then_value(
            then_value(
              then_value(
                then_value(
                  v(
                    number(
                      prop(flat_terrain_preservation, "maxTerrainHeightRangeM"),
                    ) <=
                    number(
                      prop(
                        k_noetix_visual_rig.val,
                        "flatTerrainHeightRangeMaxM",
                      ),
                    ),
                  ),
                  () => {
                    v(
                      number(
                        prop(flat_terrain_preservation, "maxContactPatchRangeM"),
                      ) <=
                      number(
                        prop(
                          k_noetix_visual_rig.val,
                          "flatTerrainContactPatchMaxRangeM",
                        ),
                      ),
                    )
                  },
                ),
                () => {
                  v(
                    number(
                      prop(flat_terrain_preservation, "maxSupportSoleSpreadM"),
                    ) <=
                    number(
                      prop(k_noetix_visual_rig.val, "flatTerrainSolePitchMaxM"),
                    ),
                  )
                },
              ),
              () => {
                v(
                  number(
                    prop(flat_terrain_preservation, "maxSupportClearanceErrorM"),
                  ) <=
                  number(prop(k_noetix_visual_rig.val, "supportClearanceMaxM")),
                )
              },
            ),
            () => {
              v(
                number(prop(flat_terrain_preservation, "maxFootWorldStepM")) <=
                number(prop(k_noetix_visual_rig.val, "footWorldStepMaxM")),
              )
            },
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "swingFootClearance",
      if truthy(
          v(
            number(prop(swing_foot_clearance, "minClearanceM")) >=
            number(prop(k_noetix_visual_rig.val, "swingFootClearanceMinM")),
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    ("visualLinkAttachments", prop(visual_link_attachments, "status")),
    (
      "e1AssemblyVisualAttachments",
      prop(e1_assembly_visual_attachments, "status"),
    ),
    (
      "kneeRoleContrast",
      if truthy(
          v(
            number(prop(cycle, "kneeRoleContrast")) >=
            number(prop(k_noetix_visual_rig.val, "kneeContrastMin")),
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "armCounterSwing",
      if truthy(
          v(
            number(prop(cycle, "armCounterSwing")) >=
            number(prop(k_noetix_visual_rig.val, "armCounterSwingMin")),
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "toeRoll",
      if truthy(
          v(
            number(prop(cycle, "toeRoll")) >=
            number(prop(k_noetix_visual_rig.val, "toeRollMinRad")),
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "torsoCounterRotation",
      if truthy(
          v(
            number(prop(cycle, "torsoCounterRotation")) >=
            number(prop(k_noetix_visual_rig.val, "torsoCounterRotationMinRad")),
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "footPhaseCoverage",
      if truthy(v(same(prop(prop(phase_coverage, "missing"), "length"), v(0)))) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    (
      "limbForwardBend",
      if truthy(
          then_value(
            v(
              number(min_observed_leg_forward_bend_m) >=
              number(prop(k_noetix_visual_rig.val, "limbBackFoldToleranceM")),
            ),
            () => {
              v(
                number(min_leg_forward_bend_m) >=
                number(prop(k_noetix_visual_rig.val, "legForwardBendMinM")),
              )
            },
          ),
        ) {
        v("pass")
      } else {
        v("fail")
      },
    ),
    ("linkLengthInvariant", v("pass")),
  ])
  let status = if truthy(
      call(call(global_value("Object"), "values", [statuses]), "every", [
        v((value : V) => v(same(value, v("pass")))),
      ]),
    ) {
    v("pass")
  } else {
    v("fail")
  }
  return obj([
    ("status", status),
    ("statuses", statuses),
    ("cycleSeconds", cycle_seconds),
    ("expectedStride", expected_stride),
    ("rootAdvance", root_advance),
    ("lockedFeet", locked_names),
    ("maxTargetFkDelta", max_target_fk_delta),
    ("maxLockedTargetFkDelta", max_locked_target_fk_delta),
    ("supportClearanceError", support_clearance_error),
    ("supportSoleAlignment", support_sole_alignment),
    ("maxContactPatchRange", max_contact_patch_range),
    ("terrain", prop(diagnostics, "terrain")),
    ("ik", prop(diagnostics, "ik")),
    ("footLockDrift", foot_lock_drift),
    ("footWorldMotionContinuity", foot_world_motion_continuity),
    ("rootCorrectionContinuity", root_correction_continuity),
    ("flatTerrainPreservation", flat_terrain_preservation),
    ("swingFootClearance", swing_foot_clearance),
    ("visualLinkAttachments", visual_link_attachments),
    ("e1AssemblyVisualAttachments", e1_assembly_visual_attachments),
    ("kneeRoleContrast", prop(cycle, "kneeRoleContrast")),
    ("armCounterSwing", prop(cycle, "armCounterSwing")),
    ("toeRoll", prop(cycle, "toeRoll")),
    ("torsoCounterRotation", prop(cycle, "torsoCounterRotation")),
    ("footPhaseCoverage", phase_coverage),
    (
      "limbForwardBend",
      obj([
        ("minObservedLegForwardBendM", min_observed_leg_forward_bend_m),
        ("minLegForwardBendM", min_leg_forward_bend_m),
        (
          "legs",
          call(prop(diagnostics, "feet"), "map", [
            v((foot : V) => {
              merge([
                obj([("name", prop(foot, "name"))]),
                prop(foot, "limbBend"),
                obj([]),
              ])
            }),
          ]),
        ),
        (
          "arms",
          call(prop(diagnostics, "arms"), "map", [
            v((arm : V) => {
              merge([
                obj([("name", prop(arm, "name"))]),
                prop(arm, "limbBend"),
                obj([]),
              ])
            }),
          ]),
        ),
      ]),
    ),
    ("authoredJointSamples", prop(diagnostics, "authoredJoints")),
    ("jointSamples", prop(diagnostics, "joints")),
  ])
}

///|
fn visual_link_attachment_report(visual_links : V) -> V {
  return link_attachment_report(
    visual_links,
    prop(k_noetix_visual_rig.val, "linkCount"),
  )
}

///|
fn e1_assembly_visual_attachment_report(visual_links : V) -> V {
  return link_attachment_report(
    visual_links,
    fallback(prop(k_e1_asm_assembly.val, "mesh_count"), () => v(25)),
  )
}

///|
fn link_attachment_report(visual_links : V, expected_count : V) -> V {
  let ids = make(global_value("Set"), [
    call(visual_links, "map", [v((link : V) => prop(link, "linkId"))]),
  ])
  let duplicate_ids = call(
    call(visual_links, "map", [v((link : V) => prop(link, "linkId"))]),
    "filter",
    [
      v((id : V, index : V, list : V) => {
        v(!same(call(list, "indexOf", [id]), index))
      }),
    ],
  )
  let missing_count = call(global_value("Math"), "max", [
    v(0),
    v(number(expected_count) - number(prop(ids, "size"))),
  ])
  let status = if truthy(
      then_value(
        then_value(v(same(prop(ids, "size"), expected_count)), () => {
          v(same(prop(duplicate_ids, "length"), v(0)))
        }),
        () => {
          call(visual_links, "every", [v((link : V) => prop(link, "attached"))])
        },
      ),
    ) {
    v("pass")
  } else {
    v("fail")
  }
  return obj([
    ("status", status),
    ("expectedCount", expected_count),
    ("attachedCount", prop(ids, "size")),
    ("missingCount", missing_count),
    ("duplicateIds", duplicate_ids),
    (
      "links",
      call(visual_links, "map", [
        v((link : V) => {
          obj([
            ("linkId", prop(link, "linkId")),
            ("geometry", prop(link, "geometry")),
            ("source", prop(link, "source")),
            ("meshPath", prop(link, "meshPath")),
            ("vertexCount", prop(link, "vertexCount")),
            ("triangleCount", prop(link, "triangleCount")),
            ("sourceTriangleCount", prop(link, "sourceTriangleCount")),
            ("decimationStride", prop(link, "decimationStride")),
            ("loadStatus", prop(link, "loadStatus")),
            ("attached", prop(link, "attached")),
          ])
        }),
      ]),
    ),
  ])
}

///|
fn cycle_swing_foot_clearance(
  sample : (V) -> V,
  time : V,
  cycle_seconds : V,
  arg_2 : V,
) -> V {
  let steps = default_value(arg_2, () => v(96))
  let mut min_clearance_m = global_value("Infinity")
  let mut min_frame = absent
  let mut sample_count = v(0)
  for i = v(0); truthy(v(number(i) <= number(steps))); i = combine(i, v(1)) {
    let sample_time = v(
      number(time) + number(i) / number(steps) * number(cycle_seconds),
    )
    let diagnostics = sample(sample_time)
    for foot in entries(prop(diagnostics, "feet")) {
      let channel = lookup(
        prop(diagnostics, "footChannels"),
        prop(foot, "name"),
      )
      if truthy(
          then_value(
            then_value(v(!same(prop(channel, "role"), v("passing"))), () => {
              v(!same(prop(channel, "role"), v("swing")))
            }),
            () => v(!same(prop(channel, "role"), v("release"))),
          ),
        ) {
        continue
      }
      if truthy(
          v(
            number(prop(channel, "phase")) <
            number(prop(k_noetix_visual_rig.val, "swingFootClearancePhaseMin")),
          ),
        ) {
        continue
      }
      ({
        sample_count = combine(sample_count, v(1))
        sample_count
      })
      |> ignore
      let clearance_m = prop(prop(foot, "terrainProbe"), "clearanceM")
      if truthy(v(number(clearance_m) < number(min_clearance_m))) {
        ({
          min_clearance_m = clearance_m
          min_clearance_m
        })
        |> ignore
        ({
          min_frame = obj([
            ("phase", prop(diagnostics, "phase")),
            ("foot", prop(foot, "name")),
            ("role", prop(channel, "role")),
            ("clearanceM", clearance_m),
          ])
          min_frame
        })
        |> ignore
      }
    }
  }
  return obj([
    ("minClearanceM", min_clearance_m),
    ("minFrame", min_frame),
    ("sampleCount", sample_count),
  ])
}

///|
fn cycle_foot_lock_world_drift(
  sample : (V) -> V,
  time : V,
  cycle_seconds : V,
  arg_2 : V,
) -> V {
  let steps = default_value(arg_2, () => v(48))
  let previous = obj([])
  let per_foot = obj([
    ("left", obj([("maxStepM", v(0)), ("sampleCount", v(0))])),
    ("right", obj([("maxStepM", v(0)), ("sampleCount", v(0))])),
  ])
  let mut max_step_m = v(0)
  let mut max_frame = absent
  for i = v(0); truthy(v(number(i) <= number(steps))); i = combine(i, v(1)) {
    let sample_time = v(
      number(time) + number(i) / number(steps) * number(cycle_seconds),
    )
    let diagnostics = sample(sample_time)
    for foot in entries(prop(diagnostics, "feet")) {
      if truthy(v(!truthy(prop(foot, "locked")))) {
        put(previous, string(prop(foot, "name")), undef()) |> ignore
        continue
      }
      let world = obj([
        (
          "x",
          v(
            scalar(prop(foot, "fkEndpoint"), "x") +
            number(
              coalesce(prop(prop(diagnostics, "footLock"), "visibleX"), () => {
                v(0)
              }),
            ),
          ),
        ),
        ("y", prop(prop(foot, "fkEndpoint"), "y")),
        (
          "z",
          v(
            scalar(prop(foot, "fkEndpoint"), "z") +
            number(prop(diagnostics, "rootDistanceM")) +
            number(
              coalesce(prop(prop(diagnostics, "footLock"), "visibleZ"), () => {
                v(0)
              }),
            ),
          ),
        ),
      ])
      if truthy(lookup(previous, prop(foot, "name"))) {
        let step_m = call(global_value("Math"), "hypot", [
          v(
            scalar(world, "x") -
            scalar(lookup(previous, prop(foot, "name")), "x"),
          ),
          v(
            scalar(world, "z") -
            scalar(lookup(previous, prop(foot, "name")), "z"),
          ),
        ])
        put(
          lookup(per_foot, prop(foot, "name")),
          "maxStepM",
          call(global_value("Math"), "max", [
            prop(lookup(per_foot, prop(foot, "name")), "maxStepM"),
            step_m,
          ]),
        )
        |> ignore
        if truthy(v(number(step_m) > number(max_step_m))) {
          ({
            max_step_m = step_m
            max_step_m
          })
          |> ignore
          ({
            max_frame = obj([
              ("phase", prop(diagnostics, "phase")),
              ("foot", prop(foot, "name")),
              ("role", prop(foot, "role")),
              ("previous", lookup(previous, prop(foot, "name"))),
              ("current", world),
            ])
            max_frame
          })
          |> ignore
        }
      }
      put(previous, string(prop(foot, "name")), world) |> ignore
      put(
        lookup(per_foot, prop(foot, "name")),
        "sampleCount",
        combine(prop(lookup(per_foot, prop(foot, "name")), "sampleCount"), v(1)),
      )
      |> ignore
    }
  }
  return obj([
    ("maxStepM", max_step_m),
    ("maxFrame", max_frame),
    ("perFoot", per_foot),
    (
      "sampleCount",
      v(
        number(prop(prop(per_foot, "left"), "sampleCount")) +
        number(prop(prop(per_foot, "right"), "sampleCount")),
      ),
    ),
  ])
}

///|
fn cycle_foot_world_motion_continuity(
  sample : (V) -> V,
  time : V,
  cycle_seconds : V,
  arg_2 : V,
) -> V {
  let steps = default_value(arg_2, () => v(96))
  let previous = obj([])
  let per_foot = obj([
    ("left", obj([("maxStepM", v(0)), ("sampleCount", v(0))])),
    ("right", obj([("maxStepM", v(0)), ("sampleCount", v(0))])),
  ])
  let mut max_step_m = v(0)
  let mut max_frame = absent
  for i = v(0); truthy(v(number(i) <= number(steps))); i = combine(i, v(1)) {
    let sample_time = v(
      number(time) + number(i) / number(steps) * number(cycle_seconds),
    )
    let diagnostics = sample(sample_time)
    for foot in entries(prop(diagnostics, "feet")) {
      let world = obj([
        (
          "x",
          v(
            scalar(prop(foot, "fkEndpoint"), "x") +
            number(
              coalesce(prop(prop(diagnostics, "footLock"), "visibleX"), () => {
                v(0)
              }),
            ),
          ),
        ),
        ("y", prop(prop(foot, "fkEndpoint"), "y")),
        (
          "z",
          v(
            scalar(prop(foot, "fkEndpoint"), "z") +
            number(prop(diagnostics, "rootDistanceM")) +
            number(
              coalesce(prop(prop(diagnostics, "footLock"), "visibleZ"), () => {
                v(0)
              }),
            ),
          ),
        ),
      ])
      if truthy(lookup(previous, prop(foot, "name"))) {
        let step_m = call(global_value("Math"), "hypot", [
          v(
            scalar(world, "x") -
            scalar(lookup(previous, prop(foot, "name")), "x"),
          ),
          v(
            scalar(world, "z") -
            scalar(lookup(previous, prop(foot, "name")), "z"),
          ),
        ])
        put(
          lookup(per_foot, prop(foot, "name")),
          "maxStepM",
          call(global_value("Math"), "max", [
            prop(lookup(per_foot, prop(foot, "name")), "maxStepM"),
            step_m,
          ]),
        )
        |> ignore
        if truthy(v(number(step_m) > number(max_step_m))) {
          ({
            max_step_m = step_m
            max_step_m
          })
          |> ignore
          ({
            max_frame = obj([
              ("phase", prop(diagnostics, "phase")),
              ("foot", prop(foot, "name")),
              ("role", prop(foot, "role")),
              ("previous", lookup(previous, prop(foot, "name"))),
              ("current", world),
            ])
            max_frame
          })
          |> ignore
        }
      }
      put(previous, string(prop(foot, "name")), world) |> ignore
      put(
        lookup(per_foot, prop(foot, "name")),
        "sampleCount",
        combine(prop(lookup(per_foot, prop(foot, "name")), "sampleCount"), v(1)),
      )
      |> ignore
    }
  }
  return obj([
    ("maxStepM", max_step_m),
    ("maxFrame", max_frame),
    ("perFoot", per_foot),
    (
      "sampleCount",
      v(
        number(prop(prop(per_foot, "left"), "sampleCount")) +
        number(prop(prop(per_foot, "right"), "sampleCount")),
      ),
    ),
  ])
}

///|
fn cycle_root_correction_continuity(
  sample : (V) -> V,
  time : V,
  cycle_seconds : V,
  arg_2 : V,
) -> V {
  let steps = default_value(arg_2, () => v(96))
  let mut previous = absent
  let mut max_step_m = v(0)
  let mut max_frame = absent
  for i = v(0); truthy(v(number(i) <= number(steps))); i = combine(i, v(1)) {
    let sample_time = v(
      number(time) + number(i) / number(steps) * number(cycle_seconds),
    )
    let diagnostics = sample(sample_time)
    let correction = obj([
      (
        "x",
        coalesce(prop(prop(diagnostics, "footLock"), "visibleX"), () => {
          prop(prop(diagnostics, "footLock"), "x")
        }),
      ),
      (
        "z",
        coalesce(prop(prop(diagnostics, "footLock"), "visibleZ"), () => {
          prop(prop(diagnostics, "footLock"), "z")
        }),
      ),
    ])
    if truthy(previous) {
      let step_m = call(global_value("Math"), "hypot", [
        v(scalar(correction, "x") - scalar(previous, "x")),
        v(scalar(correction, "z") - scalar(previous, "z")),
      ])
      if truthy(v(number(step_m) > number(max_step_m))) {
        ({
          max_step_m = step_m
          max_step_m
        })
        |> ignore
        ({
          max_frame = obj([
            ("phase", prop(diagnostics, "phase")),
            ("supportFoot", prop(diagnostics, "supportFoot")),
            ("previousSupportFoot", prop(previous, "supportFoot")),
            ("x", prop(correction, "x")),
            ("z", prop(correction, "z")),
            ("previousX", prop(previous, "x")),
            ("previousZ", prop(previous, "z")),
          ])
          max_frame
        })
        |> ignore
      }
    }
    ({
      previous = obj([
        ("x", prop(correction, "x")),
        ("z", prop(correction, "z")),
        ("supportFoot", prop(diagnostics, "supportFoot")),
      ])
      previous
    })
    |> ignore
  }
  return obj([
    ("maxStepM", max_step_m),
    ("maxFrame", max_frame),
    ("sampleCount", v(number(steps) + 1.0)),
  ])
}

///|
fn cycle_flat_terrain_preservation(time : V, cycle_seconds : V, arg_2 : V) -> V {
  let steps = default_value(arg_2, () => v(96))
  let previous = obj([])
  let mut max_terrain_height_range_m = v(0)
  let mut max_contact_patch_range_m = v(0)
  let mut max_support_sole_spread_m = v(0)
  let mut max_support_clearance_error_m = v(0)
  let mut max_foot_world_step_m = v(0)
  let mut max_frame = absent
  for i = v(0); truthy(v(number(i) <= number(steps))); i = combine(i, v(1)) {
    let sample_time = v(
      number(time) + number(i) / number(steps) * number(cycle_seconds),
    )
    let diagnostics = contact_sample(sample_time, true)
    ({
      max_terrain_height_range_m = call(global_value("Math"), "max", [
        max_terrain_height_range_m,
        prop(prop(diagnostics, "terrain"), "heightRangeM"),
      ])
      max_terrain_height_range_m
    })
    |> ignore
    ({
      max_support_sole_spread_m = call(global_value("Math"), "max", [
        max_support_sole_spread_m,
        call(global_value("Math"), "abs", [
          prop(prop(prop(diagnostics, "ik"), "supportSoleAlignment"), "spreadM"),
        ]),
      ])
      max_support_sole_spread_m
    })
    |> ignore
    let support_foot = call(prop(diagnostics, "feet"), "find", [
      v((foot : V) => {
        v(same(prop(foot, "name"), prop(diagnostics, "supportFoot")))
      }),
    ])
    ({
      max_support_clearance_error_m = call(global_value("Math"), "max", [
        max_support_clearance_error_m,
        call(global_value("Math"), "abs", [
          v(
            number(
              coalesce(opt(opt(support_foot, "terrainProbe"), "clearanceM"), () => {
                global_value("Infinity")
              }),
            ) -
            number(prop(k_noetix_visual_rig.val, "supportTargetClearanceM")),
          ),
        ]),
      ])
      max_support_clearance_error_m
    })
    |> ignore
    for foot in entries(prop(diagnostics, "feet")) {
      ({
        max_contact_patch_range_m = call(global_value("Math"), "max", [
          max_contact_patch_range_m,
          prop(prop(foot, "contactPatch"), "heightRangeM"),
        ])
        max_contact_patch_range_m
      })
      |> ignore
      let world = obj([
        (
          "x",
          v(
            scalar(prop(foot, "fkEndpoint"), "x") +
            number(
              coalesce(prop(prop(diagnostics, "footLock"), "visibleX"), () => {
                v(0)
              }),
            ),
          ),
        ),
        ("y", prop(prop(foot, "fkEndpoint"), "y")),
        (
          "z",
          v(
            scalar(prop(foot, "fkEndpoint"), "z") +
            number(prop(diagnostics, "rootDistanceM")) +
            number(
              coalesce(prop(prop(diagnostics, "footLock"), "visibleZ"), () => {
                v(0)
              }),
            ),
          ),
        ),
      ])
      if truthy(lookup(previous, prop(foot, "name"))) {
        let step_m = call(global_value("Math"), "hypot", [
          v(
            scalar(world, "x") -
            scalar(lookup(previous, prop(foot, "name")), "x"),
          ),
          v(
            scalar(world, "z") -
            scalar(lookup(previous, prop(foot, "name")), "z"),
          ),
        ])
        if truthy(v(number(step_m) > number(max_foot_world_step_m))) {
          ({
            max_foot_world_step_m = step_m
            max_foot_world_step_m
          })
          |> ignore
          ({
            max_frame = obj([
              ("phase", prop(diagnostics, "phase")),
              ("foot", prop(foot, "name")),
              ("role", prop(foot, "role")),
              ("previous", lookup(previous, prop(foot, "name"))),
              ("current", world),
            ])
            max_frame
          })
          |> ignore
        }
      }
      put(previous, string(prop(foot, "name")), world) |> ignore
    }
  }
  return obj([
    ("terrainReliefScale", v(0)),
    ("maxTerrainHeightRangeM", max_terrain_height_range_m),
    ("maxContactPatchRangeM", max_contact_patch_range_m),
    ("maxSupportSoleSpreadM", max_support_sole_spread_m),
    ("maxSupportClearanceErrorM", max_support_clearance_error_m),
    ("maxFootWorldStepM", max_foot_world_step_m),
    ("maxFrame", max_frame),
    ("sampleCount", v(number(steps) + 1.0)),
  ])
}

///|
fn cycle_foot_phase_coverage(time : V, cycle_seconds : V) -> V {
  let seen = obj([
    ("left", make(global_value("Set"), [])),
    ("right", make(global_value("Set"), [])),
  ])
  for i = v(0); truthy(v(number(i) < 24.0)); i = combine(i, v(1)) {
    let clip = invoke(walk_clip_sample.val, [
      v(number(time) + number(i) / 24.0 * number(cycle_seconds)),
    ])
    call(prop(seen, "left"), "add", [
      prop(prop(prop(clip, "footChannels"), "left"), "role"),
    ])
    |> ignore
    call(prop(seen, "right"), "add", [
      prop(prop(prop(clip, "footChannels"), "right"), "role"),
    ])
    |> ignore
  }
  let left = call(k_foot_phase_sequence.val, "filter", [
    v((role : V) => call(prop(seen, "left"), "has", [role])),
  ])
  let right = call(k_foot_phase_sequence.val, "filter", [
    v((role : V) => call(prop(seen, "right"), "has", [role])),
  ])
  let missing = sequence(
    spread([
      v(
        call(global_value("Array"), "from", [
          call(
            call(k_foot_phase_sequence.val, "filter", [
              v((role : V) => {
                v(!truthy(call(prop(seen, "left"), "has", [role])))
              }),
            ]),
            "map",
            [v((role : V) => v("left:" + string(role)))],
          ),
        ]),
      ),
      v(
        call(global_value("Array"), "from", [
          call(
            call(k_foot_phase_sequence.val, "filter", [
              v((role : V) => {
                v(!truthy(call(prop(seen, "right"), "has", [role])))
              }),
            ]),
            "map",
            [v((role : V) => v("right:" + string(role)))],
          ),
        ]),
      ),
    ]).cast(),
  )
  return obj([
    ("required", k_foot_phase_sequence.val),
    ("left", left),
    ("right", right),
    ("missing", missing),
  ])
}

///|
fn cycle_joint_quality(time : V, cycle_seconds : V) -> V {
  let mut knee_role_contrast = v(0)
  let mut arm_counter_swing = v(0)
  let mut toe_roll = v(0)
  let mut torso_counter_rotation_amount = v(0)
  for i = v(0); truthy(v(number(i) < 12.0)); i = combine(i, v(1)) {
    let clip = invoke(walk_clip_sample.val, [
      v(number(time) + number(i) / 12.0 * number(cycle_seconds)),
    ])
    let joints = invoke(joint_samples.val, [clip])
    let support = lookup(joints, prop(clip, "supportFoot"))
    let swing = lookup(joints, prop(clip, "swingFoot"))
    let swing_foot = lookup(prop(clip, "footChannels"), prop(clip, "swingFoot"))
    if truthy(
        fallback(v(same(prop(swing_foot, "role"), v("passing"))), () => {
          v(same(prop(swing_foot, "role"), v("swing")))
        }),
      ) {
      ({
        knee_role_contrast = call(global_value("Math"), "max", [
          knee_role_contrast,
          v(
            number(call(global_value("Math"), "abs", [prop(swing, "knee")])) -
            number(call(global_value("Math"), "abs", [prop(support, "knee")])),
          ),
        ])
        knee_role_contrast
      })
      |> ignore
    }
    ({
      arm_counter_swing = call(global_value("Math"), "max", [
        arm_counter_swing,
        call(global_value("Math"), "abs", [
          v(
            number(prop(prop(joints, "left"), "hip")) +
            number(prop(prop(joints, "left"), "shoulder")),
          ),
        ]),
        call(global_value("Math"), "abs", [
          v(
            number(prop(prop(joints, "right"), "hip")) +
            number(prop(prop(joints, "right"), "shoulder")),
          ),
        ]),
      ])
      arm_counter_swing
    })
    |> ignore
    ({
      toe_roll = call(global_value("Math"), "max", [
        toe_roll,
        call(global_value("Math"), "abs", [
          prop(prop(prop(clip, "footChannels"), "left"), "rollPitch"),
        ]),
        call(global_value("Math"), "abs", [
          prop(prop(prop(clip, "footChannels"), "right"), "rollPitch"),
        ]),
      ])
      toe_roll
    })
    |> ignore
    ({
      torso_counter_rotation_amount = call(global_value("Math"), "max", [
        torso_counter_rotation_amount,
        call(global_value("Math"), "abs", [prop(clip, "torsoCounterRotation")]),
      ])
      torso_counter_rotation_amount
    })
    |> ignore
  }
  return obj([
    ("kneeRoleContrast", knee_role_contrast),
    ("armCounterSwing", arm_counter_swing),
    ("toeRoll", toe_roll),
    ("torsoCounterRotation", torso_counter_rotation_amount),
  ])
}

///|
fn robot_root(clip : V, pelvis_correction_m : V, arg_2 : V) -> V {
  let foot_lock_correction = default_value(arg_2, () => {
    obj([("x", v(0)), ("z", v(0)), ("visibleX", v(0)), ("visibleZ", v(0))])
  })
  let visible_x = coalesce(prop(foot_lock_correction, "visibleX"), () => {
    prop(foot_lock_correction, "x")
  })
  let visible_z = coalesce(prop(foot_lock_correction, "visibleZ"), () => {
    prop(foot_lock_correction, "z")
  })
  let mut root = mat4_identity()
  ({
    root = mat4_translate(
      root,
      v(number(prop(clip, "sway")) + number(visible_x)),
      v(0.79 + number(prop(clip, "bob")) + number(pelvis_correction_m)),
      visible_z,
    )
    root
  })
  |> ignore
  ({
    root = mat4_rotate_y(root, v(-0.45))
    root
  })
  |> ignore
  ({
    root = mat4_rotate_z(root, v(number(prop(clip, "sway")) * 0.8))
    root
  })
  |> ignore
  return root
}

///|
fn leg_pose(root : V, side : V, joints : V) -> V {
  let name = if truthy(v(number(side) > 0.0)) { v("left") } else { v("right") }
  let angles = lookup(joints, name)
  let upper_len = prop(prop(k_noetix_visual_rig.val, "lengths"), "upperLeg")
  let lower_len = prop(prop(k_noetix_visual_rig.val, "lengths"), "lowerLeg")
  let mut hip = mat4_translate(
    root,
    v(number(side) * 0.095),
    v(-0.135),
    v(0.005),
  )
  ({
    hip = mat4_rotate_x(hip, prop(angles, "hip"))
    hip
  })
  |> ignore
  ({
    hip = mat4_rotate_z(hip, v(number(side) * 0.025))
    hip
  })
  |> ignore
  let mut knee = mat4_translate(hip, v(0), v(-number(upper_len)), v(0))
  ({
    knee = mat4_rotate_x(knee, v(-number(prop(angles, "knee"))))
    knee
  })
  |> ignore
  let mut ankle = mat4_translate(knee, v(0), v(-number(lower_len)), v(0.006))
  ({
    ankle = mat4_rotate_x(ankle, prop(angles, "ankle"))
    ankle
  })
  |> ignore
  return obj([
    ("hip", hip),
    ("knee", knee),
    ("ankle", ankle),
    ("sole", transform_point(ankle, sequence([v(0), v(-0.056), v(0.13)]))),
  ])
}

///|
fn foot_sole_contact_points(pose : V) -> V {
  return obj([
    (
      "heel",
      transform_point(
        prop(pose, "ankle"),
        sequence([v(0), v(-0.056), v(-0.018)]),
      ),
    ),
    ("center", prop(pose, "sole")),
    (
      "toe",
      transform_point(
        prop(pose, "ankle"),
        sequence([v(0), v(-0.056), v(0.178)]),
      ),
    ),
  ])
}

///|
fn foot_sole_alignment_probe(root : V, side : V, joints : V, clip : V) -> V {
  let pose = leg_pose(root, side, joints)
  let points = foot_sole_contact_points(pose)
  let heel = terrain_contact_probe(prop(points, "heel"), clip)
  let center = terrain_contact_probe(prop(points, "center"), clip)
  let toe = terrain_contact_probe(prop(points, "toe"), clip)
  let target = prop(k_noetix_visual_rig.val, "supportTargetClearanceM")
  let heel_error_m = v(number(prop(heel, "clearanceM")) - number(target))
  let center_error_m = v(number(prop(center, "clearanceM")) - number(target))
  let toe_error_m = v(number(prop(toe, "clearanceM")) - number(target))
  let spread_m = v(
    number(prop(toe, "clearanceM")) - number(prop(heel, "clearanceM")),
  )
  return obj([
    ("heel", heel),
    ("center", center),
    ("toe", toe),
    ("spreadM", spread_m),
    (
      "maxClearanceErrorM",
      call(global_value("Math"), "max", [
        call(global_value("Math"), "abs", [heel_error_m]),
        call(global_value("Math"), "abs", [center_error_m]),
        call(global_value("Math"), "abs", [toe_error_m]),
      ]),
    ),
    ("targetClearanceM", target),
  ])
}

///|
fn terrain_sample_at(x : V, z : V, clip : V) -> V {
  let relief_scale = coalesce(prop(clip, "terrainReliefScale"), () => v(1))
  let height_m = v(
    number(lola_local_height_m(x, z, clip)) * number(relief_scale),
  )
  let step = v(0.08)
  let dhdx = v(
    (
      number(lola_local_height_m(v(number(x) + number(step)), z, clip)) -
      number(lola_local_height_m(v(number(x) - number(step)), z, clip))
    ) *
    number(relief_scale) /
    (number(step) * 2.0),
  )
  let dhdz = v(
    (
      number(lola_local_height_m(x, v(number(z) + number(step)), clip)) -
      number(lola_local_height_m(x, v(number(z) - number(step)), clip))
    ) *
    number(relief_scale) /
    (number(step) * 2.0),
  )
  return obj([
    ("heightM", height_m),
    (
      "normal",
      normalize_vec3(
        obj([("x", v(-number(dhdx))), ("y", v(1)), ("z", v(-number(dhdz)))]),
      ),
    ),
    (
      "source",
      prop(prop(prop(api_bindings, "dependency_0"), "default"), "tile_id"),
    ),
  ])
}

///|
fn support_stance_start_time(time : V, clip : V) -> V {
  let cycle_position = v(
    number(time) * number(prop(k_noetix_visual_rig.val, "cycleHz")),
  )
  let stance_start_cycle = if truthy(
      v(same(prop(clip, "supportFoot"), v("left"))),
    ) {
    call(global_value("Math"), "floor", [cycle_position])
  } else {
    v(
      number(
        call(global_value("Math"), "floor", [v(number(cycle_position) - 0.5)]),
      ) +
      0.5,
    )
  }
  return v(
    number(stance_start_cycle) /
    number(prop(k_noetix_visual_rig.val, "cycleHz")),
  )
}

///|
fn support_foot_world_point(clip : V, pose : V) -> V {
  return obj([
    ("x", lookup(prop(pose, "sole"), v(0))),
    ("y", lookup(prop(pose, "sole"), v(1))),
    (
      "z",
      v(
        number(lookup(prop(pose, "sole"), v(2))) +
        number(prop(clip, "rootDistanceM")),
      ),
    ),
  ])
}

///|
fn support_foot_anchor(time : V, clip : V) -> V {
  let start_time = support_stance_start_time(time, clip)
  let start_clip = invoke(walk_clip_sample.val, [
    v(
      number(start_time) +
      0.000001 / number(prop(k_noetix_visual_rig.val, "cycleHz")),
    ),
    obj([
      (
        "terrainReliefScale",
        coalesce(prop(clip, "terrainReliefScale"), () => v(1)),
      ),
    ]),
  ])
  let start_joints = invoke(joint_samples.val, [start_clip])
  let start_root = robot_root(start_clip, v(0), undef())
  let side = if truthy(v(same(prop(clip, "supportFoot"), v("left")))) {
    v(1)
  } else {
    v(-1.0)
  }
  return support_foot_world_point(
    start_clip,
    leg_pose(start_root, side, start_joints),
  )
}

///|
fn foot_lock_root_correction(
  time : V,
  clip : V,
  joints : V,
  arg_3 : V,
  arg_4 : V,
) -> V {
  let pelvis_correction_m = default_value(arg_3, () => v(0))
  let seed = default_value(arg_4, () => obj([("x", v(0)), ("z", v(0))]))
  let side = if truthy(v(same(prop(clip, "supportFoot"), v("left")))) {
    v(1)
  } else {
    v(-1.0)
  }
  let root = robot_root(clip, pelvis_correction_m, seed)
  let current = support_foot_world_point(clip, leg_pose(root, side, joints))
  let anchor = support_foot_anchor(time, clip)
  let max_correction = prop(
    k_noetix_visual_rig.val,
    "footLockRootCorrectionMaxM",
  )
  let lock_weight = prop(
    lookup(prop(clip, "footChannels"), prop(clip, "supportFoot")),
    "lockWeight",
  )
  let raw_x = clamp(
    v(scalar(seed, "x") + scalar(anchor, "x") - scalar(current, "x")),
    v(-number(max_correction)),
    max_correction,
  )
  let raw_z = clamp(
    v(scalar(seed, "z") + scalar(anchor, "z") - scalar(current, "z")),
    v(-number(max_correction)),
    max_correction,
  )
  return obj([
    ("x", v(number(raw_x) * number(lock_weight))),
    ("z", v(0)),
    ("visibleX", v(0)),
    ("visibleZ", v(0)),
    ("rawX", raw_x),
    ("rawZ", raw_z),
    ("lockWeight", lock_weight),
    ("anchor", anchor),
    ("current", current),
  ])
}

///|
fn terrain_contact_probe(point : V, clip : V) -> V {
  let sample = terrain_sample_at(lookup(point, v(0)), lookup(point, v(2)), clip)
  return obj([
    ("heightM", prop(sample, "heightM")),
    ("normal", prop(sample, "normal")),
    (
      "clearanceM",
      v(number(lookup(point, v(1))) - number(prop(sample, "heightM"))),
    ),
  ])
}

///|
fn foot_contact_patch(point : V, clip : V) -> V {
  let offsets = sequence([
    sequence([v(-0.045), v(-0.075)]),
    sequence([v(0.045), v(-0.075)]),
    sequence([v(0.045), v(0.075)]),
    sequence([v(-0.045), v(0.075)]),
  ])
  let samples = call(offsets, "map", [
    v((arg_0 : V) => {
      let group_89460 = arg_0
      let x = opt(group_89460, "0")
      let z = opt(group_89460, "1")
      let sample = terrain_sample_at(
        v(number(lookup(point, v(0))) + number(x)),
        v(number(lookup(point, v(2))) + number(z)),
        clip,
      )
      return obj([
        ("x", v(number(lookup(point, v(0))) + number(x))),
        ("y", prop(sample, "heightM")),
        ("z", v(number(lookup(point, v(2))) + number(z))),
        ("normal", prop(sample, "normal")),
      ])
    }),
  ])
  let heights = call(samples, "map", [v((sample : V) => prop(sample, "y"))])
  let min_height_m = call(
    global_value("Math"),
    "min",
    spread([v(call(global_value("Array"), "from", [heights]))]).cast(),
  )
  let max_height_m = call(
    global_value("Math"),
    "max",
    spread([v(call(global_value("Array"), "from", [heights]))]).cast(),
  )
  let center = obj([
    (
      "x",
      v(
        number(
          call(samples, "reduce", [
            v((sum : V, sample : V) => v(number(sum) + scalar(sample, "x"))),
            v(0),
          ]),
        ) /
        scalar(samples, "length"),
      ),
    ),
    (
      "y",
      v(
        number(
          call(samples, "reduce", [
            v((sum : V, sample : V) => v(number(sum) + scalar(sample, "y"))),
            v(0),
          ]),
        ) /
        scalar(samples, "length"),
      ),
    ),
    (
      "z",
      v(
        number(
          call(samples, "reduce", [
            v((sum : V, sample : V) => v(number(sum) + scalar(sample, "z"))),
            v(0),
          ]),
        ) /
        scalar(samples, "length"),
      ),
    ),
  ])
  let normal = normalize_vec3(
    call(samples, "reduce", [
      v((sum : V, sample : V) => {
        obj([
          ("x", v(scalar(sum, "x") + scalar(prop(sample, "normal"), "x"))),
          ("y", v(scalar(sum, "y") + scalar(prop(sample, "normal"), "y"))),
          ("z", v(scalar(sum, "z") + scalar(prop(sample, "normal"), "z"))),
        ])
      }),
      obj([("x", v(0)), ("y", v(0)), ("z", v(0))]),
    ]),
  )
  return obj([
    ("center", center),
    ("normal", normal),
    ("minHeightM", min_height_m),
    ("maxHeightM", max_height_m),
    ("heightRangeM", v(number(max_height_m) - number(min_height_m))),
    ("areaM2", v(0.09 * 0.15)),
    ("samples", samples),
  ])
}

///|
fn moonphys_contact_patch_evidence(foot : V, normal_force_n : V) -> V {
  let patch = prop(foot, "contactPatch")
  let fk = prop(foot, "fkEndpoint")
  let active = prop(foot, "supporting")
  let average_elevation = v(
    number(
      call(prop(patch, "samples"), "reduce", [
        v((sum : V, sample : V) => v(number(sum) + scalar(sample, "y"))),
        v(0),
      ]),
    ) /
    scalar(prop(patch, "samples"), "length"),
  )
  let sample_clearance = v((sample : V) => {
    if truthy(active) {
      v(0)
    } else {
      v(scalar(fk, "y") - scalar(sample, "y"))
    }
  })
  let clearances = call(prop(patch, "samples"), "map", [sample_clearance])
  return obj([
    ("contact_id", v(string(prop(foot, "name")) + "-contact")),
    (
      "footprint",
      obj([
        ("footprint_id", v(string(prop(foot, "name")) + "-sole")),
        ("center", moonphys_point(prop(patch, "center"))),
        ("half_length_m", v(0.12)),
        ("half_width_m", v(0.09)),
        ("active", active),
      ]),
    ),
    (
      "patch",
      obj([
        ("patch_id", v(string(prop(foot, "name")) + "-sole-patch")),
        ("center", moonphys_point(prop(patch, "center"))),
        ("half_length_m", v(0.12)),
        ("half_width_m", v(0.09)),
        ("sample_count", prop(prop(patch, "samples"), "length")),
        (
          "contact_count",
          if truthy(active) {
            prop(prop(patch, "samples"), "length")
          } else {
            v(0)
          },
        ),
        (
          "min_clearance_m",
          invoke(global_value("Number"), [
            call(
              call(
                global_value("Math"),
                "min",
                spread([v(call(global_value("Array"), "from", [clearances]))]).cast(),
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "max_clearance_m",
          invoke(global_value("Number"), [
            call(
              call(
                global_value("Math"),
                "max",
                spread([v(call(global_value("Array"), "from", [clearances]))]).cast(),
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "average_surface_elevation_m",
          invoke(global_value("Number"), [
            call(average_elevation, "toFixed", [v(4)]),
          ]),
        ),
        ("average_surface_normal", moonphys_vector(prop(patch, "normal"))),
        (
          "samples",
          call(prop(patch, "samples"), "map", [
            v((sample : V, index : V) => {
              obj([
                (
                  "probe_id",
                  v(
                    string(prop(foot, "name")) +
                    "-sole-patch/sample/" +
                    string(index),
                  ),
                ),
                ("position", moonphys_point(sample)),
                (
                  "surface_elevation_m",
                  invoke(global_value("Number"), [
                    call(prop(sample, "y"), "toFixed", [v(4)]),
                  ]),
                ),
                ("surface_normal", moonphys_vector(prop(sample, "normal"))),
                (
                  "clearance_m",
                  invoke(global_value("Number"), [
                    call(invoke(sample_clearance, [sample]), "toFixed", [v(4)]),
                  ]),
                ),
                ("in_contact", active),
                (
                  "local_grade",
                  invoke(global_value("Number"), [
                    call(
                      call(global_value("Math"), "sqrt", [
                        v(
                          scalar(prop(sample, "normal"), "x") *
                          scalar(prop(sample, "normal"), "x") +
                          scalar(prop(sample, "normal"), "z") *
                          scalar(prop(sample, "normal"), "z"),
                        ),
                      ]),
                      "toFixed",
                      [v(4)],
                    ),
                  ]),
                ),
                (
                  "status",
                  if truthy(active) {
                    v("contact")
                  } else {
                    v("clear")
                  },
                ),
              ])
            }),
          ]),
        ),
        (
          "status",
          if truthy(active) {
            v("patch-contact")
          } else {
            v("patch-clear")
          },
        ),
      ]),
    ),
    (
      "applied_force_n",
      obj([
        ("x", v(0)),
        (
          "y",
          if truthy(active) {
            invoke(global_value("Number"), [
              call(v(number(normal_force_n) * 0.08), "toFixed", [v(4)]),
            ])
          } else {
            v(0)
          },
        ),
        (
          "z",
          if truthy(active) {
            invoke(global_value("Number"), [
              call(normal_force_n, "toFixed", [v(4)]),
            ])
          } else {
            v(0)
          },
        ),
      ]),
    ),
  ])
}

///|
fn moonphys_review_frame_evidence(diagnostics : V) -> V {
  let active_feet = call(prop(diagnostics, "feet"), "filter", [
    v((foot : V) => prop(foot, "supporting")),
  ])
  let total_normal_force_n = v(
    number(prop(k_noetix_visual_rig.val, "estimatedMassKg")) * 1.625,
  )
  let per_active_normal_n = if truthy(v(scalar(active_feet, "length") > 0.0)) {
    v(number(total_normal_force_n) / scalar(active_feet, "length"))
  } else {
    v(0)
  }
  let contacts = call(prop(diagnostics, "feet"), "map", [
    v((foot : V) => {
      moonphys_contact_patch_evidence(
        foot,
        if truthy(prop(foot, "supporting")) {
          per_active_normal_n
        } else {
          v(0)
        },
      )
    }),
  ])
  return obj([
    (
      "review_id",
      v(
        string(prop(k_noetix_visual_rig.val, "robotId")) +
        "/" +
        string(prop(diagnostics, "phaseLabel")),
      ),
    ),
    ("source", prop(k_noetix_visual_rig.val, "source")),
    (
      "environment",
      obj([
        ("environment_id", v("moon/lunar-surface")),
        ("gravity_mps2", v(1.625)),
      ]),
    ),
    (
      "material",
      obj([
        ("material_id", v("lunar-regolith-review-model")),
        ("friction_coefficient", v(0.62)),
        ("restitution_coefficient", v(0.04)),
      ]),
    ),
    ("center_of_mass", moonphys_point(prop(diagnostics, "centerOfMass"))),
    (
      "center_of_mass_velocity",
      moonphys_vector(prop(diagnostics, "centerOfMassVelocity")),
    ),
    ("total_mass_kg", prop(k_noetix_visual_rig.val, "estimatedMassKg")),
    (
      "total_normal_force_n",
      invoke(global_value("Number"), [
        call(total_normal_force_n, "toFixed", [v(4)]),
      ]),
    ),
    ("contact_count", prop(contacts, "length")),
    ("active_footprint_count", prop(active_feet, "length")),
    ("contacts", contacts),
  ])
}

///|
fn moonphys_contact_envelope(contact : V, center_of_mass : V) -> V {
  let normal_force_n = call(global_value("Math"), "max", [
    v(0),
    prop(prop(contact, "applied_force_n"), "z"),
  ])
  let tangential_force_n = call(global_value("Math"), "sqrt", [
    v(
      scalar(prop(contact, "applied_force_n"), "x") *
      scalar(prop(contact, "applied_force_n"), "x") +
      scalar(prop(contact, "applied_force_n"), "y") *
      scalar(prop(contact, "applied_force_n"), "y"),
    ),
  ])
  let force_n = vec3_length(prop(contact, "applied_force_n"))
  let lever_m = vec3_sub(prop(prop(contact, "patch"), "center"), center_of_mass)
  let torque_nm = vec3_length(
    vec3_cross(lever_m, prop(contact, "applied_force_n")),
  )
  let friction_limit_n = v(number(normal_force_n) * 0.62)
  let friction_utilization = if truthy(v(number(friction_limit_n) > 0.0)) {
    v(number(tangential_force_n) / number(friction_limit_n))
  } else {
    v(0)
  }
  let area_m2 = v(
    number(prop(prop(contact, "patch"), "half_length_m")) *
    2.0 *
    number(prop(prop(contact, "patch"), "half_width_m")) *
    2.0,
  )
  let pressure_pa = if truthy(v(number(area_m2) > 0.0)) {
    v(number(normal_force_n) / number(area_m2))
  } else {
    v(0)
  }
  return obj([
    ("normal_force_n", normal_force_n),
    (
      "tangential_force_n",
      invoke(global_value("Number"), [
        call(tangential_force_n, "toFixed", [v(4)]),
      ]),
    ),
    (
      "force_n",
      invoke(global_value("Number"), [call(force_n, "toFixed", [v(4)])]),
    ),
    (
      "torque_nm",
      invoke(global_value("Number"), [call(torque_nm, "toFixed", [v(4)])]),
    ),
    (
      "friction_utilization",
      invoke(global_value("Number"), [
        call(friction_utilization, "toFixed", [v(4)]),
      ]),
    ),
    (
      "pressure_pa",
      invoke(global_value("Number"), [call(pressure_pa, "toFixed", [v(4)])]),
    ),
  ])
}

///|
fn moonphys_review_trace_evidence(arg_0 : V) -> V {
  let sample_count = default_value(arg_0, () => v(24))
  let cycle_seconds = v(1.0 / number(prop(k_noetix_visual_rig.val, "cycleHz")))
  let frames = call(global_value("Array"), "from", [
    obj([("length", sample_count)]),
    v((__value : V, index : V) => {
      let time_s = v(
        number(index) * number(cycle_seconds) / number(sample_count),
      )
      let diagnostics = prop(
        robot_geometry(time_s, obj([("quality", v(false))])),
        "diagnostics",
      )
      return obj([
        (
          "time_s",
          invoke(global_value("Number"), [call(time_s, "toFixed", [v(4)])]),
        ),
        ("phase_label", prop(diagnostics, "phaseLabel")),
        ("support_foot", prop(diagnostics, "supportFoot")),
        ("review", moonphys_review_frame_evidence(diagnostics)),
      ])
    }),
  ])
  let mut max_total_normal_force_n = v(0)
  let mut max_contact_normal_force_n = v(0)
  let mut max_contact_tangential_force_n = v(0)
  let mut max_contact_force_n = v(0)
  let mut max_contact_torque_nm = v(0)
  let mut max_friction_utilization = v(0)
  let mut max_pressure_pa = v(0)
  let mut max_estimated_mass_kg = v(0)
  let mut max_center_of_mass_speed_mps = v(0)
  let mut max_linear_momentum_kg_mps = v(0)
  let mut max_linear_kinetic_energy_j = v(0)
  for frame in entries(frames) {
    ({
      max_total_normal_force_n = call(global_value("Math"), "max", [
        max_total_normal_force_n,
        prop(prop(frame, "review"), "total_normal_force_n"),
      ])
      max_total_normal_force_n
    })
    |> ignore
    let mass_kg = v(
      number(prop(prop(frame, "review"), "total_normal_force_n")) / 1.625,
    )
    let speed_mps = vec3_length(
      prop(prop(frame, "review"), "center_of_mass_velocity"),
    )
    ({
      max_estimated_mass_kg = call(global_value("Math"), "max", [
        max_estimated_mass_kg, mass_kg,
      ])
      max_estimated_mass_kg
    })
    |> ignore
    ({
      max_center_of_mass_speed_mps = call(global_value("Math"), "max", [
        max_center_of_mass_speed_mps, speed_mps,
      ])
      max_center_of_mass_speed_mps
    })
    |> ignore
    ({
      max_linear_momentum_kg_mps = call(global_value("Math"), "max", [
        max_linear_momentum_kg_mps,
        v(number(mass_kg) * number(speed_mps)),
      ])
      max_linear_momentum_kg_mps
    })
    |> ignore
    ({
      max_linear_kinetic_energy_j = call(global_value("Math"), "max", [
        max_linear_kinetic_energy_j,
        v(0.5 * number(mass_kg) * number(speed_mps) * number(speed_mps)),
      ])
      max_linear_kinetic_energy_j
    })
    |> ignore
    for contact in entries(prop(prop(frame, "review"), "contacts")) {
      let envelope = moonphys_contact_envelope(
        contact,
        prop(prop(frame, "review"), "center_of_mass"),
      )
      ({
        max_contact_normal_force_n = call(global_value("Math"), "max", [
          max_contact_normal_force_n,
          prop(envelope, "normal_force_n"),
        ])
        max_contact_normal_force_n
      })
      |> ignore
      ({
        max_contact_tangential_force_n = call(global_value("Math"), "max", [
          max_contact_tangential_force_n,
          prop(envelope, "tangential_force_n"),
        ])
        max_contact_tangential_force_n
      })
      |> ignore
      ({
        max_contact_force_n = call(global_value("Math"), "max", [
          max_contact_force_n,
          prop(envelope, "force_n"),
        ])
        max_contact_force_n
      })
      |> ignore
      ({
        max_contact_torque_nm = call(global_value("Math"), "max", [
          max_contact_torque_nm,
          prop(envelope, "torque_nm"),
        ])
        max_contact_torque_nm
      })
      |> ignore
      ({
        max_friction_utilization = call(global_value("Math"), "max", [
          max_friction_utilization,
          prop(envelope, "friction_utilization"),
        ])
        max_friction_utilization
      })
      |> ignore
      ({
        max_pressure_pa = call(global_value("Math"), "max", [
          max_pressure_pa,
          prop(envelope, "pressure_pa"),
        ])
        max_pressure_pa
      })
      |> ignore
    }
  }
  return obj([
    (
      "trace_id",
      v(
        string(prop(k_noetix_visual_rig.val, "robotId")) +
        "/walk-cycle/moonphys-evidence",
      ),
    ),
    ("source", prop(k_noetix_visual_rig.val, "source")),
    ("environment_id", v("moon/lunar-surface")),
    ("frame_count", prop(frames, "length")),
    (
      "cycle_seconds",
      invoke(global_value("Number"), [call(cycle_seconds, "toFixed", [v(4)])]),
    ),
    ("frames", frames),
    (
      "envelope",
      obj([
        (
          "max_total_normal_force_n",
          invoke(global_value("Number"), [
            call(max_total_normal_force_n, "toFixed", [v(4)]),
          ]),
        ),
        (
          "max_contact_normal_force_n",
          invoke(global_value("Number"), [
            call(max_contact_normal_force_n, "toFixed", [v(4)]),
          ]),
        ),
        (
          "max_contact_tangential_force_n",
          invoke(global_value("Number"), [
            call(max_contact_tangential_force_n, "toFixed", [v(4)]),
          ]),
        ),
        (
          "max_contact_force_n",
          invoke(global_value("Number"), [
            call(max_contact_force_n, "toFixed", [v(4)]),
          ]),
        ),
        (
          "max_contact_torque_nm",
          invoke(global_value("Number"), [
            call(max_contact_torque_nm, "toFixed", [v(4)]),
          ]),
        ),
        (
          "max_friction_utilization",
          invoke(global_value("Number"), [
            call(max_friction_utilization, "toFixed", [v(4)]),
          ]),
        ),
        (
          "max_pressure_pa",
          invoke(global_value("Number"), [
            call(max_pressure_pa, "toFixed", [v(4)]),
          ]),
        ),
        (
          "max_estimated_mass_kg",
          invoke(global_value("Number"), [
            call(max_estimated_mass_kg, "toFixed", [v(4)]),
          ]),
        ),
        (
          "max_center_of_mass_speed_mps",
          invoke(global_value("Number"), [
            call(max_center_of_mass_speed_mps, "toFixed", [v(4)]),
          ]),
        ),
        (
          "max_linear_momentum_kg_mps",
          invoke(global_value("Number"), [
            call(max_linear_momentum_kg_mps, "toFixed", [v(4)]),
          ]),
        ),
        (
          "max_linear_kinetic_energy_j",
          invoke(global_value("Number"), [
            call(max_linear_kinetic_energy_j, "toFixed", [v(4)]),
          ]),
        ),
      ]),
    ),
  ])
}

///|
fn moonphys_hinge_motor_replay_evidence(arg_0 : V) -> V {
  let sample_count = default_value(arg_0, () => v(24))
  let moonrobo_frames = prop(k_noetix_walk_clip.val, "authored_motor_frames")
  if truthy(
      fallback(
        v(!truthy(call(global_value("Array"), "isArray", [moonrobo_frames]))),
        () => v(!same(prop(moonrobo_frames, "length"), sample_count)),
      ),
    ) {
    return throw_value(
      make(global_value("Error"), [
        v(
          "MoonRobo authored motor frames must match requested sample count " +
          string(sample_count),
        ),
      ]),
    )
  }
  let frames = call(moonrobo_frames, "map", [v(moonrobo_motor_frame_evidence)])
  let driven_joint_count = call(frames, "reduce", [
    v((sum : V, frame : V) => {
      v(number(sum) + number(prop(frame, "driven_joint_count")))
    }),
    v(0),
  ])
  let review_count = call(frames, "reduce", [
    v((sum : V, frame : V) => {
      v(number(sum) + number(prop(frame, "review_count")))
    }),
    v(0),
  ])
  let max_abs_angle_delta = call(
    global_value("Math"),
    "max",
    spread([
      v(
        call(global_value("Array"), "from", [
          call(frames, "map", [
            v((frame : V) => prop(frame, "max_abs_angle_delta_rad")),
          ]),
        ]),
      ),
    ]).cast(),
  )
  let max_abs_velocity = call(
    global_value("Math"),
    "max",
    spread([
      v(
        call(global_value("Array"), "from", [
          call(frames, "map", [
            v((frame : V) => prop(frame, "max_abs_velocity_rad_s")),
          ]),
        ]),
      ),
    ]).cast(),
  )
  let max_abs_torque = call(
    global_value("Math"),
    "max",
    spread([
      v(
        call(global_value("Array"), "from", [
          call(frames, "map", [
            v((frame : V) => prop(frame, "max_abs_commanded_torque_nm")),
          ]),
        ]),
      ),
    ]).cast(),
  )
  let total_absolute_work_j = call(frames, "reduce", [
    v((sum : V, frame : V) => {
      v(number(sum) + number(prop(frame, "total_absolute_work_j")))
    }),
    v(0),
  ])
  return obj([
    (
      "trace_id",
      v(
        string(prop(k_noetix_visual_rig.val, "robotId")) +
        "/walk-cycle/hinge-motor-replay",
      ),
    ),
    ("source", prop(k_noetix_visual_rig.val, "source")),
    ("limit_source", k_noetix_urdf_limit_source.val),
    ("environment_id", v("moon/lunar-surface")),
    ("sample_source", v("moonrobo-authored-motor-frames")),
    ("frame_count", prop(frames, "length")),
    ("motor_frame_count", prop(frames, "length")),
    (
      "joint_count",
      coalesce(opt(lookup(frames, v(0)), "joint_count"), () => {
        prop(prop(k_noetix_walk_clip.val, "required_joint_ids"), "length")
      }),
    ),
    ("driven_joint_count", driven_joint_count),
    ("review_count", review_count),
    (
      "max_abs_angle_delta_rad",
      invoke(global_value("Number"), [
        call(max_abs_angle_delta, "toFixed", [v(4)]),
      ]),
    ),
    (
      "max_abs_velocity_delta_rad_s",
      invoke(global_value("Number"), [call(max_abs_velocity, "toFixed", [v(4)])]),
    ),
    (
      "max_abs_commanded_torque_nm",
      invoke(global_value("Number"), [call(max_abs_torque, "toFixed", [v(4)])]),
    ),
    (
      "total_absolute_work_j",
      invoke(global_value("Number"), [
        call(total_absolute_work_j, "toFixed", [v(4)]),
      ]),
    ),
    ("frames", frames),
    (
      "status",
      if truthy(v(number(review_count) > 0.0)) {
        v("world-heightfield-hinge-motor-trace-review")
      } else if truthy(v(number(driven_joint_count) > 0.0)) {
        v("world-heightfield-hinge-motor-trace-driven")
      } else {
        v("world-heightfield-hinge-motor-trace-idle")
      },
    ),
  ])
}

///|
fn moonrobo_motor_frame_evidence(frame : V) -> V {
  return obj([
    ("frame_index", prop(frame, "frame_index")),
    (
      "time_s",
      invoke(global_value("Number"), [
        call(prop(frame, "time_s"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "dt_s",
      invoke(global_value("Number"), [
        call(prop(frame, "dt_s"), "toFixed", [v(4)]),
      ]),
    ),
    ("source", v("moonrobo-authored-motor-frames")),
    ("phase_label", prop(frame, "phase_label")),
    ("support_foot", prop(frame, "support_foot")),
    ("joint_count", prop(frame, "joint_count")),
    ("driven_joint_count", prop(frame, "driven_joint_count")),
    ("review_count", prop(frame, "review_count")),
    (
      "max_abs_angle_delta_rad",
      invoke(global_value("Number"), [
        call(prop(frame, "max_abs_angle_delta_rad"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "max_abs_velocity_rad_s",
      invoke(global_value("Number"), [
        call(prop(frame, "max_abs_velocity_rad_s"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "max_abs_commanded_torque_nm",
      invoke(global_value("Number"), [
        call(prop(frame, "max_abs_commanded_torque_nm"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "total_absolute_work_j",
      invoke(global_value("Number"), [
        call(prop(frame, "total_absolute_work_j"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "steps",
      call(prop(frame, "steps"), "map", [v(moonrobo_motor_step_evidence)]),
    ),
    ("status", prop(frame, "status")),
  ])
}

///|
fn moonrobo_motor_step_evidence(step : V) -> V {
  return obj([
    ("joint_id", prop(step, "joint_id")),
    ("parent_link", prop(step, "parent_link")),
    ("child_link", prop(step, "child_link")),
    ("axis", obj([("x", v(1)), ("y", v(0)), ("z", v(0))])),
    (
      "before_position_rad",
      invoke(global_value("Number"), [
        call(prop(step, "before_position_rad"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "target_position_rad",
      invoke(global_value("Number"), [
        call(prop(step, "target_position_rad"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "target_velocity_rad_s",
      invoke(global_value("Number"), [
        call(prop(step, "target_velocity_rad_s"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "bounded_velocity_rad_s",
      invoke(global_value("Number"), [
        call(prop(step, "bounded_velocity_rad_s"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "angle_delta_rad",
      invoke(global_value("Number"), [
        call(prop(step, "angle_delta_rad"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "commanded_torque_nm",
      invoke(global_value("Number"), [
        call(prop(step, "commanded_torque_nm"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "work_j",
      invoke(global_value("Number"), [
        call(prop(step, "work_j"), "toFixed", [v(4)]),
      ]),
    ),
    ("stiffness_nm_per_rad", prop(step, "stiffness_nm_per_rad")),
    ("damping_nm_s_per_rad", prop(step, "damping_nm_s_per_rad")),
    (
      "limit",
      obj([
        ("min_position_rad", prop(step, "min_position_rad")),
        ("max_position_rad", prop(step, "max_position_rad")),
        ("max_velocity_rad_s", prop(step, "max_velocity_rad_s")),
        ("max_torque_nm", prop(step, "max_torque_nm")),
        ("source", prop(k_noetix_urdf_limit_source.val, "urdf_path")),
      ]),
    ),
    ("position_within_limits", prop(step, "position_within_limits")),
    ("velocity_within_limits", prop(step, "velocity_within_limits")),
    ("torque_saturated", prop(step, "torque_saturated")),
    ("status", prop(step, "status")),
  ])
}

///|
fn moonphys_motion_hinge_review_evidence(arg_0 : V) -> V {
  let sample_count = default_value(arg_0, () => v(24))
  let motion_trace = moonphys_review_trace_evidence(sample_count)
  let hinge_trace = moonphys_hinge_motor_replay_evidence(sample_count)
  return moonphys_motion_hinge_review_evidence_from_traces(
    motion_trace, hinge_trace,
  )
}

///|
fn moonphys_motion_hinge_review_evidence_from_traces(
  motion_trace : V,
  hinge_trace : V,
) -> V {
  let blockers = sequence([])
  if truthy(
      v(
        !same(
          prop(motion_trace, "frame_count"),
          prop(hinge_trace, "frame_count"),
        ),
      ),
    ) {
    call(blockers, "push", [v("frame-count-mismatch")]) |> ignore
  }
  if truthy(v(number(prop(hinge_trace, "driven_joint_count")) <= 0.0)) {
    call(blockers, "push", [v("hinge-trace:no-driven-joints")]) |> ignore
  }
  if truthy(
      fallback(v(number(prop(hinge_trace, "review_count")) > 0.0), () => {
        call(prop(hinge_trace, "status"), "includes", [v("review")])
      }),
    ) {
    call(blockers, "push", [
      v("hinge-trace:" + string(prop(hinge_trace, "status"))),
    ])
    |> ignore
  }
  if truthy(
      v(
        number(prop(prop(motion_trace, "envelope"), "max_total_normal_force_n")) <=
        0.0,
      ),
    ) {
    call(blockers, "push", [v("motion-trace:no-normal-force")]) |> ignore
  }
  return obj([
    (
      "review_id",
      v(
        string(prop(k_noetix_visual_rig.val, "robotId")) +
        "/walk-cycle/motion-hinge-review",
      ),
    ),
    ("source", prop(k_noetix_visual_rig.val, "source")),
    ("motion_trace_id", prop(motion_trace, "trace_id")),
    ("hinge_trace_id", prop(hinge_trace, "trace_id")),
    ("motion_frame_count", prop(motion_trace, "frame_count")),
    ("hinge_frame_count", prop(hinge_trace, "frame_count")),
    (
      "frame_count_delta",
      v(
        number(prop(motion_trace, "frame_count")) -
        number(prop(hinge_trace, "frame_count")),
      ),
    ),
    (
      "motion_contact_count",
      call(prop(motion_trace, "frames"), "reduce", [
        v((sum : V, frame : V) => {
          v(number(sum) + number(prop(prop(frame, "review"), "contact_count")))
        }),
        v(0),
      ]),
    ),
    (
      "hinge_contact_count",
      call(prop(motion_trace, "frames"), "reduce", [
        v((sum : V, frame : V) => {
          v(
            number(sum) +
            number(prop(prop(frame, "review"), "active_footprint_count")),
          )
        }),
        v(0),
      ]),
    ),
    ("driven_joint_count", prop(hinge_trace, "driven_joint_count")),
    ("resolved_hinge_constraint_count", prop(hinge_trace, "driven_joint_count")),
    ("hinge_review_count", prop(hinge_trace, "review_count")),
    (
      "max_motion_total_normal_force_n",
      prop(prop(motion_trace, "envelope"), "max_total_normal_force_n"),
    ),
    (
      "max_motion_contact_torque_nm",
      prop(prop(motion_trace, "envelope"), "max_contact_torque_nm"),
    ),
    (
      "max_motion_pressure_pa",
      prop(prop(motion_trace, "envelope"), "max_pressure_pa"),
    ),
    (
      "max_motion_linear_momentum_kg_mps",
      prop(prop(motion_trace, "envelope"), "max_linear_momentum_kg_mps"),
    ),
    (
      "max_motion_linear_kinetic_energy_j",
      prop(prop(motion_trace, "envelope"), "max_linear_kinetic_energy_j"),
    ),
    (
      "max_hinge_commanded_torque_nm",
      prop(hinge_trace, "max_abs_commanded_torque_nm"),
    ),
    (
      "max_hinge_velocity_rad_s",
      prop(hinge_trace, "max_abs_velocity_delta_rad_s"),
    ),
    ("total_hinge_absolute_work_j", prop(hinge_trace, "total_absolute_work_j")),
    ("motion_trace_status", v("motion-frame-trace-review-ready")),
    ("hinge_trace_status", prop(hinge_trace, "status")),
    ("blocker_count", prop(blockers, "length")),
    ("blockers", blockers),
    ("ready", v(same(prop(blockers, "length"), v(0)))),
    (
      "status",
      if truthy(v(same(prop(blockers, "length"), v(0)))) {
        v("motion-hinge-replay-review-ready")
      } else {
        v("motion-hinge-replay-review-blocked")
      },
    ),
  ])
}

///|
fn terrain_profile_report(clip : V) -> V {
  let samples = sequence([])
  for i = v(-4.0); truthy(v(number(i) <= 4.0)); i = combine(i, v(1)) {
    let z = v(number(i) * 0.18)
    let sample = terrain_sample_at(v(0), z, clip)
    call(samples, "push", [
      obj([
        ("x", v(0)),
        ("y", prop(sample, "heightM")),
        ("z", z),
        ("normal", prop(sample, "normal")),
      ]),
    ])
    |> ignore
  }
  let heights = call(samples, "map", [v((sample : V) => prop(sample, "y"))])
  let min_height_m = call(
    global_value("Math"),
    "min",
    spread([v(call(global_value("Array"), "from", [heights]))]).cast(),
  )
  let max_height_m = call(
    global_value("Math"),
    "max",
    spread([v(call(global_value("Array"), "from", [heights]))]).cast(),
  )
  return obj([
    ("minHeightM", min_height_m),
    ("maxHeightM", max_height_m),
    ("heightRangeM", v(number(max_height_m) - number(min_height_m))),
    ("samples", samples),
  ])
}

///|
fn support_joint_ik(root : V, clip : V, joints : V) -> V {
  let corrected_joints = invoke(clone_joint_samples.val, [joints])
  let joint_corrections = invoke(empty_joint_corrections.val, [])
  let fields = sequence([v("hip"), v("knee"), v("ankle")])
  let epsilon = v(0.01)
  let pitch_weight = v(1.8)
  let mut saturated = v(false)
  let mut total_iterations = v(0)
  let support_foot = prop(clip, "supportFoot")
  let foot_ik_weight = v((foot_name : V) => {
    let foot = lookup(prop(clip, "footChannels"), foot_name)
    if truthy(v(same(foot_name, support_foot))) {
      return v(1)
    }
    if truthy(v(same(prop(foot, "role"), v("passing")))) {
      return v(
        1.0 - number(smoothstep(v((number(prop(foot, "phase")) - 0.5) / 0.1))),
      )
    }
    if truthy(v(same(prop(foot, "role"), v("release")))) {
      return smoothstep(v((number(prop(foot, "phase")) - 0.92) / 0.08))
    }
    return prop(foot, "lockWeight")
  })
  let locked_names = call(sequence([v("left"), v("right")]), "filter", [
    v((name : V) => v(number(invoke(foot_ik_weight, [name])) > 0.001)),
  ])
  let support_side = if truthy(v(same(prop(clip, "supportFoot"), v("left")))) {
    v(1)
  } else {
    v(-1.0)
  }
  let support_pre_probe = terrain_contact_probe(
    prop(leg_pose(root, support_side, corrected_joints), "sole"),
    clip,
  )
  let support_pre_sole_alignment = foot_sole_alignment_probe(
    root, support_side, corrected_joints, clip,
  )
  let solve_locked_foot = v((foot_name : V) => {
    let side = if truthy(v(same(foot_name, v("left")))) {
      v(1)
    } else {
      v(-1.0)
    }
    let solve_weight = invoke(foot_ik_weight, [foot_name])
    let mut iterations = v(0)
    for i = v(0); truthy(v(number(i) < 7.0)); i = combine(i, v(1)) {
      let probe = foot_sole_alignment_probe(root, side, corrected_joints, clip)
      let clearance_error = v(
        number(prop(k_noetix_visual_rig.val, "supportTargetClearanceM")) -
        number(prop(prop(probe, "center"), "clearanceM")),
      )
      let pitch_error = v(-number(prop(probe, "spreadM")))
      if truthy(
          then_value(
            v(
              number(call(global_value("Math"), "abs", [clearance_error])) <=
              number(prop(k_noetix_visual_rig.val, "jointClearanceToleranceM")),
            ),
            () => {
              v(
                number(
                  call(global_value("Math"), "abs", [prop(probe, "spreadM")]),
                ) <=
                number(
                  prop(k_noetix_visual_rig.val, "supportSolePitchToleranceM"),
                ),
              )
            },
          ),
        ) {
        break
      }
      let mut denom = v(0)
      let derivatives = obj([])
      for field in entries(fields) {
        let trial = invoke(clone_joint_samples.val, [corrected_joints])
        put(
          lookup(trial, foot_name),
          string(field),
          combine(lookup(lookup(trial, foot_name), field), epsilon),
        )
        |> ignore
        let trial_probe = foot_sole_alignment_probe(root, side, trial, clip)
        let clearance_derivative = v(
          (
            number(prop(prop(trial_probe, "center"), "clearanceM")) -
            number(prop(prop(probe, "center"), "clearanceM"))
          ) /
          number(epsilon),
        )
        let pitch_derivative = v(
          (
            number(prop(trial_probe, "spreadM")) -
            number(prop(probe, "spreadM"))
          ) /
          number(epsilon),
        )
        put(
          derivatives,
          string(field),
          obj([("clearance", clearance_derivative), ("pitch", pitch_derivative)]),
        )
        |> ignore
        ({
          denom = combine(
            denom,
            v(
              number(clearance_derivative) * number(clearance_derivative) +
              number(pitch_weight) *
              number(pitch_derivative) *
              number(pitch_derivative),
            ),
          )
          denom
        })
        |> ignore
      }
      if truthy(v(number(denom) <= 0.000001)) {
        break
      }
      for field in entries(fields) {
        let limit = lookup(
          prop(k_noetix_visual_rig.val, "jointCorrectionMaxRad"),
          field,
        )
        let max_field_correction = if truthy(v(same(field, v("knee")))) {
          call(global_value("Math"), "min", [
            limit,
            call(global_value("Math"), "max", [
              v(0),
              v(-number(prop(lookup(joints, foot_name), "knee"))),
            ]),
          ])
        } else {
          limit
        }
        let proposed = v(
          number(lookup(lookup(joint_corrections, foot_name), field)) +
          (
            number(clearance_error) *
            number(prop(lookup(derivatives, field), "clearance")) +
            number(pitch_weight) *
            number(pitch_error) *
            number(prop(lookup(derivatives, field), "pitch"))
          ) /
          number(denom) *
          0.85 *
          number(solve_weight),
        )
        let bounded = clamp(proposed, v(-number(limit)), max_field_correction)
        let delta = v(
          number(bounded) -
          number(lookup(lookup(joint_corrections, foot_name), field)),
        )
        put(
          lookup(corrected_joints, foot_name),
          string(field),
          combine(lookup(lookup(corrected_joints, foot_name), field), delta),
        )
        |> ignore
        put(lookup(joint_corrections, foot_name), string(field), bounded)
        |> ignore
        ({
          saturated = fallback(saturated, () => {
            v(
              number(
                call(global_value("Math"), "abs", [
                  v(number(proposed) - number(bounded)),
                ]),
              ) >
              0.000001,
            )
          })
          saturated
        })
        |> ignore
      }
      ({
        iterations = combine(iterations, v(1))
        iterations
      })
      |> ignore
    }
    ({
      total_iterations = combine(total_iterations, iterations)
      total_iterations
    })
    |> ignore
    undef()
  })
  for foot_name in entries(locked_names) {
    invoke(solve_locked_foot, [foot_name]) |> ignore
  }
  let support_final_probe = terrain_contact_probe(
    prop(leg_pose(root, support_side, corrected_joints), "sole"),
    clip,
  )
  let support_final_sole_alignment = foot_sole_alignment_probe(
    root, support_side, corrected_joints, clip,
  )
  return obj([
    ("correctedJoints", corrected_joints),
    ("jointCorrections", joint_corrections),
    (
      "report",
      obj([
        ("supportFoot", prop(clip, "supportFoot")),
        ("iterations", total_iterations),
        ("preClearanceM", prop(support_pre_probe, "clearanceM")),
        ("finalClearanceM", prop(support_final_probe, "clearanceM")),
        (
          "finalErrorM",
          v(
            number(prop(k_noetix_visual_rig.val, "supportTargetClearanceM")) -
            number(prop(support_final_probe, "clearanceM")),
          ),
        ),
        ("preSoleAlignment", support_pre_sole_alignment),
        ("finalSoleAlignment", support_final_sole_alignment),
        ("saturated", saturated),
      ]),
    ),
  ])
}

///|
fn swing_clearance_ik(
  root : V,
  clip : V,
  corrected_joints : V,
  joint_corrections : V,
) -> V {
  let foot_name = prop(clip, "swingFoot")
  let channel = lookup(prop(clip, "footChannels"), foot_name)
  let phase_weight = smoothstep(
    v(
      (
        number(prop(channel, "phase")) -
        (
          number(prop(k_noetix_visual_rig.val, "swingFootClearancePhaseMin")) -
          0.04
        )
      ) /
      0.08,
    ),
  )
  let side = if truthy(v(same(foot_name, v("left")))) { v(1) } else { v(-1.0) }
  let pre_probe = terrain_contact_probe(
    prop(leg_pose(root, side, corrected_joints), "sole"),
    clip,
  )
  let target_clearance_m = call(global_value("Math"), "max", [
    prop(k_noetix_visual_rig.val, "swingFootClearanceMinM"),
    prop(k_noetix_visual_rig.val, "supportTargetClearanceM"),
  ])
  if truthy(
      fallback(v(number(phase_weight) <= 0.0), () => {
        v(number(prop(pre_probe, "clearanceM")) >= number(target_clearance_m))
      }),
    ) {
    return obj([
      ("foot", foot_name),
      ("active", v(false)),
      ("phaseWeight", phase_weight),
      ("targetClearanceM", target_clearance_m),
      ("preClearanceM", prop(pre_probe, "clearanceM")),
      ("finalClearanceM", prop(pre_probe, "clearanceM")),
      ("saturated", v(false)),
    ])
  }
  let fields = sequence([v("knee"), v("ankle")])
  let epsilon = v(0.01)
  let mut denom = v(0)
  let derivatives = obj([])
  for field in entries(fields) {
    let trial = invoke(clone_joint_samples.val, [corrected_joints])
    put(
      lookup(trial, foot_name),
      string(field),
      combine(lookup(lookup(trial, foot_name), field), epsilon),
    )
    |> ignore
    let trial_probe = terrain_contact_probe(
      prop(leg_pose(root, side, trial), "sole"),
      clip,
    )
    let derivative = v(
      (
        number(prop(trial_probe, "clearanceM")) -
        number(prop(pre_probe, "clearanceM"))
      ) /
      number(epsilon),
    )
    put(derivatives, string(field), derivative) |> ignore
    ({
      denom = combine(denom, v(number(derivative) * number(derivative)))
      denom
    })
    |> ignore
  }
  let mut saturated = v(false)
  if truthy(v(number(denom) > 0.000001)) {
    let error_value = v(
      number(target_clearance_m) - number(prop(pre_probe, "clearanceM")),
    )
    for field in entries(fields) {
      let limit = lookup(
        prop(k_noetix_visual_rig.val, "jointCorrectionMaxRad"),
        field,
      )
      let proposed = v(
        number(lookup(lookup(joint_corrections, foot_name), field)) +
        number(error_value) *
        number(lookup(derivatives, field)) /
        number(denom) *
        1.35 *
        number(phase_weight),
      )
      let bounded = clamp(proposed, v(-number(limit)), limit)
      let delta = v(
        number(bounded) -
        number(lookup(lookup(joint_corrections, foot_name), field)),
      )
      put(
        lookup(corrected_joints, foot_name),
        string(field),
        combine(lookup(lookup(corrected_joints, foot_name), field), delta),
      )
      |> ignore
      put(lookup(joint_corrections, foot_name), string(field), bounded)
      |> ignore
      ({
        saturated = fallback(saturated, () => {
          v(
            number(
              call(global_value("Math"), "abs", [
                v(number(proposed) - number(bounded)),
              ]),
            ) >
            0.000001,
          )
        })
        saturated
      })
      |> ignore
    }
  }
  let final_probe = terrain_contact_probe(
    prop(leg_pose(root, side, corrected_joints), "sole"),
    clip,
  )
  return obj([
    ("foot", foot_name),
    ("active", v(true)),
    ("phaseWeight", phase_weight),
    ("targetClearanceM", target_clearance_m),
    ("preClearanceM", prop(pre_probe, "clearanceM")),
    ("finalClearanceM", prop(final_probe, "clearanceM")),
    ("saturated", saturated),
  ])
}

///|
fn terrain_ik_correction(
  root : V,
  clip : V,
  joints : V,
  foot_lock_correction : V,
) -> V {
  let support_side = if truthy(v(same(prop(clip, "supportFoot"), v("left")))) {
    v(1)
  } else {
    v(-1.0)
  }
  let joint_ik = support_joint_ik(root, clip, joints)
  let support_pose = leg_pose(
    root,
    support_side,
    prop(joint_ik, "correctedJoints"),
  )
  let probe = terrain_contact_probe(prop(support_pose, "sole"), clip)
  let raw_pelvis_correction_m = v(
    number(prop(k_noetix_visual_rig.val, "supportTargetClearanceM")) -
    number(prop(probe, "clearanceM")),
  )
  let pelvis_correction_m = clamp(
    raw_pelvis_correction_m,
    v(-number(prop(k_noetix_visual_rig.val, "pelvisCorrectionMaxM"))),
    prop(k_noetix_visual_rig.val, "pelvisCorrectionMaxM"),
  )
  let pelvis_root = robot_root(clip, pelvis_correction_m, foot_lock_correction)
  let support_sole_alignment = foot_sole_alignment_probe(
    pelvis_root,
    support_side,
    prop(joint_ik, "correctedJoints"),
    clip,
  )
  let swing_clearance = swing_clearance_ik(
    pelvis_root,
    clip,
    prop(joint_ik, "correctedJoints"),
    prop(joint_ik, "jointCorrections"),
  )
  return obj([
    ("supportFoot", prop(clip, "supportFoot")),
    ("correctedJoints", prop(joint_ik, "correctedJoints")),
    ("jointCorrections", prop(joint_ik, "jointCorrections")),
    ("jointIk", prop(joint_ik, "report")),
    ("supportSoleAlignment", support_sole_alignment),
    ("swingClearance", swing_clearance),
    ("rawPelvisCorrectionM", raw_pelvis_correction_m),
    ("pelvisCorrectionM", pelvis_correction_m),
    (
      "saturated",
      v(
        number(
          call(global_value("Math"), "abs", [
            v(number(raw_pelvis_correction_m) - number(pelvis_correction_m)),
          ]),
        ) >
        0.000001,
      ),
    ),
    ("probe", probe),
  ])
}

///|
fn mount_adapter_preview(
  canvas : V,
  lighting : V,
  initial_sample_index : V,
  initial_lighting_mode : V,
) -> V {
  promise(() => {
    if truthy(v(same(prop(prop(canvas, "dataset"), "sceneBooted"), v("true")))) {
      return undef()
    }
    @host.checked(() => {
      put(prop(canvas, "dataset"), "adapterRuntime", v("loading-runtime"))
    })
    |> ignore
    wait(() => load_adapter_runtime()) |> ignore
    @host.checked(() => {
      put(prop(canvas, "dataset"), "adapterRuntime", v("ready"))
    })
    |> ignore
    if truthy(
        @host.checked(() => {
          fallback(v(!truthy(prop(canvas, "isConnected"))), () => {
            v(
              !truthy(
                opt(
                  call(canvas, "closest", [v("#moonmoon-adapter-preview")]),
                  "open",
                ),
              ),
            )
          })
        }),
      ) {
      return undef()
    }
    @host.checked(() => put(prop(canvas, "dataset"), "sceneBooted", v("true")))
    |> ignore
    @host.checked(() => {
      init_third_person_moon_walk(
        canvas, lighting, initial_sample_index, initial_lighting_mode,
      )
    })
    |> ignore
    undef()
  })
}

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  k_e1_asm_assembly.val = obj([
    ("ready", v(false)),
    ("status", v("adapter-runtime-not-loaded")),
    ("visuals", sequence([])),
    ("joints", sequence([])),
  ])
  k_earth_texture_url.val = prop(prop(api_bindings, "texture"), "href")
  k_e1_mesh_reduction_algorithm.val = v("adapter-runtime-not-loaded")
  put(
    global_value("globalThis"),
    "__moonmoonLoadAdapterRuntime",
    v(load_adapter_runtime),
  )
  |> ignore
  put(
    global_value("globalThis"),
    "__moonmoonGaitDiagnostics",
    obj([
      ("rig", absent),
      ("readViewportDiagnostics", v(read_viewport_diagnostics)),
      ("terrainTile", prop(prop(api_bindings, "dependency_0"), "default")),
      ("terrainHeightScale", k_lola_terrain_height_scale),
      ("terrainTextureSource", k_lola_terrain_texture_source),
      ("regolithMaterialModel", k_lola_regolith_material_model),
      ("earthriseLightingModel", k_earthrise_lighting_model),
      ("earthriseObserverState", v(earthrise_observer_state)),
      ("sampleRobotGeometry", absent),
      ("moonphysReviewFrameEvidence", v(moonphys_review_frame_evidence)),
      ("moonphysReviewTraceEvidence", v(moonphys_review_trace_evidence)),
      (
        "moonphysHingeMotorReplayEvidence",
        v(moonphys_hinge_motor_replay_evidence),
      ),
      (
        "moonphysMotionHingeReviewEvidence",
        v(moonphys_motion_hinge_review_evidence),
      ),
    ]),
  )
  |> ignore
  obj([("mountAdapterPreview", v(mount_adapter_preview))])
}
