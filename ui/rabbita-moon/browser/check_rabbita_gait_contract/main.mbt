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
  optional_method,
  wait,
  promise,
  scalar,
  throw_value,
  absent,
}

///|
let api_bindings : V = obj([])

///|
let scene : Ref[V] = Ref(undef())

///|
let scene_shell : Ref[V] = Ref(undef())

///|
let moon_globe : Ref[V] = Ref(undef())

///|
let render_lifecycle : Ref[V] = Ref(undef())

///|
let gait_clip : Ref[V] = Ref(undef())

///|
let generated_clip : Ref[V] = Ref(undef())

///|
let live_runtime_clip : Ref[V] = Ref(undef())

///|
let e1_assembly_bridge : Ref[V] = Ref(undef())

///|
let operator_ui_directory : Ref[V] = Ref(undef())

///|
let operator_ui : Ref[V] = Ref(undef())

///|
let operator_styles : Ref[V] = Ref(undef())

///|
let operator_runtime : Ref[V] = Ref(undef())

///|
let bootstrap : Ref[V] = Ref(undef())

///|
let plan : Ref[V] = Ref(undef())

///|
let repo_root : Ref[V] = Ref(undef())

///|
let gait_runtime_source : Ref[V] = Ref(undef())

///|
let generated_snapshot_source : Ref[V] = Ref(undef())

///|
let run_heavy_integration : Ref[V] = Ref(undef())

///|
let scene_contracts : Ref[V] = Ref(undef())

///|
let plan_contracts : Ref[V] = Ref(undef())

///|
let operator_contracts : Ref[V] = Ref(undef())

///|
let operator_style_contracts : Ref[V] = Ref(undef())

///|
let operator_runtime_contracts : Ref[V] = Ref(undef())

///|
let bootstrap_contracts : Ref[V] = Ref(undef())

///|
let removed_ui_contracts : Ref[V] = Ref(undef())

///|
fn module_source(path : String) -> String {
  let url = make(global_value("URL"), [
    v("./browser/" + path),
    prop(prop(api_bindings, "meta"), "url"),
  ])
  string(
    invoke(prop(prop(api_bindings, "dependency_1"), "readFileSync"), [
      url,
      v("utf8"),
    ]),
  )
}

///|
fn require_text(source : V, token : V, label : V) -> V {
  if truthy(v(!truthy(call(source, "includes", [token])))) {
    return throw_value(
      make(global_value("Error"), [
        v(
          string(label) + " is missing required gait contract: " + string(token),
        ),
      ]),
    )
  }
  undef()
}

///|
let gait_module : Ref[V] = Ref(undef())

///|
let e1_assembly_module : Ref[V] = Ref(undef())

///|
let base_mesh_asset : Ref[V] = Ref(undef())

///|
let clip_zero : Ref[V] = Ref(undef())

///|
let curve_params : Ref[V] = Ref(undef())

///|
let first_authored_sample : Ref[V] = Ref(undef())

///|
let first_motion_sample : Ref[V] = Ref(undef())

///|
let first_joints : Ref[V] = Ref(undef())

///|
let first_clip : Ref[V] = Ref(undef())

///|
let swing_joints : Ref[V] = Ref(undef())

///|
let diagnostics : Ref[V] = Ref(undef())

///|
let earthrise_state : Ref[V] = Ref(undef())

///|
let phase_from_observer_directions : Ref[V] = Ref(undef())

///|
let cycle_seconds : Ref[V] = Ref(undef())

///|
let sample_count : Ref[V] = Ref(undef())

///|
let sample_times : Ref[V] = Ref(undef())

///|
let max_support_joint_correction : Ref[V] = Ref(undef())

///|
let max_terrain_range : Ref[V] = Ref(undef())

///|
let max_patch_range : Ref[V] = Ref(undef())

///|
let max_toe_roll : Ref[V] = Ref(undef())

///|
let max_torso_counter_rotation : Ref[V] = Ref(undef())

///|
let expected_foot_roles : Ref[V] = Ref(undef())

///|
fn run_gate(command : V, args : V, cwd : V, label : V) -> V {
  let gate = invoke(prop(prop(api_bindings, "dependency_0"), "spawnSync"), [
    command,
    args,
    obj([("cwd", cwd), ("encoding", v("utf8"))]),
  ])
  if truthy(prop(gate, "error")) {
    return throw_value(prop(gate, "error"))
  }
  if truthy(v(!same(prop(gate, "status"), v(0)))) {
    return throw_value(
      make(global_value("Error"), [
        call(
          call(
            sequence([
              v(string(label) + " failed"),
              prop(gate, "stdout"),
              prop(gate, "stderr"),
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
let check_dir : Ref[V] = Ref(undef())

///|
#export_name("initialize")
pub fn initialize(bindings : V) -> V {
  ignore(merge([api_bindings, bindings]))
  @host.set_thrower(prop(bindings, "throwValue"))
  promise(() => {
    scene.val = v(
      module_source("scene3d/main.mbt") +
      "\n" +
      module_source("scene3d/diagnostics.mbt") +
      "\n" +
      module_source("scene3d/module.json"),
    )
    scene_shell.val = v(
      module_source("scene_shell/main.mbt") +
      "\n" +
      module_source("scene_shell/module.json"),
    )
    moon_globe.val = v(
      module_source("moon_globe/main.mbt") +
      "\n" +
      module_source("moon_globe/module.json"),
    )
    render_lifecycle.val = v(
      module_source("render_lifecycle/main.mbt") +
      "\n" +
      module_source("render_lifecycle/module.json"),
    )
    gait_clip.val = v(
      module_source("gait_clip/main.mbt") +
      "\n" +
      module_source("gait_clip/module.json"),
    )
    generated_clip.val = invoke(
      prop(prop(api_bindings, "dependency_1"), "readFileSync"),
      [
        make(global_value("URL"), [
          v("./generated-moonrobo-noetix-clip.js"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ],
    )
    live_runtime_clip.val = invoke(
      prop(prop(api_bindings, "dependency_1"), "readFileSync"),
      [
        make(global_value("URL"), [
          v("./.generated/live-moonrobo-noetix-clip.js"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ],
    )
    e1_assembly_bridge.val = invoke(
      prop(prop(api_bindings, "dependency_1"), "readFileSync"),
      [
        make(global_value("URL"), [
          v("./.generated/e1-asm-assembly.js"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ],
    )
    operator_ui_directory.val = make(global_value("URL"), [
      v("./main/"),
      prop(prop(api_bindings, "meta"), "url"),
    ])
    operator_ui.val = call(
      call(
        call(
          call(
            invoke(prop(prop(api_bindings, "dependency_1"), "readdirSync"), [
              operator_ui_directory.val,
            ]),
            "filter",
            [v((name : V) => call(name, "endsWith", [v(".mbt")]))],
          ),
          "sort",
          [],
        ),
        "map",
        [
          v((name : V) => {
            invoke(prop(prop(api_bindings, "dependency_1"), "readFileSync"), [
              make(global_value("URL"), [name, operator_ui_directory.val]),
              v("utf8"),
            ])
          }),
        ],
      ),
      "join",
      [v("\n")],
    )
    operator_styles.val = invoke(
      prop(prop(api_bindings, "dependency_1"), "readFileSync"),
      [
        make(global_value("URL"), [
          v("./styles.css"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ],
    )
    operator_runtime.val = v(
      module_source("operator_ui/main.mbt") +
      "\n" +
      module_source("operator_ui/module.json"),
    )
    bootstrap.val = v(module_source("bootstrap/module.json"))
    plan.val = invoke(
      prop(prop(api_bindings, "dependency_1"), "readFileSync"),
      [
        make(global_value("URL"), [
          v("../../docs/ANIMATION_FIRST_LOCOMOTION_PLAN.md"),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
        v("utf8"),
      ],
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
    gait_runtime_source.val = v(
      string(live_runtime_clip.val) +
      "\n" +
      string(e1_assembly_bridge.val) +
      "\n" +
      string(gait_clip.val) +
      "\n" +
      string(scene.val) +
      "\n" +
      string(scene_shell.val) +
      "\n" +
      string(moon_globe.val) +
      "\n" +
      string(render_lifecycle.val),
    )
    generated_snapshot_source.val = generated_clip.val
    run_heavy_integration.val = fallback(
      call(prop(global_value("process"), "argv"), "includes", [v("--heavy")]),
      () => {
        v(
          same(
            prop(prop(global_value("process"), "env"), "RABBITA_GAIT_HEAVY"),
            v("1"),
          ),
        )
      },
    )
    scene_contracts.val = sequence([
      v("walkPipeline"),
      v("gaitQualityStatus"),
      v("authoredJointSamples"),
      v("authoredMotion"),
      v("jointSamples"),
      v("jointCorrectionReport"),
      v("correctedFootTargets"),
      v("terrainContactProbes"),
      v("contactPatches"),
      v("terrainProfileReport"),
      v("moonphysReviewFrame"),
      v("moonphysReviewTrace"),
      v("moonphysHingeMotorTrace"),
      v("moonphysMotionHingeReview"),
      v("NOETIX_URDF_LIMIT_SOURCE"),
      v("leg_l1_joint"),
      v("arm_l1_joint"),
      v("FOOT_PHASE_SEQUENCE"),
      v("gaitPhaseLabel"),
      v("footPhaseChannels"),
      v("footPhaseCoverageStatus"),
      v("stanceFootWorldLockStatus"),
      v("stanceFootWorldDrift"),
      v("footWorldMotionContinuityStatus"),
      v("footWorldMotionContinuity"),
      v("footLockRootCorrection"),
      v("rootCorrectionContinuityStatus"),
      v("rootCorrectionContinuity"),
      v("flatTerrainPreservationStatus"),
      v("flatTerrainPreservation"),
      v("swingFootClearanceStatus"),
      v("swingFootClearance"),
      v("visualAttachmentStatus"),
      v("visualLinkAttachments"),
      v("e1AssemblyVisualAttachmentStatus"),
      v("e1AssemblyVisualAttachments"),
      v("let k_e1_asm_duplicate_offset_x"),
      v("E1_ASM_ASSEMBLY"),
      v("e1-asm-assembly.js"),
      v("e1-asm-25-stl-assembly-ready"),
      v("moonrend-stl-scene-graph"),
      v("robot-rig-moonrend-rendered"),
      v("moonmoon-third-person-3d"),
      v("moonmoon-adapter-preview"),
      v("moon-terrain-switch"),
      v("non-authoritative-mission-gated"),
      v("moon-focus-site"),
      v("moon-reset-view"),
      v("moon-toggle-orbit"),
      v("u_sun_direction"),
      v("lightingTimestamp"),
      v("sunBodyFixed"),
      v("lightingOrientationSource"),
      v("prefers-reduced-motion: reduce"),
      v("canvasRenderActive"),
      v("startCanvasRenderLoop"),
      v("renderPaused"),
      v("renderDisposed"),
      v("pausedFrames"),
      v("renderResumedCount"),
      v("third-person-moon-walk-rendered"),
      v("moonrend-third-person-moon-terrain"),
      v("endless-e1-on-lunar-heightfield"),
      v("first_trusted_square_lola_5m_129.json"),
      v("let k_lola_terrain_height_scale"),
      v("let k_lola_terrain_texture_source"),
      v("lola-dem-moonsand-regolith-texture"),
      v("let k_lola_terrain_texture_size"),
      v("let k_lola_terrain_color_repeat"),
      v("let k_lola_terrain_bump_repeat"),
      v("let k_lola_regolith_material_model"),
      v("lola-hillshade-moonsand-microcrater-pebbles-v1"),
      v("fn create_lola_regolith_texture("),
      v("fn create_lola_regolith_bump_texture("),
      v("bumpMap"),
      v("bumpScale"),
      v("regolithMaterialModel"),
      v("terrainTextureResolutionPx"),
      v("terrainColorTextureRepeat"),
      v("terrainBumpTextureRepeat"),
      v("let k_lola_terrain_motion_model"),
      v("world-progress-lola-dem"),
      v("let k_lola_distant_ridge_model"),
      v("lola-dem-distant-ridges"),
      v("CanvasTexture"),
      v("terrainMotionModel"),
      v("lolaWorldProgressM"),
      v("distantRidgeModel"),
      v("distantRidgeStatus"),
      v("terrainSourceProduct"),
      v("terrainSourceResolutionM"),
      v("terrainTextureSource"),
      v("earthrise-backdrop"),
      v("panelBackdrop"),
      v("let k_earthrise_texture_source"),
      v("earth-atmos-2048-real-texture"),
      v("earthriseTextureSource"),
      v("let k_earthrise_lighting_model"),
      v("de440s-pck11-moon-observer-earthrise-v1"),
      v("let k_earthrise_texture_rotation_model"),
      v("gmst-utc-texture-orientation-v1"),
      v("let k_earthrise_distance_m"),
      v("let k_earthrise_radius_m"),
      v("let k_earthrise_night_fill"),
      v("let k_earthrise_day_boost"),
      v("let k_earthrise_readable_night_fill"),
      v("let k_earthrise_readable_day_boost"),
      v("earthriseObserverState"),
      v("fn local_sky_direction("),
      v("fn create_earth_material("),
      v("fn update_earthrise_lighting("),
      v("fn update_earthrise_mode("),
      v("fn update_earthrise_position("),
      v("earthriseLightingModel"),
      v("earthriseLightingMode"),
      v("earthriseLightingTimestamp"),
      v("earthriseLightingSampleIndex"),
      v("earthriseSceneVectorFrame"),
      v("LOCAL_ENU_SCENE_X_EAST_Y_UP_Z_NORTH"),
      v("earthriseObserverLatitudeDeg"),
      v("earthriseObserverLongitudeDeg"),
      v("earthriseLocalNormalWorld"),
      v("earthriseCameraDirectionWorld"),
      v("earthriseSunBodyFixed"),
      v("earthriseEarthBodyFixed"),
      v("earthriseSunDirectionWorld"),
      v("earthriseEarthDirectionWorld"),
      v("earthriseEarthIlluminatedFraction"),
      v("earthriseEarthAltitudeDeg"),
      v("earthriseEarthAzimuthDeg"),
      v("earthriseTextureRotationModel"),
      v("moonmoon:lighting-sample-change"),
      v("moonmoon:lighting-mode-change"),
      v("let k_lunar_surface_visual_model"),
      v("curved-lunar-cap"),
      v("lunarSurfaceVisualModel"),
      v("OrbitControls"),
      v("\"load_0\": \"./scene3d.js\""),
      v("mountAdapterPreview"),
      v("fn dispose_rend_scene("),
      v("full-stl-source-indexed"),
      v("convex-hull-plus-sampled-stl"),
      v("sampled-stl-convex-rigid-hull"),
      v("viewport-voxel-area-silhouette-v1"),
      v("e1FullStlStatus"),
      v("e1RenderDetailMode"),
      v("e1MeshReductionAlgorithm"),
      v("visualMeshAssetStatus"),
      v("visualMeshAssets"),
      v("visual_mesh_assets"),
      v("\"geometry\": \"mesh\""),
      v("base_link.STL"),
      v("limbForwardBendStatus"),
      v("limbForwardBend"),
      v("ikCorrectionReport"),
      v("terrainContactStatus"),
      v("contactPatchStatus"),
      v("nonFlatTerrainStatus"),
      v("ikCorrectionStatus"),
      v("jointIkStatus"),
      v("supportSoleAlignmentStatus"),
      v("kneeRoleContrastStatus"),
      v("armCounterSwingStatus"),
      v("toeRollStatus"),
      v("torsoCounterRotationStatus"),
      v("rollPitch"),
      v("torsoCounterRotation"),
      v("MOONROBO_NOETIX_WALK_CLIP"),
      v("NOETIX_WALK_CLIP"),
      v("authored_joint_samples"),
      v("authored_motion_samples"),
      v("authored_motor_frames"),
      v("live-moonrobo-noetix-clip.js"),
      v("MOONROBO_NOETIX_LIVE_SUITE_EVIDENCE"),
    ])
    plan_contracts.val = sequence([
      v("terrain contact probe"),
      v("contact patches"),
      v("terrain-corrected target"),
      v("FK endpoint"),
      v("hip/knee/ankle correction"),
      v("support sole alignment"),
      v(
        "phase labels: `contact`, `loading`, `stance`, `passing`, `swing`, `release`",
      ),
      v("foot lock"),
      v("visible stance foot world delta stays near zero"),
      v(
        "full foot world motion remains continuous through lift-off, release, and loop wrap",
      ),
      v("root correction remains continuous through support transfer"),
      v("flat-terrain preservation"),
      v("swing foot clearance"),
      v("visual mesh or primitive attachment per link"),
      v("toe-off/contact ankle curve"),
      v("arm lag and counter-swing"),
      v("torso/waist counter-rotation"),
      v("forward-bend convention"),
    ])
    operator_contracts.val = sequence([
      v("operator-shell"),
      v("lunar-stage"),
      v("decision-rail"),
      v("moonmoon-globe-3d"),
      v("moonmoon-terrain-3d"),
      v("moon-focus-site"),
      v("moon-reset-view"),
      v("moon-toggle-orbit"),
      v("moon-lighting-time-index"),
      v("moon-lighting-mode"),
      v("moon-lighting-altitude"),
      v("evidence-dossier"),
      v("moonmoon-adapter-preview"),
      v("explicit non-authoritative simulation"),
      v("route-inspect-"),
      v("terrain-cell-r"),
      v("operator-route-context"),
      v("operator-illumination-status"),
      v("operator-illumination-sunlit"),
      v("operator-illumination-dark"),
      v("operator-illumination-energy"),
      v("operator-illumination-clearance"),
      v("operator-illumination-evidence"),
      v("operator-window-range"),
      v("operator-window-status"),
      v("operator-window-sunlit"),
      v("operator-window-dark"),
      v("operator-window-energy"),
      v("operator-window-clearance"),
      v("operator-horizon-bar-"),
      v("azimuth horizon profile"),
      v("operator-selected-cell"),
      v("decision-overview"),
      v("rail-disclosure"),
      v("candidate_status_label"),
    ])
    operator_style_contracts.val = sequence([
      v("100dvh"),
      v("min-width: 0"),
      v(".evidence-dossier:not([open]) > .evidence-body"),
      v(".adapter-preview:not([open]) > .adapter-body"),
      v("@media (prefers-reduced-motion: reduce)"),
      v(".route-choice.active"),
      v(".terrain-cell-choice"),
      v(".stage-lighting"),
      v(".decision-overview"),
      v(".rail-disclosure"),
      v(".icon-control"),
    ])
    operator_runtime_contracts.val = sequence([
      v("__moonmoonBindOperatorUi"),
      v("missionSelectedRouteId"),
      v("inspectedRouteId"),
      v("__moonmoonTerrainController"),
      v("selectRoute"),
      v("operator-illumination-window"),
      v("recommended_window"),
      v("fn update_horizon_profile("),
      v("selectCell"),
      v("fn set_candidate_status("),
      v("createIcons"),
    ])
    bootstrap_contracts.val = sequence([v("/scene-shell.js")])
    removed_ui_contracts.val = sequence([
      v("moon-console-page"),
      v("mission-chat-panel"),
      v("mission-shortcut"),
      v("mission-settings"),
      v("robot-drawer"),
      v("mission-drawer"),
      v("moonmoon-robot-3d"),
    ])
    for token in entries(scene_contracts.val) {
      require_text(gait_runtime_source.val, token, v("gait runtime source"))
      |> ignore
    }
    require_text(
      generated_snapshot_source.val,
      v("export const MOONROBO_NOETIX_WALK_CLIP"),
      v("generated MoonRobo snapshot source"),
    )
    |> ignore
    for token in entries(plan_contracts.val) {
      require_text(plan.val, token, v("ANIMATION_FIRST_LOCOMOTION_PLAN.md"))
      |> ignore
    }
    for token in entries(operator_contracts.val) {
      require_text(operator_ui.val, token, v("canonical operator UI")) |> ignore
    }
    for token in entries(operator_style_contracts.val) {
      require_text(operator_styles.val, token, v("canonical operator CSS"))
      |> ignore
    }
    for token in entries(operator_runtime_contracts.val) {
      require_text(operator_runtime.val, token, v("canonical operator runtime"))
      |> ignore
    }
    for token in entries(bootstrap_contracts.val) {
      require_text(bootstrap.val, token, v("canonical runtime bootstrap"))
      |> ignore
    }
    if truthy(call(bootstrap.val, "includes", [v("/scene3d.js")])) {
      return throw_value(
        make(global_value("Error"), [
          v("canonical runtime bootstrap eagerly loads the adapter scene"),
        ]),
      )
    }
    for token in entries(removed_ui_contracts.val) {
      if truthy(call(operator_ui.val, "includes", [token])) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "canonical operator UI retained stale inactive surface: " +
              string(token),
            ),
          ]),
        )
      }
    }
    gait_module.val = wait(() => {
      invoke(prop(api_bindings, "loadModule"), [
        prop(
          make(global_value("URL"), [
            v("./gait-clip.js"),
            prop(prop(api_bindings, "meta"), "url"),
          ]),
          "href",
        ),
      ])
    })
    e1_assembly_module.val = wait(() => {
      invoke(prop(api_bindings, "loadModule"), [
        prop(
          make(global_value("URL"), [
            v("./.generated/e1-asm-assembly.js"),
            prop(prop(api_bindings, "meta"), "url"),
          ]),
          "href",
        ),
      ])
    })
    if truthy(
        v(
          !truthy(opt(prop(e1_assembly_module.val, "E1_ASM_ASSEMBLY"), "ready")),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "E1 assembly bridge was not ready: " +
            string(
              opt(prop(e1_assembly_module.val, "E1_ASM_ASSEMBLY"), "status"),
            ),
          ),
        ]),
      )
    }
    if truthy(
        fallback(
          fallback(
            v(
              !same(
                prop(
                  prop(e1_assembly_module.val, "E1_ASM_ASSEMBLY"),
                  "mesh_count",
                ),
                v(25),
              ),
            ),
            () => {
              v(
                !same(
                  prop(
                    prop(e1_assembly_module.val, "E1_ASM_ASSEMBLY"),
                    "link_count",
                  ),
                  v(25),
                ),
              )
            },
          ),
          () => {
            v(
              !same(
                prop(
                  prop(e1_assembly_module.val, "E1_ASM_ASSEMBLY"),
                  "joint_count",
                ),
                v(24),
              ),
            )
          },
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "E1 assembly bridge carried wrong counts: " +
            string(
              call(global_value("JSON"), "stringify", [
                obj([
                  (
                    "mesh_count",
                    prop(
                      prop(e1_assembly_module.val, "E1_ASM_ASSEMBLY"),
                      "mesh_count",
                    ),
                  ),
                  (
                    "link_count",
                    prop(
                      prop(e1_assembly_module.val, "E1_ASM_ASSEMBLY"),
                      "link_count",
                    ),
                  ),
                  (
                    "joint_count",
                    prop(
                      prop(e1_assembly_module.val, "E1_ASM_ASSEMBLY"),
                      "joint_count",
                    ),
                  ),
                ]),
              ]),
            ),
          ),
        ]),
      )
    }
    if truthy(
        v(
          !truthy(
            call(
              prop(prop(e1_assembly_module.val, "E1_ASM_ASSEMBLY"), "visuals"),
              "every",
              [
                v((visual : V) => {
                  then_value(v(same(prop(visual, "format"), v("stl"))), () => {
                    v(same(prop(visual, "status"), v("e1-asm-stl-ready")))
                  })
                }),
              ],
            ),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v("E1 assembly bridge did not expose 25 ready STL visuals"),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            prop(
              prop(e1_assembly_module.val, "E1_ASM_ASSEMBLY"),
              "reduction_algorithm",
            ),
            v("viewport-voxel-area-silhouette-v1"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "E1 assembly bridge used wrong reduction algorithm: " +
            string(
              prop(
                prop(e1_assembly_module.val, "E1_ASM_ASSEMBLY"),
                "reduction_algorithm",
              ),
            ),
          ),
        ]),
      )
    }
    if truthy(
        v(
          !truthy(
            call(
              prop(prop(e1_assembly_module.val, "E1_ASM_ASSEMBLY"), "visuals"),
              "every",
              [
                v((visual : V) => {
                  then_value(
                    then_value(
                      then_value(
                        then_value(
                          then_value(
                            v(
                              same(
                                prop(visual, "reduction_algorithm"),
                                prop(
                                  prop(
                                    e1_assembly_module.val,
                                    "E1_ASM_ASSEMBLY",
                                  ),
                                  "reduction_algorithm",
                                ),
                              ),
                            ),
                            () => {
                              v(
                                same(
                                  prop(visual, "reduction_target_triangles"),
                                  prop(
                                    prop(
                                      e1_assembly_module.val,
                                      "E1_ASM_ASSEMBLY",
                                    ),
                                    "target_triangles_per_mesh",
                                  ),
                                ),
                              )
                            },
                          ),
                          () => v(number(prop(visual, "triangle_count")) > 0.0),
                        ),
                        () => {
                          v(
                            number(prop(visual, "triangle_count")) <=
                            number(
                              combine(
                                prop(
                                  prop(
                                    e1_assembly_module.val,
                                    "E1_ASM_ASSEMBLY",
                                  ),
                                  "target_triangles_per_mesh",
                                ),
                                v(6),
                              ),
                            ),
                          )
                        },
                      ),
                      () => {
                        call(global_value("Array"), "isArray", [
                          prop(visual, "reduction_voxel_bins"),
                        ])
                      },
                    ),
                    () => {
                      v(
                        same(
                          prop(prop(visual, "reduction_voxel_bins"), "length"),
                          v(3),
                        ),
                      )
                    },
                  )
                }),
              ],
            ),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "E1 assembly bridge did not expose bounded viewport-reduced STL visuals",
          ),
        ]),
      )
    }
    if truthy(
        v(!truthy(opt(prop(gait_module.val, "NOETIX_WALK_CLIP"), "ready"))),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "generated MoonRobo walk clip was not ready: " +
            string(opt(prop(gait_module.val, "NOETIX_WALK_CLIP"), "status")),
          ),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            prop(prop(gait_module.val, "NOETIX_VISUAL_RIG"), "source"),
            prop(prop(gait_module.val, "NOETIX_WALK_CLIP"), "source"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita visual rig source does not come from the generated MoonRobo walk clip",
          ),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            prop(prop(gait_module.val, "NOETIX_VISUAL_RIG"), "cycleHz"),
            prop(prop(gait_module.val, "NOETIX_WALK_CLIP"), "cycle_hz"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita visual rig cycle rate does not come from the generated MoonRobo walk clip",
          ),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            prop(prop(gait_module.val, "NOETIX_VISUAL_RIG"), "rootSpeedMps"),
            prop(prop(gait_module.val, "NOETIX_WALK_CLIP"), "root_speed_mps"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita visual rig root speed does not come from the generated MoonRobo walk clip",
          ),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            prop(prop(gait_module.val, "NOETIX_VISUAL_RIG"), "meshAssetStatus"),
            v("moonrobo-noetix-mesh-assets-ready"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita visual rig did not load MoonRobo mesh assets: " +
            string(
              prop(
                prop(gait_module.val, "NOETIX_VISUAL_RIG"),
                "meshAssetStatus",
              ),
            ),
          ),
        ]),
      )
    }
    base_mesh_asset.val = call(gait_module.val, "visualMeshAsset", [
      v("base_link"),
    ])
    if truthy(
        fallback(
          fallback(
            v(
              !truthy(
                optional_method(
                  opt(base_mesh_asset.val, "local_path"),
                  "endsWith",
                  [v("base_link.STL")],
                ),
              ),
            ),
            () => v(!same(prop(base_mesh_asset.val, "format"), v("stl"))),
          ),
          () => {
            v(
              !same(
                prop(base_mesh_asset.val, "status"),
                v("moonrobo-stl-mesh-referenced"),
              ),
            )
          },
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita visual rig did not expose MoonRobo Noetix base_link STL reference",
          ),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            prop(
              prop(
                prop(gait_module.val, "NOETIX_VISUAL_RIG"),
                "visualMeshAssets",
              ),
              "length",
            ),
            v(25),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita visual rig did not expose all 25 MoonRobo E1 STL mesh references: " +
            string(
              prop(
                prop(
                  prop(gait_module.val, "NOETIX_VISUAL_RIG"),
                  "visualMeshAssets",
                ),
                "length",
              ),
            ),
          ),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            call(global_value("JSON"), "stringify", [
              prop(gait_module.val, "FOOT_PHASE_SEQUENCE"),
            ]),
            call(global_value("JSON"), "stringify", [
              prop(
                prop(gait_module.val, "NOETIX_WALK_CLIP"),
                "foot_phase_sequence",
              ),
            ]),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita foot phase sequence does not come from the generated MoonRobo walk clip",
          ),
        ]),
      )
    }
    clip_zero.val = call(gait_module.val, "walkClipSample", [v(0)])
    if truthy(
        v(
          !same(
            prop(clip_zero.val, "strideM"),
            prop(prop(gait_module.val, "NOETIX_WALK_CLIP"), "stride_m"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita walk sample stride does not come from the generated MoonRobo walk clip",
          ),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            prop(prop(prop(clip_zero.val, "footChannels"), "left"), "role"),
            prop(
              lookup(
                prop(
                  prop(gait_module.val, "NOETIX_WALK_CLIP"),
                  "foot_phase_specs",
                ),
                v(0),
              ),
              "role",
            ),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita foot role did not resolve through the generated MoonRobo foot phase specs",
          ),
        ]),
      )
    }
    curve_params.val = make(global_value("Map"), [
      call(
        prop(prop(gait_module.val, "NOETIX_WALK_CLIP"), "joint_curve_params"),
        "map",
        [
          v((param : V) => sequence([prop(param, "name"), prop(param, "value")])),
        ],
      ),
    ])
    for
      param_name in entries(
        sequence([
          v("knee_swing_lift_rad"),
          v("arm_phase_lag"),
          v("shoulder_hip_scale"),
          v("elbow_base_rad"),
        ]),
      ) {
      if truthy(v(!truthy(call(curve_params.val, "has", [param_name])))) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "generated MoonRobo walk clip omitted runtime curve parameter: " +
              string(param_name),
            ),
          ]),
        )
      }
    }
    if truthy(
        v(
          !same(
            prop(
              prop(
                prop(gait_module.val, "NOETIX_WALK_CLIP"),
                "authored_joint_samples",
              ),
              "length",
            ),
            prop(prop(gait_module.val, "NOETIX_WALK_CLIP"), "sample_count"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "generated MoonRobo authored joint samples do not match sample_count",
          ),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            prop(
              prop(
                prop(gait_module.val, "NOETIX_WALK_CLIP"),
                "authored_motion_samples",
              ),
              "length",
            ),
            prop(prop(gait_module.val, "NOETIX_WALK_CLIP"), "sample_count"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "generated MoonRobo authored motion samples do not match sample_count",
          ),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            prop(
              prop(
                prop(gait_module.val, "NOETIX_WALK_CLIP"),
                "authored_motor_frames",
              ),
              "length",
            ),
            prop(prop(gait_module.val, "NOETIX_WALK_CLIP"), "sample_count"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "generated MoonRobo authored motor frames do not match sample_count",
          ),
        ]),
      )
    }
    first_authored_sample.val = lookup(
      prop(prop(gait_module.val, "NOETIX_WALK_CLIP"), "authored_joint_samples"),
      v(0),
    )
    first_motion_sample.val = lookup(
      prop(prop(gait_module.val, "NOETIX_WALK_CLIP"), "authored_motion_samples"),
      v(0),
    )
    first_joints.val = call(gait_module.val, "jointSamples", [
      call(gait_module.val, "walkClipSample", [v(0)]),
    ])
    if truthy(
        v(
          number(
            call(global_value("Math"), "abs", [
              v(
                number(prop(prop(first_joints.val, "left"), "knee")) -
                number(prop(first_authored_sample.val, "left_knee_rad")),
              ),
            ]),
          ) >
          0.000001,
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita left knee did not come from the generated MoonRobo authored sample",
          ),
        ]),
      )
    }
    if truthy(
        v(
          number(
            call(global_value("Math"), "abs", [
              v(
                number(prop(prop(first_joints.val, "right"), "shoulder")) -
                number(prop(first_authored_sample.val, "right_shoulder_rad")),
              ),
            ]),
          ) >
          0.000001,
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita right shoulder did not come from the generated MoonRobo authored sample",
          ),
        ]),
      )
    }
    first_clip.val = call(gait_module.val, "walkClipSample", [v(0)])
    if truthy(
        v(
          number(
            call(global_value("Math"), "abs", [
              v(
                number(prop(first_clip.val, "bob")) -
                number(prop(first_motion_sample.val, "root_bob_m")),
              ),
            ]),
          ) >
          0.000001,
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita root bob did not come from the generated MoonRobo motion sample",
          ),
        ]),
      )
    }
    if truthy(
        v(
          number(
            call(global_value("Math"), "abs", [
              v(
                number(
                  prop(
                    prop(prop(first_clip.val, "footChannels"), "left"),
                    "rollPitch",
                  ),
                ) -
                number(
                  prop(first_motion_sample.val, "left_foot_roll_pitch_rad"),
                ),
              ),
            ]),
          ) >
          0.000001,
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita left foot roll did not come from the generated MoonRobo motion sample",
          ),
        ]),
      )
    }
    swing_joints.val = call(gait_module.val, "jointSamples", [
      call(gait_module.val, "walkClipSample", [v(0.25)]),
    ])
    if truthy(
        v(
          number(
            call(global_value("Math"), "abs", [
              prop(prop(swing_joints.val, "left"), "knee"),
            ]),
          ) <=
          number(call(curve_params.val, "get", [v("knee_base_rad")])),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita joint sampling did not preserve generated MoonRobo knee swing depth",
          ),
        ]),
      )
    }
    if truthy(
        v(
          number(
            call(global_value("Math"), "abs", [
              prop(prop(swing_joints.val, "left"), "shoulder"),
            ]),
          ) <=
          0.001,
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "Rabbita joint sampling did not preserve generated MoonRobo shoulder motion",
          ),
        ]),
      )
    }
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
    if truthy(v(!truthy(opt(diagnostics.val, "sampleRobotGeometry")))) {
      return throw_value(
        make(global_value("Error"), [
          v("scene3d.js did not expose the gait diagnostic sampler"),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            opt(
              opt(prop(diagnostics.val, "terrainTile"), "source"),
              "product_id",
            ),
            v("LDEM_875S_5M"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v("scene3d.js did not expose the expected LRO LOLA 5 m terrain tile"),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            opt(
              opt(prop(diagnostics.val, "terrainTile"), "grid"),
              "cell_size_m",
            ),
            v(5),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "scene3d.js terrain tile did not preserve the expected 5 m LOLA source resolution",
          ),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            prop(diagnostics.val, "terrainTextureSource"),
            v("lola-dem-moonsand-regolith-texture"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "scene3d.js terrain texture is not using the active LOLA regolith material",
          ),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            prop(diagnostics.val, "regolithMaterialModel"),
            v("lola-hillshade-moonsand-microcrater-pebbles-v1"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "scene3d.js did not expose the expected moonsand regolith material model",
          ),
        ]),
      )
    }
    if truthy(
        v(
          !same(
            prop(diagnostics.val, "earthriseLightingModel"),
            v("de440s-pck11-moon-observer-earthrise-v1"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "scene3d.js did not expose the expected observer-driven Earthrise lighting model",
          ),
        ]),
      )
    }
    earthrise_state.val = optional_method(
      diagnostics.val,
      "earthriseObserverState",
      [
        obj([
          ("timestamp_utc", v("2026-07-08T00:00:00Z")),
          ("sun_body_x", v(-0.15842296233381073)),
          ("sun_body_y", v(-0.9871822118971155)),
          ("sun_body_z", v(0.01932473853117367)),
          ("earth_body_x", v(0.9889677018904746)),
          ("earth_body_y", v(-0.12120074615222026)),
          ("earth_body_z", v(-0.08516609507085991)),
          ("sun_altitude_deg", v(-1.1265549209755907)),
          ("sun_azimuth_deg", v(260.7652210485689)),
          ("earth_altitude_deg", v(5.004653925341651)),
          ("earth_azimuth_deg", v(352.89179822233336)),
          ("earth_illuminated_fraction", v(0.5193368924173929)),
        ]),
      ],
    )
    if truthy(
        fallback(v(!truthy(earthrise_state.val)), () => {
          v(
            number(
              call(global_value("Math"), "abs", [
                v(
                  number(
                    call(
                      global_value("Math"),
                      "hypot",
                      spread([
                        v(
                          call(global_value("Array"), "from", [
                            prop(earthrise_state.val, "sunDirectionWorld"),
                          ]),
                        ),
                      ]).cast(),
                    ),
                  ) -
                  1.0,
                ),
              ]),
            ) >
            1.0e-9,
          )
        }),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v("scene3d.js did not normalize the observer Sun direction"),
        ]),
      )
    }
    if truthy(
        v(
          number(
            call(global_value("Math"), "abs", [
              v(
                number(prop(earthrise_state.val, "earthIlluminatedFraction")) -
                0.5193368924173929,
              ),
            ]),
          ) >
          1.0e-12,
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v("scene3d.js did not preserve the observer Earth phase"),
        ]),
      )
    }
    phase_from_observer_directions.val = v(
      (
        1.0 -
        number(
          call(prop(earthrise_state.val, "sunDirectionWorld"), "reduce", [
            v((sum : V, value : V, index : V) => {
              combine(
                sum,
                v(
                  number(value) *
                  number(
                    lookup(
                      prop(earthrise_state.val, "earthDirectionWorld"),
                      index,
                    ),
                  ),
                ),
              )
            }),
            v(0),
          ]),
        )
      ) /
      2.0,
    )
    if truthy(
        v(
          number(
            call(global_value("Math"), "abs", [
              v(
                number(phase_from_observer_directions.val) -
                number(prop(earthrise_state.val, "earthIlluminatedFraction")),
              ),
            ]),
          ) >
          1.0e-9,
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v("scene3d.js observer directions do not reproduce the Earth phase"),
        ]),
      )
    }
    if truthy(v(!truthy(opt(diagnostics.val, "moonphysReviewFrameEvidence")))) {
      return throw_value(
        make(global_value("Error"), [
          v("scene3d.js did not expose the Moonphys review evidence bridge"),
        ]),
      )
    }
    if truthy(v(!truthy(opt(diagnostics.val, "moonphysReviewTraceEvidence")))) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "scene3d.js did not expose the Moonphys review trace evidence bridge",
          ),
        ]),
      )
    }
    if truthy(
        v(!truthy(opt(diagnostics.val, "moonphysHingeMotorReplayEvidence"))),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "scene3d.js did not expose the Moonphys hinge motor replay evidence bridge",
          ),
        ]),
      )
    }
    if truthy(
        v(!truthy(opt(diagnostics.val, "moonphysMotionHingeReviewEvidence"))),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "scene3d.js did not expose the Moonphys motion hinge review evidence bridge",
          ),
        ]),
      )
    }
    cycle_seconds.val = v(
      1.0 / number(prop(prop(diagnostics.val, "rig"), "cycleHz")),
    )
    sample_count.val = if truthy(run_heavy_integration.val) {
      v(24)
    } else {
      v(8)
    }
    sample_times.val = call(global_value("Array"), "from", [
      obj([("length", sample_count.val)]),
      v((__value : V, i : V) => {
        v(number(i) * number(cycle_seconds.val) / number(sample_count.val))
      }),
    ])
    if truthy(run_heavy_integration.val) {
      let moonphys_trace = call(
        diagnostics.val,
        "moonphysReviewTraceEvidence",
        [prop(sample_times.val, "length")],
      )
      let hinge_trace = call(
        diagnostics.val,
        "moonphysHingeMotorReplayEvidence",
        [prop(sample_times.val, "length")],
      )
      let motion_hinge_review = call(
        diagnostics.val,
        "moonphysMotionHingeReviewEvidence",
        [prop(sample_times.val, "length")],
      )
      if truthy(
          v(
            !same(
              prop(moonphys_trace, "environment_id"),
              v("moon/lunar-surface"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("Moonphys review trace used an unexpected environment"),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(moonphys_trace, "frame_count"),
              prop(sample_times.val, "length"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys review trace frame count did not match runtime sampling",
            ),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(prop(moonphys_trace, "frames"), "length"),
              prop(sample_times.val, "length"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("Moonphys review trace frame list did not match runtime sampling"),
          ]),
        )
      }
      if truthy(
          call(prop(moonphys_trace, "frames"), "some", [
            v((frame : V) => {
              v(
                !same(
                  prop(prop(frame, "review"), "contact_count"),
                  prop(
                    prop(
                      prop(
                        call(diagnostics.val, "sampleRobotGeometry", [
                          prop(frame, "time_s"),
                        ]),
                        "diagnostics",
                      ),
                      "feet",
                    ),
                    "length",
                  ),
                ),
              )
            }),
          ]),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys review trace contains a frame with mismatched contact count",
            ),
          ]),
        )
      }
      if truthy(
          v(
            number(
              prop(prop(moonphys_trace, "envelope"), "max_total_normal_force_n"),
            ) <=
            0.0,
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys review trace did not report a positive normal-force envelope",
            ),
          ]),
        )
      }
      if truthy(
          v(
            number(
              prop(prop(moonphys_trace, "envelope"), "max_contact_torque_nm"),
            ) <=
            0.0,
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("Moonphys review trace did not report a contact torque envelope"),
          ]),
        )
      }
      if truthy(
          v(
            number(prop(prop(moonphys_trace, "envelope"), "max_pressure_pa")) <=
            0.0,
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("Moonphys review trace did not report a pressure envelope"),
          ]),
        )
      }
      if truthy(
          v(
            number(
              prop(
                prop(moonphys_trace, "envelope"),
                "max_center_of_mass_speed_mps",
              ),
            ) <=
            0.0,
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("Moonphys review trace did not report COM speed accounting"),
          ]),
        )
      }
      if truthy(
          v(
            number(
              prop(
                prop(moonphys_trace, "envelope"),
                "max_linear_momentum_kg_mps",
              ),
            ) <=
            0.0,
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("Moonphys review trace did not report linear momentum accounting"),
          ]),
        )
      }
      if truthy(
          v(
            number(
              prop(
                prop(moonphys_trace, "envelope"),
                "max_linear_kinetic_energy_j",
              ),
            ) <=
            0.0,
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys review trace did not report linear kinetic energy accounting",
            ),
          ]),
        )
      }
      if truthy(
          fallback(
            v(
              number(
                prop(
                  prop(moonphys_trace, "envelope"),
                  "max_friction_utilization",
                ),
              ) <=
              0.0,
            ),
            () => {
              v(
                number(
                  prop(
                    prop(moonphys_trace, "envelope"),
                    "max_friction_utilization",
                  ),
                ) >=
                1.0,
              )
            },
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys review trace friction utilization envelope is outside the expected walking range",
            ),
          ]),
        )
      }
      if truthy(
          v(!same(prop(hinge_trace, "environment_id"), v("moon/lunar-surface"))),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("Moonphys hinge motor trace used an unexpected environment"),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(hinge_trace, "sample_source"),
              v("moonrobo-authored-motor-frames"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys hinge motor trace did not use MoonRobo authored motor frames",
            ),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              opt(prop(hinge_trace, "limit_source"), "urdf_path"),
              v("../moonrobo/examples/noetix-e1/model/robot.urdf"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys hinge motor trace did not cite the MoonRobo Noetix URDF limit source",
            ),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              opt(prop(hinge_trace, "limit_source"), "robot_profile_path"),
              v("../moonrobo/examples/noetix-e1/robot.json"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys hinge motor trace did not cite the MoonRobo Noetix robot profile",
            ),
          ]),
        )
      }
      if truthy(
          fallback(
            v(
              !same(
                prop(hinge_trace, "frame_count"),
                prop(sample_times.val, "length"),
              ),
            ),
            () => {
              v(
                !same(
                  prop(hinge_trace, "motor_frame_count"),
                  prop(sample_times.val, "length"),
                ),
              )
            },
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys hinge motor trace frame count did not match runtime sampling",
            ),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(prop(hinge_trace, "frames"), "length"),
              prop(sample_times.val, "length"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys hinge motor trace frame list did not match runtime sampling",
            ),
          ]),
        )
      }
      let hinge_joint_ids = make(global_value("Set"), [
        call(prop(hinge_trace, "frames"), "flatMap", [
          v((frame : V) => {
            call(prop(frame, "steps"), "map", [
              v((step : V) => prop(step, "joint_id")),
            ])
          }),
        ]),
      ])
      for
        joint_id in entries(
          sequence([
            v("leg_l1_joint"),
            v("leg_l4_joint"),
            v("leg_l6_joint"),
            v("leg_r1_joint"),
            v("leg_r4_joint"),
            v("leg_r6_joint"),
            v("arm_l1_joint"),
            v("arm_l4_joint"),
            v("arm_r1_joint"),
            v("arm_r4_joint"),
          ]),
        ) {
        if truthy(v(!truthy(call(hinge_joint_ids, "has", [joint_id])))) {
          return throw_value(
            make(global_value("Error"), [
              v(
                "Moonphys hinge motor trace did not include URDF joint " +
                string(joint_id),
              ),
            ]),
          )
        }
      }
      if truthy(v(number(prop(hinge_trace, "joint_count")) < 10.0)) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys hinge motor trace did not include the expected biped joints",
            ),
          ]),
        )
      }
      if truthy(
          v(
            number(prop(hinge_trace, "driven_joint_count")) <=
            number(prop(hinge_trace, "frame_count")),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys hinge motor trace did not drive enough joints across the sampled walk",
            ),
          ]),
        )
      }
      if truthy(
          fallback(v(!same(prop(hinge_trace, "review_count"), v(0))), () => {
            v(
              !same(
                prop(hinge_trace, "status"),
                v("world-heightfield-hinge-motor-trace-driven"),
              ),
            )
          }),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys hinge motor trace reported review status: " +
              string(prop(hinge_trace, "status")),
            ),
          ]),
        )
      }
      if truthy(
          fallback(
            v(number(prop(hinge_trace, "max_abs_angle_delta_rad")) <= 0.0),
            () => {
              v(
                number(prop(hinge_trace, "max_abs_velocity_delta_rad_s")) <= 0.0,
              )
            },
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys hinge motor trace did not report joint motion envelopes",
            ),
          ]),
        )
      }
      if truthy(
          fallback(
            v(number(prop(hinge_trace, "max_abs_commanded_torque_nm")) <= 0.0),
            () => v(number(prop(hinge_trace, "total_absolute_work_j")) <= 0.0),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys hinge motor trace did not report motor torque/work envelopes",
            ),
          ]),
        )
      }
      if truthy(
          call(prop(hinge_trace, "frames"), "some", [
            v((frame : V) => {
              call(prop(frame, "steps"), "some", [
                v((step : V) => {
                  v(!same(prop(step, "status"), v("joint-commanded")))
                }),
              ])
            }),
          ]),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("Moonphys hinge motor trace contains a joint command review"),
          ]),
        )
      }
      if truthy(
          call(prop(hinge_trace, "frames"), "some", [
            v((frame : V) => {
              call(prop(frame, "steps"), "some", [
                v((step : V) => {
                  v(
                    number(
                      call(global_value("Math"), "abs", [
                        prop(step, "target_velocity_rad_s"),
                      ]),
                    ) >
                    number(
                      combine(
                        prop(prop(step, "limit"), "max_velocity_rad_s"),
                        v(0.000001),
                      ),
                    ),
                  )
                }),
              ])
            }),
          ]),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("Moonphys hinge motor trace exceeded a URDF joint velocity limit"),
          ]),
        )
      }
      if truthy(
          call(prop(hinge_trace, "frames"), "some", [
            v((frame : V) => {
              call(prop(frame, "steps"), "some", [
                v((step : V) => {
                  v(
                    number(
                      call(global_value("Math"), "abs", [
                        prop(step, "commanded_torque_nm"),
                      ]),
                    ) >
                    number(
                      combine(
                        prop(prop(step, "limit"), "max_torque_nm"),
                        v(0.000001),
                      ),
                    ),
                  )
                }),
              ])
            }),
          ]),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("Moonphys hinge motor trace exceeded a URDF joint effort limit"),
          ]),
        )
      }
      if truthy(
          fallback(
            v(
              !same(
                prop(motion_hinge_review, "status"),
                v("motion-hinge-replay-review-ready"),
              ),
            ),
            () => v(!truthy(prop(motion_hinge_review, "ready"))),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys motion hinge review was not ready: " +
              string(prop(motion_hinge_review, "status")),
            ),
          ]),
        )
      }
      if truthy(
          fallback(
            v(
              !same(
                prop(motion_hinge_review, "motion_frame_count"),
                prop(moonphys_trace, "frame_count"),
              ),
            ),
            () => {
              v(
                !same(
                  prop(motion_hinge_review, "hinge_frame_count"),
                  prop(hinge_trace, "frame_count"),
                ),
              )
            },
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("Moonphys motion hinge review did not align frame counts"),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(motion_hinge_review, "driven_joint_count"),
              prop(hinge_trace, "driven_joint_count"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys motion hinge review did not carry hinge driven joint evidence",
            ),
          ]),
        )
      }
      if truthy(
          v(
            number(
              prop(motion_hinge_review, "max_motion_linear_momentum_kg_mps"),
            ) <=
            0.0,
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys motion hinge review did not carry motion linear momentum evidence",
            ),
          ]),
        )
      }
      if truthy(
          v(
            number(
              prop(motion_hinge_review, "max_motion_linear_kinetic_energy_j"),
            ) <=
            0.0,
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys motion hinge review did not carry motion kinetic energy evidence",
            ),
          ]),
        )
      }
    }
    max_support_joint_correction.val = v(0)
    max_terrain_range.val = v(0)
    max_patch_range.val = v(0)
    max_toe_roll.val = v(0)
    max_torso_counter_rotation.val = v(0)
    expected_foot_roles.val = make(global_value("Set"), [
      sequence([
        v("contact"),
        v("loading"),
        v("stance"),
        v("passing"),
        v("swing"),
        v("release"),
      ]),
    ])
    for time in entries(sample_times.val) {
      let frame = prop(
        call(diagnostics.val, "sampleRobotGeometry", [time]),
        "diagnostics",
      )
      let moonphys_frame = if truthy(run_heavy_integration.val) {
        call(diagnostics.val, "moonphysReviewFrameEvidence", [frame])
      } else {
        absent
      }
      let support_corrections = lookup(
        prop(prop(frame, "ik"), "jointCorrections"),
        prop(frame, "supportFoot"),
      )
      let correction_magnitude = combine(
        combine(
          call(global_value("Math"), "abs", [prop(support_corrections, "hip")]),
          call(global_value("Math"), "abs", [prop(support_corrections, "knee")]),
        ),
        call(global_value("Math"), "abs", [prop(support_corrections, "ankle")]),
      )
      ({
        max_support_joint_correction.val = call(global_value("Math"), "max", [
          max_support_joint_correction.val,
          correction_magnitude,
        ])
        max_support_joint_correction.val
      })
      |> ignore
      if truthy(v(!same(prop(prop(frame, "quality"), "status"), v("pass")))) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "gait quality failed at " +
              string(time) +
              "s: " +
              string(
                call(global_value("JSON"), "stringify", [
                  prop(prop(frame, "quality"), "statuses"),
                ]),
              ),
            ),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(prop(prop(frame, "quality"), "statuses"), "terrainContact"),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("terrain contact failed at " + string(time) + "s"),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(prop(prop(frame, "quality"), "statuses"), "contactPatch"),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("contact patch failed at " + string(time) + "s"),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(prop(prop(frame, "quality"), "statuses"), "nonFlatTerrain"),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("non-flat terrain evidence failed at " + string(time) + "s"),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(
                prop(prop(frame, "quality"), "statuses"),
                "jointIkCorrection",
              ),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("joint IK correction failed at " + string(time) + "s"),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(
                prop(prop(frame, "quality"), "statuses"),
                "supportSoleAlignment",
              ),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "support sole alignment failed at " +
              string(time) +
              "s: " +
              string(
                call(global_value("JSON"), "stringify", [
                  prop(prop(frame, "quality"), "supportSoleAlignment"),
                ]),
              ),
            ),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(prop(prop(frame, "quality"), "statuses"), "toeRoll"),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("toe roll failed at " + string(time) + "s"),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(
                prop(prop(frame, "quality"), "statuses"),
                "torsoCounterRotation",
              ),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("torso counter-rotation failed at " + string(time) + "s"),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(
                prop(prop(frame, "quality"), "statuses"),
                "footPhaseCoverage",
              ),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "foot phase coverage failed at " +
              string(time) +
              "s: " +
              string(
                call(global_value("JSON"), "stringify", [
                  prop(
                    prop(prop(frame, "quality"), "footPhaseCoverage"),
                    "missing",
                  ),
                ]),
              ),
            ),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(
                prop(prop(frame, "quality"), "statuses"),
                "stanceFootWorldLock",
              ),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "visible stance foot stability failed at " +
              string(time) +
              "s: " +
              string(
                call(global_value("JSON"), "stringify", [
                  prop(prop(frame, "quality"), "footLockDrift"),
                ]),
              ),
            ),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(
                prop(prop(frame, "quality"), "statuses"),
                "footWorldMotionContinuity",
              ),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "foot world motion continuity failed at " +
              string(time) +
              "s: " +
              string(
                call(global_value("JSON"), "stringify", [
                  prop(prop(frame, "quality"), "footWorldMotionContinuity"),
                ]),
              ),
            ),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(
                prop(prop(frame, "quality"), "statuses"),
                "rootCorrectionContinuity",
              ),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "root correction continuity failed at " +
              string(time) +
              "s: " +
              string(
                call(global_value("JSON"), "stringify", [
                  prop(prop(frame, "quality"), "rootCorrectionContinuity"),
                ]),
              ),
            ),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(
                prop(prop(frame, "quality"), "statuses"),
                "flatTerrainPreservation",
              ),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "flat terrain preservation failed at " +
              string(time) +
              "s: " +
              string(
                call(global_value("JSON"), "stringify", [
                  prop(prop(frame, "quality"), "flatTerrainPreservation"),
                ]),
              ),
            ),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(
                prop(prop(frame, "quality"), "statuses"),
                "swingFootClearance",
              ),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "swing foot clearance failed at " +
              string(time) +
              "s: " +
              string(
                call(global_value("JSON"), "stringify", [
                  prop(prop(frame, "quality"), "swingFootClearance"),
                ]),
              ),
            ),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(
                prop(prop(frame, "quality"), "statuses"),
                "visualLinkAttachments",
              ),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "visual link attachment failed at " +
              string(time) +
              "s: " +
              string(
                call(global_value("JSON"), "stringify", [
                  prop(prop(frame, "quality"), "visualLinkAttachments"),
                ]),
              ),
            ),
          ]),
        )
      }
      let debug_base_visual_link = call(
        prop(prop(prop(frame, "quality"), "visualLinkAttachments"), "links"),
        "find",
        [v((link : V) => v(same(prop(link, "linkId"), v("base_link"))))],
      )
      if truthy(
          fallback(
            v(!same(opt(debug_base_visual_link, "geometry"), v("box"))),
            () => {
              v(
                !truthy(
                  call(prop(debug_base_visual_link, "source"), "includes", [
                    v("debug box"),
                  ]),
                ),
              )
            },
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "debug base_link did not remain boxed at " +
              string(time) +
              "s: " +
              string(
                call(global_value("JSON"), "stringify", [debug_base_visual_link]),
              ),
            ),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(
                prop(prop(frame, "quality"), "statuses"),
                "e1AssemblyVisualAttachments",
              ),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "E1 assembly visual attachment failed at " +
              string(time) +
              "s: " +
              string(
                call(global_value("JSON"), "stringify", [
                  prop(prop(frame, "quality"), "e1AssemblyVisualAttachments"),
                ]),
              ),
            ),
          ]),
        )
      }
      if truthy(
          fallback(
            v(
              !same(
                prop(
                  prop(prop(frame, "quality"), "e1AssemblyVisualAttachments"),
                  "expectedCount",
                ),
                v(25),
              ),
            ),
            () => {
              v(
                !same(
                  prop(
                    prop(prop(frame, "quality"), "e1AssemblyVisualAttachments"),
                    "attachedCount",
                  ),
                  v(25),
                ),
              )
            },
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "E1 assembly duplicate did not attach all 25 URDF STL visuals at " +
              string(time) +
              "s: " +
              string(
                call(global_value("JSON"), "stringify", [
                  prop(prop(frame, "quality"), "e1AssemblyVisualAttachments"),
                ]),
              ),
            ),
          ]),
        )
      }
      let e1_base_visual_link = call(
        prop(
          prop(prop(frame, "quality"), "e1AssemblyVisualAttachments"),
          "links",
        ),
        "find",
        [v((link : V) => v(same(prop(link, "linkId"), v("base_link"))))],
      )
      if truthy(
          fallback(
            fallback(
              v(!same(opt(e1_base_visual_link, "geometry"), v("mesh"))),
              () => {
                v(
                  !truthy(
                    optional_method(
                      prop(e1_base_visual_link, "meshPath"),
                      "endsWith",
                      [v("base_link.STL")],
                    ),
                  ),
                )
              },
            ),
            () => v(!same(prop(e1_base_visual_link, "attached"), v(true))),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "E1 assembly base_link did not attach from STL mesh at " +
              string(time) +
              "s: " +
              string(
                call(global_value("JSON"), "stringify", [e1_base_visual_link]),
              ),
            ),
          ]),
        )
      }
      if truthy(
          v(
            !same(
              prop(prop(prop(frame, "quality"), "statuses"), "limbForwardBend"),
              v("pass"),
            ),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "limb forward-bend convention failed at " +
              string(time) +
              "s: " +
              string(
                call(global_value("JSON"), "stringify", [
                  prop(prop(frame, "quality"), "limbForwardBend"),
                ]),
              ),
            ),
          ]),
        )
      }
      if truthy(
          fallback(
            v(
              !truthy(
                call(prop(frame, "gaitPhaseLabel"), "includes", [
                  prop(frame, "supportFoot"),
                ]),
              ),
            ),
            () => {
              v(
                !truthy(
                  call(prop(frame, "gaitPhaseLabel"), "includes", [
                    prop(frame, "swingFoot"),
                  ]),
                ),
              )
            },
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "gait phase label did not cite support/swing feet at " +
              string(time) +
              "s",
            ),
          ]),
        )
      }
      for foot_name in entries(sequence([v("left"), v("right")])) {
        let foot = lookup(prop(frame, "footChannels"), foot_name)
        if truthy(
            v(
              !truthy(
                call(expected_foot_roles.val, "has", [prop(foot, "role")]),
              ),
            ),
          ) {
          return throw_value(
            make(global_value("Error"), [
              v(
                "unexpected " +
                string(foot_name) +
                " foot role at " +
                string(time) +
                "s: " +
                string(prop(foot, "role")),
              ),
            ]),
          )
        }
      }
      if truthy(
          then_value(moonphys_frame, () => {
            v(
              !same(
                prop(prop(moonphys_frame, "environment"), "environment_id"),
                v("moon/lunar-surface"),
              ),
            )
          }),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys review frame used unexpected environment at " +
              string(time) +
              "s",
            ),
          ]),
        )
      }
      if truthy(
          then_value(moonphys_frame, () => {
            v(
              !same(
                prop(moonphys_frame, "contact_count"),
                prop(prop(frame, "feet"), "length"),
              ),
            )
          }),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys review frame contact count mismatch at " +
              string(time) +
              "s",
            ),
          ]),
        )
      }
      if truthy(
          then_value(moonphys_frame, () => {
            v(number(prop(moonphys_frame, "active_footprint_count")) <= 0.0)
          }),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys review frame has no active support footprint at " +
              string(time) +
              "s",
            ),
          ]),
        )
      }
      if truthy(
          then_value(moonphys_frame, () => {
            call(prop(moonphys_frame, "contacts"), "some", [
              v((contact : V) => {
                v(number(prop(prop(contact, "patch"), "sample_count")) < 4.0)
              }),
            ])
          }),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys review frame has an undersampled contact patch at " +
              string(time) +
              "s",
            ),
          ]),
        )
      }
      if truthy(
          then_value(moonphys_frame, () => {
            v(
              !truthy(
                call(prop(moonphys_frame, "contacts"), "some", [
                  v((contact : V) => {
                    then_value(prop(prop(contact, "footprint"), "active"), () => {
                      v(scalar(prop(contact, "applied_force_n"), "z") > 0.0)
                    })
                  }),
                ]),
              ),
            )
          }),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v(
              "Moonphys review frame has no loaded active contact at " +
              string(time) +
              "s",
            ),
          ]),
        )
      }
      ({
        max_terrain_range.val = call(global_value("Math"), "max", [
          max_terrain_range.val,
          prop(prop(frame, "terrain"), "heightRangeM"),
        ])
        max_terrain_range.val
      })
      |> ignore
      ({
        max_patch_range.val = call(global_value("Math"), "max", [
          max_patch_range.val,
          prop(prop(frame, "quality"), "maxContactPatchRange"),
        ])
        max_patch_range.val
      })
      |> ignore
      ({
        max_toe_roll.val = call(global_value("Math"), "max", [
          max_toe_roll.val,
          prop(prop(frame, "quality"), "toeRoll"),
        ])
        max_toe_roll.val
      })
      |> ignore
      ({
        max_torso_counter_rotation.val = call(global_value("Math"), "max", [
          max_torso_counter_rotation.val,
          prop(prop(frame, "quality"), "torsoCounterRotation"),
        ])
        max_torso_counter_rotation.val
      })
      |> ignore
      if truthy(
          v(
            number(prop(prop(frame, "quality"), "supportClearanceError")) >
            number(prop(prop(diagnostics.val, "rig"), "supportClearanceMaxM")),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("support clearance error exceeded bound at " + string(time) + "s"),
          ]),
        )
      }
      if truthy(
          v(
            number(
              call(global_value("Math"), "abs", [
                prop(prop(frame, "ik"), "pelvisCorrectionM"),
              ]),
            ) >
            number(prop(prop(diagnostics.val, "rig"), "pelvisCorrectionMaxM")),
          ),
        ) {
        return throw_value(
          make(global_value("Error"), [
            v("pelvis correction exceeded bound at " + string(time) + "s"),
          ]),
        )
      }
    }
    if truthy(v(number(max_support_joint_correction.val) <= 0.001)) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "sampled gait never applied a meaningful support-leg joint correction",
          ),
        ]),
      )
    }
    if truthy(v(number(max_terrain_range.val) <= 0.01)) {
      return throw_value(
        make(global_value("Error"), [
          v(
            "sampled terrain never produced meaningful non-flat height variation",
          ),
        ]),
      )
    }
    if truthy(v(number(max_patch_range.val) <= 0.0)) {
      return throw_value(
        make(global_value("Error"), [
          v("sampled contact patches did not report terrain height range"),
        ]),
      )
    }
    if truthy(
        v(
          number(max_toe_roll.val) <
          number(prop(prop(diagnostics.val, "rig"), "toeRollMinRad")),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v("sampled gait never produced a visible toe-off/contact foot roll"),
        ]),
      )
    }
    if truthy(
        v(
          number(max_torso_counter_rotation.val) <
          number(
            prop(prop(diagnostics.val, "rig"), "torsoCounterRotationMinRad"),
          ),
        ),
      ) {
      return throw_value(
        make(global_value("Error"), [
          v("sampled gait never produced visible torso counter-rotation"),
        ]),
      )
    }
    if truthy(v(!truthy(run_heavy_integration.val))) {
      call(global_value("console"), "log", [
        v(
          "Rabbita gait fast contract passed: " +
          string(
            combine(
              combine(
                combine(
                  combine(
                    combine(
                      prop(scene_contracts.val, "length"),
                      prop(plan_contracts.val, "length"),
                    ),
                    prop(operator_contracts.val, "length"),
                  ),
                  prop(operator_style_contracts.val, "length"),
                ),
                prop(operator_runtime_contracts.val, "length"),
              ),
              prop(bootstrap_contracts.val, "length"),
            ),
          ) +
          " contracts, " +
          string(prop(sample_times.val, "length")) +
          " runtime samples, viewport mesh reduction gate",
        ),
      ])
      |> ignore
      call(global_value("process"), "exit", [v(0)]) |> ignore
    }
    check_dir.val = invoke(
      prop(prop(api_bindings, "dependency_2"), "fileURLToPath"),
      [
        make(global_value("URL"), [
          v("."),
          prop(prop(api_bindings, "meta"), "url"),
        ]),
      ],
    )
    run_gate(
      prop(global_value("process"), "execPath"),
      sequence([v("export-rabbita-gait-evidence.mjs"), v("--check")]),
      check_dir.val,
      v("generated Rabbita gait evidence is stale"),
    )
    |> ignore
    run_gate(
      prop(global_value("process"), "execPath"),
      sequence([v("export-moonrobo-contract.mjs"), v("--check")]),
      check_dir.val,
      v("generated MoonRobo Noetix contract bridge is stale"),
    )
    |> ignore
    run_gate(
      prop(global_value("process"), "execPath"),
      sequence([v("check-live-moonrobo-suite.mjs")]),
      check_dir.val,
      v("live MoonRobo suite evidence gate"),
    )
    |> ignore
    run_gate(
      prop(global_value("process"), "execPath"),
      sequence([v("check-live-suite-payload.mjs")]),
      check_dir.val,
      v("live suite payload command gate"),
    )
    |> ignore
    run_gate(
      coalesce(prop(prop(global_value("process"), "env"), "MOON_BIN"), () => {
        v("moon")
      }),
      sequence([
        v("test"),
        v("src/suite_adapter_preview"),
        v("--target"),
        v("js"),
      ]),
      repo_root.val,
      v("compiled Moonphys gate"),
    )
    |> ignore
    call(global_value("console"), "log", [
      v(
        "Rabbita gait heavy contract passed: " +
        string(
          combine(
            combine(
              combine(
                combine(
                  combine(
                    prop(scene_contracts.val, "length"),
                    prop(plan_contracts.val, "length"),
                  ),
                  prop(operator_contracts.val, "length"),
                ),
                prop(operator_style_contracts.val, "length"),
              ),
              prop(operator_runtime_contracts.val, "length"),
            ),
            prop(bootstrap_contracts.val, "length"),
          ),
        ) +
        " contracts, " +
        string(prop(sample_times.val, "length")) +
        " runtime samples, generated evidence gate, MoonRobo contract gate, live MoonRobo suite gate, live suite payload command gate, compiled Moonphys gate",
      ),
    ])
    |> ignore
    obj([])
  })
}
