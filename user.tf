resource "aws_iam_user" "teflon" {
  name     = each.value
  for_each = toset(var.user)
}