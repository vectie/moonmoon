///|
#derive(Debug, Eq, ToJson, FromJson)
pub(all) struct Vector3 {
  x : Double
  y : Double
  z : Double
}

///|
#derive(Debug, Eq, ToJson, FromJson)
pub(all) struct ObserverGeometrySample {
  timestamp_utc : String
  ephemeris_time_s : Double
  sun_body_fixed : Vector3
  earth_body_fixed : Vector3
  sun_altitude_deg : Double
  sun_azimuth_deg : Double
  earth_altitude_deg : Double
  earth_azimuth_deg : Double
  earth_illuminated_fraction : Double
}

///|
#derive(Debug, Eq, ToJson, FromJson)
pub(all) struct SolarGeometryTrack {
  time_start_utc : String
  step_minutes : Int32
  sun_altitude_deg : Array[Double]
  sun_azimuth_deg : Array[Double]
}

///|
#derive(Debug, Eq, ToJson, FromJson)
pub(all) struct ObserverGeometryTimeline {
  method_id : String
  frame_id : String
  source_path : String
  orientation_source_path : String
  target_lat_deg : Double
  target_lon_deg : Double
  sample_step_minutes : Int32
  aggregate_step_minutes : Int32
  min_sun_altitude_deg : Double
  max_sun_altitude_deg : Double
  sunlit_hours : Double
  dark_hours : Double
  available_energy_wh : Double
  hourly_solar_track : SolarGeometryTrack
  samples : Array[ObserverGeometrySample]
}

///|
priv struct SpkSegment {
  target : Int32
  start_et : Double
  end_et : Double
  start_address : Int32
  init_et : Double
  interval_length_s : Double
  record_size : Int32
  record_count : Int32
}

///|
priv struct SpkKernel {
  data : Bytes
  segments : Array[SpkSegment]
}
