# Convert int64 API fields to use integer rather than string. The OpenAPI uses
# strings to represent int64 values in order to better support Javascript. But
# this is awkward in Go, so generate these fields with int64 types instead. Use
# mustache to add a ",string" modifier to the json attribute on these fields so
# that the JSON unmarshaler will convert the API string to an int64 value.
def int64_to_integer:
  (.. | objects) |=
    if has("type") and .type == "string" and has("format") and .format == "int64" then
      .type = "integer"
    else
      .
    end;

# Schema names referenced by $ref anywhere under the current value.
def schema_refs:
  [ .. | objects | select(has("$ref")) | .["$ref"]
    | select(startswith("#/components/schemas/"))
    | sub("^#/components/schemas/"; "") ];

# Schemas a caller can send to the API: those referenced by a request body,
# plus everything they reach through $ref.
def request_schemas:
  . as $doc
  | ($doc.components.schemas // {}) as $schemas
  | ([ $doc.paths[]?[]? | select(type == "object") | .requestBody?,
       $doc.components.requestBodies[]? ] | schema_refs | unique) as $seed
  | { set: $seed, prev: [] }
  | until(.set == .prev;
      { prev: .set,
        set: ((.set + ([ .set[] | $schemas[.]? | schema_refs ] | flatten)) | unique) })
  | .set;

# Mark every other schema so the Go templates give it a constructor that takes
# no arguments. The generator's default constructor takes one argument per
# required property, so a response gaining a required property would otherwise
# change an exported signature and force a major version bump.
. as $doc
| ($doc | request_schemas | map({key: ., value: true}) | from_entries) as $constructible
| int64_to_integer
| .components.schemas |= with_entries(
    if $constructible[.key] then . else .value["x-go-no-constructor"] = true end
  )
