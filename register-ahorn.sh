#!/usr/bin/env bash
# Signs in to femme (or makes the account) and registers ahorn as an app, then writes its
# public client id into podkit. Usage: register-ahorn.sh [login|register]
set -euo pipefail
api=https://api.femme.elisiei.cc
read -rp 'femme username: ' user
read -rsp 'femme password (8 or more characters): ' pass; echo

# Secrets go through stdin, never through arguments, which other processes can read.
call() { curl -sS --fail-with-body -H 'Content-Type: application/json' "$@"; }
session=$(jq -n --arg u "$user" --arg p "$pass" '{username:$u,password:$p}' |
	call --data-binary @- "$api/v1/auth/${1:-register}") || { echo "$session" >&2; exit 1; }
token=$(jq -er '.token' <<<"$session")
auth() { printf 'header = "Authorization: Bearer %s"\n' "$token"; }

id=$(auth | call -K - "$api/v1/me/apps" | jq -r 'first(.apps[] | select(.name == "ahorn") | .client_id) // empty')
[ -n "$id" ] || id=$(auth | call -K - -d '{"name":"ahorn"}' "$api/v1/me/apps" | jq -er '.client_id')
printf %s "$id" | ~/.local/bin/podkit env set ahorn FEMME_CLIENT_ID --project tracker
auth | call -K - -X POST "$api/v1/auth/logout" >/dev/null
echo "ahorn's client id is $id"
