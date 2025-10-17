#!/bin/sh

# 复制项目的文件到对应docker路径，便于一键生成镜像。
usage() {
	echo "Usage: sh copy.sh"
	exit 1
}


# copy sql
echo "begin copy sql "
cp ../sql/ry_20250523.sql ./mysql/db
cp ../sql/ry_config_20250224.sql ./mysql/db

# copy html
echo "begin copy html "
cp -r ../chameleonx-ui/dist/** ./nginx/html/dist


# copy jar
echo "begin copy chameleonx-gateway "
cp ../chameleonx-gateway/target/chameleonx-gateway.jar ./ruoyi/gateway/jar

echo "begin copy chameleonx-auth "
cp ../chameleonx-auth/target/chameleonx-auth.jar ./ruoyi/auth/jar

echo "begin copy chameleonx-visual "
cp ../chameleonx-visual/chameleonx-monitor/target/chameleonx-visual-monitor.jar  ./ruoyi/visual/monitor/jar

echo "begin copy chameleonx-modules-system "
cp ../chameleonx-modules/chameleonx-system/target/chameleonx-modules-system.jar ./ruoyi/modules/system/jar

echo "begin copy chameleonx-modules-file "
cp ../chameleonx-modules/chameleonx-file/target/chameleonx-modules-file.jar ./ruoyi/modules/file/jar

echo "begin copy chameleonx-modules-job "
cp ../chameleonx-modules/chameleonx-job/target/chameleonx-modules-job.jar ./ruoyi/modules/job/jar

echo "begin copy chameleonx-modules-gen "
cp ../chameleonx-modules/chameleonx-gen/target/chameleonx-modules-gen.jar ./ruoyi/modules/gen/jar

