#!/bin/sh
# READARR_API_KEY comes from the environment or from readarr.env (see README)
if [ -z "$READARR_API_KEY" ] && [ -f ./readarr.env ]; then . ./readarr.env; fi
: "${READARR_API_KEY:?is not set. Add it to readarr.env (see README)}"
export READARR_API_KEY
READARR_URL=http://192.168.12.148:8787 ./downloader.py FINDWANTED
