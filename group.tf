resource "aws_iam_group" "teflon" {
  name = "developers"
  path = "/users/"
}

resource "aws_iam_user_group_membership" "teflon" {
  for_each = aws_iam_user.teflon
  user     = each.value.name

  groups = [
    aws_iam_group.teflon.name
  ]
}

