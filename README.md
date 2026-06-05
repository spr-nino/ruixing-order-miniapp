# 瑞幸点单小程序

这是一个使用 HarmonyOS / ArkTS 编写的瑞幸风格点单小程序，用于毕业设计展示。

## 功能

- 首页饮品推荐
- 菜单分类点单
- 商品详情
- 搜索饮品
- 购物袋
- 订单结算
- 我的订单
- 收藏
- 登录演示
- 个人资料修改
- 地址管理
- 安全中心

## 运行方式

使用 DevEco Studio 打开项目根目录：

```text
C:\Users\34618\Desktop\luckin_app_open_fixed
```

注意路径不要包含中文、空格或特殊字符，否则 DevEco / Hvigor 可能无法打开或构建。

## 构建验证

本地已使用 Hvigor 构建通过：

```text
BUILD SUCCESSFUL
```

## Vercel 说明

HarmonyOS 小程序本体不能直接部署到 Vercel 运行。仓库中的 `public/index.html` 用于在 Vercel 上展示项目介绍，完整源码请在 GitHub 仓库中查看。
