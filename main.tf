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

locals {
  enabled               = module.context.enabled
  create_iam_access_key = local.enabled && var.create_iam_access_key
  ssm_enabled           = local.create_iam_access_key && var.ssm_enabled

  ssm_base_path              = trimsuffix(var.ssm_base_path, "/")
  access_key_id_ssm_path     = "${local.ssm_base_path}/${module.context.id}/access_key_id"
  secret_access_key_ssm_path = "${local.ssm_base_path}/${module.context.id}/secret_access_key"
}

data "aws_iam_policy_document" "default" {
  count = local.enabled ? 1 : 0

  statement {
    actions   = var.s3_actions
    resources = var.s3_resources
    effect    = "Allow"
  }
}

resource "aws_iam_user" "default" {
  count = local.enabled ? 1 : 0

  name                 = module.context.id
  path                 = var.path
  force_destroy        = var.force_destroy
  permissions_boundary = var.permissions_boundary
  tags                 = module.context.tags
}

resource "aws_iam_access_key" "default" {
  count = local.create_iam_access_key ? 1 : 0

  user = aws_iam_user.default[0].name
}

resource "aws_iam_user_policy" "default" {
  #bridgecrew:skip=BC_AWS_IAM_16:Skipping `Ensure IAM policies are attached only to groups or roles` check because this module intentionally attaches IAM policy directly to a user.
  count = local.enabled ? 1 : 0

  name   = aws_iam_user.default[0].name
  user   = aws_iam_user.default[0].name
  policy = data.aws_iam_policy_document.default[0].json
}

resource "aws_ssm_parameter" "access_key_id" {
  count = local.ssm_enabled ? 1 : 0

  name        = local.access_key_id_ssm_path
  description = "Access key ID of the IAM user ${module.context.id}"
  type        = "SecureString"
  value       = aws_iam_access_key.default[0].id
  tags        = module.context.tags
}

resource "aws_ssm_parameter" "secret_access_key" {
  count = local.ssm_enabled ? 1 : 0

  name        = local.secret_access_key_ssm_path
  description = "Secret access key of the IAM user ${module.context.id}"
  type        = "SecureString"
  value       = aws_iam_access_key.default[0].secret
  tags        = module.context.tags
}
