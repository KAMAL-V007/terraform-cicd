package main

# Deny resources that do not have an "Environment" tag
deny[msg] {
  resource := input.resource_changes[_]
  tags := resource.change.after.tags
  not tags.Environment
  msg := sprintf("Resource '%v' is missing the required 'Environment' tag", [resource.address])
}

# Deny S3 buckets that are not private (Simplified rule)
deny[msg] {
  resource := input.resource_changes[_]
  resource.type == "aws_s3_bucket"
  # This is a basic check; real logic depends on how ACLs are defined in the plan
  # For this exercise, we just check if the tag is present as a placeholder
  not resource.change.after.tags
  msg := sprintf("S3 Bucket '%v' must have tags", [resource.address])
}
