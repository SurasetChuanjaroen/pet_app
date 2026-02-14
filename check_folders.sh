#!/bin/bash

# Pet Friendly App - Folder Structure Checker
# ตรวจสอบว่าโฟลเดอร์ครบหรือไม่

echo "🔍 Pet Friendly App - Folder Structure Checker"
echo "=============================================="
echo ""

check_folder() {
    if [ -d "$1" ]; then
        echo "✅ $1"
        return 0
    else
        echo "❌ $1 (missing)"
        return 1
    fi
}

missing=0

echo "📁 Checking lib/ folders:"
check_folder "lib/config" || ((missing++))
check_folder "lib/models" || ((missing++))
check_folder "lib/providers" || ((missing++))
check_folder "lib/services" || ((missing++))
check_folder "lib/screens" || ((missing++))
check_folder "lib/widgets" || ((missing++))
check_folder "lib/utils" || ((missing++))

echo ""
echo "📁 Checking assets/ folders:"
check_folder "assets/images" || ((missing++))
check_folder "assets/icons" || ((missing++))

echo ""
echo "📁 Checking test/ folders:"
check_folder "test" || ((missing++))

echo ""
echo "📄 Checking important files:"
check_folder "lib/main.dart" || ((missing++))
check_folder "pubspec.yaml" || ((missing++))

echo ""
echo "=============================================="

if [ $missing -eq 0 ]; then
    echo "🎉 All folders and files are present!"
    echo "✅ You're ready to code!"
else
    echo "⚠️  $missing items are missing"
    echo ""
    echo "To create missing folders, run:"
    echo "mkdir -p lib/{config,models,providers,services,screens,widgets,utils}"
    echo "mkdir -p assets/{images,icons}"
    echo "mkdir -p test/{unit,integration}"
fi

echo ""
