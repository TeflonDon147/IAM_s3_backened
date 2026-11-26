resource "aws_iam_role" "teflon_role" {
  name = "teflon_role"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          AWS = "arn:aws:iam::721274598749:root"
        }
      },
    ]
  })

  tags = {
    tag-key = "teflon"
  }
}

resource "aws_iam_policy" "assume_role_policy" {
  name = "assume_teflon_role"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Action = [
        "sts:AssumeRole"
      ]

      Resource = aws_iam_role.teflon_role.arn
    }]
  })
}

resource "aws_iam_group_policy_attachment" "group_policy_attachment" {
  group      = aws_iam_group.teflon.name
  policy_arn = aws_iam_policy.assume_role_policy.arn
}