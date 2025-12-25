resource "aws_launch_template" "streamline_ec2_launch_template" {
  name          = "streamline-EC2-LaunchTemplate-prod"
  image_id      = data.aws_ami.amazon_linux_2_ecs_optimized_arm.id
  instance_type = var.streamline_autoscaling_instanceType
  key_name      = aws_key_pair.streamline_autoscaling_prod_kp.key_name
  user_data = base64encode(templatefile("${path.module}/startup_script/ec2_startup_script.tpl", {
    ecs_cluster_name            = var.streamline_etl_cluster_name,
    ecs_agent_cleanup_wait_time = var.ecs_agent_cleanup_wait_time
  }))
  vpc_security_group_ids = [aws_security_group.streamline_autoscaling_sg.id]

  iam_instance_profile {
    arn = aws_iam_instance_profile.streamline_autoscaling_instance_profile.arn
  }

  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      volume_size = 500
      volume_type = "gp3"
    }
  }

  credit_specification {
    cpu_credits = "standard"
  }

  monitoring {
    enabled = true
  }
}
