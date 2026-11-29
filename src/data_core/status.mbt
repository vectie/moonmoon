///|
#derive(Debug, Eq, ToJson, FromJson)
pub(all) enum DataStatus {
  Raw
  Verified
  Curated
  Rejected
  Blocked
  UnknownStatus
}

///|
pub fn data_status_label(status : DataStatus) -> String {
  match status {
    Raw => "raw"
    Verified => "verified"
    Curated => "curated"
    Rejected => "rejected"
    Blocked => "blocked"
    UnknownStatus => "unknown"
  }
}

///|
#derive(Debug, Eq, ToJson, FromJson)
pub(all) enum ValidationStatus {
  Passed
  Warning
  BlockedValidation
}

///|
pub fn validation_status_label(status : ValidationStatus) -> String {
  match status {
    Passed => "passed"
    Warning => "warning"
    BlockedValidation => "blocked"
  }
}

///|
#derive(Debug, Eq, ToJson, FromJson)
pub(all) enum FindingSeverity {
  Info
  WarningSeverity
  Blocker
}

///|
pub fn finding_severity_label(severity : FindingSeverity) -> String {
  match severity {
    Info => "info"
    WarningSeverity => "warning"
    Blocker => "blocker"
  }
}
