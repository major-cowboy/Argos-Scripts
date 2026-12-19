#/usr/bin/env bash
export PATH="/snap/bin:/usr/local/bin:/usr/bin:/bin:$PATH"

# Check if the current user belongs to the 'lxd' group
if ! id -nG | grep -qw "lxd"; then
  echo "⚠️ Need Permission: Group ID lxd"
  echo "---"
  echo "Add user to lxd group (Requires Logout) | bash='x-terminal-emulator -e bash -c \"sudo usermod -aG lxd \$USER; echo Done! Please log out and back in.; read -p Press_Enter...\"' terminal=false"
  exit 0
fi

CONTAINERS=$(lxc list --format csv -c ns)
RUNNING_COUNT=$(echo "$CONTAINERS" | grep -c ",RUNNING$")

if [ "$RUNNING_COUNT" -gt 0 ]; then
  echo "🟢 LXC ($RUNNING_COUNT)"
else
  echo "🔴 LXC"
fi

echo "---"

echo "$CONTAINERS" | while IFS=, read -r name state; do
  [ -z "$name" ] && continue
  if [ "$state" = "RUNNING" ]; then
    echo "🟢 $name (Running)"
    echo "--Open Shell | bash='x-terminal-emulator -e bash -c \"export PATH=/snap/bin:\$PATH; lxc exec $name -- bash || lxc exec $name -- sh\"' terminal=false"
    echo "--Stop | bash='export PATH=/snap/bin:\$PATH; lxc stop $name' terminal=false refresh=true"
    echo "--Restart | bash='export PATH=/snap/bin:\$PATH; lxc restart $name' terminal=false refresh=true"
  else
    echo "⚪ $name (Click to Start) | bash='export PATH=/snap/bin:\$PATH; lxc start $name' terminal=false refresh=true"
  fi
done
