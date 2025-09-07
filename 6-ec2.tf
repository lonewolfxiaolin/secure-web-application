data "aws_ami" "amazon_linux_2" {
  most_recent = true

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["amazon"] # Official AMIs
}

resource "aws_instance" "web-server-instance" {
  ami                         = data.aws_ami.amazon_linux_2.id
  instance_type               = "t3.micro"
  vpc_security_group_ids      = [aws_security_group.web_sg_sever.id]
  subnet_id                   = aws_subnet.web-app-subnet-public.id
  availability_zone           = "us-east-2a"
  key_name                    = aws_key_pair.secure_web_key.key_name
  associate_public_ip_address = true

  tags = {
    Name = "I am the Prince of Darkness"
  }
  user_data = <<-EOF
    #!/bin/bash

    yum update -y
    yum install -y httpd
    systemctl enable httpd
    systemctl start httpd

    # Fetch metadata
    PRIVATE_IP=$(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)
    AZ=$(curl -s http://169.254.169.254/latest/meta-data/placement/availability-zone)
    MAC=$(curl -s http://169.254.169.254/latest/meta-data/mac)
    VPC_ID=$(curl -s http://169.254.169.254/latest/meta-data/network/interfaces/macs/$MAC/vpc-id)
    REGION="us-east-2"

    # Download MP3
    curl -o /var/www/html/menu-theme.mp3 "https://sonwukong.s3.us-east-2.amazonaws.com/menu-theme.mp3"

    chmod 644 /var/www/html/menu-theme.mp3

    cat <<EOF2 > /var/www/html/index.html
<!doctype html>
<html lang="en" class="h-100">
<head>
  <title>Details for EC2 instance</title>
  <style>
    body {
      background-image: url('https://i.pinimg.com/originals/c5/9a/d2/c59ad2bd4ad2fbacd04017debc679ddb.gif');
      background-size: cover;
      background-repeat: no-repeat;
      background-position: center;
      color: white;
      font-family: Arial, sans-serif;
      text-shadow: 2px 2px 4px #000000;
    }
    div {
      padding: 20px;
      background-color: rgba(0, 0, 0, 0.6);
      max-width: 90%;
      margin: auto;
    }
    img {
      max-width: 100%;
      height: auto;
    }
    iframe {
      margin: 10px 0;
      display: block;
      max-width: 100%;
    }
    button {
      background-color: #ff0000;
      color: #ffffff;
      border: none;
      padding: 12px 20px;
      margin: 20px 10px;
      font-size: 18px;
      cursor: pointer;
      border-radius: 8px;
    }
  </style>
</head>
<body>
  <div style="text-align:center; margin-top: 20px;">
    <button onclick="document.getElementById('theme').play()">▶️ Play Music</button>
    <button onclick="document.getElementById('theme').pause()">⏸️ Pause Music</button>
    <audio id="theme" loop>
      <source src="menu-theme.mp3" type="audio/mpeg">
      Your browser does not support the audio element.
    </audio>
  </div>

  <div>
    <h1>AWS Instance Details</h1>
    <h2>I am the legendary Prince of The Dragon</h2>
    <br>
    <img src="https://www.thepopverse.com/_next/image?url=https%3A%2F%2Fmedia.thepopverse.com%2Fmedia%2Fberserk-1997-anime-bluray-cover-saho3kkjqgcfhlwvd5eln3mi5y.jpg&w=1280&q=75" alt="Berserk Cover"><br>

    <p><b>Instance Name:</b> $(hostname -f)</p>
    <p><b>Instance Private IP Address:</b> $PRIVATE_IP</p>
    <p><b>Availability Zone:</b> $AZ</p>
    <p><b>Virtual Private Cloud (VPC):</b> $VPC_ID</p>
    <p><b>Region:</b> $REGION</p>

    <br><br>

    <iframe src="https://giphy.com/embed/l41YfXDjhJypfgD0k" width="800" height="800" frameborder="0" allowfullscreen></iframe>
    <iframe src="https://giphy.com/embed/cabfXNgqoSS3nxu9zB" width="800" height="800" frameborder="0" allowfullscreen></iframe>
    <iframe src="https://giphy.com/embed/CSoyLHBEmhhrzbzROC" width="800" height="800" frameborder="0" allowfullscreen></iframe>
    <iframe src="https://giphy.com/embed/pNx09ajeVCJ3O" width="800" height="800" frameborder="0" allowfullscreen></iframe>
    <iframe src="https://giphy.com/embed/J86VLt2pVM96eWplpL" width="800" height="800" frameborder="0" allowfullscreen></iframe>
    <iframe src="https://giphy.com/embed/EO1kB7vlUa23nfyj4z" width="800" height="800" frameborder="0" allowfullscreen></iframe>
  </div>
</body>
</html>
EOF2
EOF
}

