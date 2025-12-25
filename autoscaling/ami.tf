data "aws_ami" "amazon_linux_2_ecs_optimized_arm" {
  most_recent = true

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "name"
    values = ["amzn2-ami-ecs-*"]
  }

  filter {
    name   = "architecture"
    values = ["arm64"]
  }
}

output "latest_amazon_linux_2_ecs_optimized_arm_id" {
  value = "lates amazn linux 2 ecs optimized ami id: ${data.aws_ami.amazon_linux_2_ecs_optimized_arm.image_id}"
}
