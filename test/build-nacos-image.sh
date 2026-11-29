#!/bin/bash

set -e

mkdir -p nacos-mysql
curl --fail --silent --show-error --location --retry 3 \
    --output nacos-mysql/nacos-mysql.sql \
    https://raw.githubusercontent.com/alibaba/nacos/2.5.1/distribution/conf/mysql-schema.sql

cat > nacos-mysql/Dockerfile << EOF
FROM mysql:5.7.40
COPY nacos-mysql.sql /docker-entrypoint-initdb.d/nacos-mysql.sql
RUN chown -R mysql:mysql /docker-entrypoint-initdb.d/nacos-mysql.sql
EXPOSE 3306
CMD ["mysqld", "--character-set-server=utf8mb4", "--collation-server=utf8mb4_unicode_ci"]
EOF

docker build -t nacos-mysql:5.7 nacos-mysql/
