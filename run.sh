#!/bin/sh
set -eEuo pipefail

# diesel prints DATABASE_URL with its password when it cannot connect.
redact() { sed -E 's#(://[^:/@]*):[^/]*@#\1:***@#'; }

# prepare database
diesel setup 2>&1 | redact
diesel migration run 2>&1 | redact

exec "$@"