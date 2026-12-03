region = "us-east-2"

namespace = "rg"

stage = "test"

name = "s3-user"

s3_actions = ["s3:GetObject", "s3:ListBucket"]

s3_resources = ["arn:aws:s3:::example-bucket", "arn:aws:s3:::example-bucket/*"]

ssm_enabled = false
