resource "aws_iam_role_policy_attachment" "ecr-access" {
  role       = var.runner-iam-role-name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
}
