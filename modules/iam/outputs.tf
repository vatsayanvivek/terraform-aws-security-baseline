output "permission_boundary_arn" {
  value = aws_iam_policy.permission_boundary.arn
}

output "admin_role_arn" {
  value = aws_iam_role.admin.arn
}

output "readonly_role_arn" {
  value = aws_iam_role.readonly.arn
}

output "ci_deploy_role_arn" {
  value = aws_iam_role.ci_deploy.arn
}
