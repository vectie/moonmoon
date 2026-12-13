///|
/// Keep the Node entry point synchronous. Only the file descriptors and
/// byte buffers cross the host boundary.
#module("node:fs")
extern "js" fn open_file(path : String, flags : String) -> Int32 = "openSync"

///|
#module("node:fs")
extern "js" fn close_file(fd : Int32) -> Unit = "closeSync"

///|
#module("node:fs")
extern "js" fn read_chunk(
  fd : Int32,
  target : Bytes,
  start : Int32,
  count : Int32,
  position : Int32,
) -> Int32 = "readSync"

///|
#module("node:fs")
extern "js" fn create_output(path : String) -> Unit = "mkdirSync"

///|
#module("node:fs")
extern "js" fn write_all(fd : Int32, text : String) -> Unit = "writeFileSync"

///|
#module("node:process")
extern "js" fn exit_code(code : Int32) -> Unit = "exit"

///|
fn report_error(message : String) -> Unit {
  write_all(2, message + "\n")
  exit_code(1)
}

///|
fn read_text(path : String) -> String raise {
  let limit = 8 * 1024 * 1024
  let fd = open_file(path, "r")
  defer close_file(fd)
  let buf = Bytes::make(limit + 1, 0)
  let mut used = 0
  while used <= limit {
    let n = read_chunk(fd, buf, used, limit + 1 - used, used)
    if n == 0 {
      return @utf8.decode(buf[:used], ignore_bom=true)
    }
    used += n
  }
  fail("Input exceeds 8 MiB")
}

///|
fn write_text(path : String, text : String) -> Unit {
  let fd = open_file(path, "wx")
  defer close_file(fd)
  write_all(fd, text)
}

///|
fn field(value : Json, key : String) -> Json raise {
  guard value is Object(fields) && fields.get(key) is Some(v) else {
    fail("Missing output field " + key)
  }
  v
}

///|
fn write_field(value : Json, key : String, path : String) -> Unit raise {
  guard field(value, key) is String(text) else {
    fail("Invalid text output " + key)
  }
  write_text(path, text)
}

///|
fn run() -> Unit raise {
  match @env.args()[2:] {
    ["explore", input, output, sr, sc, grade, weight, budget] => {
      let study = @raster.roundtrip_bundle(
        read_text(input),
        @string.parse_int(sr),
        @string.parse_int(sc),
        @string.parse_double(grade),
        @string.parse_double(weight),
        @string.parse_double(budget),
      )
      create_output(output)
      write_text(
        output + "/terrain-roundtrip.json",
        study.stringify(indent=2) + "\n",
      )
      write_field(study, "cells_csv", output + "/reachability-cells.csv")
      write_field(study, "reachability_svg", output + "/reachability.svg")
      write_field(study, "report_markdown", output + "/reachability-report.md")
      println(output + "/terrain-roundtrip.json")
      println(
        "Choose a within-budget destination on reachability.svg, then select it. Combined objective cost, not energy or physical readiness.",
      )
    }
    ["select", input, output, gr, gc] => {
      let selection = @raster.roundtrip_path_bundle(
        read_text(input),
        @string.parse_int(gr),
        @string.parse_int(gc),
      )
      let outbound = field(selection, "outbound_route")
      let returning = field(selection, "return_route")
      create_output(output)
      write_text(
        output + "/terrain-roundtrip-path.json",
        selection.stringify(indent=2) + "\n",
      )
      write_text(
        output + "/terrain-import.json",
        field(outbound, "source_bundle").stringify(indent=2) + "\n",
      )
      for (prefix, route) in [("outbound", outbound), ("return", returning)] {
        write_text(
          output + "/" + prefix + "-route.json",
          route.stringify(indent=2) + "\n",
        )
        write_field(
          route,
          "path_cells_text",
          output + "/" + prefix + "-path-cells.txt",
        )
        write_field(route, "route_csv", output + "/" + prefix + "-route.csv")
        write_field(route, "route_svg", output + "/" + prefix + "-route.svg")
        write_field(
          route,
          "report_markdown",
          output + "/" + prefix + "-route-report.md",
        )
      }
      println(output + "/terrain-roundtrip-path.json")
      println(
        "Both exact directed paths retained. Assess each with assess-path, assess-corridor and energy-path. Separate energy results do not establish combined battery adequacy.",
      )
    }
    _ =>
      fail(
        "Usage: node terrain_roundtrip.js explore <terrain-import.json> <new-output-directory> <start-row> <start-col> <max-grade-degrees> <uphill-weight> <combined-budget>\n       node terrain_roundtrip.js select <terrain-roundtrip.json> <new-output-directory> <goal-row> <goal-col>",
      )
  }
}

///|
fn main {
  run() catch {
    error => report_error(error.to_string())
  }
}
