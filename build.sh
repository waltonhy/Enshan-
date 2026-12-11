#!/bin/bash
# 在线编译用（Codespaces / 有 SDK 的 Linux 环境）
set -e

export ANDROID_HOME=${ANDROID_HOME:-/opt/android-sdk}
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools

if [ ! -d "$ANDROID_HOME/platforms/android-34" ]; then
  echo ">> 安装 Android SDK 组件..."
  yes | sdkmanager --licenses >/dev/null 2>&1 || true
  sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"
fi

echo ">> 开始构建 debug APK..."
chmod +x gradlew 2>/dev/null || true
if [ -f gradlew ]; then
  ./gradlew assembleDebug --no-daemon
else
  gradle assembleDebug --no-daemon
fi

echo ">> 完成："
ls -lh app/build/outputs/apk/debug/*.apk 2>/dev/null || echo "未找到 APK，检查上文报错"
