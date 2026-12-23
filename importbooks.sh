#!/bin/sh
# READARR_API_KEY comes from the environment or from readarr.env (see README)
if [ -z "$READARR_API_KEY" ] && [ -f ./readarr.env ]; then . ./readarr.env; fi
: "${READARR_API_KEY:?is not set. Add it to readarr.env (see README)}"
export READARR_API_KEY
umask 002
READARR_URL=http://192.168.12.148:8787 OS_TEMP_FOLDER=/volume1/docker/ircbooks LOCAL_TEMP_FOLDER=/ircbooks ./downloader.py IMPORTFILES
sudo chown plex /volume1/docker/ircbooks/*
sudo chgrp users /volume1/docker/ircbooks/*
READARR_URL=http://192.168.12.148:8787 OS_TEMP_FOLDER=/volume1/docker/ircbooks LOCAL_TEMP_FOLDER=/ircbooks ./downloader.py IMPORTFILES
