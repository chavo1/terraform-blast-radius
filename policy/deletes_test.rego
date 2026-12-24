package main

import rego.v1

plan(actions) := {"resource_changes": [{"address": "example.this", "change": {"actions": actions}}]}

test_allows_create if {
  count(deny) == 0 with input as plan(["create"])
}

test_allows_update if {
  count(deny) == 0 with input as plan(["update"])
}

test_refuses_delete if {
  count(deny) == 1 with input as plan(["delete"])
}

test_refuses_replacement if {
  count(deny) == 1 with input as plan(["delete", "create"])
}
