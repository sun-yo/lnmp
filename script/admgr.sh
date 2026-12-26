#!/bin/bash
cd /home/ubuntu/lnmp && podman compose exec -w /var/www/html/back php php think admgr
