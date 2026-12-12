import { spawnSync } from 'node:child_process'
import { readdirSync, readFileSync } from 'node:fs'
import { fileURLToPath } from 'node:url'

const scene = readFileSync(new URL('./scene3d.js', import.meta.url), 'utf8')
const sceneShell = readFileSync(new URL('./scene-shell.js', import.meta.url), 'utf8')
const moonGlobe = readFileSync(new URL('./moon-globe.js', import.meta.url), 'utf8')
const renderLifecycle = readFileSync(new URL('./render-lifecycle.js', import.meta.url), 'utf8')
const gaitClip = readFileSync(new URL('./gait-clip.js', import.meta.url), 'utf8')
const generatedClip = readFileSync(new URL('./generated-moonrobo-noetix-clip.js', import.meta.url), 'utf8')
const liveRuntimeClip = readFileSync(new URL('./.generated/live-moonrobo-noetix-clip.js', import.meta.url), 'utf8')
const e1AssemblyBridge = readFileSync(new URL('./.generated/e1-asm-assembly.js', import.meta.url), 'utf8')
const operatorUiDirectory = new URL('./main/', import.meta.url)
const operatorUi = readdirSync(operatorUiDirectory)
  .filter(name => name.endsWith('.mbt'))
  .sort()
  .map(name => readFileSync(new URL(name, operatorUiDirectory), 'utf8'))
  .join('\n')
const operatorStyles = readFileSync(new URL('./styles.css', import.meta.url), 'utf8')
const operatorRuntime = readFileSync(new URL('./operator-ui.js', import.meta.url), 'utf8')
const bootstrap = readFileSync(new URL('./bootstrap.js', import.meta.url), 'utf8')
const plan = readFileSync(new URL('../../docs/ANIMATION_FIRST_LOCOMOTION_PLAN.md', import.meta.url), 'utf8')
const repoRoot = fileURLToPath(new URL('../..', import.meta.url))
const gaitRuntimeSource = `${liveRuntimeClip}\n${e1AssemblyBridge}\n${gaitClip}\n${scene}\n${sceneShell}\n${moonGlobe}\n${renderLifecycle}`
const generatedSnapshotSource = generatedClip
const runHeavyIntegration = process.argv.includes('--heavy') || process.env.RABBITA_GAIT_HEAVY === '1'

const sceneContracts = [
  'walkPipeline',
  'gaitQualityStatus',
  'authoredJointSamples',
  'authoredMotion',
  'jointSamples',
  'jointCorrectionReport',
  'correctedFootTargets',
  'terrainContactProbes',
  'contactPatches',
  'terrainProfileReport',
  'moonphysReviewFrame',
  'moonphysReviewTrace',
  'moonphysHingeMotorTrace',
  'moonphysMotionHingeReview',
  'NOETIX_URDF_LIMIT_SOURCE',
  'leg_l1_joint',
  'arm_l1_joint',
  'FOOT_PHASE_SEQUENCE',
  'gaitPhaseLabel',
  'footPhaseChannels',
  'footPhaseCoverageStatus',
  'stanceFootWorldLockStatus',
  'stanceFootWorldDrift',
  'footWorldMotionContinuityStatus',
  'footWorldMotionContinuity',
  'footLockRootCorrection',
  'rootCorrectionContinuityStatus',
  'rootCorrectionContinuity',
  'flatTerrainPreservationStatus',
  'flatTerrainPreservation',
  'swingFootClearanceStatus',
  'swingFootClearance',
  'visualAttachmentStatus',
  'visualLinkAttachments',
  'e1AssemblyVisualAttachmentStatus',
  'e1AssemblyVisualAttachments',
  'E1_ASM_DUPLICATE_OFFSET_X',
  'E1_ASM_ASSEMBLY',
  'e1-asm-assembly.js',
  'e1-asm-25-stl-assembly-ready',
  'moonrend-stl-scene-graph',
  'robot-rig-moonrend-rendered',
  'moonmoon-third-person-3d',
  'moonmoon-adapter-preview',
  'moon-terrain-switch',
  'non-authoritative-mission-gated',
  'moon-focus-site',
  'moon-reset-view',
  'moon-toggle-orbit',
  'u_sun_direction',
  'lightingTimestamp',
  'sunBodyFixed',
  'lightingOrientationSource',
  'prefers-reduced-motion: reduce',
  'canvasRenderActive',
  'startCanvasRenderLoop',
  'renderPaused',
  'renderDisposed',
  'pausedFrames',
  'renderResumedCount',
  'third-person-moon-walk-rendered',
  'moonrend-third-person-moon-terrain',
  'endless-e1-on-lunar-heightfield',
  'first_trusted_square_lola_5m_129.json',
  'LOLA_TERRAIN_HEIGHT_SCALE',
  'LOLA_TERRAIN_TEXTURE_SOURCE',
  'lola-dem-moonsand-regolith-texture',
  'LOLA_TERRAIN_TEXTURE_SIZE',
  'LOLA_TERRAIN_COLOR_REPEAT',
  'LOLA_TERRAIN_BUMP_REPEAT',
  'LOLA_REGOLITH_MATERIAL_MODEL',
  'lola-hillshade-moonsand-microcrater-pebbles-v1',
  'createLolaRegolithTexture',
  'createLolaRegolithBumpTexture',
  'bumpMap',
  'bumpScale',
  'regolithMaterialModel',
  'terrainTextureResolutionPx',
  'terrainColorTextureRepeat',
  'terrainBumpTextureRepeat',
  'LOLA_TERRAIN_MOTION_MODEL',
  'world-progress-lola-dem',
  'LOLA_DISTANT_RIDGE_MODEL',
  'lola-dem-distant-ridges',
  'CanvasTexture',
  'terrainMotionModel',
  'lolaWorldProgressM',
  'distantRidgeModel',
  'distantRidgeStatus',
  'terrainSourceProduct',
  'terrainSourceResolutionM',
  'terrainTextureSource',
  'earthrise-backdrop',
  'panelBackdrop',
  'EARTHRISE_TEXTURE_SOURCE',
  'earth-atmos-2048-real-texture',
  'earthriseTextureSource',
  'EARTHRISE_LIGHTING_MODEL',
  'de440s-pck11-moon-observer-earthrise-v1',
  'EARTHRISE_TEXTURE_ROTATION_MODEL',
  'gmst-utc-texture-orientation-v1',
  'EARTHRISE_DISTANCE_M',
  'EARTHRISE_RADIUS_M',
  'EARTHRISE_NIGHT_FILL',
  'EARTHRISE_DAY_BOOST',
  'EARTHRISE_READABLE_NIGHT_FILL',
  'EARTHRISE_READABLE_DAY_BOOST',
  'earthriseObserverState',
  'localSkyDirection',
  'createEarthMaterial',
  'updateEarthriseLighting',
  'updateEarthriseMode',
  'updateEarthrisePosition',
  'earthriseLightingModel',
  'earthriseLightingMode',
  'earthriseLightingTimestamp',
  'earthriseLightingSampleIndex',
  'earthriseSceneVectorFrame',
  'LOCAL_ENU_SCENE_X_EAST_Y_UP_Z_NORTH',
  'earthriseObserverLatitudeDeg',
  'earthriseObserverLongitudeDeg',
  'earthriseLocalNormalWorld',
  'earthriseCameraDirectionWorld',
  'earthriseSunBodyFixed',
  'earthriseEarthBodyFixed',
  'earthriseSunDirectionWorld',
  'earthriseEarthDirectionWorld',
  'earthriseEarthIlluminatedFraction',
  'earthriseEarthAltitudeDeg',
  'earthriseEarthAzimuthDeg',
  'earthriseTextureRotationModel',
  'moonmoon:lighting-sample-change',
  'moonmoon:lighting-mode-change',
  'LUNAR_SURFACE_VISUAL_MODEL',
  'curved-lunar-cap',
  'lunarSurfaceVisualModel',
  'OrbitControls',
  "import('./scene3d.js')",
  'mountAdapterPreview',
  'disposeRendScene',
  'full-stl-source-indexed',
  'convex-hull-plus-sampled-stl',
  'sampled-stl-convex-rigid-hull',
  'viewport-voxel-area-silhouette-v1',
  'e1FullStlStatus',
  'e1RenderDetailMode',
  'e1MeshReductionAlgorithm',
  'visualMeshAssetStatus',
  'visualMeshAssets',
  'visual_mesh_assets',
  "geometry: 'mesh'",
  'base_link.STL',
  'limbForwardBendStatus',
  'limbForwardBend',
  'ikCorrectionReport',
  'terrainContactStatus',
  'contactPatchStatus',
  'nonFlatTerrainStatus',
  'ikCorrectionStatus',
  'jointIkStatus',
  'supportSoleAlignmentStatus',
  'kneeRoleContrastStatus',
  'armCounterSwingStatus',
  'toeRollStatus',
  'torsoCounterRotationStatus',
  'rollPitch',
  'torsoCounterRotation',
  'MOONROBO_NOETIX_WALK_CLIP',
  'NOETIX_WALK_CLIP',
  'authored_joint_samples',
  'authored_motion_samples',
  'authored_motor_frames',
  'live-moonrobo-noetix-clip.js',
  'MOONROBO_NOETIX_LIVE_SUITE_EVIDENCE',
]

const planContracts = [
  'terrain contact probe',
  'contact patches',
  'terrain-corrected target',
  'FK endpoint',
  'hip/knee/ankle correction',
  'support sole alignment',
  'phase labels: `contact`, `loading`, `stance`, `passing`, `swing`, `release`',
  'foot lock',
  'visible stance foot world delta stays near zero',
  'full foot world motion remains continuous through lift-off, release, and loop wrap',
  'root correction remains continuous through support transfer',
  'flat-terrain preservation',
  'swing foot clearance',
  'visual mesh or primitive attachment per link',
  'toe-off/contact ankle curve',
  'arm lag and counter-swing',
  'torso/waist counter-rotation',
  'forward-bend convention',
]

const operatorContracts = [
  'operator-shell',
  'lunar-stage',
  'decision-rail',
  'moonmoon-globe-3d',
  'moonmoon-terrain-3d',
  'moon-focus-site',
  'moon-reset-view',
  'moon-toggle-orbit',
  'moon-lighting-time-index',
  'moon-lighting-mode',
  'moon-lighting-altitude',
  'evidence-dossier',
  'moonmoon-adapter-preview',
  'explicit non-authoritative simulation',
  'route-inspect-',
  'terrain-cell-r',
  'operator-route-context',
  'operator-illumination-status',
  'operator-illumination-sunlit',
  'operator-illumination-dark',
  'operator-illumination-energy',
  'operator-illumination-clearance',
  'operator-illumination-evidence',
  'operator-window-range',
  'operator-window-status',
  'operator-window-sunlit',
  'operator-window-dark',
  'operator-window-energy',
  'operator-window-clearance',
  'operator-horizon-bar-',
  'azimuth horizon profile',
  'operator-selected-cell',
  'decision-overview',
  'rail-disclosure',
  'candidate_status_label',
]

const operatorStyleContracts = [
  '100dvh',
  'min-width: 0',
  '.evidence-dossier:not([open]) > .evidence-body',
  '.adapter-preview:not([open]) > .adapter-body',
  '@media (prefers-reduced-motion: reduce)',
  '.route-choice.active',
  '.terrain-cell-choice',
  '.stage-lighting',
  '.decision-overview',
  '.rail-disclosure',
  '.icon-control',
]

const operatorRuntimeContracts = [
  '__moonmoonBindOperatorUi',
  'missionSelectedRouteId',
  'inspectedRouteId',
  '__moonmoonTerrainController',
  'selectRoute',
  'operator-illumination-window',
  'recommended_window',
  'updateHorizonProfile',
  'selectCell',
  'setCandidateStatus',
  'createIcons',
]

const bootstrapContracts = [
  "import '/scene-shell.js'",
]

const removedUiContracts = [
  'moon-console-page',
  'mission-chat-panel',
  'mission-shortcut',
  'mission-settings',
  'robot-drawer',
  'mission-drawer',
  'moonmoon-robot-3d',
]

function requireText(source, token, label) {
  if (!source.includes(token)) {
    throw new Error(`${label} is missing required gait contract: ${token}`)
  }
}

for (const token of sceneContracts) {
  requireText(gaitRuntimeSource, token, 'gait runtime source')
}

requireText(generatedSnapshotSource, 'export const MOONROBO_NOETIX_WALK_CLIP', 'generated MoonRobo snapshot source')

for (const token of planContracts) {
  requireText(plan, token, 'ANIMATION_FIRST_LOCOMOTION_PLAN.md')
}

for (const token of operatorContracts) {
  requireText(operatorUi, token, 'canonical operator UI')
}

for (const token of operatorStyleContracts) {
  requireText(operatorStyles, token, 'canonical operator CSS')
}

for (const token of operatorRuntimeContracts) {
  requireText(operatorRuntime, token, 'canonical operator runtime')
}

for (const token of bootstrapContracts) {
  requireText(bootstrap, token, 'canonical runtime bootstrap')
}

if (bootstrap.includes("import '/scene3d.js'")) {
  throw new Error('canonical runtime bootstrap eagerly loads the adapter scene')
}

for (const token of removedUiContracts) {
  if (operatorUi.includes(token)) {
    throw new Error(`canonical operator UI retained stale inactive surface: ${token}`)
  }
}

const gaitModule = await import(new URL('./gait-clip.js', import.meta.url).href)
const e1AssemblyModule = await import(new URL('./.generated/e1-asm-assembly.js', import.meta.url).href)
if (!e1AssemblyModule.E1_ASM_ASSEMBLY?.ready) {
  throw new Error(`E1 assembly bridge was not ready: ${e1AssemblyModule.E1_ASM_ASSEMBLY?.status}`)
}
if (e1AssemblyModule.E1_ASM_ASSEMBLY.mesh_count !== 25 ||
  e1AssemblyModule.E1_ASM_ASSEMBLY.link_count !== 25 ||
  e1AssemblyModule.E1_ASM_ASSEMBLY.joint_count !== 24) {
  throw new Error(`E1 assembly bridge carried wrong counts: ${JSON.stringify({
    mesh_count: e1AssemblyModule.E1_ASM_ASSEMBLY.mesh_count,
    link_count: e1AssemblyModule.E1_ASM_ASSEMBLY.link_count,
    joint_count: e1AssemblyModule.E1_ASM_ASSEMBLY.joint_count,
  })}`)
}
if (!e1AssemblyModule.E1_ASM_ASSEMBLY.visuals.every(visual => visual.format === 'stl' && visual.status === 'e1-asm-stl-ready')) {
  throw new Error('E1 assembly bridge did not expose 25 ready STL visuals')
}
if (e1AssemblyModule.E1_ASM_ASSEMBLY.reduction_algorithm !== 'viewport-voxel-area-silhouette-v1') {
  throw new Error(`E1 assembly bridge used wrong reduction algorithm: ${e1AssemblyModule.E1_ASM_ASSEMBLY.reduction_algorithm}`)
}
if (!e1AssemblyModule.E1_ASM_ASSEMBLY.visuals.every(visual =>
  visual.reduction_algorithm === e1AssemblyModule.E1_ASM_ASSEMBLY.reduction_algorithm &&
  visual.reduction_target_triangles === e1AssemblyModule.E1_ASM_ASSEMBLY.target_triangles_per_mesh &&
  visual.triangle_count > 0 &&
  visual.triangle_count <= e1AssemblyModule.E1_ASM_ASSEMBLY.target_triangles_per_mesh + 6 &&
  Array.isArray(visual.reduction_voxel_bins) &&
  visual.reduction_voxel_bins.length === 3)) {
  throw new Error('E1 assembly bridge did not expose bounded viewport-reduced STL visuals')
}
if (!gaitModule.NOETIX_WALK_CLIP?.ready) {
  throw new Error(`generated MoonRobo walk clip was not ready: ${gaitModule.NOETIX_WALK_CLIP?.status}`)
}
if (gaitModule.NOETIX_VISUAL_RIG.source !== gaitModule.NOETIX_WALK_CLIP.source) {
  throw new Error('Rabbita visual rig source does not come from the generated MoonRobo walk clip')
}
if (gaitModule.NOETIX_VISUAL_RIG.cycleHz !== gaitModule.NOETIX_WALK_CLIP.cycle_hz) {
  throw new Error('Rabbita visual rig cycle rate does not come from the generated MoonRobo walk clip')
}
if (gaitModule.NOETIX_VISUAL_RIG.rootSpeedMps !== gaitModule.NOETIX_WALK_CLIP.root_speed_mps) {
  throw new Error('Rabbita visual rig root speed does not come from the generated MoonRobo walk clip')
}
if (gaitModule.NOETIX_VISUAL_RIG.meshAssetStatus !== 'moonrobo-noetix-mesh-assets-ready') {
  throw new Error(`Rabbita visual rig did not load MoonRobo mesh assets: ${gaitModule.NOETIX_VISUAL_RIG.meshAssetStatus}`)
}
const baseMeshAsset = gaitModule.visualMeshAsset('base_link')
if (!baseMeshAsset?.local_path?.endsWith('base_link.STL') ||
  baseMeshAsset.format !== 'stl' ||
  baseMeshAsset.status !== 'moonrobo-stl-mesh-referenced') {
  throw new Error('Rabbita visual rig did not expose MoonRobo Noetix base_link STL reference')
}
if (gaitModule.NOETIX_VISUAL_RIG.visualMeshAssets.length !== 25) {
  throw new Error(`Rabbita visual rig did not expose all 25 MoonRobo E1 STL mesh references: ${gaitModule.NOETIX_VISUAL_RIG.visualMeshAssets.length}`)
}
if (JSON.stringify(gaitModule.FOOT_PHASE_SEQUENCE) !== JSON.stringify(gaitModule.NOETIX_WALK_CLIP.foot_phase_sequence)) {
  throw new Error('Rabbita foot phase sequence does not come from the generated MoonRobo walk clip')
}
const clipZero = gaitModule.walkClipSample(0)
if (clipZero.strideM !== gaitModule.NOETIX_WALK_CLIP.stride_m) {
  throw new Error('Rabbita walk sample stride does not come from the generated MoonRobo walk clip')
}
if (clipZero.footChannels.left.role !== gaitModule.NOETIX_WALK_CLIP.foot_phase_specs[0].role) {
  throw new Error('Rabbita foot role did not resolve through the generated MoonRobo foot phase specs')
}
const curveParams = new Map(gaitModule.NOETIX_WALK_CLIP.joint_curve_params.map(param => [param.name, param.value]))
for (const paramName of ['knee_swing_lift_rad', 'arm_phase_lag', 'shoulder_hip_scale', 'elbow_base_rad']) {
  if (!curveParams.has(paramName)) {
    throw new Error(`generated MoonRobo walk clip omitted runtime curve parameter: ${paramName}`)
  }
}
if (gaitModule.NOETIX_WALK_CLIP.authored_joint_samples.length !== gaitModule.NOETIX_WALK_CLIP.sample_count) {
  throw new Error('generated MoonRobo authored joint samples do not match sample_count')
}
if (gaitModule.NOETIX_WALK_CLIP.authored_motion_samples.length !== gaitModule.NOETIX_WALK_CLIP.sample_count) {
  throw new Error('generated MoonRobo authored motion samples do not match sample_count')
}
if (gaitModule.NOETIX_WALK_CLIP.authored_motor_frames.length !== gaitModule.NOETIX_WALK_CLIP.sample_count) {
  throw new Error('generated MoonRobo authored motor frames do not match sample_count')
}
const firstAuthoredSample = gaitModule.NOETIX_WALK_CLIP.authored_joint_samples[0]
const firstMotionSample = gaitModule.NOETIX_WALK_CLIP.authored_motion_samples[0]
const firstJoints = gaitModule.jointSamples(gaitModule.walkClipSample(0))
if (Math.abs(firstJoints.left.knee - firstAuthoredSample.left_knee_rad) > 0.000001) {
  throw new Error('Rabbita left knee did not come from the generated MoonRobo authored sample')
}
if (Math.abs(firstJoints.right.shoulder - firstAuthoredSample.right_shoulder_rad) > 0.000001) {
  throw new Error('Rabbita right shoulder did not come from the generated MoonRobo authored sample')
}
const firstClip = gaitModule.walkClipSample(0)
if (Math.abs(firstClip.bob - firstMotionSample.root_bob_m) > 0.000001) {
  throw new Error('Rabbita root bob did not come from the generated MoonRobo motion sample')
}
if (Math.abs(firstClip.footChannels.left.rollPitch - firstMotionSample.left_foot_roll_pitch_rad) > 0.000001) {
  throw new Error('Rabbita left foot roll did not come from the generated MoonRobo motion sample')
}
const swingJoints = gaitModule.jointSamples(gaitModule.walkClipSample(0.25))
if (Math.abs(swingJoints.left.knee) <= curveParams.get('knee_base_rad')) {
  throw new Error('Rabbita joint sampling did not preserve generated MoonRobo knee swing depth')
}
if (Math.abs(swingJoints.left.shoulder) <= 0.001) {
  throw new Error('Rabbita joint sampling did not preserve generated MoonRobo shoulder motion')
}

await import(new URL('./scene3d.js', import.meta.url).href)
await globalThis.__moonmoonLoadAdapterRuntime?.()

const diagnostics = globalThis.__moonmoonGaitDiagnostics
if (!diagnostics?.sampleRobotGeometry) {
  throw new Error('scene3d.js did not expose the gait diagnostic sampler')
}

if (diagnostics.terrainTile?.source?.product_id !== 'LDEM_875S_5M') {
  throw new Error('scene3d.js did not expose the expected LRO LOLA 5 m terrain tile')
}

if (diagnostics.terrainTile?.grid?.cell_size_m !== 5) {
  throw new Error('scene3d.js terrain tile did not preserve the expected 5 m LOLA source resolution')
}

if (diagnostics.terrainTextureSource !== 'lola-dem-moonsand-regolith-texture') {
  throw new Error('scene3d.js terrain texture is not using the active LOLA regolith material')
}

if (diagnostics.regolithMaterialModel !== 'lola-hillshade-moonsand-microcrater-pebbles-v1') {
  throw new Error('scene3d.js did not expose the expected moonsand regolith material model')
}

if (diagnostics.earthriseLightingModel !== 'de440s-pck11-moon-observer-earthrise-v1') {
  throw new Error('scene3d.js did not expose the expected observer-driven Earthrise lighting model')
}

const earthriseState = diagnostics.earthriseObserverState?.({
  timestamp_utc: '2026-07-08T00:00:00Z',
  sun_body_x: -0.15842296233381073,
  sun_body_y: -0.9871822118971155,
  sun_body_z: 0.01932473853117367,
  earth_body_x: 0.9889677018904746,
  earth_body_y: -0.12120074615222026,
  earth_body_z: -0.08516609507085991,
  sun_altitude_deg: -1.1265549209755907,
  sun_azimuth_deg: 260.7652210485689,
  earth_altitude_deg: 5.004653925341651,
  earth_azimuth_deg: 352.89179822233336,
  earth_illuminated_fraction: 0.5193368924173929,
})
if (!earthriseState || Math.abs(Math.hypot(...earthriseState.sunDirectionWorld) - 1) > 1e-9) {
  throw new Error('scene3d.js did not normalize the observer Sun direction')
}
if (Math.abs(earthriseState.earthIlluminatedFraction - 0.5193368924173929) > 1e-12) {
  throw new Error('scene3d.js did not preserve the observer Earth phase')
}
const phaseFromObserverDirections = (1 - earthriseState.sunDirectionWorld.reduce(
  (sum, value, index) => sum + value * earthriseState.earthDirectionWorld[index],
  0,
)) / 2
if (Math.abs(phaseFromObserverDirections - earthriseState.earthIlluminatedFraction) > 1e-9) {
  throw new Error('scene3d.js observer directions do not reproduce the Earth phase')
}

if (!diagnostics?.moonphysReviewFrameEvidence) {
  throw new Error('scene3d.js did not expose the Moonphys review evidence bridge')
}

if (!diagnostics?.moonphysReviewTraceEvidence) {
  throw new Error('scene3d.js did not expose the Moonphys review trace evidence bridge')
}

if (!diagnostics?.moonphysHingeMotorReplayEvidence) {
  throw new Error('scene3d.js did not expose the Moonphys hinge motor replay evidence bridge')
}

if (!diagnostics?.moonphysMotionHingeReviewEvidence) {
  throw new Error('scene3d.js did not expose the Moonphys motion hinge review evidence bridge')
}

const cycleSeconds = 1 / diagnostics.rig.cycleHz
const sampleCount = runHeavyIntegration ? 24 : 8
const sampleTimes = Array.from({ length: sampleCount }, (_, i) => i * cycleSeconds / sampleCount)
if (runHeavyIntegration) {
  const moonphysTrace = diagnostics.moonphysReviewTraceEvidence(sampleTimes.length)
  const hingeTrace = diagnostics.moonphysHingeMotorReplayEvidence(sampleTimes.length)
  const motionHingeReview = diagnostics.moonphysMotionHingeReviewEvidence(sampleTimes.length)
  if (moonphysTrace.environment_id !== 'moon/lunar-surface') {
    throw new Error('Moonphys review trace used an unexpected environment')
  }
  if (moonphysTrace.frame_count !== sampleTimes.length) {
    throw new Error('Moonphys review trace frame count did not match runtime sampling')
  }
  if (moonphysTrace.frames.length !== sampleTimes.length) {
    throw new Error('Moonphys review trace frame list did not match runtime sampling')
  }
  if (moonphysTrace.frames.some(frame => frame.review.contact_count !== diagnostics.sampleRobotGeometry(frame.time_s).diagnostics.feet.length)) {
    throw new Error('Moonphys review trace contains a frame with mismatched contact count')
  }
  if (moonphysTrace.envelope.max_total_normal_force_n <= 0) {
    throw new Error('Moonphys review trace did not report a positive normal-force envelope')
  }
  if (moonphysTrace.envelope.max_contact_torque_nm <= 0) {
    throw new Error('Moonphys review trace did not report a contact torque envelope')
  }
  if (moonphysTrace.envelope.max_pressure_pa <= 0) {
    throw new Error('Moonphys review trace did not report a pressure envelope')
  }
  if (moonphysTrace.envelope.max_center_of_mass_speed_mps <= 0) {
    throw new Error('Moonphys review trace did not report COM speed accounting')
  }
  if (moonphysTrace.envelope.max_linear_momentum_kg_mps <= 0) {
    throw new Error('Moonphys review trace did not report linear momentum accounting')
  }
  if (moonphysTrace.envelope.max_linear_kinetic_energy_j <= 0) {
    throw new Error('Moonphys review trace did not report linear kinetic energy accounting')
  }
  if (moonphysTrace.envelope.max_friction_utilization <= 0 || moonphysTrace.envelope.max_friction_utilization >= 1) {
    throw new Error('Moonphys review trace friction utilization envelope is outside the expected walking range')
  }
  if (hingeTrace.environment_id !== 'moon/lunar-surface') {
    throw new Error('Moonphys hinge motor trace used an unexpected environment')
  }
  if (hingeTrace.sample_source !== 'moonrobo-authored-motor-frames') {
    throw new Error('Moonphys hinge motor trace did not use MoonRobo authored motor frames')
  }
  if (hingeTrace.limit_source?.urdf_path !== '../moonrobo/examples/noetix-e1/model/robot.urdf') {
    throw new Error('Moonphys hinge motor trace did not cite the MoonRobo Noetix URDF limit source')
  }
  if (hingeTrace.limit_source?.robot_profile_path !== '../moonrobo/examples/noetix-e1/robot.json') {
    throw new Error('Moonphys hinge motor trace did not cite the MoonRobo Noetix robot profile')
  }
  if (hingeTrace.frame_count !== sampleTimes.length || hingeTrace.motor_frame_count !== sampleTimes.length) {
    throw new Error('Moonphys hinge motor trace frame count did not match runtime sampling')
  }
  if (hingeTrace.frames.length !== sampleTimes.length) {
    throw new Error('Moonphys hinge motor trace frame list did not match runtime sampling')
  }
  const hingeJointIds = new Set(hingeTrace.frames.flatMap(frame => frame.steps.map(step => step.joint_id)))
  for (const jointId of ['leg_l1_joint', 'leg_l4_joint', 'leg_l6_joint', 'leg_r1_joint', 'leg_r4_joint', 'leg_r6_joint', 'arm_l1_joint', 'arm_l4_joint', 'arm_r1_joint', 'arm_r4_joint']) {
    if (!hingeJointIds.has(jointId)) {
      throw new Error(`Moonphys hinge motor trace did not include URDF joint ${jointId}`)
    }
  }
  if (hingeTrace.joint_count < 10) {
    throw new Error('Moonphys hinge motor trace did not include the expected biped joints')
  }
  if (hingeTrace.driven_joint_count <= hingeTrace.frame_count) {
    throw new Error('Moonphys hinge motor trace did not drive enough joints across the sampled walk')
  }
  if (hingeTrace.review_count !== 0 || hingeTrace.status !== 'world-heightfield-hinge-motor-trace-driven') {
    throw new Error(`Moonphys hinge motor trace reported review status: ${hingeTrace.status}`)
  }
  if (hingeTrace.max_abs_angle_delta_rad <= 0 || hingeTrace.max_abs_velocity_delta_rad_s <= 0) {
    throw new Error('Moonphys hinge motor trace did not report joint motion envelopes')
  }
  if (hingeTrace.max_abs_commanded_torque_nm <= 0 || hingeTrace.total_absolute_work_j <= 0) {
    throw new Error('Moonphys hinge motor trace did not report motor torque/work envelopes')
  }
  if (hingeTrace.frames.some(frame => frame.steps.some(step => step.status !== 'joint-commanded'))) {
    throw new Error('Moonphys hinge motor trace contains a joint command review')
  }
  if (hingeTrace.frames.some(frame => frame.steps.some(step => Math.abs(step.target_velocity_rad_s) > step.limit.max_velocity_rad_s + 0.000001))) {
    throw new Error('Moonphys hinge motor trace exceeded a URDF joint velocity limit')
  }
  if (hingeTrace.frames.some(frame => frame.steps.some(step => Math.abs(step.commanded_torque_nm) > step.limit.max_torque_nm + 0.000001))) {
    throw new Error('Moonphys hinge motor trace exceeded a URDF joint effort limit')
  }
  if (motionHingeReview.status !== 'motion-hinge-replay-review-ready' || !motionHingeReview.ready) {
    throw new Error(`Moonphys motion hinge review was not ready: ${motionHingeReview.status}`)
  }
  if (motionHingeReview.motion_frame_count !== moonphysTrace.frame_count || motionHingeReview.hinge_frame_count !== hingeTrace.frame_count) {
    throw new Error('Moonphys motion hinge review did not align frame counts')
  }
  if (motionHingeReview.driven_joint_count !== hingeTrace.driven_joint_count) {
    throw new Error('Moonphys motion hinge review did not carry hinge driven joint evidence')
  }
  if (motionHingeReview.max_motion_linear_momentum_kg_mps <= 0) {
    throw new Error('Moonphys motion hinge review did not carry motion linear momentum evidence')
  }
  if (motionHingeReview.max_motion_linear_kinetic_energy_j <= 0) {
    throw new Error('Moonphys motion hinge review did not carry motion kinetic energy evidence')
  }
}
let maxSupportJointCorrection = 0
let maxTerrainRange = 0
let maxPatchRange = 0
let maxToeRoll = 0
let maxTorsoCounterRotation = 0
const expectedFootRoles = new Set(['contact', 'loading', 'stance', 'passing', 'swing', 'release'])
for (const time of sampleTimes) {
  const frame = diagnostics.sampleRobotGeometry(time).diagnostics
  const moonphysFrame = runHeavyIntegration ? diagnostics.moonphysReviewFrameEvidence(frame) : null
  const supportCorrections = frame.ik.jointCorrections[frame.supportFoot]
  const correctionMagnitude =
    Math.abs(supportCorrections.hip) +
    Math.abs(supportCorrections.knee) +
    Math.abs(supportCorrections.ankle)
  maxSupportJointCorrection = Math.max(maxSupportJointCorrection, correctionMagnitude)
  if (frame.quality.status !== 'pass') {
    throw new Error(`gait quality failed at ${time}s: ${JSON.stringify(frame.quality.statuses)}`)
  }
  if (frame.quality.statuses.terrainContact !== 'pass') {
    throw new Error(`terrain contact failed at ${time}s`)
  }
  if (frame.quality.statuses.contactPatch !== 'pass') {
    throw new Error(`contact patch failed at ${time}s`)
  }
  if (frame.quality.statuses.nonFlatTerrain !== 'pass') {
    throw new Error(`non-flat terrain evidence failed at ${time}s`)
  }
  if (frame.quality.statuses.jointIkCorrection !== 'pass') {
    throw new Error(`joint IK correction failed at ${time}s`)
  }
  if (frame.quality.statuses.supportSoleAlignment !== 'pass') {
    throw new Error(`support sole alignment failed at ${time}s: ${JSON.stringify(frame.quality.supportSoleAlignment)}`)
  }
  if (frame.quality.statuses.toeRoll !== 'pass') {
    throw new Error(`toe roll failed at ${time}s`)
  }
  if (frame.quality.statuses.torsoCounterRotation !== 'pass') {
    throw new Error(`torso counter-rotation failed at ${time}s`)
  }
  if (frame.quality.statuses.footPhaseCoverage !== 'pass') {
    throw new Error(`foot phase coverage failed at ${time}s: ${JSON.stringify(frame.quality.footPhaseCoverage.missing)}`)
  }
  if (frame.quality.statuses.stanceFootWorldLock !== 'pass') {
    throw new Error(`visible stance foot stability failed at ${time}s: ${JSON.stringify(frame.quality.footLockDrift)}`)
  }
  if (frame.quality.statuses.footWorldMotionContinuity !== 'pass') {
    throw new Error(`foot world motion continuity failed at ${time}s: ${JSON.stringify(frame.quality.footWorldMotionContinuity)}`)
  }
  if (frame.quality.statuses.rootCorrectionContinuity !== 'pass') {
    throw new Error(`root correction continuity failed at ${time}s: ${JSON.stringify(frame.quality.rootCorrectionContinuity)}`)
  }
  if (frame.quality.statuses.flatTerrainPreservation !== 'pass') {
    throw new Error(`flat terrain preservation failed at ${time}s: ${JSON.stringify(frame.quality.flatTerrainPreservation)}`)
  }
  if (frame.quality.statuses.swingFootClearance !== 'pass') {
    throw new Error(`swing foot clearance failed at ${time}s: ${JSON.stringify(frame.quality.swingFootClearance)}`)
  }
  if (frame.quality.statuses.visualLinkAttachments !== 'pass') {
    throw new Error(`visual link attachment failed at ${time}s: ${JSON.stringify(frame.quality.visualLinkAttachments)}`)
  }
  const debugBaseVisualLink = frame.quality.visualLinkAttachments.links.find(link => link.linkId === 'base_link')
  if (debugBaseVisualLink?.geometry !== 'box' || !debugBaseVisualLink.source.includes('debug box')) {
    throw new Error(`debug base_link did not remain boxed at ${time}s: ${JSON.stringify(debugBaseVisualLink)}`)
  }
  if (frame.quality.statuses.e1AssemblyVisualAttachments !== 'pass') {
    throw new Error(`E1 assembly visual attachment failed at ${time}s: ${JSON.stringify(frame.quality.e1AssemblyVisualAttachments)}`)
  }
  if (frame.quality.e1AssemblyVisualAttachments.expectedCount !== 25 ||
    frame.quality.e1AssemblyVisualAttachments.attachedCount !== 25) {
    throw new Error(`E1 assembly duplicate did not attach all 25 URDF STL visuals at ${time}s: ${JSON.stringify(frame.quality.e1AssemblyVisualAttachments)}`)
  }
  const e1BaseVisualLink = frame.quality.e1AssemblyVisualAttachments.links.find(link => link.linkId === 'base_link')
  if (e1BaseVisualLink?.geometry !== 'mesh' ||
    !e1BaseVisualLink.meshPath?.endsWith('base_link.STL') ||
    e1BaseVisualLink.attached !== true) {
    throw new Error(`E1 assembly base_link did not attach from STL mesh at ${time}s: ${JSON.stringify(e1BaseVisualLink)}`)
  }
  if (frame.quality.statuses.limbForwardBend !== 'pass') {
    throw new Error(`limb forward-bend convention failed at ${time}s: ${JSON.stringify(frame.quality.limbForwardBend)}`)
  }
  if (!frame.gaitPhaseLabel.includes(frame.supportFoot) || !frame.gaitPhaseLabel.includes(frame.swingFoot)) {
    throw new Error(`gait phase label did not cite support/swing feet at ${time}s`)
  }
  for (const footName of ['left', 'right']) {
    const foot = frame.footChannels[footName]
    if (!expectedFootRoles.has(foot.role)) {
      throw new Error(`unexpected ${footName} foot role at ${time}s: ${foot.role}`)
    }
  }
  if (moonphysFrame && moonphysFrame.environment.environment_id !== 'moon/lunar-surface') {
    throw new Error(`Moonphys review frame used unexpected environment at ${time}s`)
  }
  if (moonphysFrame && moonphysFrame.contact_count !== frame.feet.length) {
    throw new Error(`Moonphys review frame contact count mismatch at ${time}s`)
  }
  if (moonphysFrame && moonphysFrame.active_footprint_count <= 0) {
    throw new Error(`Moonphys review frame has no active support footprint at ${time}s`)
  }
  if (moonphysFrame && moonphysFrame.contacts.some(contact => contact.patch.sample_count < 4)) {
    throw new Error(`Moonphys review frame has an undersampled contact patch at ${time}s`)
  }
  if (moonphysFrame && !moonphysFrame.contacts.some(contact => contact.footprint.active && contact.applied_force_n.z > 0)) {
    throw new Error(`Moonphys review frame has no loaded active contact at ${time}s`)
  }
  maxTerrainRange = Math.max(maxTerrainRange, frame.terrain.heightRangeM)
  maxPatchRange = Math.max(maxPatchRange, frame.quality.maxContactPatchRange)
  maxToeRoll = Math.max(maxToeRoll, frame.quality.toeRoll)
  maxTorsoCounterRotation = Math.max(maxTorsoCounterRotation, frame.quality.torsoCounterRotation)
  if (frame.quality.supportClearanceError > diagnostics.rig.supportClearanceMaxM) {
    throw new Error(`support clearance error exceeded bound at ${time}s`)
  }
  if (Math.abs(frame.ik.pelvisCorrectionM) > diagnostics.rig.pelvisCorrectionMaxM) {
    throw new Error(`pelvis correction exceeded bound at ${time}s`)
  }
}

if (maxSupportJointCorrection <= 0.001) {
  throw new Error('sampled gait never applied a meaningful support-leg joint correction')
}

if (maxTerrainRange <= 0.010) {
  throw new Error('sampled terrain never produced meaningful non-flat height variation')
}

if (maxPatchRange <= 0) {
  throw new Error('sampled contact patches did not report terrain height range')
}

if (maxToeRoll < diagnostics.rig.toeRollMinRad) {
  throw new Error('sampled gait never produced a visible toe-off/contact foot roll')
}

if (maxTorsoCounterRotation < diagnostics.rig.torsoCounterRotationMinRad) {
  throw new Error('sampled gait never produced visible torso counter-rotation')
}

function runGate(command, args, cwd, label) {
  const gate = spawnSync(command, args, { cwd, encoding: 'utf8' })
  if (gate.error) {
    throw gate.error
  }
  if (gate.status !== 0) {
    throw new Error(
      [
        `${label} failed`,
        gate.stdout,
        gate.stderr,
      ].filter(Boolean).join('\n'),
    )
  }
}

if (!runHeavyIntegration) {
  console.log(
    `Rabbita gait fast contract passed: ${sceneContracts.length + planContracts.length + operatorContracts.length + operatorStyleContracts.length + operatorRuntimeContracts.length + bootstrapContracts.length} contracts, ${sampleTimes.length} runtime samples, viewport mesh reduction gate`,
  )
  process.exit(0)
}

const checkDir = fileURLToPath(new URL('.', import.meta.url))
runGate(process.execPath, ['export-rabbita-gait-evidence.mjs', '--check'], checkDir, 'generated Rabbita gait evidence is stale')
runGate(process.execPath, ['export-moonrobo-contract.mjs', '--check'], checkDir, 'generated MoonRobo Noetix contract bridge is stale')
runGate(process.execPath, ['check-live-moonrobo-suite.mjs'], checkDir, 'live MoonRobo suite evidence gate')
runGate(process.execPath, ['check-live-suite-payload.mjs'], checkDir, 'live suite payload command gate')
runGate(process.env.MOON_BIN ?? 'moon', ['test', 'src/suite_adapter_preview', '--target', 'js'], repoRoot, 'compiled Moonphys gate')

console.log(
  `Rabbita gait heavy contract passed: ${sceneContracts.length + planContracts.length + operatorContracts.length + operatorStyleContracts.length + operatorRuntimeContracts.length + bootstrapContracts.length} contracts, ${sampleTimes.length} runtime samples, generated evidence gate, MoonRobo contract gate, live MoonRobo suite gate, live suite payload command gate, compiled Moonphys gate`,
)
