#!/bin/bash

export nonrootuser=docker

podman build -t dropbox . || exit $?

podman run --name dropbox -itd --network=host -e nonrootuser=$nonrootuser -v /mnt/dropbox/home/$nonrootuser:/home/$nonrootuser dropbox
