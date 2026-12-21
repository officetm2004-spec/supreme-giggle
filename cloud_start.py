"""Start RoutePlan only as the image's unprivileged account."""
import os
import sys
from pathlib import Path

if os.geteuid() != 10001:
    raise SystemExit("RoutePlan requires UID 10001")
data = Path(os.environ.get("ROUTEPLAN_DATA_DIR", "/app/data"))
print("Storage metadata", data.stat().st_uid, data.stat().st_gid, oct(data.stat().st_mode), os.getgroups(), flush=True)
if not os.access(data, os.W_OK | os.X_OK):
    raise SystemExit("Data mount must be writable by UID 10001")
if os.environ.get("RAILWAY_PROJECT_ID") and not os.environ.get("ROUTEPLAN_SETUP_TOKEN"):
    raise SystemExit("Configure a private setup token before deploying")
os.execv(sys.executable, [sys.executable, "/app/server.py"])
