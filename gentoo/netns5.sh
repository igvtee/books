#!/bin/sh

nsname=ns5
netdev=enp5s0
netmask=192.168.1.

ip netns add $nsname
ip link set dev $netdev netns $nsname
ip netns exec $nsname ip link set $netdev up
ip netns exec $nsname ip addr add "$netmask"13/24 brd + dev $netdev
ip netns exec $nsname ip r a default via "$netmask"1
#ip netns exec $nsname dhcpcd -d -C resolv.conf $netdev
ip netns exec $nsname bash

#ip netns del $nsname
