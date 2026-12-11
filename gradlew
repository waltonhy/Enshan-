#!/bin/bash
# 说明：为保持工程为纯文本、可直接阅读，本文件不是标准的 gradlew 二进制 jar 启动器。
# 在线编译环境（Codespaces 等）已预装 gradle，build.sh 会自动回退到 `gradle assembleDebug`。
# 若你本地想用标准 wrapper：在工程根目录执行一次 `gradle wrapper`，会补齐
# gradle/wrapper/gradle-wrapper.jar，之后即可正常使用 ./gradlew。
echo "本工程的 wrapper jar 未随包分发，改用系统 gradle："
exec gradle "$@"
