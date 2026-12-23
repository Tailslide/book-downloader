#!/bin/sh
nextbook=`./findnextbook.sh` || exit 1
echo searching for $nextbook
docker stop "$(sudo docker ps -q --filter ancestor="tailslide/book-downloader:latest" )"
res=`./downloadbook.sh "$nextbook"`
echo $res



