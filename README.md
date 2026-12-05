# hydn-site

开源项目入口页。三个地址指向同一份静态文件：

- Cloudflare Pages: https://hydn-site.pages.dev
- GitHub Pages: https://hydn-rgb.github.io/site/
- 源码: https://github.com/hydn-rgb/site

## 改页面后怎么发布

本机 wrangler 已登录，一条命令：

```powershell
.\deploy.ps1
```

换项目名：

```powershell
.\deploy.ps1 -Project other-project
```

没有登录态时，先 `npx wrangler login`，或设 `CLOUDFLARE_API_TOKEN` + `CLOUDFLARE_ACCOUNT_ID`。

## 结构

单文件 `index.html`，无外链依赖（字体走系统栈，无 CDN）。改内容直接改 HTML，不需要构建。

## 注意

- 改完要重新 `deploy.ps1`，Cloudflare Pages 不会自动拉这个仓库。
- `hydn-site.pages.dev` 是公开地址。
