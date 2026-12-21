
#!/bin/bash

base_dir="/var/www/html"

for folder in "$base_dir"/*; do
  if [ -d "$folder" ]; then
    folder_name=$(basename "$folder")

    echo "[PATH=$base_dir/$folder_name]"
    echo "open_basedir = $base_dir/$folder_name:/usr/local/etc/php/php_uname_stub.php"
    echo "upload_tmp_dir = $base_dir/$folder_name/tmp"
    echo ""
  fi
done
