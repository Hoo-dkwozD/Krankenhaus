#!/usr/bin/env bash
set -euo pipefail

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"

mkdir -p "$ROOT/private" "$ROOT/evidence" "$ROOT/findings" "$ROOT/plans"
chmod 700 "$ROOT/private"

for source in \
  "$ROOT/engagement/Engagement-Info.md" \
  "$ROOT/engagement/Roles-and-Credentials.md" \
  "$ROOT/engagement/Task-Info.md" \
  "$ROOT/engagement/Checklist.md" \
  "$ROOT/catalogue/Finding-Catalogue.md" \
  "$ROOT/resource-bank/Resource-Locator.md"; do
  if [[ ! -f "$source" ]]; then
    echo "Missing human-readable source: $source" >&2
    exit 1
  fi
done

cat <<'EOF'
Workspace initialized.
Runtime: Krankenhaus runs under a GPT LLM inside the mandatory OMP harness; OMP provides and mediates MCP connections.

Before target traffic:
  1. Instruct OMP to check and report the Burp MCP and Firefox MCP connections and exposed capabilities. Record the check in plans/Operational-State.md.
  2. Fill the target URL, credential references, supplied roles, and any optional notes. Do not configure parallel direct MCP connections; OMP owns MCP connection setup and mediation.
  3. Read all engagement sources, the finding catalogue, and the resource-bank sources.
  4. Retrieve and review each applicable enabled online resource; record the extracted references in plans/Resource-Review.md.
  5. Build plans/Operational-State.md, plans/Finding-Plan.md, plans/Endpoint-Inventory.md,
     plans/Input-Point-Inventory.md, and plans/Protected-Operations.md directly.
  6. Use Burp MCP through OMP as the primary interface; use Firefox MCP through OMP for browser behavior and record any unavailable capability or MCP gap.
  7. Test every mapped boundary and every distinct valid instance; do not stop after the first finding.
  8. Do not run denial-of-service or unbounded load testing. Keep rate-limit testing bounded.
EOF
