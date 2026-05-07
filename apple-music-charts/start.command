#!/bin/bash
# 启动本地服务器，在浏览器中打开 Apple Music 榜单分析页面

PORT=8877
cd "$(dirname "$0")"

echo "🍎 启动 Apple Music 榜单分析服务器..."
echo "📡 端口: $PORT"

# 尝试用 python3 启动 HTTP 服务器
if command -v python3 &>/dev/null; then
    echo "✅ 用 python3 启动服务器..."
    python3 -m http.server $PORT &
    SERVER_PID=$!
    sleep 1
    echo "🌐 正在打开 http://localhost:$PORT ..."
    open "http://localhost:$PORT"
    echo "⏹  按 Ctrl+C 停止服务器"
    wait $SERVER_PID
else
    echo "❌ 未找到 python3，请安装 Python 3"
    read -p "按回车键退出"
fi
