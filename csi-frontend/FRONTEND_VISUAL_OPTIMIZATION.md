# 前端视觉优化说明

## 视觉定位

本轮将前端从偏课程展示页的风格，调整为 Modern Campus Service Marketplace：

- clean：减少大面积渐变、厚重阴影和装饰背景。
- trustworthy：使用稳定的深灰蓝文字、浅边框卡片和统一品牌色。
- warm minimalism：暖白背景、克制绿色强调色、信息优先。
- high information density：缩短文案，增强列表、订单、服务卡片的信息密度。
- content-first：突出发布需求、查看订单、筛选服务等真实操作。

## 新增设计系统

新增全局样式文件：

- `src/styles/design-tokens.css`
- `src/styles/design-system.css`

设计 token 覆盖了：

- color
- spacing
- radius
- shadow
- typography
- container width
- Element Plus 主要变量

## 核心 CSS 变量

```css
--cs-color-bg: #f6f8f7;
--cs-color-surface: #ffffff;
--cs-color-border: #e4ebe8;
--cs-color-text: #1f3440;
--cs-color-text-soft: #526875;
--cs-color-brand: #1f9f7a;
--cs-color-brand-dark: #14745f;
--cs-radius-lg: 16px;
--cs-radius-xl: 22px;
--cs-shadow-sm: 0 4px 14px rgba(31, 52, 64, 0.06);
--cs-shadow-md: 0 12px 28px rgba(31, 52, 64, 0.08);
--cs-container: 1200px;
```

## 页面前后变化

### PublicHome

修改前：

- 更像功能介绍页。
- 口号和说明偏课程项目表达。
- Hero 区域信息密度不足。

修改后：

- 改成真实服务入口。
- 主按钮为“发布需求”和“浏览服务”。
- 增加认证学生、完成订单、满意评价。
- 右侧展示今日订单、在线服务员和服务状态。

### 登录后首页

修改前：

- 偏后台首页和统计展示。
- 口号较长，信息层级松散。

修改后：

- 改为“今日工作台”。
- 第一屏直接展示发布需求、查看订单、待接单、进行中。
- 服务、通告、文章入口更紧凑。

### 服务大厅

修改前：

- 标题偏管理系统。
- 服务卡片风格与首页不完全一致。

修改后：

- 标题改为“找人帮忙，或处理订单”。
- 搜索提示贴近真实服务场景。
- 主操作改为“发布需求”。
- 卡片统一使用浅边框、轻阴影、中等圆角。

### 服务详情

修改前：

- 详情说明偏普通后台详情页。

修改后：

- 强调发布前确认。
- 简化下单提醒。
- 统一卡片、圆角、文字层级。

### 我的订单

修改前：

- 偏订单管理后台。

修改后：

- 管理员视角为“待办订单队列”。
- 普通用户视角为“服务进度”。
- 筛选和状态统计更像服务平台工作台。

## 构建结果

已执行：

```bash
npm run build
```

结果：

- TypeScript 类型检查通过。
- Vite 生产构建通过。
- 没有新增后端接口。
- 没有修改业务请求路径。
