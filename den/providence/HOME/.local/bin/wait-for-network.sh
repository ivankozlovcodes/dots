#!/bin/sh
until systemctl is-active --quiet network-online.target \
   && ip -4 addr show scope global | grep -q 'inet ' \
   && ip -4 route show default | grep -q .
do
    sleep 1
done
