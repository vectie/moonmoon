///|
using @html {
  a,
  article,
  aside,
  b,
  button,
  canvas,
  details,
  div,
  h1,
  h2,
  header,
  input,
  label,
  li,
  main_,
  nav,
  p,
  section,
  span,
  strong,
  summary,
  textarea,
  ul,
  form,
}

///|
using @rabbita {type Html}

///|
struct Model {
  view : @ui.TrustedSquareViewModel
  contract : @ui.TraverseMotionContract
  adapter_truth : @ui.AdapterSessionTruth
  model_json : String
  bookkeeper_json : String
}

///|
#cfg(target="js")
fn render_terrain_canvas(model_json : String) -> Unit {
  @host.optional_method(@js.globalThis, "__moonmoonRenderTerrain", [
    @host.v(model_json),
  ])
  |> ignore
}

///|
#cfg(target="js")
fn render_3d_scene(model_json : String) -> Unit {
  @host.optional_method(@js.globalThis, "__moonmoonRenderScene3d", [
    @host.v(model_json),
  ])
  |> ignore
}

///|
#cfg(target="js")
fn bind_operator_ui(model_json : String, bookkeeper_json : String) -> Unit {
  @host.optional_method(@js.globalThis, "__moonmoonBindOperatorUi", [
    @host.v(model_json),
    @host.v(bookkeeper_json),
  ])
  |> ignore
}

///|
fn init_model() -> Model {
  let view = @ui.first_trusted_square_view_model()
  {
    view,
    contract: @ui.traverse_motion_contract(view),
    adapter_truth: @ui.adapter_session_truth(),
    model_json: @ui.render_json(view).stringify(),
    bookkeeper_json: @ui.moonbook_registry_json(view).stringify(),
  }
}

///|
fn status_class(value : String) -> String {
  if value.contains("block") || value.contains("gated") {
    "is-blocked"
  } else if value.contains("review") || value.contains("caution") {
    "is-review"
  } else {
    "is-ready"
  }
}

///|
fn metric(label : String, value : String) -> Html {
  div(class="metric", [b(value), span(label)])
}

///|
fn layer_legend(view : @ui.TrustedSquareViewModel) -> Html {
  let items : Array[Html] = []
  for layer in view.layers {
    let active = if layer.layer_id == view.active_layer_id {
      " active"
    } else {
      ""
    }
    items.push(span(class="legend-item\{active}", layer.label))
  }
  div(
    class="layer-legend",
    attrs=@html.Attrs::build().aria_label("available evidence layers"),
    items,
  )
}

///|
fn terrain_grid(view : @ui.TrustedSquareViewModel) -> Html {
  let items : Array[Html] = []
  for cell in view.terrain_cells {
    let selected = if cell.selected { " selected" } else { "" }
    items.push(
      button(
        id="terrain-cell-r\{cell.row}-c\{cell.col}",
        class="tile terrain-cell-choice \{status_class(cell.hazard)}\{selected}",
        type_="button",
        attrs=@html.Attrs::build()
          .data_set("cell-id", cell.cell_id)
          .aria_pressed(if cell.selected { "true" } else { "false" }),
        [span("r\{cell.row} c\{cell.col}"), b("\{cell.elevation_m} m")],
      ),
    )
  }
  section(
    class="grid",
    attrs=@html.Attrs::build().aria_label("terrain cell evidence"),
    items,
  )
}

///|
fn selected_route_view(view : @ui.TrustedSquareViewModel) -> @ui.RouteView {
  for route in view.routes {
    if route.selected {
      return route
    }
  }
  view.routes[0]
}

///|
fn lunar_lighting_control(view : @ui.TrustedSquareViewModel) -> Html {
  let lighting = view.lighting
  let sample = lighting.samples[lighting.default_sample_index]
  div(
    class="stage-lighting",
    attrs=@html.Attrs::build().aria_label("DE440 lunar lighting timeline"),
    [
      div(class="stage-lighting-head", [
        div([
          span(class="eyebrow", "DE440 Sun"),
          b(id="moon-lighting-time", sample.timestamp_utc),
        ]),
        button(
          id="moon-lighting-mode",
          class="lighting-mode",
          type_="button",
          attrs=@html.Attrs::build()
            .aria_label("Toggle readable lighting")
            .aria_pressed("false"),
          "Physical",
        ),
      ]),
      input(
        input_type=@html.Range,
        id="moon-lighting-time-index",
        class="lighting-scrubber",
        min=0,
        max=lighting.samples.length() - 1,
        step=1,
        value="\{lighting.default_sample_index}",
        attrs=@html.Attrs::build().aria_label("Lighting timestamp"),
      ),
      div(class="lighting-readout", [
        span([
          b(id="moon-lighting-altitude", "\{sample.sun_altitude_deg}"),
          span("sun alt"),
        ]),
        span([
          b(id="moon-lighting-azimuth", "\{sample.sun_azimuth_deg}"),
          span("azimuth"),
        ]),
        span([
          b(id="moon-earth-phase", "\{sample.earth_illuminated_fraction}"),
          span("Earth lit"),
        ]),
      ]),
    ],
  )
}

///|
fn route_picker(view : @ui.TrustedSquareViewModel) -> Html {
  let choices : Array[Html] = []
  for route in view.routes {
    let active = if route.selected { " active" } else { "" }
    let authority = if route.selected {
      "mission selected"
    } else {
      "candidate"
    }
    choices.push(
      button(
        id="route-inspect-\{route.route_id}",
        class="route-choice\{active}",
        type_="button",
        attrs=@html.Attrs::build()
          .data_set("route-id", route.route_id)
          .aria_pressed(if route.selected { "true" } else { "false" }),
        [
          div([b(route.label), span(route.route_id)]),
          div(class="route-choice-meta", [
            strong(class=status_class(route.decision), route.decision),
            span(class="route-authority", authority),
          ]),
        ],
      ),
    )
  }
  details(class="rail-disclosure route-picker", [
    summary([
      div([
        b("Compare route candidates"),
        span("\{view.routes.length()} measured corridors"),
      ]),
      strong("Open"),
    ]),
    div(class="disclosure-body", [div(class="route-options", choices)]),
  ])
}

///|
fn illumination_status_label(decision : String) -> String {
  if decision.contains("block") {
    "illumination block"
  } else if decision.contains("review") || decision.contains("caution") {
    "illumination review"
  } else {
    "illumination pass"
  }
}

///|
fn candidate_status_label(decision : String) -> String {
  if decision.contains("block") {
    "not viable"
  } else {
    "candidate"
  }
}

///|
fn illumination_gate(route : @ui.RouteView) -> Html {
  let evidence = route.illumination
  let recommended = evidence.recommended_window
  let horizon_sectors : Array[Html] = []
  for sample in evidence.horizon_profile {
    horizon_sectors.push(
      span(class="horizon-sector", [
        span(class="horizon-track", [
          span(
            id="operator-horizon-bar-\{sample.label}",
            class="horizon-bar",
            "",
          ),
        ]),
        b(sample.label),
        span(
          id="operator-horizon-angle-\{sample.label}",
          "\{sample.horizon_angle_deg}",
        ),
      ]),
    )
  }
  details(
    class="rail-disclosure illumination-gate",
    attrs=@html.Attrs::build().aria_live("polite"),
    [
      summary([
        div([b("Illumination evidence"), span("current and ranked window")]),
        strong(
          id="operator-illumination-status",
          class=status_class(evidence.decision),
          illumination_status_label(evidence.decision),
        ),
      ]),
      div(class="disclosure-body", [
        header(class="illumination-current", [
          div([
            span(class="eyebrow", "Current route window"),
            b(
              id="operator-illumination-window",
              "\{evidence.time_start_utc} to \{evidence.time_end_utc}",
            ),
          ]),
        ]),
        div(class="illumination-metrics", [
          span([
            b(
              id="operator-illumination-sunlit",
              "\{evidence.terrain_sunlit_hours} h",
            ),
            span("route sun"),
          ]),
          span([
            b(
              id="operator-illumination-dark",
              "\{evidence.longest_dark_hours} h",
            ),
            span("longest dark"),
          ]),
          span([
            b(
              id="operator-illumination-energy",
              "\{evidence.terrain_available_energy_wh} Wh",
            ),
            span("route energy"),
          ]),
          span([
            b(
              id="operator-illumination-clearance",
              "\{evidence.maximum_solar_clearance_deg} deg",
            ),
            span("best clearance"),
          ]),
        ]),
        div(class="recommended-window", [
          header([
            div([
              span(class="eyebrow", "Ranked next window"),
              b(
                id="operator-window-range",
                "\{recommended.time_start_utc} to \{recommended.time_end_utc}",
              ),
            ]),
            strong(
              id="operator-window-status",
              class=if recommended.decision.contains("block") {
                "is-blocked"
              } else {
                "is-review"
              },
              candidate_status_label(recommended.decision),
            ),
          ]),
          div(class="illumination-metrics", [
            span([
              b(
                id="operator-window-sunlit",
                "\{recommended.terrain_sunlit_hours} h",
              ),
              span("route sun"),
            ]),
            span([
              b(
                id="operator-window-dark",
                "\{recommended.longest_dark_hours} h",
              ),
              span("longest dark"),
            ]),
            span([
              b(
                id="operator-window-energy",
                "\{recommended.terrain_available_energy_wh} Wh",
              ),
              span("route energy"),
            ]),
            span([
              b(
                id="operator-window-clearance",
                "\{recommended.minimum_solar_clearance_deg} deg",
              ),
              span("minimum clearance"),
            ]),
          ]),
        ]),
        div(
          class="horizon-profile",
          attrs=@html.Attrs::build().aria_label("azimuth horizon profile"),
          horizon_sectors,
        ),
        p(id="operator-illumination-evidence", evidence.horizon_evidence_path),
      ]),
    ],
  )
}

///|
fn row(label : String, detail : String, value : String, tone? : String) -> Html {
  let klass = match tone {
    Some(value) => "row \{status_class(value)}"
    None => "row"
  }
  article(class=klass, [div([b(label), span(detail)]), strong(value)])
}

///|
fn route_rows(view : @ui.TrustedSquareViewModel) -> Array[Html] {
  let rows : Array[Html] = []
  for route in view.routes {
    let selected = if route.selected { " selected" } else { "" }
    rows.push(
      article(class="row \{status_class(route.decision)}\{selected}", [
        div([b(route.label), span(route.route_id)]),
        strong(route.decision),
      ]),
    )
  }
  rows
}

///|
fn fact_rows(view : @ui.TrustedSquareViewModel) -> Array[Html] {
  let rows : Array[Html] = []
  for fact in view.inspector_facts {
    rows.push(row(fact.label, fact.evidence_path, fact.value, tone=fact.status))
  }
  rows
}

///|
fn blocker_list(view : @ui.TrustedSquareViewModel) -> Html {
  if view.blockers.is_empty() {
    ul([li("none")])
  } else {
    let items : Array[Html] = []
    for blocker in view.blockers {
      items.push(li(blocker))
    }
    ul(items)
  }
}

///|
fn operator_scene(model : Model) -> Html {
  let view = model.view
  let selected_route = selected_route_view(view)
  section(
    class="operator-shell",
    attrs=@html.Attrs::build().aria_label("lunar site operator view"),
    [
      div(class="operator-workspace", [
        section(class="lunar-stage", [
          input(
            input_type=@html.Checkbox,
            id="moon-terrain-switch",
            class="view-switch-input",
          ),
          header(class="stage-header", [
            div([span(class="eyebrow", "MoonMoon"), b(view.title)]),
            label(for_="moon-terrain-switch", class="view-switch", [
              span("Moon"),
              b("Site terrain"),
            ]),
          ]),
          div(class="stage-stack", [
            div(class="stage-view stage-moon", [
              canvas(
                id="moonmoon-globe-3d",
                class="scene-canvas moon-globe-canvas",
                attrs=@html.Attrs::build()
                  .width(1280)
                  .height(900)
                  .aria_label("Movable source-backed Moon globe"),
                "",
              ),
            ]),
            div(class="stage-view stage-terrain", [
              canvas(
                id="moonmoon-terrain-3d",
                class="terrain-canvas",
                attrs=@html.Attrs::build()
                  .width(1280)
                  .height(900)
                  .aria_label("LOLA terrain for the first trusted square"),
                "",
              ),
            ]),
          ]),
          div(class="stage-tools", [
            div(
              class="stage-controls",
              attrs=@html.Attrs::build().aria_label("Moon view controls"),
              [
                stage_control(
                  "moon-focus-site",
                  "Focus site",
                  "crosshair",
                  primary=true,
                ),
                stage_control(
                  "moon-reset-view", "Return to Moon view", "rotate-ccw",
                ),
                button(
                  id="moon-toggle-orbit",
                  class="control icon-control orbit-control",
                  type_="button",
                  attrs=@html.Attrs::build()
                    .aria_label("Pause orbit")
                    .aria_pressed("true"),
                  [
                    span(class="orbit-pause-icon", [icon("pause")]),
                    span(class="orbit-play-icon", [icon("play")]),
                    span(class="control-tooltip", "Pause orbit"),
                  ],
                ),
              ],
            ),
            lunar_lighting_control(view),
          ]),
          div(class="stage-source", [
            span("source \{view.globe_overlay.source_dataset_id}"),
            span("site \{view.site_latitude_deg}, \{view.site_longitude_deg}"),
          ]),
        ]),
        aside(class="decision-rail", [
          header(class="rail-header", [
            div([span(class="eyebrow", "Mission decision"), h1(view.title)]),
            strong(
              class="status \{status_class(view.scorecard.decision)}",
              view.scorecard.decision,
            ),
          ]),
          mission_path(model),
          terrain_import_panel(),
          mission_study_panel(),
          decision_overview(view),
          section(
            class="route-gate",
            attrs=@html.Attrs::build().aria_live("polite"),
            [
              span(id="operator-route-context", "Mission selected route"),
              h2(
                id="operator-route-label",
                attrs=@html.Attrs::build().tabindex(-1),
                selected_route.label,
              ),
              span(id="operator-route-id", selected_route.route_id),
              strong(
                id="operator-route-decision",
                class="status \{status_class(selected_route.decision)}",
                selected_route.decision,
              ),
              div(class="route-inspection-metrics", [
                span([
                  b(id="operator-route-score", "\{selected_route.score}"),
                  span("score"),
                ]),
                span([
                  b(id="operator-route-grade", "\{selected_route.max_grade}"),
                  span("max grade"),
                ]),
                span([
                  b(
                    id="operator-route-roughness",
                    "\{selected_route.roughness_m} m",
                  ),
                  span("roughness"),
                ]),
              ]),
              p(id="operator-route-action", selected_route.next_action),
              button(
                id="return-mission-route",
                class="route-recovery-action",
                type_="button",
                title="Return to the mission-selected route",
                attrs=@html.Attrs::build().aria_label("Return to mission route"),
                [icon("undo-2"), span("Return to mission route")],
              ),
            ],
          ),
          illumination_gate(selected_route),
          route_picker(view),
          evidence_handoff_disclosure(model),
        ]),
      ]),
    ],
  )
}

///|
fn hero(view : @ui.TrustedSquareViewModel) -> Html {
  section(class="evidence-hero", [
    div([
      span(class="eyebrow", "Lunar site model"),
      strong("\{view.site_latitude_deg} deg"),
      p(
        "\{view.site_longitude_deg} deg longitude, selected route \{view.selected_route_id}",
      ),
    ]),
    div(class="evidence-metrics", [
      metric("score", "\{view.scorecard.score}"),
      metric("route candidates", "\{view.scorecard.route_candidates}"),
      metric("blocked routes", "\{view.scorecard.blocked_route_candidates}"),
      metric("energy margin Wh", "\{view.scorecard.energy_margin_wh}"),
    ]),
  ])
}

///|
fn motion_contract_panel(contract : @ui.TraverseMotionContract) -> Html {
  section(class="card", [
    h2("motion contract"),
    row(
      contract.preview_kind,
      contract.contract_id,
      contract.status,
      tone=contract.status,
    ),
    row("physics core", contract.physics_core_package, "generic"),
    row(
      "motion owner",
      contract.motion_owner_package,
      contract.gait_asset_status,
    ),
    row(
      "simulation",
      contract.next_action,
      contract.simulation_status,
      tone=contract.simulation_status,
    ),
  ])
}

///|
fn inspector(model : Model) -> Html {
  let view = model.view
  aside(class="inspector", [
    section(
      id="operator-selected-cell",
      class="card selected-cell-card",
      attrs=@html.Attrs::build().aria_live("polite"),
      [
        h2("selected cell"),
        article(class="row", [
          div([
            b(id="operator-cell-id", view.selected_tile.cell_id),
            span(id="operator-cell-hazard", view.selected_tile.hazard),
          ]),
          strong(
            id="operator-cell-elevation",
            "\{view.selected_tile.elevation_m} m",
          ),
        ]),
        div(class="cell-detail-grid", [
          span([
            span("slope"),
            b(id="operator-cell-slope", "\{view.selected_tile.slope_grade}"),
          ]),
          span([
            span("roughness"),
            b(
              id="operator-cell-roughness",
              "\{view.selected_tile.roughness_m} m",
            ),
          ]),
          span([
            span("confidence"),
            b(id="operator-cell-confidence", "\{view.selected_tile.confidence}"),
          ]),
        ]),
      ],
    ),
    section(class="card", [h2("routes")] + route_rows(view)),
    section(class="card", [
      h2("source"),
      row(
        view.source_panel.source_title,
        view.source_panel.local_source_path,
        view.source_panel.review_status,
      ),
    ]),
    motion_contract_panel(model.contract),
    section(class="card", [h2("facts")] + fact_rows(view)),
    section(class="card", [h2("blockers"), blocker_list(view)]),
  ])
}

///|
fn evidence_dossier(model : Model) -> Html {
  let view = model.view
  details(class="evidence-dossier", [
    summary([
      div([
        b("Evidence dossier"),
        span("terrain, routes, source, and clearance"),
      ]),
      strong("Open"),
    ]),
    div(class="evidence-body", [
      header(class="evidence-header", [
        div([h1(view.title), p(view.scorecard.next_action)]),
        strong(
          class="status \{status_class(view.scorecard.decision)}",
          "mission \{view.scorecard.decision}",
        ),
      ]),
      hero(view),
      layer_legend(view),
      terrain_grid(view),
      inspector(model),
    ]),
  ])
}

///|
fn adapter_preview(model : Model) -> Html {
  let truth = model.adapter_truth
  details(id="moonmoon-adapter-preview", class="adapter-preview", [
    summary([
      div([
        b("Adapter preview"),
        span("Noetix E1 / explicit non-authoritative simulation"),
      ]),
      strong(class=status_class(model.contract.status), model.contract.status),
    ]),
    div(class="adapter-body", [
      div(class="adapter-copy", [
        span(class="eyebrow", "Preview boundary"),
        h2("Robot motion is not route authority"),
        p(model.contract.next_action),
        div(class="illumination-metrics", [
          span([b(truth.session_status), span("session")]),
          span([b(truth.replay_status), span("replay")]),
          span([b(truth.provenance_status), span("provenance")]),
          span([b(truth.uncertainty_status), span("uncertainty")]),
        ]),
        p(
          "\{truth.protocol} · \{truth.evidence_root} · physical readiness \{truth.physical_readiness}",
        ),
      ]),
      div(class="adapter-viewport", [
        canvas(
          id="moonmoon-third-person-3d",
          class="scene-canvas third-person-canvas",
          attrs=@html.Attrs::build()
            .width(1280)
            .height(720)
            .aria_label("Mission-gated robot adapter preview"),
          "",
        ),
        div(class="adapter-readout", [
          b("preview only"),
          span(model.view.selected_route_id),
        ]),
      ]),
    ]),
  ])
}

///|
fn view(model : Model) -> Html {
  main_(class="moon-shell", [
    suite_bar(model.view),
    section(id="operator-page", class="app-page operator-page", [
      operator_scene(model),
      evidence_dossier(model),
      adapter_preview(model),
    ]),
    moonbook_page(model),
  ])
}

///|
#cfg(target="js")
fn start_renderer(model : Model) -> @rabbita.Cmd {
  @cmd.custom_cmd(
    _ => {
      render_terrain_canvas(model.model_json)
      render_3d_scene(model.model_json)
      bind_operator_ui(model.model_json, model.bookkeeper_json)
      bind_terrain_import(
        @terrain_import.import_json, @terrain_import.reopen_json, @terrain_import.analysis_json,
        @terrain_import.route_json,
      )
    },
    kind=@cmd.after_render,
  )
}

///|
#cfg(target="js")
#warnings("-alert_unstable")
fn main {
  let model = init_model()
  @rabbita.new(() => {
    let (state, _) = @rabbita.create_state_with_init(
      init=_ => (false, start_renderer(model)),
      update=(state, _message : Unit, _emit) => (state, @rabbita.none),
    )
    state.map(_ => view(model))
  }).mount("app")
}
