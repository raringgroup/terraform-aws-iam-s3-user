# terraform-aws-iam-s3-user

Terraform module that creates an IAM user with an inline policy for access to S3 buckets, and optionally an access key stored in SSM Parameter Store.

Part of the [Raring Group](https://github.com/raringgroup) Terraform module library.

## Usage

```hcl
module "s3_user" {
  source = "git::https://github.com/raringgroup/terraform-aws-iam-s3-user.git?ref=v0.1.0"

  context = module.context.self

  s3_actions   = ["s3:GetObject", "s3:PutObject"]
  s3_resources = ["arn:aws:s3:::<bucket>", "arn:aws:s3:::<bucket>/*"]
}
```

Naming and tagging come from [`terraform-null-context`](https://github.com/raringgroup/terraform-null-context). Add `_context.tf` to the calling configuration and pass `context = module.context.self`. The context inputs (`enabled`, `namespace`, `environment`, `label_order`, ...) can also be set directly on the module block; they override the passed context.

Prefer OIDC or role-based access over long-lived keys. Set `create_iam_access_key = false` to create the user without a key. When a key is created, set `ssm_enabled = true` to keep the secret out of the Terraform outputs (it is still written to state).

## Requirements

| Name | Version |
|------|---------|
| terraform | `>= 1.3.0` |
| aws | `>= 4.0` |

## Inputs

| Name | Description | Default |
|------|-------------|---------|
| `s3_resources` | S3 resources (bucket and object ARNs) the actions apply to. Required | n/a |
| `s3_actions` | Actions to allow in the policy | `["s3:GetObject"]` |
| `create_iam_access_key` | Create an IAM access key for the user | `true` |
| `ssm_enabled` | Store the key in SSM Parameter Store instead of returning it in outputs | `false` |
| `ssm_base_path` | Base path for the SSM parameters | `"/s3_user/"` |
| `path` | IAM path of the user | `"/"` |
| `permissions_boundary` | Permissions boundary ARN for the user | `null` |
| `force_destroy` | Destroy the user even if it has keys, login profiles or MFA devices not managed by Terraform | `false` |

Plus the standard context inputs from `_context.tf`.

## Outputs

`user_name`, `user_arn`, `user_unique_id`, `access_key_id` (sensitive), `secret_access_key` (sensitive), `access_key_id_ssm_path`, `secret_access_key_ssm_path`.

When `ssm_enabled = true`, the key outputs are empty and the SSM paths are set. When it is `false`, the SSM paths are empty.

## Examples

Each example is self-contained and calls the module with `source = "../../"`.

| Example | Scenario |
|---------|----------|
| [`complete`](examples/complete) | User with S3 read access, with or without SSM storage. |

## Versioning

Releases follow semantic versioning and are tagged `vX.Y.Z`. Pin `?ref=` to a tag.

## Contributing

Work happens on `develop` through feature branches and pull requests. See the Raring Group gitflow standards.

## License

Apache-2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE).

Derived from [cloudposse/terraform-aws-iam-s3-user](https://github.com/cloudposse/terraform-aws-iam-s3-user), Copyright 2018-2019 Cloud Posse, LLC, under Apache-2.0. `_context.tf` is derived from [cloudposse/terraform-null-label](https://github.com/cloudposse/terraform-null-label), Copyright 2017-2020 Cloud Posse, LLC, under Apache-2.0.
