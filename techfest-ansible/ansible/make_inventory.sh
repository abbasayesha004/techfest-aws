#!/bin/bash
# Builds inventory.ini from the Terraform outputs
cd "$(dirname "$0")"
OUT=$(terraform -chdir=../terraform output -json)
{
  echo "[web]"
  COUNT=$(echo "$OUT" | jq '.web_public_ips.value | length')
  for ((i=0; i<COUNT; i++)); do
    PUB=$(echo "$OUT" | jq -r ".web_public_ips.value[$i]")
    PRIV=$(echo "$OUT" | jq -r ".web_private_ips.value[$i]")
    echo "web$((i+1)) ansible_host=$PUB private_ip=$PRIV"
  done
  echo
  echo "[lb]"
  echo "lb1 ansible_host=$(echo "$OUT" | jq -r '.lb_public_ip.value')"
  echo
  echo "[all:vars]"
  echo "ansible_user=ubuntu"
  echo "ansible_ssh_private_key_file=~/.ssh/techfest"
} > inventory.ini
