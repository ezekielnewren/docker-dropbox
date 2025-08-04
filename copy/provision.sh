#!/bin/bash


if [[ ! -x "$0" ]]; then
    echo "provisioning has already run"
    exit 1
fi

if [ $(id -u) -eq 0 ]; then
    echo "running root setup"

    if [[ -z "$nonrootuser" ]]; then
        echo "undefined variable nonrootuser=$nonrootuser"
        exit 1
    fi

    uid=$(stat -c %u $PWD)
    gid=$(stat -c %g $PWD)

    groupadd -g $gid $nonrootuser
    useradd --no-create-home -u $uid -g $gid -s /bin/bash $nonrootuser

    su - $nonrootuser -c $0
    exit 0
else
    echo "running non root setup"
    if [[ ! -d ~/.dropbox-dist ]]; then
        wget -O - "https://www.dropbox.com/download?plat=lnx.x86_64" | tar xzf -
    fi
fi

