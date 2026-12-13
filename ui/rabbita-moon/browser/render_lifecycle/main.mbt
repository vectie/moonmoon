///|
using @host {
  type V,
  v,
  prop,
  global_value,
  undef,
  call,
  invoke,
  put,
  truthy,
  number,
  same,
  combine,
  obj,
  fallback,
  then_value,
  optional_invoke,
}

///|
fn canvas_render_active(canvas : V) -> V {
  if truthy(v(!truthy(prop(canvas, "isConnected")))) {
    return v(false)
  }
  let rect = call(canvas, "getBoundingClientRect", [])
  if truthy(
      fallback(v(number(prop(rect, "width")) < 2.0), () => {
        v(number(prop(rect, "height")) < 2.0)
      }),
    ) {
    return v(false)
  }
  let style = invoke(global_value("getComputedStyle"), [canvas])
  return then_value(v(!same(prop(style, "display"), v("none"))), () => {
    v(!same(prop(style, "visibility"), v("hidden")))
  })
}

///|
fn mark_canvas_render_paused(canvas : V) -> V {
  put(prop(canvas, "dataset"), "renderPaused", v("true")) |> ignore
  put(
    prop(canvas, "dataset"),
    "pausedFrames",
    invoke(global_value("String"), [
      combine(
        invoke(global_value("Number"), [
          fallback(prop(prop(canvas, "dataset"), "pausedFrames"), () => v(0)),
        ]),
        v(1),
      ),
    ]),
  )
  |> ignore
  undef()
}

///|
fn mark_canvas_render_active(canvas : V) -> V {
  if truthy(v(same(prop(prop(canvas, "dataset"), "renderPaused"), v("true")))) {
    put(
      prop(canvas, "dataset"),
      "renderResumedCount",
      invoke(global_value("String"), [
        combine(
          invoke(global_value("Number"), [
            fallback(prop(prop(canvas, "dataset"), "renderResumedCount"), () => {
              v(0)
            }),
          ]),
          v(1),
        ),
      ]),
    )
    |> ignore
  }
  put(prop(canvas, "dataset"), "renderPaused", v("false")) |> ignore
  undef()
}

///|
fn start_canvas_render_loop(canvas : V, render_frame : V, dispose : V) -> V {
  let mut frame_id = v(0)
  let mut stopped = v(false)
  let stop = v(() => {
    if truthy(stopped) {
      return undef()
    }
    ({
      stopped = v(true)
      stopped
    })
    |> ignore
    invoke(global_value("cancelAnimationFrame"), [frame_id]) |> ignore
    optional_invoke(dispose, []) |> ignore
    put(prop(canvas, "dataset"), "renderDisposed", v("true")) |> ignore
    undef()
  })
  let mut draw = undef()
  draw = v((time : V) => {
    if truthy(v(!truthy(prop(canvas, "isConnected")))) {
      invoke(stop, []) |> ignore
      return undef()
    }
    if truthy(v(!truthy(canvas_render_active(canvas)))) {
      mark_canvas_render_paused(canvas) |> ignore
      ({
        frame_id = invoke(global_value("requestAnimationFrame"), [draw])
        frame_id
      })
      |> ignore
      return undef()
    }
    mark_canvas_render_active(canvas) |> ignore
    invoke(render_frame, [time]) |> ignore
    ({
      frame_id = invoke(global_value("requestAnimationFrame"), [draw])
      frame_id
    })
    |> ignore
    undef()
  })
  ({
    frame_id = invoke(global_value("requestAnimationFrame"), [draw])
    frame_id
  })
  |> ignore
  return stop
}

///|
#export_name("initialize")
pub fn initialize(_bindings : V) -> V {
  obj([
    ("canvasRenderActive", v(canvas_render_active)),
    ("markCanvasRenderPaused", v(mark_canvas_render_paused)),
    ("markCanvasRenderActive", v(mark_canvas_render_active)),
    ("startCanvasRenderLoop", v(start_canvas_render_loop)),
  ])
}
