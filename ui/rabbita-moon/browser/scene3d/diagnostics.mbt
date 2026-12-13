///|
fn compact_point(point : V) -> V {
  return obj([
    (
      "x",
      invoke(global_value("Number"), [call(prop(point, "x"), "toFixed", [v(4)])]),
    ),
    (
      "y",
      invoke(global_value("Number"), [call(prop(point, "y"), "toFixed", [v(4)])]),
    ),
    (
      "z",
      invoke(global_value("Number"), [call(prop(point, "z"), "toFixed", [v(4)])]),
    ),
  ])
}

///|
fn compact_joint_sample(sample : V) -> V {
  return obj([
    (
      "hip",
      invoke(global_value("Number"), [
        call(prop(sample, "hip"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "knee",
      invoke(global_value("Number"), [
        call(prop(sample, "knee"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "ankle",
      invoke(global_value("Number"), [
        call(prop(sample, "ankle"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "shoulder",
      invoke(global_value("Number"), [
        call(prop(sample, "shoulder"), "toFixed", [v(4)]),
      ]),
    ),
    (
      "elbow",
      invoke(global_value("Number"), [
        call(prop(sample, "elbow"), "toFixed", [v(4)]),
      ]),
    ),
  ])
}

///|
fn diagnostic_fields(geometry : V, dataset : V) -> Unit {
  put(
    dataset,
    "footPhaseChannels",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "left",
          obj([
            (
              "phase",
              invoke(global_value("Number"), [
                call(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "footChannels"),
                      "left",
                    ),
                    "phase",
                  ),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "role",
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "footChannels"),
                  "left",
                ),
                "role",
              ),
            ),
            (
              "locked",
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "footChannels"),
                  "left",
                ),
                "locked",
              ),
            ),
            (
              "supporting",
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "footChannels"),
                  "left",
                ),
                "supporting",
              ),
            ),
            (
              "rollPitch",
              invoke(global_value("Number"), [
                call(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "footChannels"),
                      "left",
                    ),
                    "rollPitch",
                  ),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
          ]),
        ),
        (
          "right",
          obj([
            (
              "phase",
              invoke(global_value("Number"), [
                call(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "footChannels"),
                      "right",
                    ),
                    "phase",
                  ),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "role",
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "footChannels"),
                  "right",
                ),
                "role",
              ),
            ),
            (
              "locked",
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "footChannels"),
                  "right",
                ),
                "locked",
              ),
            ),
            (
              "supporting",
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "footChannels"),
                  "right",
                ),
                "supporting",
              ),
            ),
            (
              "rollPitch",
              invoke(global_value("Number"), [
                call(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "footChannels"),
                      "right",
                    ),
                    "rollPitch",
                  ),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
          ]),
        ),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "lockedFeet",
    call(
      call(
        call(prop(prop(geometry, "diagnostics"), "feet"), "filter", [
          v((foot : V) => prop(foot, "locked")),
        ]),
        "map",
        [v((foot : V) => prop(foot, "name"))],
      ),
      "join",
      [v("+")],
    ),
  )
  |> ignore
  put(
    dataset,
    "authoredFootTargets",
    call(global_value("JSON"), "stringify", [
      call(prop(prop(geometry, "diagnostics"), "feet"), "map", [
        v((foot : V) => {
          obj([
            ("name", prop(foot, "name")),
            ("role", prop(foot, "role")),
            ("locked", prop(foot, "locked")),
            (
              "rollPitch",
              invoke(global_value("Number"), [
                call(prop(foot, "rollPitch"), "toFixed", [v(4)]),
              ]),
            ),
            ("target", prop(foot, "authoredTarget")),
          ])
        }),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "correctedFootTargets",
    call(global_value("JSON"), "stringify", [
      call(prop(prop(geometry, "diagnostics"), "feet"), "map", [
        v((foot : V) => {
          obj([
            ("name", prop(foot, "name")),
            ("role", prop(foot, "role")),
            ("locked", prop(foot, "locked")),
            (
              "rollPitch",
              invoke(global_value("Number"), [
                call(prop(foot, "rollPitch"), "toFixed", [v(4)]),
              ]),
            ),
            ("target", prop(foot, "correctedTarget")),
            (
              "correctionDeltaM",
              invoke(global_value("Number"), [
                call(prop(foot, "ikCorrectionDeltaM"), "toFixed", [v(4)]),
              ]),
            ),
          ])
        }),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "fkFootEndpoints",
    call(global_value("JSON"), "stringify", [
      call(prop(prop(geometry, "diagnostics"), "feet"), "map", [
        v((foot : V) => {
          obj([
            ("name", prop(foot, "name")),
            ("endpoint", prop(foot, "fkEndpoint")),
          ])
        }),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "terrainContactProbes",
    call(global_value("JSON"), "stringify", [
      call(prop(prop(geometry, "diagnostics"), "feet"), "map", [
        v((foot : V) => {
          obj([
            ("name", prop(foot, "name")),
            (
              "clearanceM",
              invoke(global_value("Number"), [
                call(
                  prop(prop(foot, "terrainProbe"), "clearanceM"),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "heightM",
              invoke(global_value("Number"), [
                call(prop(prop(foot, "terrainProbe"), "heightM"), "toFixed", [
                  v(4),
                ]),
              ]),
            ),
            ("normal", prop(prop(foot, "terrainProbe"), "normal")),
          ])
        }),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "contactPatches",
    call(global_value("JSON"), "stringify", [
      call(prop(prop(geometry, "diagnostics"), "feet"), "map", [
        v((foot : V) => {
          obj([
            ("name", prop(foot, "name")),
            (
              "center",
              compact_point(prop(prop(foot, "contactPatch"), "center")),
            ),
            ("normal", prop(prop(foot, "contactPatch"), "normal")),
            (
              "minHeightM",
              invoke(global_value("Number"), [
                call(
                  prop(prop(foot, "contactPatch"), "minHeightM"),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "maxHeightM",
              invoke(global_value("Number"), [
                call(
                  prop(prop(foot, "contactPatch"), "maxHeightM"),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "heightRangeM",
              invoke(global_value("Number"), [
                call(
                  prop(prop(foot, "contactPatch"), "heightRangeM"),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "areaM2",
              invoke(global_value("Number"), [
                call(prop(prop(foot, "contactPatch"), "areaM2"), "toFixed", [
                  v(4),
                ]),
              ]),
            ),
          ])
        }),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "terrainProfileReport",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "minHeightM",
          invoke(global_value("Number"), [
            call(
              prop(prop(prop(geometry, "diagnostics"), "terrain"), "minHeightM"),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "maxHeightM",
          invoke(global_value("Number"), [
            call(
              prop(prop(prop(geometry, "diagnostics"), "terrain"), "maxHeightM"),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "heightRangeM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(prop(geometry, "diagnostics"), "terrain"),
                "heightRangeM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "samples",
          call(
            prop(prop(prop(geometry, "diagnostics"), "terrain"), "samples"),
            "map",
            [
              v((sample : V) => {
                obj([
                  (
                    "x",
                    invoke(global_value("Number"), [
                      call(prop(sample, "x"), "toFixed", [v(4)]),
                    ]),
                  ),
                  (
                    "y",
                    invoke(global_value("Number"), [
                      call(prop(sample, "y"), "toFixed", [v(4)]),
                    ]),
                  ),
                  (
                    "z",
                    invoke(global_value("Number"), [
                      call(prop(sample, "z"), "toFixed", [v(4)]),
                    ]),
                  ),
                  ("normal", prop(sample, "normal")),
                ])
              }),
            ],
          ),
        ),
      ]),
    ]),
  )
  |> ignore
  put(dataset, "moonphysReviewFrame", v("deferred-diagnostic-api")) |> ignore
  put(dataset, "moonphysReviewTrace", v("deferred-diagnostic-api")) |> ignore
  put(dataset, "moonphysHingeMotorTrace", v("deferred-diagnostic-api"))
  |> ignore
  put(dataset, "moonphysMotionHingeReview", v("deferred-diagnostic-api"))
  |> ignore
  put(
    dataset,
    "footTargetFkDeltas",
    call(global_value("JSON"), "stringify", [
      call(prop(prop(geometry, "diagnostics"), "feet"), "map", [
        v((foot : V) => {
          obj([
            ("name", prop(foot, "name")),
            (
              "deltaM",
              invoke(global_value("Number"), [
                call(prop(foot, "targetFkDeltaM"), "toFixed", [v(4)]),
              ]),
            ),
          ])
        }),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "ikCorrectionReport",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "supportFoot",
          prop(prop(prop(geometry, "diagnostics"), "ik"), "supportFoot"),
        ),
        (
          "rawPelvisCorrectionM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(prop(geometry, "diagnostics"), "ik"),
                "rawPelvisCorrectionM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "pelvisCorrectionM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(prop(geometry, "diagnostics"), "ik"),
                "pelvisCorrectionM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "saturated",
          prop(prop(prop(geometry, "diagnostics"), "ik"), "saturated"),
        ),
        (
          "supportClearanceError",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(prop(geometry, "diagnostics"), "quality"),
                "supportClearanceError",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "supportSoleAlignment",
          obj([
            (
              "spreadM",
              invoke(global_value("Number"), [
                call(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "quality"),
                      "supportSoleAlignment",
                    ),
                    "spreadM",
                  ),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "maxClearanceErrorM",
              invoke(global_value("Number"), [
                call(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "quality"),
                      "supportSoleAlignment",
                    ),
                    "maxClearanceErrorM",
                  ),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "targetClearanceM",
              invoke(global_value("Number"), [
                call(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "quality"),
                      "supportSoleAlignment",
                    ),
                    "targetClearanceM",
                  ),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "heelClearanceM",
              invoke(global_value("Number"), [
                call(
                  prop(
                    prop(
                      prop(
                        prop(prop(geometry, "diagnostics"), "quality"),
                        "supportSoleAlignment",
                      ),
                      "heel",
                    ),
                    "clearanceM",
                  ),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "centerClearanceM",
              invoke(global_value("Number"), [
                call(
                  prop(
                    prop(
                      prop(
                        prop(prop(geometry, "diagnostics"), "quality"),
                        "supportSoleAlignment",
                      ),
                      "center",
                    ),
                    "clearanceM",
                  ),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "toeClearanceM",
              invoke(global_value("Number"), [
                call(
                  prop(
                    prop(
                      prop(
                        prop(prop(geometry, "diagnostics"), "quality"),
                        "supportSoleAlignment",
                      ),
                      "toe",
                    ),
                    "clearanceM",
                  ),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
          ]),
        ),
        (
          "swingClearance",
          obj([
            (
              "foot",
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "ik"),
                  "swingClearance",
                ),
                "foot",
              ),
            ),
            (
              "active",
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "ik"),
                  "swingClearance",
                ),
                "active",
              ),
            ),
            (
              "phaseWeight",
              invoke(global_value("Number"), [
                call(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "ik"),
                      "swingClearance",
                    ),
                    "phaseWeight",
                  ),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "targetClearanceM",
              invoke(global_value("Number"), [
                call(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "ik"),
                      "swingClearance",
                    ),
                    "targetClearanceM",
                  ),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "preClearanceM",
              invoke(global_value("Number"), [
                call(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "ik"),
                      "swingClearance",
                    ),
                    "preClearanceM",
                  ),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "finalClearanceM",
              invoke(global_value("Number"), [
                call(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "ik"),
                      "swingClearance",
                    ),
                    "finalClearanceM",
                  ),
                  "toFixed",
                  [v(4)],
                ),
              ]),
            ),
            (
              "saturated",
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "ik"),
                  "swingClearance",
                ),
                "saturated",
              ),
            ),
          ]),
        ),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "footLockRootCorrection",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "x",
          invoke(global_value("Number"), [
            call(
              prop(prop(prop(geometry, "diagnostics"), "footLock"), "x"),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "z",
          invoke(global_value("Number"), [
            call(
              prop(prop(prop(geometry, "diagnostics"), "footLock"), "z"),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "rawX",
          invoke(global_value("Number"), [
            call(
              prop(prop(prop(geometry, "diagnostics"), "footLock"), "rawX"),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "rawZ",
          invoke(global_value("Number"), [
            call(
              prop(prop(prop(geometry, "diagnostics"), "footLock"), "rawZ"),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "visibleX",
          invoke(global_value("Number"), [
            call(
              coalesce(
                prop(
                  prop(prop(geometry, "diagnostics"), "footLock"),
                  "visibleX",
                ),
                () => prop(prop(prop(geometry, "diagnostics"), "footLock"), "x"),
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "visibleZ",
          invoke(global_value("Number"), [
            call(
              coalesce(
                prop(
                  prop(prop(geometry, "diagnostics"), "footLock"),
                  "visibleZ",
                ),
                () => prop(prop(prop(geometry, "diagnostics"), "footLock"), "z"),
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "lockWeight",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(prop(geometry, "diagnostics"), "footLock"),
                "lockWeight",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "anchor",
          compact_point(
            prop(prop(prop(geometry, "diagnostics"), "footLock"), "anchor"),
          ),
        ),
        (
          "current",
          compact_point(
            prop(prop(prop(geometry, "diagnostics"), "footLock"), "current"),
          ),
        ),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "limbForwardBend",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "minObservedLegForwardBendM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "quality"),
                  "limbForwardBend",
                ),
                "minObservedLegForwardBendM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "minLegForwardBendM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "quality"),
                  "limbForwardBend",
                ),
                "minLegForwardBendM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "legs",
          call(
            prop(
              prop(
                prop(prop(geometry, "diagnostics"), "quality"),
                "limbForwardBend",
              ),
              "legs",
            ),
            "map",
            [
              v((bend : V) => {
                obj([
                  ("name", prop(bend, "name")),
                  ("active", prop(bend, "active")),
                  (
                    "kneeForwardM",
                    invoke(global_value("Number"), [
                      call(prop(bend, "kneeForwardM"), "toFixed", [v(4)]),
                    ]),
                  ),
                  (
                    "minForwardM",
                    invoke(global_value("Number"), [
                      call(prop(bend, "minForwardM"), "toFixed", [v(4)]),
                    ]),
                  ),
                ])
              }),
            ],
          ),
        ),
        (
          "arms",
          call(
            prop(
              prop(
                prop(prop(geometry, "diagnostics"), "quality"),
                "limbForwardBend",
              ),
              "arms",
            ),
            "map",
            [
              v((bend : V) => {
                obj([
                  ("name", prop(bend, "name")),
                  ("active", prop(bend, "active")),
                  (
                    "lowerArmForwardM",
                    invoke(global_value("Number"), [
                      call(prop(bend, "lowerArmForwardM"), "toFixed", [v(4)]),
                    ]),
                  ),
                  (
                    "minForwardM",
                    invoke(global_value("Number"), [
                      call(prop(bend, "minForwardM"), "toFixed", [v(4)]),
                    ]),
                  ),
                ])
              }),
            ],
          ),
        ),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "stanceFootWorldDrift",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "maxStepM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "quality"),
                  "footLockDrift",
                ),
                "maxStepM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "leftMaxStepM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "quality"),
                      "footLockDrift",
                    ),
                    "perFoot",
                  ),
                  "left",
                ),
                "maxStepM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "rightMaxStepM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "quality"),
                      "footLockDrift",
                    ),
                    "perFoot",
                  ),
                  "right",
                ),
                "maxStepM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "sampleCount",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "footLockDrift",
            ),
            "sampleCount",
          ),
        ),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "footWorldMotionContinuity",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "maxStepM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "quality"),
                  "footWorldMotionContinuity",
                ),
                "maxStepM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "leftMaxStepM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "quality"),
                      "footWorldMotionContinuity",
                    ),
                    "perFoot",
                  ),
                  "left",
                ),
                "maxStepM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "rightMaxStepM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "quality"),
                      "footWorldMotionContinuity",
                    ),
                    "perFoot",
                  ),
                  "right",
                ),
                "maxStepM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "sampleCount",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "footWorldMotionContinuity",
            ),
            "sampleCount",
          ),
        ),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "rootCorrectionContinuity",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "maxStepM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "quality"),
                  "rootCorrectionContinuity",
                ),
                "maxStepM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "maxFrame",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "rootCorrectionContinuity",
            ),
            "maxFrame",
          ),
        ),
        (
          "sampleCount",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "rootCorrectionContinuity",
            ),
            "sampleCount",
          ),
        ),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "flatTerrainPreservation",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "terrainReliefScale",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "flatTerrainPreservation",
            ),
            "terrainReliefScale",
          ),
        ),
        (
          "maxTerrainHeightRangeM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "quality"),
                  "flatTerrainPreservation",
                ),
                "maxTerrainHeightRangeM",
              ),
              "toFixed",
              [v(6)],
            ),
          ]),
        ),
        (
          "maxContactPatchRangeM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "quality"),
                  "flatTerrainPreservation",
                ),
                "maxContactPatchRangeM",
              ),
              "toFixed",
              [v(6)],
            ),
          ]),
        ),
        (
          "maxSupportSoleSpreadM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "quality"),
                  "flatTerrainPreservation",
                ),
                "maxSupportSoleSpreadM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "maxSupportClearanceErrorM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "quality"),
                  "flatTerrainPreservation",
                ),
                "maxSupportClearanceErrorM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "maxFootWorldStepM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "quality"),
                  "flatTerrainPreservation",
                ),
                "maxFootWorldStepM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "sampleCount",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "flatTerrainPreservation",
            ),
            "sampleCount",
          ),
        ),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "jointCorrectionReport",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "supportFoot",
          prop(
            prop(prop(prop(geometry, "diagnostics"), "ik"), "jointIk"),
            "supportFoot",
          ),
        ),
        (
          "iterations",
          prop(
            prop(prop(prop(geometry, "diagnostics"), "ik"), "jointIk"),
            "iterations",
          ),
        ),
        (
          "preClearanceM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(prop(prop(geometry, "diagnostics"), "ik"), "jointIk"),
                "preClearanceM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "finalClearanceM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(prop(prop(geometry, "diagnostics"), "ik"), "jointIk"),
                "finalClearanceM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "finalErrorM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(prop(prop(geometry, "diagnostics"), "ik"), "jointIk"),
                "finalErrorM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "saturated",
          prop(
            prop(prop(prop(geometry, "diagnostics"), "ik"), "jointIk"),
            "saturated",
          ),
        ),
        (
          "corrections",
          obj([
            (
              "left",
              compact_joint_sample(
                merge([
                  obj([]),
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "ik"),
                      "jointCorrections",
                    ),
                    "left",
                  ),
                  obj([("shoulder", v(0)), ("elbow", v(0))]),
                ]),
              ),
            ),
            (
              "right",
              compact_joint_sample(
                merge([
                  obj([]),
                  prop(
                    prop(
                      prop(prop(geometry, "diagnostics"), "ik"),
                      "jointCorrections",
                    ),
                    "right",
                  ),
                  obj([("shoulder", v(0)), ("elbow", v(0))]),
                ]),
              ),
            ),
          ]),
        ),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "authoredJointSamples",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "left",
          compact_joint_sample(
            prop(prop(prop(geometry, "diagnostics"), "authoredJoints"), "left"),
          ),
        ),
        (
          "right",
          compact_joint_sample(
            prop(prop(prop(geometry, "diagnostics"), "authoredJoints"), "right"),
          ),
        ),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "jointSamples",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "left",
          compact_joint_sample(
            prop(prop(prop(geometry, "diagnostics"), "joints"), "left"),
          ),
        ),
        (
          "right",
          compact_joint_sample(
            prop(prop(prop(geometry, "diagnostics"), "joints"), "right"),
          ),
        ),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "gaitQualityStatus",
    prop(prop(prop(geometry, "diagnostics"), "quality"), "status"),
  )
  |> ignore
  put(
    dataset,
    "cycleRepeatStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "cycleRepeat",
    ),
  )
  |> ignore
  put(
    dataset,
    "rootMotionStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "rootMotion",
    ),
  )
  |> ignore
  put(
    dataset,
    "mirrorTimingStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "mirrorTiming",
    ),
  )
  |> ignore
  put(
    dataset,
    "targetFkStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "targetFkAttachment",
    ),
  )
  |> ignore
  put(
    dataset,
    "lockedFootAttachmentStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "lockedFootAttachment",
    ),
  )
  |> ignore
  put(
    dataset,
    "supportFootLockedStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "supportFootLocked",
    ),
  )
  |> ignore
  put(
    dataset,
    "stanceFootWorldLockStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "stanceFootWorldLock",
    ),
  )
  |> ignore
  put(
    dataset,
    "footWorldMotionContinuityStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "footWorldMotionContinuity",
    ),
  )
  |> ignore
  put(
    dataset,
    "rootCorrectionContinuityStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "rootCorrectionContinuity",
    ),
  )
  |> ignore
  put(
    dataset,
    "flatTerrainPreservationStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "flatTerrainPreservation",
    ),
  )
  |> ignore
  put(
    dataset,
    "swingFootClearanceStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "swingFootClearance",
    ),
  )
  |> ignore
  put(
    dataset,
    "terrainContactStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "terrainContact",
    ),
  )
  |> ignore
  put(
    dataset,
    "contactPatchStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "contactPatch",
    ),
  )
  |> ignore
  put(
    dataset,
    "nonFlatTerrainStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "nonFlatTerrain",
    ),
  )
  |> ignore
  put(
    dataset,
    "ikCorrectionStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "ikCorrectionBounded",
    ),
  )
  |> ignore
  put(
    dataset,
    "jointIkStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "jointIkCorrection",
    ),
  )
  |> ignore
  put(
    dataset,
    "supportSoleAlignmentStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "supportSoleAlignment",
    ),
  )
  |> ignore
  put(
    dataset,
    "kneeRoleContrastStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "kneeRoleContrast",
    ),
  )
  |> ignore
  put(
    dataset,
    "armCounterSwingStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "armCounterSwing",
    ),
  )
  |> ignore
  put(
    dataset,
    "toeRollStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "toeRoll",
    ),
  )
  |> ignore
  put(
    dataset,
    "torsoCounterRotationStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "torsoCounterRotation",
    ),
  )
  |> ignore
  put(
    dataset,
    "footPhaseCoverageStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "footPhaseCoverage",
    ),
  )
  |> ignore
  put(
    dataset,
    "limbForwardBendStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "limbForwardBend",
    ),
  )
  |> ignore
  put(
    dataset,
    "toeRollRad",
    call(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "toeRoll"),
      "toFixed",
      [v(4)],
    ),
  )
  |> ignore
  put(
    dataset,
    "torsoCounterRotationRad",
    call(
      prop(
        prop(prop(geometry, "diagnostics"), "quality"),
        "torsoCounterRotation",
      ),
      "toFixed",
      [v(4)],
    ),
  )
  |> ignore
  put(
    dataset,
    "footPhaseCoverage",
    call(global_value("JSON"), "stringify", [
      prop(prop(prop(geometry, "diagnostics"), "quality"), "footPhaseCoverage"),
    ]),
  )
  |> ignore
  put(
    dataset,
    "swingFootClearance",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "minClearanceM",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(
                  prop(prop(geometry, "diagnostics"), "quality"),
                  "swingFootClearance",
                ),
                "minClearanceM",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "minFrame",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "swingFootClearance",
            ),
            "minFrame",
          ),
        ),
        (
          "sampleCount",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "swingFootClearance",
            ),
            "sampleCount",
          ),
        ),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "visualAttachmentStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "visualLinkAttachments",
    ),
  )
  |> ignore
  put(
    dataset,
    "visualMeshAssetStatus",
    prop(k_noetix_visual_rig.val, "meshAssetStatus"),
  )
  |> ignore
  put(
    dataset,
    "visualMeshAssets",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "count",
          prop(prop(k_noetix_visual_rig.val, "visualMeshAssets"), "length"),
        ),
        ("status", prop(k_noetix_visual_rig.val, "meshAssetStatus")),
        (
          "totalBytes",
          call(prop(k_noetix_visual_rig.val, "visualMeshAssets"), "reduce", [
            v((sum : V, asset : V) => {
              v(
                number(sum) +
                number(fallback(prop(asset, "byte_length"), () => v(0))),
              )
            }),
            v(0),
          ]),
        ),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "visualLinkAttachments",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "expectedCount",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "visualLinkAttachments",
            ),
            "expectedCount",
          ),
        ),
        (
          "attachedCount",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "visualLinkAttachments",
            ),
            "attachedCount",
          ),
        ),
        (
          "missingCount",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "visualLinkAttachments",
            ),
            "missingCount",
          ),
        ),
        (
          "duplicateIds",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "visualLinkAttachments",
            ),
            "duplicateIds",
          ),
        ),
        (
          "links",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "visualLinkAttachments",
            ),
            "links",
          ),
        ),
      ]),
    ]),
  )
  |> ignore
  put(dataset, "e1AssemblyStatus", prop(k_e1_asm_assembly.val, "status"))
  |> ignore
  put(
    dataset,
    "e1AssemblyMeshCount",
    invoke(global_value("String"), [prop(k_e1_asm_assembly.val, "mesh_count")]),
  )
  |> ignore
  put(
    dataset,
    "e1AssemblyVisualAttachmentStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "e1AssemblyVisualAttachments",
    ),
  )
  |> ignore
  put(
    dataset,
    "e1AssemblyVisualAttachments",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "expectedCount",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "e1AssemblyVisualAttachments",
            ),
            "expectedCount",
          ),
        ),
        (
          "attachedCount",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "e1AssemblyVisualAttachments",
            ),
            "attachedCount",
          ),
        ),
        (
          "missingCount",
          prop(
            prop(
              prop(prop(geometry, "diagnostics"), "quality"),
              "e1AssemblyVisualAttachments",
            ),
            "missingCount",
          ),
        ),
        (
          "duplicateCount",
          prop(
            prop(
              prop(
                prop(prop(geometry, "diagnostics"), "quality"),
                "e1AssemblyVisualAttachments",
              ),
              "duplicateIds",
            ),
            "length",
          ),
        ),
        (
          "renderTriangleCount",
          call(prop(k_e1_asm_assembly.val, "visuals"), "reduce", [
            v((sum : V, visual : V) => {
              v(
                number(sum) +
                number(fallback(prop(visual, "triangle_count"), () => v(0))),
              )
            }),
            v(0),
          ]),
        ),
        (
          "sourceTriangleCount",
          call(prop(k_e1_asm_assembly.val, "visuals"), "reduce", [
            v((sum : V, visual : V) => {
              v(
                number(sum) +
                number(
                  fallback(prop(visual, "source_triangle_count"), () => v(0)),
                ),
              )
            }),
            v(0),
          ]),
        ),
      ]),
    ]),
  )
  |> ignore
  put(
    dataset,
    "linkLengthInvariantStatus",
    prop(
      prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
      "linkLengthInvariant",
    ),
  )
  |> ignore
  put(
    dataset,
    "gaitQualityReport",
    call(global_value("JSON"), "stringify", [
      obj([
        (
          "status",
          prop(prop(prop(geometry, "diagnostics"), "quality"), "status"),
        ),
        (
          "statuses",
          prop(prop(prop(geometry, "diagnostics"), "quality"), "statuses"),
        ),
        (
          "maxTargetFkDelta",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(prop(geometry, "diagnostics"), "quality"),
                "maxTargetFkDelta",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "supportClearanceError",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(prop(geometry, "diagnostics"), "quality"),
                "supportClearanceError",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "toeRoll",
          invoke(global_value("Number"), [
            call(
              prop(prop(prop(geometry, "diagnostics"), "quality"), "toeRoll"),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
        (
          "torsoCounterRotation",
          invoke(global_value("Number"), [
            call(
              prop(
                prop(prop(geometry, "diagnostics"), "quality"),
                "torsoCounterRotation",
              ),
              "toFixed",
              [v(4)],
            ),
          ]),
        ),
      ]),
    ]),
  )
  |> ignore
}

///|
/// Keep the latest rendered observation per canvas. Decoding the detailed
/// gait and attachment report is opt-in and never runs on every frame.
let observations : V = make(global_value("WeakMap"), [])

///|
fn read_viewport_diagnostics(canvas : V) -> V {
  let sample = call(observations, "get", [canvas])
  if !@host.exists(sample) {
    return undef()
  }
  let report = obj([
    ("sceneStatus", v("robot-rig-moonrend-rendered")),
    ("renderer", v("moonrend-stl-scene-graph")),
    ("walkPipeline", v("clip-targets-to-rigid-fk")),
    ("gaitPhaseLabel", prop(sample, "gaitPhaseLabel")),
    ("adapterAuthority", v("non-authoritative-mission-gated")),
  ])
  diagnostic_fields(obj([("diagnostics", sample)]), report)
  report
}
