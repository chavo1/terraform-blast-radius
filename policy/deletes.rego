package main

import rego.v1

max_deletes := 0

deletes contains rc.address if {
  some rc in input.resource_changes
  "delete" in rc.change.actions
}

deny contains msg if {
  count(deletes) > max_deletes
  msg := sprintf("plan deletes %d resource(s): %s", [count(deletes), concat(", ", deletes)])
}
