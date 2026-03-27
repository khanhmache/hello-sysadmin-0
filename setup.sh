#!/bin/bash
set -e

echo "========================================"
echo "   Hello SysAdmin Level 0 - Setup"
echo "========================================"

# Kiểm tra Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker chưa được cài đặt!"
    exit 1
fi

echo "✅ Docker đã cài đặt."

# Dừng và xóa container cũ nếu có
echo "Dừng container cũ..."
docker compose down >/dev/null 2>&1 || true

# Khởi động lại
echo "Khởi động Nginx + Website..."
docker compose up -d --build

echo ""
echo "========================================"
echo "✅ Setup hoàn tất!"
echo "🌐 Truy cập web tại: http://localhost:9000"
echo ""
echo "Các lệnh hữu ích:"
echo "   docker compose logs web     → Xem log"
echo "   docker compose ps           → Kiểm tra container"
echo "   curl http://localhost:9000  → Test từ terminal"
echo "========================================"
