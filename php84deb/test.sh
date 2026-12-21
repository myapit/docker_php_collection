for ip in 10.10.20.184 10.10.20.194; do
    echo "===== Testing $ip ====="

    SCRIPT_FILENAME=/home/sftponly/unitweb/wwwhhh/ix.php \
    SCRIPT_NAME=/index.php \
    REQUEST_METHOD=GET \
    SERVER_PROTOCOL=HTTP/1.1 \
    cgi-fcgi -bind -connect "$ip:9000"

    echo "Exit code: $?"
    echo
done
