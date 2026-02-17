#!/bin/bash

# simple subdomain lookup script
# uses assetfinder and http probe to find live subdomains.

echo "--------------------------------"
echo " welcome to subdomain lookup tool! "
echo "---------------------------------"

read -p "enter domain name " domain
output_file="subdomains_list.txt"

echo "[*] finding subdomains for $domain.."
assetfinder -subs-only $domain | httprobe | sort -u > $output_file

echo "[+] results saved in $(pwd)/$output_file"
cat $output_file

