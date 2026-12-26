#!/bin/bash
# 需要放到 /etc/rc.local 文件 中
mount --bind /mnt/datadisk0/volumes  /home/ubuntu/.local/share/containers/storage/volumes
mount --bind /mnt/datadisk0/www      /home/ubuntu/lnmp/app
