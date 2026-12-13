///|
fn moon_view_panel(view : TrustedSquareViewModel) -> String {
  let source_id = html_escape(view.globe_overlay.source_dataset_id)
  let source_path = html_escape(view.globe_overlay.source_path)
  let route_id = html_escape(view.selected_route_id)
  let status = html_escape(view.globe_overlay.status)
  let summary = html_escape(view.globe_overlay.summary)
  let html =
    $|<section class="moonstage panel" aria-label="operable Moon globe"><div class="moonstage-head"><div><h2>Moon context</h2><b>\{route_id}</b><span>\{source_id}</span></div><strong class="\{status_class(status)}">\{status}</strong></div><div class="moonviewport"><canvas id="moon-globe-canvas" width="960" height="620" data-source="\{source_path}" data-route="\{route_id}" data-terrain-texture="lola-dem-elevation-hazard"></canvas><div class="moonhud"><span>source \{source_id}</span><span>LOLA DEM texture + route evidence</span><span>site \{view.site_latitude_deg}, \{view.site_longitude_deg}</span></div></div><div class="mooncontrols" aria-label="Moon view controls"><button type="button" data-moon-action="focus">focus site</button><button type="button" data-moon-action="reset">reset globe</button><button type="button" data-moon-action="orbit">orbit</button></div><p class="moonclaim">\{summary}</p></section>
  html
}

///|
fn moon_globe_script() -> String {
  "<script id=\"moonmoon-globe-runtime\">\n" + standalone_globe + "\n</script>"
}
