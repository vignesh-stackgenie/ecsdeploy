output "pipeline_name" {
  value = aws_codepipeline.this.name
}

output "pipeline_arn" {
  value = aws_codepipeline.this.arn
}

output "build_project_name" {
  value = aws_codebuild_project.build.name
}

output "deploy_project_name" {
  value = aws_codebuild_project.deploy.name
}

output "artifacts_bucket_name" {
  value = aws_s3_bucket.pipeline_artifacts.bucket
}
