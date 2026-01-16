locals {
  nginx_user_data = <<-EOT
#!/bin/bash
set -euxo pipefail

dnf update -y
dnf install -y nginx

systemctl enable nginx

cat <<'EOF' > /usr/share/nginx/html/index.html
<!DOCTYPE html>
<html>
<head>
  <title>Healthy</title>
</head>
<body>
  <h1>OK</h1>
</body>
</html>
EOF

chown -R nginx:nginx /usr/share/nginx/html
chmod -R 755 /usr/share/nginx/html

systemctl start nginx
EOT
}
