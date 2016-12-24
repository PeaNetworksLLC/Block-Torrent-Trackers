# Block-Torrent-Trackers
Blocks torrent trackers based of list

To Install:
Copy and use Cron to automate

---------------------------------------------------------------------------
Make sure to add IP Chain to make it tidy

iptables -N Torrent-Blocker

iptables -t filter -A INPUT -j Torrent-Blocker

iptables -t filter -A OUTPUT -j Torrent-Blocker

This will give a nice place to add the IP Addresses, and will also block incoming or outgoing to those IP Addresses. Possibly add to forward, but most likely not needed.
---------------------------------------------------------------------------
