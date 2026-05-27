#!/bin/bash

echo "健康营养个性化测评系统启动脚本"
echo "==================================="

# 检查Python是否安装
if command -v python3 &> /dev/null; then
    echo "检测到Python 3，正在启动HTTP服务器..."
    python3 -m http.server 8000
elif command -v python &> /dev/null; then
    echo "检测到Python 2，正在启动HTTP服务器..."
    python -m SimpleHTTPServer 8000
else
    echo "未检测到Python，请手动启动服务器或直接打开index.html文件。"
    echo "方法1：使用其他服务器软件（如Node.js的http-server、PHP内置服务器等）"
    echo "方法2：直接双击index.html文件在浏览器中打开"
    exit 1
fi