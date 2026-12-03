## ----------------------------------------------------------------------------
## Copyright 2026 Raring Group LLC
## Copyright 2018-2019 Cloud Posse, LLC
##
## Licensed under the Apache License, Version 2.0 (the "License");
## you may not use this file except in compliance with the License.
## You may obtain a copy of the License at
##
##     http://www.apache.org/licenses/LICENSE-2.0
##
## Unless required by applicable law or agreed to in writing, software
## distributed under the License is distributed on an "AS IS" BASIS,
## WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
## See the License for the specific language governing permissions and
## limitations under the License.
##
## Modified from upstream terraform-aws-iam-s3-user (https://github.com/cloudposse/terraform-aws-iam-s3-user) by Raring Group LLC.
## ----------------------------------------------------------------------------

output "user_name" {
  value       = one(aws_iam_user.default[*].name)
  description = "Normalized IAM user name"
}

output "user_arn" {
  value       = one(aws_iam_user.default[*].arn)
  description = "The ARN assigned by AWS for the user"
}

output "user_unique_id" {
  value       = one(aws_iam_user.default[*].unique_id)
  description = "The user unique ID assigned by AWS"
}

output "access_key_id" {
  sensitive   = true
  value       = local.ssm_enabled ? "" : one(aws_iam_access_key.default[*].id)
  description = "Access Key ID. Empty when `ssm_enabled` is true"
}

output "secret_access_key" {
  sensitive   = true
  value       = local.ssm_enabled ? "" : one(aws_iam_access_key.default[*].secret)
  description = "Secret Access Key. Written to the state file in plain text. Empty when `ssm_enabled` is true"
}

output "access_key_id_ssm_path" {
  value       = local.ssm_enabled ? local.access_key_id_ssm_path : ""
  description = "The SSM path under which the access key ID is stored. Empty when `ssm_enabled` is false"
}

output "secret_access_key_ssm_path" {
  value       = local.ssm_enabled ? local.secret_access_key_ssm_path : ""
  description = "The SSM path under which the secret access key is stored. Empty when `ssm_enabled` is false"
}
