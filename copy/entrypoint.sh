#!/bin/bash

if [[ -z "$nonrootuser" ]]; then
    echo "undefined variable nonrootuser=$nonrootuser"
    exit 1
fi

if [[ -x "/copy/provision.sh" ]]; then
    cd /home/$nonrootuser
    /copy/provision.sh && chmod -x /copy/provision.sh
fi

if [[ -f /home/$nonrootuser/.dropbox/dropbox.pid ]]; then
    rm -rf /home/$nonrootuser/.dropbox/dropbox.pid
fi

exec su - $nonrootuser -c /home/$nonrootuser/.dropbox-dist/dropboxd
