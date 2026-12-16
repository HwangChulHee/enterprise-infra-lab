#!/usr/bin/env bash
set -eu
tmp=$(mktemp /etc/hosts.lab.XXXXXX)
trap 'rm -f "$tmp"' EXIT
# Preserve unrelated entries and aliases; remove existing lab hostname mappings.
awk '
/^# BEGIN enterprise-infra-lab$/ { skip=1; next }
/^# END enterprise-infra-lab$/ { skip=0; next }
skip { next }
/^[[:space:]]*#/ || NF==0 { print; next }
{
    line=$1; aliases=0; comment=""
    for(i=2;i<=NF;i++) {
        if($i ~ /^#/) {
            for(j=i;j<=NF;j++) comment=comment (j==i?"":" ") $j
            break
        }
        if($i !~ /^(web01|was01|db01|ops01)$/) {
            line=line " " $i; aliases++
        }
    }
    if(aliases) print line (comment==""?"":" " comment)
    else if(comment!="") print comment
}' /etc/hosts > "$tmp"
cat >> "$tmp" <<'HOSTS'
# BEGIN enterprise-infra-lab
192.168.60.11 web01
192.168.60.12 was01
192.168.60.13 db01
192.168.60.14 ops01
# END enterprise-infra-lab
HOSTS
# Preserve the original file's ownership, permissions and SELinux context.
cat "$tmp" > /etc/hosts
