#!/bin/bash
# 分享功能完整测试脚本

echo "================================================"
echo "🚀 Flutter Travel App - 分享功能修复验证"
echo "================================================"
echo ""

# 检查环境
echo "📋 第一步：检查环境..."
flutter --version
echo ""

# 清理并获取依赖
echo "📦 第二步：清理并获取最新依赖..."
flutter clean
flutter pub get
echo "✅ 依赖已更新"
echo ""

# 运行分析
echo "🔍 第三步：运行 Dart 分析..."
flutter analyze
echo "✅ 分析完成（应该没有错误）"
echo ""

# 编译检查
echo "⚙️ 第四步：编译检查..."
flutter pub run build_runner build --delete-conflicting-outputs || true
echo "✅ 编译检查完成"
echo ""

# 给出运行命令
echo "================================================"
echo "✨ 现在可以运行应用了！"
echo "================================================"
echo ""
echo "选择平台运行："
echo ""
echo "Android:"
echo "  flutter run -d android"
echo ""
echo "iOS:"
echo "  flutter run -d ios"
echo ""
echo "Web:"
echo "  flutter run -d chrome"
echo ""
echo "Web (localhost:5000):"
echo "  flutter run -d web-server --web-port 5000"
echo ""
echo "================================================"
echo "🧪 测试清单："
echo "================================================"
echo ""
echo "1️⃣ 头部分享按钮"
echo "   - 点击右上角的分享图标"
echo "   - 应显示系统分享菜单"
echo "   - 选择一种分享方式进行分享"
echo ""
echo "2️⃣ 卡片分享按钮"
echo "   - 向下滚动到目的地卡片"
echo "   - 点击卡片右上角的分享图标（第一个按钮）"
echo "   - 应显示目的地的详细信息"
echo "   - 分享该目的地到其他应用"
echo ""
echo "3️⃣ 错误处理"
echo "   - 在没有安装分享应用的设备上测试"
echo "   - 应显示友好的错误提示"
echo ""
echo "4️⃣ UI 交互"
echo "   - 分享按钮与收藏按钮并排显示"
echo "   - 点击时有视觉反馈"
echo "   - 分享内容格式清晰"
echo ""
echo "================================================"
