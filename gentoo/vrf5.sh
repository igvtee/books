#!/bin/sh
set -e

vrfname=vrf5
vrftable=50
netdev=enp5s0
netmask=192.168.1.

ip link add $vrfname type vrf table $vrftable
ip link set dev $vrfname up
ip link set dev $netdev up

#ip route add table $vrftable unreachable default

ip link set dev $netdev master $vrfname
ip a a "$netmask"2/24 brd + dev $netdev
ip r a default via "$netmask"1 vrf $vrfname

#ip vrf exec $vrfname bash
# ip route get 192.168.1.1 vrf vrf0

# iperf3 -s --bind-dev vrf0 
# iperf3 --bind-dev vrf0 -c

# ip vrf exec $vrfname iperf3 -s
# ip vrf exec $vrfname iperf3 -c

# ip rule add pref 2000 table local
# ip rule del pref 0

#ip netns del $nsname
