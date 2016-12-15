#!/bin/bash

rm trackers_all.txt -f
sh updateTrackerList.sh

IFS=$'\n'
L=$(sort trackers_all.txt | uniq)
for fn in $L; do
        newFn=$(echo "$fn" | sed -e "s/\/announce$//")
        echo $newFn " Blocked"

# extract the protocol
proto="$(echo $newFn | grep :// | sed -e's,^\(.*://\).*,\1,g')"
# remove the protocol
url="$(echo ${newFn/$proto/})"
# extract the user (if any)
user="$(echo $url | grep @ | cut -d@ -f1)"
# extract the host
host="$(echo ${url/$user@/} | cut -d/ -f1)"
# by request - try to extract the port
port="$(echo $host | sed -e 's,^.*:,:,g' -e 's,.*:\([0-9]*\).*,\1,g' -e 's,[^0-9],,g')"
# extract the path (if any)
path="$(echo $url | grep / | cut -d/ -f2-)"

proto=$(echo "$proto" | sed -e "s/:\/\/$//")
proto=${proto/http/tcp}
url=$(echo ${url/":"$port/})

echo "url: $url"
echo "  proto: $proto"
echo "  user: $user"
echo "  host: $host"
echo "  port: $port"
echo "  path: $path"

        iptables -D Torrent-Blocker -p $proto -d $url --dport $port -j DROP -m comment --comment "Tracker"
        iptables -A Torrent-Blocker -p $proto -d $url --dport $port -j DROP -m comment --comment "Tracker"
done
