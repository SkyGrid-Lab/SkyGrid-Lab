#!/bin/bash
set -euo pipefail
cd /mnt/skygrid-veeam
tar -cf /var/tmp/skygrid-veeam/Supplement.tar plugins enterprisemanager 'cloud portal'
cd /var/tmp/skygrid-veeam
sha256sum Supplement.tar > Supplement.tar.sha256
