resource "aws_launch_template" "web_LT" {
  name_prefix            = "web-LT"
  image_id               = data.aws_ami.amazon_linux_2.id
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.secure_web_key.key_name
  vpc_security_group_ids = [aws_security_group.web_sg_sever.id]
  user_data              = filebase64("${path.module}/user-data.sh")


  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "web-app-instance"
    }
  }

  lifecycle {
    create_before_destroy = true
  }
}
