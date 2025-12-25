resource "aws_autoscaling_group" "streamline_ecs_ec2_autoscaling_group" {
  name             = var.streamline_autoscaling_group_name
  max_size         = var.streamline_autoscaling_max_size
  desired_capacity = var.streamline_autoscaling_desired_capacity
  min_size         = var.streamline_autoscaling_min_size
  vpc_zone_identifier = [
    data.aws_subnet.dmf_non_routable_private_subnet_AZ1.id,
    data.aws_subnet.dmf_non_routable_private_subnet_AZ2.id
  ]
  health_check_type     = "EC2"
  protect_from_scale_in = false

  enabled_metrics = [
    "GroupMinSize",
    "GroupMaxSize",
    "GroupDesiredCapacity",
    "GroupInServiceInstances",
    "GroupPendingInstances",
    "GroupStandbyInstances",
    "GroupTerminatingInstances",
    "GroupTotalInstances"
  ]

  launch_template {
    id      = aws_launch_template.streamline_ec2_launch_template.id
    version = "$Latest"
  }

  instance_refresh {
    strategy = "Rolling"
  }

  lifecycle {
    create_before_destroy = true
  }

  tag {
    key                 = "Name"
    value               = "streamline-autoscaling-ecs"
    propagate_at_launch = true
  }

  tag {
    key                 = "Project"
    value               = var.tags["project"]
    propagate_at_launch = true
  }

  tag {
    key                 = "Env"
    value               = var.tags["env"]
    propagate_at_launch = true
  }

  tag {
    key                 = "Owner"
    value               = var.tags["owner"]
    propagate_at_launch = true
  }

  tag {
    key                 = "AmazonECSManaged"
    value               = ""
    propagate_at_launch = true
  }
}
