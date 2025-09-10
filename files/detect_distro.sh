#!/usr/bin/env bash
set -euo pipefail

if [[ -r /etc/os-release ]]; then
  . /etc/os-release
  _id="${ID:-unknown}"
  _name="${NAME:-unknown}"
  _version="${VERSION:-unknown}"
  _version_id="${VERSION_ID:-unknown}"
  _id_like="${ID_LIKE:-unknown}"

  printf 'id=%s\n' "$_id"
  printf 'name=%s\n' "$_name"
  printf 'version=%s\n' "$_version"
  printf 'version_id=%s\n' "$_version_id"
  printf 'id_like=%s\n' "$_id_like"
else
  echo "error=/etc/os-release not found" >&2
  exit 1
fi
