///|
using @host {
  type V,
  v,
  prop,
  global_value,
  undef,
  call,
  put,
  truthy,
  same,
  obj,
  fallback,
  wrap_exception,
  fallthrough,
  absent,
}

///|
fn show_persistence_notice() -> V {
  let mut notice = call(global_value("document"), "getElementById", [
    v("moonmoon-persistence-notice"),
  ])
  if truthy(v(!truthy(notice))) {
    ({
      notice = call(global_value("document"), "createElement", [v("p")])
      notice
    })
    |> ignore
    put(notice, "id", v("moonmoon-persistence-notice")) |> ignore
    put(notice, "className", v("persistence-notice")) |> ignore
    call(notice, "setAttribute", [v("role"), v("status")]) |> ignore
    let shell = fallback(
      call(global_value("document"), "querySelector", [v(".moon-shell")]),
      () => prop(global_value("document"), "body"),
    )
    call(shell, "prepend", [notice]) |> ignore
  }
  put(
    notice,
    "textContent",
    v(
      "Browser storage is unavailable. View changes still work, but may not be restored after reload.",
    ),
  )
  |> ignore
  undef()
}

///|
fn read_session_state(key : V) -> V {
  let attempted = wrap_exception(() => {
    return call(global_value("sessionStorage"), "getItem", [key])
  })
  match attempted {
    Ok(value) => return value
    Err(thrown) => {
      ignore(thrown)
      show_persistence_notice() |> ignore
      return absent
    }
  }
}

///|
fn write_session_state(key : V, value : V) -> V {
  let attempted = wrap_exception(() => {
    call(global_value("sessionStorage"), "setItem", [key, value]) |> ignore
    fallthrough
  })
  match attempted {
    Ok(value) => if !same(value, fallthrough) { return value }
    Err(thrown) => {
      ignore(thrown)
      show_persistence_notice() |> ignore
    }
  }
  undef()
}

///|
#export_name("initialize")
pub fn initialize(_bindings : V) -> V {
  obj([
    ("readSessionState", v(read_session_state)),
    ("writeSessionState", v(write_session_state)),
  ])
}
