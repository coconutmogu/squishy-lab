# Squishy Lab · 3D捏捏实验室

奶油粉色3D工作室，包含真实GLB家具、荔枝和吐司慢回弹捏捏。React + TypeScript + Vite + Three.js / React Three Fiber。

## 在Windows运行

安装Node.js（本工程已在Node 24验证），下载或克隆完整仓库。在项目目录执行 `npm ci` 安装锁定依赖，然后双击「一键启动.bat」。也可以先双击「首次安装依赖.bat」，安装完成后双击一键启动。

本地地址：http://127.0.0.1:5173/ 。重启电脑后再次双击一键启动。关闭浏览器不会停止后台服务器。

## 操作

- 点击桌子或“桌面”进入桌面近景。点击荔枝或吐司进入捏玩，“返回桌面”退出。
- 点击家具或底部的家具按钮拉近，拖动改变视角、滚轮缩放，“返回房间全景”退出。
- 鼠标按住局部加压，拖动揉捏，松手慢回弹。三种材质、双侧按压、观察模式、音量和静音均保留。
- 摄像头手势需手动开启及授权；先张开准备，再捏合。精准定位和自由局部备用模式使用同一套形变引擎。
- 音效为程序化备用声，可导入本地WAV/MP3；没有内置真实录音。摄像头图像在本机处理。

路径：全景 `/#room`，桌面 `/#table`，荔枝 `/#lab`，吐司 `/#lab-toast`。家具有各自的近景路径。

## 资源

`public/models` 保存用户上传的全部原始GLB；`public/models/runtime` 为运行副本，保留相同顶点/索引/UV，家具纹理从8192缩至1024，荔枝和吐司缩至2048。原始文件未覆盖。当前未启用Git LFS，克隆会下载完整资产。请勿用占位模型替换上传资产。

`public/mediapipe` 含本地SDK、WASM、识别模型、LICENSE/NOTICE及模型来源记录。加载不依赖付费API。原始及运行GLB较大，首次下载和首次加载需要等待。

## 开发与验证

`npm run dev` 启动；`npm run build` 类型检查并构建；`npm run preview` 预览构建；`npm run test:state` 独立慢回弹状态测试；`node scripts/test-phase6-state.ts` 手势状态测试。

`node scripts/verify-furniture.mjs` 为当前版本的Playwright验收，需先启动服务并安装Playwright Chromium（`npx playwright install chromium`）。历史阶段的部分浏览器脚本使用旧版文字和导航，只作存档。

`python scripts/optimize-assets.py` 可重新生成运行资产（需Pillow）；正常运行和构建不需要Python。所有运行资源已包含在仓库。

实际运行截图及测试记录见 `docs/`。家具底部包围盒均落地；吐司264568顶点、荔枝294708顶点，实际鼠标释放后均精确恢复。真实摄像头手势手感及真实笔记本持续帧率未在本轮重新人工验收。家具近景使用原资产的材质和颜色。

这是可本地运行的完整源码工程，不包含可重新安装的node_modules，也不表示已经部署为公网网站。
