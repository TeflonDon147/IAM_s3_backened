resource "aws_iam_policy" "policy" {
  name        = random_pet.teflon.id
  path        = "/"
  description = "My test policy"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "ec2:Describe*",
        ]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}

resource "random_pet" "teflon" {
  length    = 1
  prefix    = "diana"
  separator = "-"
}

resource "aws_iam_group_policy_attachment" "Admin_role" {
  group      = aws_iam_group.teflon.id
  policy_arn = aws_iam_policy.policy.arn
}
