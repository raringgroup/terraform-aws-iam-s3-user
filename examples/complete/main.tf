## ----------------------------------------------------------------------------
## Copyright 2026 Raring Group LLC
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
## ----------------------------------------------------------------------------

provider "aws" {
  region = var.region
}

module "s3_user" {
  source = "../../"

  force_destroy = true
  s3_actions    = var.s3_actions
  s3_resources  = var.s3_resources
  ssm_base_path = "/${module.context.id}"
  ssm_enabled   = var.ssm_enabled

  context = module.context.self
}
