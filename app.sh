
#!/bin/sh

echo "JFrog Xray Multi-Architecture Demo"
echo "=================================="

cat /demo.txt

echo ""
echo "Installed OS packages:"

if command -v dpkg >/dev/null 2>&1; then
    dpkg-query -W -f='${Package} ${Version}\n' | head -30
fi

echo ""
echo "Container architecture:"
uname -m

sleep infinity
