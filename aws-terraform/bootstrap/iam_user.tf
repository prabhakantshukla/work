resource "aws_iam_user" "terraform" {
  name = var.terraform_user_name
  path = "/automation/"
}

resource "aws_iam_user_policy_attachment" "terraform_power_user" {
  user       = aws_iam_user.terraform.name
  policy_arn = "arn:aws:iam::aws:policy/PowerUserAccess"
}

resource "aws_iam_access_key" "terraform" {
  user = aws_iam_user.terraform.name
}
