#### Streamline Autoscaling Instances Key Pair
resource "aws_key_pair" "streamline_autoscaling_prod_kp" {
  key_name   = "sky_streamline_prod_autoscaling_kp"
  public_key = var.streamline_autoscaling_kp
}
