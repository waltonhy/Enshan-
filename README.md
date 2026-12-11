# 恩山无线 App（WebView 套壳 + 增强）

论坛官方无 App，这是浏览器容器壳：登录、发帖、看附件都跟网页一致。

## 功能（B 方案）

- WebView 加载 `https://www.right.com.cn/forum/`，开 JS / DOM Storage / 第三方 Cookie，登录态持久
- 底部栏 5 项：首页 / 论坛 / 字号 / 夜间 / 我的
- 字号四档（85/100/115/130%），选择后自动重载
- 夜间模式：Android 10+ 用系统 ForceDark，并注入样式覆盖 Discuz 背景
- 下拉刷新、顶部进度条、返回键走网页历史
- 站外链接（含电话、下载）丢给系统浏览器，App 内只跑 right.com.cn
- UA 追加 `EnshanApp/1.0`，避免被识别为 WebView 降级
- 顺手处理了混合内容（论坛部分图床是 http）

## 编译方式（挑一个）

### 方式 1：GitHub Codespaces（最省事，不占手机内存）

1. 把这个目录推到 GitHub 仓库（或直接上传 zip 后解压）
2. 仓库页按 `.` 键进入网页版 VS Code
3. 终端里执行：

```bash
chmod +x build.sh
./build.sh
```

4. 产物在 `app/build/outputs/apk/debug/app-debug.apk`，右键 Download 存到手机，点击安装（需允许“安装未知来源”）

### 方式 2：本地 Android Studio

1. 打开 Android Studio → Open → 选本目录
2. 等待 Gradle 同步（首次会下载依赖，需要网络）
3. Build → Build Bundle(s) / APK(s) → Build APK(s)
4. APK 在 `app/build/outputs/apk/debug/`

### 方式 3：手机 Termux

```bash
pkg install openjdk-17 wget unzip
wget https://dl.google.com/dl/android/studio/ide-zips/.../commandlinetools-linux.zip
# 后续需接受 SDK 许可、装 platform-34 与 build-tools，内存吃紧，不推荐
```

## 注意事项

- `debug.apk` 是自签名，只能自己装，不能上架
- 想改图标：替换 `app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml` 及 `drawable/ic_launcher_foreground.xml`
- 想加板块：在 `MainActivity.java` 的 `URL_FORUM` 附近加常量，并在 `bottom_menu.xml` 加 item
- 论坛改版或加 UA/反爬检测时，壳子需跟着改版本
- 本项目只做浏览器容器，不破解、不爬、不绕登录
