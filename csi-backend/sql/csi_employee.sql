/*
 Navicat Premium Dump SQL

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80043 (8.0.43)
 Source Host           : localhost:3306
 Source Schema         : csi_employee

 Target Server Type    : MySQL
 Target Server Version : 80043 (8.0.43)
 File Encoding         : 65001

 Date: 11/06/2026 15:01:54
*/

SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `csi_employee` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `csi_employee`;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for article
-- ----------------------------
DROP TABLE IF EXISTS `article`;
CREATE TABLE `article`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `cover_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `author_id` bigint NOT NULL,
  `category_id` bigint NULL DEFAULT NULL,
  `view_count` int NULL DEFAULT 0,
  `like_count` int NULL DEFAULT 0,
  `status` tinyint NULL DEFAULT 0 COMMENT '0:草稿 1:已发布',
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_author_id`(`author_id` ASC) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of article
-- ----------------------------
INSERT INTO `article` VALUES (1, 'Vue3学习笔记：深入理解Composition API', 'Vue3引入了Composition API，这是一个强大的新特性，它允许我们按照逻辑关注点组织代码，而不是按照选项组织。\n\n## 为什么需要Composition API？\n\n传统的Options API在处理复杂组件时，可能会导致相关的逻辑分散在不同的选项中（data、methods、computed等），这使得维护和理解大型组件变得困难。\n\nComposition API解决了这个问题，它允许我们将相关的逻辑组合在一起，形成可复用的函数。\n\n## setup函数\n\nsetup是Composition API的入口点，它在组件实例创建之前执行。\n\n```javascript\nexport default {\n  setup() {\n    const count = ref(0)\n    const doubleCount = computed(() => count.value * 2)\n    \n    function increment() {\n      count.value++\n    }\n    \n    return { count, doubleCount, increment }\n  }\n}\n```\n\n## 响应式系统\n\nVue3提供了ref和reactive来创建响应式数据。ref用于基本类型，reactive用于对象类型。\n\n## 生命周期钩子\n\n在Composition API中，生命周期钩子需要在setup函数中调用，例如onMounted、onUpdated等。', 'Vue3学习笔记：深入理解Composition API，详细介绍了Vue3的新特性和使用方法。', 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=400', 2, 6, 1896, 156, 1, '2025-03-15 14:30:00', '2025-04-20 10:00:00');
INSERT INTO `article` VALUES (2, 'Spring Boot项目优化实践：性能提升3倍的秘诀', '在本文中，我将分享一些Spring Boot项目优化的实践经验，帮助你显著提升应用性能。\n\n## 1. 数据库连接池优化\n\n使用HikariCP替代传统的连接池，配置合理的连接数：\n\n```yaml\nspring:\n  datasource:\n    hikari:\n      maximum-pool-size: 20\n      minimum-idle: 5\n      connection-timeout: 30000\n```\n\n## 2. 异步处理\n\n对于非实时性要求的操作，使用@Async注解进行异步处理：\n\n```java\n@Async\npublic void sendNotification() {\n    // 发送通知的耗时操作\n}\n```\n\n## 3. 缓存策略\n\n合理使用Redis缓存，减少数据库访问：\n\n```java\n@Cacheable(value = \"user\", key = \"#id\")\npublic User getUserById(Long id) {\n    return userRepository.findById(id).orElse(null);\n}\n```\n\n## 4. 数据库优化\n\n- 添加合适的索引\n- 使用分页查询\n- 避免N+1查询问题\n\n## 5. 代码层面的优化\n\n- 使用Stream API替代传统循环\n- 合理使用并发编程\n- 避免不必要的对象创建', '分享Spring Boot项目优化的实践经验，包括连接池、异步处理、缓存等方面的优化策略。', 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=400', 2, 6, 1456, 98, 1, '2025-02-20 10:00:00', '2025-04-15 11:00:00');
INSERT INTO `article` VALUES (3, '工作效率提升技巧：如何一天完成三天的工作', '职场中，高效工作是我们每个人的追求。今天分享一些实用的效率提升技巧。\n\n## 1. 番茄工作法\n\n将工作时间划分为25分钟的专注时段，每个时段后休息5分钟。这可以帮助你保持专注，减少疲劳。\n\n## 2. 二八法则\n\n80%的成果来自20%的努力。识别并专注于那些最重要的任务。\n\n## 3. 批量处理\n\n将相似的任务集中处理，减少任务切换的成本。\n\n## 4. 早起规划\n\n每天早上花10分钟规划当天的工作，列出最重要的三件事。\n\n## 5. 学会拒绝\n\n保护自己的时间，学会礼貌地拒绝不属于自己职责范围的任务。\n\n## 6. 工具善用\n\n熟练使用效率工具，如快捷键、代码片段、模板等。\n\n希望这些技巧对你有帮助！', '分享6个实用的工作效率提升技巧，帮助你在职场中更加高效。', 'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?w=400', 3, 3, 2156, 187, 1, '2025-01-25 09:00:00', '2025-04-10 15:00:00');
INSERT INTO `article` VALUES (4, '产品经理的一天：我是如何管理多个项目的', '作为产品经理，我需要同时管理多个项目和需求。分享一下我的日常工作方法。\n\n## 早晨站会（30分钟）\n\n每天早上与开发团队同步进度，识别 blockers。\n\n## 需求评审\n\n准备详细的需求文档，包括用户故事、原型图、验收标准。\n\n## 用户反馈分析\n\n收集和分析用户反馈，转化为产品优化建议。\n\n## 跨部门沟通\n\n与设计、开发、测试团队保持密切沟通。\n\n## 文档撰写\n\n编写产品需求文档、用户手册等。\n\n## 复盘总结\n\n定期回顾项目执行情况，总结经验教训。\n\n产品经理需要具备良好的沟通能力、时间管理能力和逻辑思维能力。希望我的分享对大家有所帮助！', '分享产品经理的日常工作内容和管理多个项目的经验方法。', 'https://images.unsplash.com/photo-1531403009284-440f080d1e12?w=400', 3, 4, 876, 65, 1, '2025-03-10 11:00:00', '2025-04-05 14:00:00');
INSERT INTO `article` VALUES (5, 'MySQL索引优化：让你的查询速度提升100倍', '数据库性能优化是后端开发中的重要课题。本文分享MySQL索引优化的实战经验。\n\n## 索引基础\n\n索引是一种特殊的数据结构，可以快速定位数据。常见的索引类型包括：\n\n- B-Tree索引：最常用的索引类型\n- Hash索引：适合等值查询\n- 全文索引：适合文本搜索\n\n## 索引优化技巧\n\n### 1. 选择合适的列\n\n- 为WHERE、JOIN、ORDER BY涉及的列创建索引\n- 优先为区分度高的列创建索引\n\n### 2. 复合索引\n\n```sql\nCREATE INDEX idx_name ON users(status, created_at);\n```\n\n使用复合索引时，遵循最左前缀原则。\n\n### 3. 避免索引失效\n\n- 不要在索引列上使用函数\n- 避免隐式类型转换\n- LIKE查询不要以通配符开头\n\n## 实战案例\n\n通过添加合适的索引，我们将一个复杂查询的执行时间从30秒降低到了0.3秒！\n\n## 索引维护\n\n定期检查索引使用情况，删除不再使用的索引。', '详细介绍MySQL索引优化的技巧和实战经验，帮助提升数据库查询性能。', 'https://images.unsplash.com/photo-1544383835-bda2bc66a55d?w=400', 2, 8, 1678, 134, 1, '2025-02-05 16:00:00', '2025-04-01 09:00:00');
INSERT INTO `article` VALUES (6, 'Docker容器化部署实战：从入门到精通', 'Docker已经成为现代应用部署的标准工具。本文分享Docker容器化部署的实战经验。\n\n## Docker基础\n\nDocker是一个开源的容器化平台，可以打包应用及其依赖为一个轻量级容器。\n\n## 核心概念\n\n- 镜像（Image）：应用模板\n- 容器（Container）：镜像的运行实例\n- 仓库（Repository）：镜像存储位置\n\n## Dockerfile示例\n\n```dockerfile\nFROM openjdk:17-jdk-slim\nCOPY target/app.jar /app/app.jar\nWORKDIR /app\nEXPOSE 8080\nENTRYPOINT [\"java\", \"-jar\", \"app.jar\"]\n```\n\n## Docker Compose\n\n使用Docker Compose编排多容器应用：\n\n```yaml\nversion: \"3.8\"\nservices:\n  app:\n    build: .\n    ports:\n      - \"8080:8080\"\n  db:\n    image: mysql:8.0\n    environment:\n      MYSQL_ROOT_PASSWORD: password\n```\n\n## 最佳实践\n\n1. 使用多阶段构建减小镜像体积\n2. 不要在镜像中存储敏感信息\n3. 使用.dockerignore排除不需要的文件\n4. 容器应该无状态化\n\n## 生产环境建议\n\n- 使用Kubernetes进行容器编排\n- 配置健康检查\n- 设置资源限制\n- 日志收集和监控', '从零开始学习Docker容器化部署，包括镜像构建、容器管理、Docker Compose使用等。', 'https://images.unsplash.com/photo-1605745341112-85968b19335b?w=400', 2, 9, 1236, 89, 1, '2025-03-25 13:00:00', '2025-04-25 16:00:00');
INSERT INTO `article` VALUES (7, '职场沟通技巧：如何有效表达你的想法', '职场中，有效的沟通能力是成功的关键。以下是我总结的一些沟通技巧。\n\n## 1. 明确目标\n\n在沟通前，明确你想要达到的目标。是想获取信息、说服他人还是协调合作？\n\n## 2. 结构化表达\n\n使用PREP结构：\n- Point：观点\n- Reason：理由\n- Example：例子\n- Point：重申观点\n\n## 3. 倾听的重要性\n\n倾听是有效沟通的基础。不要急于表达自己的观点，先理解对方的立场。\n\n## 4. 反馈确认\n\n用自己的话复述对方的观点，确认理解正确。\n\n## 5. 非语言沟通\n\n注意肢体语言、表情和语气。保持眼神接触，身体放松。\n\n## 6. 处理冲突\n\n面对冲突时：\n- 保持冷静\n- 承认对方的感受\n- 寻找共同点\n- 寻求双赢方案\n\n希望这些技巧能帮助你在职场中更好地表达自己！', '分享职场沟通的实用技巧，帮助提升表达能力和人际关系。', 'https://images.unsplash.com/photo-1552664730-d307ca884978?w=400', 4, 3, 756, 54, 1, '2025-01-10 10:00:00', '2025-03-20 11:00:00');
INSERT INTO `article` VALUES (8, '端午节活动回顾：一起包粽子的快乐时光', '上周五，我们公司举办了端午节包粽子活动，让我们一起来回顾这个温馨的时刻！\n\n## 活动准备\n\n人事部的同事们提前准备好了糯米、粽叶、馅料等各种材料。\n\n## 包粽子大赛\n\n大家积极参与包粽子比赛，有的同事是第一次尝试，虽然包得不太好看，但过程充满了乐趣。\n\n最终，技术部的张三分获得了\"最创意粽子奖\"，产品部的李四获得了\"速度之星奖\"。\n\n## 美食分享\n\n活动结束后，大家一起享用了自己亲手包的粽子，还有公司准备的丰盛午餐。\n\n## 合影留念\n\n大家一起合影留念，记录下这个难忘的时刻！\n\n感谢所有参与活动的同事，让我们期待下一次的公司活动吧！', '回顾公司端午节包粽子活动，分享温馨的团队时光。', 'https://images.unsplash.com/photo-1590593504902-a5f3c5aab2b8?w=400', 4, 2, 432, 67, 1, '2025-06-10 17:00:00', '2025-06-10 17:00:00');

-- ----------------------------
-- Table structure for article_category
-- ----------------------------
DROP TABLE IF EXISTS `article_category`;
CREATE TABLE `article_category`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` bigint NULL DEFAULT NULL,
  `sort` int NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_parent_id`(`parent_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of article_category
-- ----------------------------
INSERT INTO `article_category` VALUES (1, '技术分享', NULL, 1);
INSERT INTO `article_category` VALUES (2, '生活随笔', NULL, 2);
INSERT INTO `article_category` VALUES (3, '职场心得', NULL, 3);
INSERT INTO `article_category` VALUES (4, '产品设计', NULL, 4);
INSERT INTO `article_category` VALUES (5, '人力资源', NULL, 5);
INSERT INTO `article_category` VALUES (6, 'Java开发', 1, 1);
INSERT INTO `article_category` VALUES (7, '前端开发', 1, 2);
INSERT INTO `article_category` VALUES (8, '数据库', 1, 3);
INSERT INTO `article_category` VALUES (9, 'Docker', 1, 4);

-- ----------------------------
-- Table structure for attendance
-- ----------------------------
DROP TABLE IF EXISTS `attendance`;
CREATE TABLE `attendance`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `employee_id` bigint NOT NULL,
  `date` date NOT NULL,
  `check_in` datetime NULL DEFAULT NULL,
  `check_out` datetime NULL DEFAULT NULL,
  `status` tinyint NULL DEFAULT 0 COMMENT '0:缺勤 1:正常 2:迟到 3:早退',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_employee_id`(`employee_id` ASC) USING BTREE,
  INDEX `idx_date`(`date` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of attendance
-- ----------------------------
INSERT INTO `attendance` VALUES (1, 2, '2025-05-05', '2025-05-05 08:55:00', '2025-05-05 18:05:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (2, 2, '2025-05-06', '2025-05-06 08:50:00', '2025-05-06 18:10:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (3, 2, '2025-05-07', '2025-05-07 09:15:00', '2025-05-07 18:00:00', 2, '迟到15分钟', '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (4, 2, '2025-05-08', '2025-05-08 08:58:00', '2025-05-08 17:45:00', 3, '早退', '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (5, 2, '2025-05-09', '2025-05-09 08:55:00', '2025-05-09 18:05:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (6, 3, '2025-05-05', '2025-05-05 08:50:00', '2025-05-05 18:10:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (7, 3, '2025-05-06', '2025-05-06 08:55:00', '2025-05-06 18:00:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (8, 3, '2025-05-07', '2025-05-07 08:48:00', '2025-05-07 18:08:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (9, 3, '2025-05-08', '2025-05-08 09:20:00', '2025-05-08 18:00:00', 2, '迟到20分钟', '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (10, 3, '2025-05-09', '2025-05-09 08:52:00', '2025-05-09 18:05:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (11, 4, '2025-05-05', '2025-05-05 08:45:00', '2025-05-05 18:15:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (12, 4, '2025-05-06', '2025-05-06 08:55:00', '2025-05-06 18:00:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (13, 4, '2025-05-07', NULL, NULL, 0, '缺勤', '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (14, 4, '2025-05-08', '2025-05-08 08:50:00', '2025-05-08 18:10:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (15, 4, '2025-05-09', '2025-05-09 08:55:00', '2025-05-09 18:00:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (16, 1, '2025-05-05', '2025-05-05 09:00:00', '2025-05-05 18:00:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (17, 1, '2025-05-06', '2025-05-06 09:00:00', '2025-05-06 18:00:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (18, 1, '2025-05-07', '2025-05-07 09:00:00', '2025-05-07 18:00:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (19, 1, '2025-05-08', '2025-05-08 09:00:00', '2025-05-08 18:00:00', 1, NULL, '2025-05-26 19:42:14', NULL);
INSERT INTO `attendance` VALUES (20, 1, '2025-05-09', '2025-05-09 09:00:00', '2025-05-09 18:00:00', 1, NULL, '2025-05-26 19:42:14', NULL);

-- ----------------------------
-- Table structure for comment
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `article_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` bigint NULL DEFAULT NULL,
  `like_count` int NULL DEFAULT 0,
  `status` tinyint NULL DEFAULT 1,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_article_id`(`article_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_parent_id`(`parent_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of comment
-- ----------------------------
INSERT INTO `comment` VALUES (1, 1, 3, '写得真好！Composition API确实让代码组织更清晰了。', NULL, 12, 1, '2025-03-16 10:00:00', NULL);
INSERT INTO `comment` VALUES (2, 1, 4, '请问作者，setup函数里怎么获取路由参数？', NULL, 3, 1, '2025-03-16 14:30:00', NULL);
INSERT INTO `comment` VALUES (3, 1, 2, '回复@王五：使用useRoute() hook就可以了，很方便。', 2, 8, 1, '2025-03-16 15:00:00', NULL);
INSERT INTO `comment` VALUES (4, 1, 5, '期待作者分享更多Vue3的实战经验！', NULL, 5, 1, '2025-03-17 09:00:00', NULL);
INSERT INTO `comment` VALUES (5, 1, 6, 'ref和reactive有什么区别？什么时候该用哪个？', NULL, 2, 1, '2025-03-18 11:00:00', NULL);
INSERT INTO `comment` VALUES (6, 2, 3, '非常实用的文章！我已经按照这个方法优化了我们的项目，效果很明显。', NULL, 15, 1, '2025-02-21 10:00:00', NULL);
INSERT INTO `comment` VALUES (7, 2, 7, '请问异步处理那里，如果异步任务失败了怎么处理？', NULL, 4, 1, '2025-02-22 14:00:00', NULL);
INSERT INTO `comment` VALUES (8, 2, 2, '回复@周八：可以用@Async和@SneakyThrows注解，或者配置AsyncExceptionHandler。', 7, 6, 1, '2025-02-22 15:00:00', NULL);
INSERT INTO `comment` VALUES (9, 2, 8, '缓存那部分讲得很清楚，之前踩过不少坑。', NULL, 9, 1, '2025-02-23 09:00:00', NULL);
INSERT INTO `comment` VALUES (10, 3, 2, '番茄工作法真的很有用，我已经坚持用了3个月了，效率提升明显！', NULL, 20, 1, '2025-01-26 10:00:00', NULL);
INSERT INTO `comment` VALUES (11, 3, 4, '二八法则让我重新审视了工作的优先级，获益匪浅。', NULL, 11, 1, '2025-01-27 14:00:00', NULL);
INSERT INTO `comment` VALUES (12, 3, 5, '早起规划这个习惯真的改变了我的一天，感谢作者分享！', NULL, 7, 1, '2025-01-28 08:00:00', NULL);
INSERT INTO `comment` VALUES (13, 3, 6, '学会了拒绝之后，我终于有时间做真正重要的事情了。', NULL, 13, 1, '2025-01-29 10:00:00', NULL);
INSERT INTO `comment` VALUES (14, 5, 7, '这篇文章救了我！添加索引后查询从10秒变成0.1秒。', NULL, 18, 1, '2025-02-06 10:00:00', NULL);
INSERT INTO `comment` VALUES (15, 5, 3, '复合索引的最左前缀原则之前一直没理解，看了这篇文章终于懂了！', NULL, 14, 1, '2025-02-07 14:00:00', NULL);
INSERT INTO `comment` VALUES (16, 5, 8, '请问如何查看慢查询日志？', NULL, 3, 1, '2025-02-08 09:00:00', NULL);
INSERT INTO `comment` VALUES (17, 5, 2, '回复@吴九：可以在my.cnf配置slow_query_log=1和long_query_time=1。', 13, 5, 1, '2025-02-08 10:00:00', NULL);
INSERT INTO `comment` VALUES (18, 6, 7, '写得非常详细，从入门到精通，跟着做一遍基本就掌握了。', NULL, 16, 1, '2025-03-26 10:00:00', NULL);
INSERT INTO `comment` VALUES (19, 6, 3, '多阶段构建真的很好用，能把镜像体积减少很多。', NULL, 8, 1, '2025-03-27 14:00:00', NULL);
INSERT INTO `comment` VALUES (20, 6, 4, '请问生产环境用Docker Swarm还是Kubernetes比较好？', NULL, 4, 1, '2025-03-28 09:00:00', NULL);
INSERT INTO `comment` VALUES (21, 7, 4, 'PREP结构真的很实用，已经用在我们的项目会议上了。', NULL, 12, 1, '2025-01-11 10:00:00', NULL);
INSERT INTO `comment` VALUES (22, 7, 5, '处理冲突那部分写得很好，以前遇到冲突就逃避，现在学会面对了。', NULL, 9, 1, '2025-01-12 14:00:00', NULL);
INSERT INTO `comment` VALUES (23, 7, 6, '倾听的重要性说得太对了，这是我一直需要改进的地方。', NULL, 6, 1, '2025-01-13 09:00:00', NULL);

-- ----------------------------
-- Table structure for department
-- ----------------------------
DROP TABLE IF EXISTS `department`;
CREATE TABLE `department`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` bigint NULL DEFAULT NULL,
  `sort` int NULL DEFAULT 0,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_parent_id`(`parent_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of department
-- ----------------------------
INSERT INTO `department` VALUES (1, '技术部', NULL, 1, '2025-05-26 19:42:14', NULL);
INSERT INTO `department` VALUES (2, '产品部', NULL, 2, '2025-05-26 19:42:14', NULL);
INSERT INTO `department` VALUES (3, '人力资源部', NULL, 3, '2025-05-26 19:42:14', NULL);
INSERT INTO `department` VALUES (4, '财务部', NULL, 4, '2025-05-26 19:42:14', NULL);
INSERT INTO `department` VALUES (5, '市场部', NULL, 5, '2025-05-26 19:42:14', NULL);

-- ----------------------------
-- Table structure for employee
-- ----------------------------
DROP TABLE IF EXISTS `employee`;
CREATE TABLE `employee`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `department_id` bigint NULL DEFAULT NULL,
  `position` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status` tinyint NULL DEFAULT 1 COMMENT '0:禁用 1:正常',
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE,
  INDEX `idx_username`(`username` ASC) USING BTREE,
  INDEX `idx_department_id`(`department_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 108 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of employee
-- ----------------------------
INSERT INTO `employee` VALUES (1, 'admin', 'admin123', '管理员', 'admin@csi.com', '13800138000', 'https://api.dicebear.com/7.x/avataaars/svg?seed=admin', 1, '系统管理员', 1, '2025-01-01 09:00:00', '2025-06-06 15:04:39');
INSERT INTO `employee` VALUES (2, 'zhangsan', '123456', '张三', 'zhangsan@csi.com', '13800138001', 'https://api.dicebear.com/7.x/avataaars/svg?seed=zhangsan', 1, '高级Java工程师', 1, '2025-01-15 09:00:00', '2025-06-06 15:04:48');
INSERT INTO `employee` VALUES (3, 'lisi', '123456', '李四', 'lisi@csi.com', '13800138002', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisi', 2, '产品经理', 1, '2025-02-01 09:00:00', '2025-06-06 15:04:49');
INSERT INTO `employee` VALUES (4, 'wangwu', '123456', '王五', 'wangwu@csi.com', '13800138003', 'https://api.dicebear.com/7.x/avataaars/svg?seed=wangwu', 3, '人事专员', 1, '2025-02-15 09:00:00', '2025-06-06 15:04:50');
INSERT INTO `employee` VALUES (5, 'zhaoliu', '123456', '赵六', 'zhaoliu@csi.com', '13800138004', 'https://api.dicebear.com/7.x/avataaars/svg?seed=zhaoliu', 4, '财务主管', 0, '2025-03-01 09:00:00', '2025-06-06 15:04:50');
INSERT INTO `employee` VALUES (6, 'sunqi', '123456', '孙七', 'sunqi@csi.com', '13800138005', 'https://api.dicebear.com/7.x/avataaars/svg?seed=sunqi', 5, '市场专员', 1, '2025-03-15 09:00:00', '2025-06-06 15:04:51');
INSERT INTO `employee` VALUES (7, 'zhouba', '123456', '周八', 'zhouba@csi.com', '13800138006', 'https://api.dicebear.com/7.x/avataaars/svg?seed=zhouba', 1, '前端工程师', 1, '2025-04-01 09:00:00', '2025-06-06 15:04:52');
INSERT INTO `employee` VALUES (8, 'wujiu', '123456', '吴九', 'wujiu@csi.com', '13800138007', 'https://api.dicebear.com/7.x/avataaars/svg?seed=wujiu', 2, 'UI设计师', 1, '2025-04-15 09:00:00', '2025-06-06 15:04:53');
INSERT INTO `employee` VALUES (9, 'user1', '123456', '员工1', 'user1@csi.com', '13800000001', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser1', 2, '产品经理', 1, '2026-06-06 21:05:33', '2026-06-06 21:05:33');
INSERT INTO `employee` VALUES (10, 'user2', '123456', '员工2', 'user2@csi.com', '13800000002', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser2', 3, '工程师', 1, '2026-06-06 21:05:33', '2026-06-06 21:05:33');
INSERT INTO `employee` VALUES (11, 'user3', '123456', '员工3', 'user3@csi.com', '13800000003', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser3', 4, '产品经理', 0, '2026-06-06 21:05:33', '2026-06-06 21:05:33');
INSERT INTO `employee` VALUES (12, 'user4', '123456', '员工4', 'user4@csi.com', '13800000004', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser4', 5, '工程师', 1, '2026-06-06 21:05:33', '2026-06-06 21:05:33');
INSERT INTO `employee` VALUES (13, 'user5', '123456', '员工5', 'user5@csi.com', '13800000005', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser5', 1, '产品经理', 1, '2026-06-06 21:05:33', '2026-06-06 21:05:33');
INSERT INTO `employee` VALUES (14, 'user6', '123456', '员工6', 'user6@csi.com', '13800000006', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser6', 2, '工程师', 0, '2026-06-06 21:05:33', '2026-06-06 21:05:33');
INSERT INTO `employee` VALUES (15, 'user7', '123456', '员工7', 'user7@csi.com', '13800000007', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser7', 3, '产品经理', 1, '2026-06-06 21:05:33', '2026-06-06 21:05:33');
INSERT INTO `employee` VALUES (16, 'user8', '123456', '员工8', 'user8@csi.com', '13800000008', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser8', 4, '工程师', 1, '2026-06-06 21:05:33', '2026-06-06 21:05:33');
INSERT INTO `employee` VALUES (17, 'user9', '123456', '员工9', 'user9@csi.com', '13800000009', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser9', 5, '产品经理', 0, '2026-06-06 21:05:33', '2026-06-06 21:05:33');
INSERT INTO `employee` VALUES (18, 'user10', '123456', '员工10', 'user10@csi.com', '13800000010', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser10', 1, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (19, 'user11', '123456', '员工11', 'user11@csi.com', '13800000011', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser11', 2, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (20, 'user12', '123456', '员工12', 'user12@csi.com', '13800000012', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser12', 3, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (21, 'user13', '123456', '员工13', 'user13@csi.com', '13800000013', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser13', 4, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (22, 'user14', '123456', '员工14', 'user14@csi.com', '13800000014', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser14', 5, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (23, 'user15', '123456', '员工15', 'user15@csi.com', '13800000015', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser15', 1, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (24, 'user16', '123456', '员工16', 'user16@csi.com', '13800000016', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser16', 2, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (25, 'user17', '123456', '员工17', 'user17@csi.com', '13800000017', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser17', 3, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (26, 'user18', '123456', '员工18', 'user18@csi.com', '13800000018', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser18', 4, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (27, 'user19', '123456', '员工19', 'user19@csi.com', '13800000019', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser19', 5, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (28, 'user20', '123456', '员工20', 'user20@csi.com', '13800000020', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser20', 1, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (29, 'user21', '123456', '员工21', 'user21@csi.com', '13800000021', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser21', 2, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (30, 'user22', '123456', '员工22', 'user22@csi.com', '13800000022', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser22', 3, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (31, 'user23', '123456', '员工23', 'user23@csi.com', '13800000023', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser23', 4, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (32, 'user24', '123456', '员工24', 'user24@csi.com', '13800000024', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser24', 5, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (33, 'user25', '123456', '员工25', 'user25@csi.com', '13800000025', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser25', 1, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (34, 'user26', '123456', '员工26', 'user26@csi.com', '13800000026', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser26', 2, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (35, 'user27', '123456', '员工27', 'user27@csi.com', '13800000027', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser27', 3, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (36, 'user28', '123456', '员工28', 'user28@csi.com', '13800000028', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser28', 4, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (37, 'user29', '123456', '员工29', 'user29@csi.com', '13800000029', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser29', 5, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (38, 'user30', '123456', '员工30', 'user30@csi.com', '13800000030', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser30', 1, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (39, 'user31', '123456', '员工31', 'user31@csi.com', '13800000031', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser31', 2, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (40, 'user32', '123456', '员工32', 'user32@csi.com', '13800000032', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser32', 3, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (41, 'user33', '123456', '员工33', 'user33@csi.com', '13800000033', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser33', 4, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (42, 'user34', '123456', '员工34', 'user34@csi.com', '13800000034', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser34', 5, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (43, 'user35', '123456', '员工35', 'user35@csi.com', '13800000035', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser35', 1, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (44, 'user36', '123456', '员工36', 'user36@csi.com', '13800000036', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser36', 2, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (45, 'user37', '123456', '员工37', 'user37@csi.com', '13800000037', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser37', 3, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (46, 'user38', '123456', '员工38', 'user38@csi.com', '13800000038', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser38', 4, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (47, 'user39', '123456', '员工39', 'user39@csi.com', '13800000039', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser39', 5, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (48, 'user40', '123456', '员工40', 'user40@csi.com', '13800000040', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser40', 1, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (49, 'user41', '123456', '员工41', 'user41@csi.com', '13800000041', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser41', 2, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (50, 'user42', '123456', '员工42', 'user42@csi.com', '13800000042', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser42', 3, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (51, 'user43', '123456', '员工43', 'user43@csi.com', '13800000043', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser43', 4, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (52, 'user44', '123456', '员工44', 'user44@csi.com', '13800000044', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser44', 5, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (53, 'user45', '123456', '员工45', 'user45@csi.com', '13800000045', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser45', 1, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (54, 'user46', '123456', '员工46', 'user46@csi.com', '13800000046', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser46', 2, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (55, 'user47', '123456', '员工47', 'user47@csi.com', '13800000047', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser47', 3, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (56, 'user48', '123456', '员工48', 'user48@csi.com', '13800000048', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser48', 4, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (57, 'user49', '123456', '员工49', 'user49@csi.com', '13800000049', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser49', 5, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (58, 'user50', '123456', '员工50', 'user50@csi.com', '13800000050', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser50', 1, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (59, 'user51', '123456', '员工51', 'user51@csi.com', '13800000051', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser51', 2, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (60, 'user52', '123456', '员工52', 'user52@csi.com', '13800000052', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser52', 3, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (61, 'user53', '123456', '员工53', 'user53@csi.com', '13800000053', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser53', 4, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (62, 'user54', '123456', '员工54', 'user54@csi.com', '13800000054', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser54', 5, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (63, 'user55', '123456', '员工55', 'user55@csi.com', '13800000055', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser55', 1, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (64, 'user56', '123456', '员工56', 'user56@csi.com', '13800000056', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser56', 2, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (65, 'user57', '123456', '员工57', 'user57@csi.com', '13800000057', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser57', 3, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (66, 'user58', '123456', '员工58', 'user58@csi.com', '13800000058', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser58', 4, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (67, 'user59', '123456', '员工59', 'user59@csi.com', '13800000059', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser59', 5, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (68, 'user60', '123456', '员工60', 'user60@csi.com', '13800000060', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser60', 1, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (69, 'user61', '123456', '员工61', 'user61@csi.com', '13800000061', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser61', 2, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (70, 'user62', '123456', '员工62', 'user62@csi.com', '13800000062', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser62', 3, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (71, 'user63', '123456', '员工63', 'user63@csi.com', '13800000063', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser63', 4, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (72, 'user64', '123456', '员工64', 'user64@csi.com', '13800000064', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser64', 5, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (73, 'user65', '123456', '员工65', 'user65@csi.com', '13800000065', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser65', 1, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (74, 'user66', '123456', '员工66', 'user66@csi.com', '13800000066', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser66', 2, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (75, 'user67', '123456', '员工67', 'user67@csi.com', '13800000067', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser67', 3, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (76, 'user68', '123456', '员工68', 'user68@csi.com', '13800000068', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser68', 4, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (77, 'user69', '123456', '员工69', 'user69@csi.com', '13800000069', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser69', 5, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (78, 'user70', '123456', '员工70', 'user70@csi.com', '13800000070', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser70', 1, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (79, 'user71', '123456', '员工71', 'user71@csi.com', '13800000071', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser71', 2, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (80, 'user72', '123456', '员工72', 'user72@csi.com', '13800000072', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser72', 3, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (81, 'user73', '123456', '员工73', 'user73@csi.com', '13800000073', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser73', 4, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (82, 'user74', '123456', '员工74', 'user74@csi.com', '13800000074', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser74', 5, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (83, 'user75', '123456', '员工75', 'user75@csi.com', '13800000075', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser75', 1, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (84, 'user76', '123456', '员工76', 'user76@csi.com', '13800000076', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser76', 2, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (85, 'user77', '123456', '员工77', 'user77@csi.com', '13800000077', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser77', 3, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (86, 'user78', '123456', '员工78', 'user78@csi.com', '13800000078', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser78', 4, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (87, 'user79', '123456', '员工79', 'user79@csi.com', '13800000079', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser79', 5, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (88, 'user80', '123456', '员工80', 'user80@csi.com', '13800000080', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser80', 1, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (89, 'user81', '123456', '员工81', 'user81@csi.com', '13800000081', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser81', 2, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (90, 'user82', '123456', '员工82', 'user82@csi.com', '13800000082', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser82', 3, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (91, 'user83', '123456', '员工83', 'user83@csi.com', '13800000083', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser83', 4, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (92, 'user84', '123456', '员工84', 'user84@csi.com', '13800000084', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser84', 5, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (93, 'user85', '123456', '员工85', 'user85@csi.com', '13800000085', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser85', 1, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (94, 'user86', '123456', '员工86', 'user86@csi.com', '13800000086', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser86', 2, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (95, 'user87', '123456', '员工87', 'user87@csi.com', '13800000087', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser87', 3, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (96, 'user88', '123456', '员工88', 'user88@csi.com', '13800000088', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser88', 4, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (97, 'user89', '123456', '员工89', 'user89@csi.com', '13800000089', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser89', 5, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (98, 'user90', '123456', '员工90', 'user90@csi.com', '13800000090', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser90', 1, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (99, 'user91', '123456', '员工91', 'user91@csi.com', '13800000091', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser91', 2, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (100, 'user92', '123456', '员工92', 'user92@csi.com', '13800000092', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser92', 3, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (101, 'user93', '123456', '员工93', 'user93@csi.com', '13800000093', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser93', 4, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (102, 'user94', '123456', '员工94', 'user94@csi.com', '13800000094', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser94', 5, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (103, 'user95', '123456', '员工95', 'user95@csi.com', '13800000095', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser95', 1, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (104, 'user96', '123456', '员工96', 'user96@csi.com', '13800000096', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser96', 2, '工程师', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (105, 'user97', '123456', '员工97', 'user97@csi.com', '13800000097', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser97', 3, '产品经理', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (106, 'user98', '123456', '员工98', 'user98@csi.com', '13800000098', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser98', 4, '工程师', 1, '2026-06-06 21:05:34', '2026-06-06 21:05:34');
INSERT INTO `employee` VALUES (107, 'user99', '123456', '员工99', 'user99@csi.com', '13800000099', 'https://api.dicebear.com/7.x/avataaars/svg?seed=lisiuser99', 5, '产品经理', 0, '2026-06-06 21:05:34', '2026-06-06 21:05:34');

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` tinyint NULL DEFAULT 1 COMMENT '1:通知 2:公告 3:新闻',
  `priority` tinyint NULL DEFAULT 1 COMMENT '1:普通 2:重要 3:紧急',
  `publish_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `status` tinyint NULL DEFAULT 0 COMMENT '0:草稿 1:已发布',
  `author_id` bigint NOT NULL,
  `view_count` int NULL DEFAULT 0,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_author_id`(`author_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES (1, '欢迎使用CSI员工之家系统', '亲爱的员工们：\n\n欢迎大家使用CSI员工之家系统！这是一个为员工打造的综合性平台，包含员工信息管理、考勤打卡、通知公告和社区交流等功能。\n\n希望大家在工作中能够善用这个平台，提高工作效率，享受便捷的数字化办公体验！\n\n如有任何问题，请联系系统管理员。', 2, 3, '2025-01-15 10:00:00', 1, 1, 1256, '2025-01-15 10:00:00', '2025-01-15 10:00:00');
INSERT INTO `notice` VALUES (2, '2025年春节放假通知', '各位同事：\n\n根据国家法定节假日安排，2025年春节放假时间为1月28日至2月4日，共8天。1月25日（周六）、1月26日（周日）正常上班。\n\n请大家提前安排好工作，确保节日期间工作正常运转。\n\n祝大家新春快乐，阖家幸福！', 1, 3, '2025-01-20 09:00:00', 1, 1, 892, '2025-01-20 09:00:00', '2025-01-20 09:00:00');
INSERT INTO `notice` VALUES (3, '关于开展2025年度员工体检的通知', '各位员工：\n\n为保障员工身体健康，体现公司对员工的关怀，公司将于2025年3月15日至3月30日组织年度员工体检。\n\n体检地点：市第一人民医院体检中心\n体检时间：上午8:00-11:30\n\n请各部门员工按照安排的时间段准时参加体检。如有特殊情况无法参加，请提前与人力资源部联系。', 1, 2, '2025-03-01 14:00:00', 1, 4, 567, '2025-03-01 14:00:00', '2025-03-01 14:00:00');
INSERT INTO `notice` VALUES (4, '五一劳动节放假通知', '各位同事：\n\n根据国家法定节假日安排，五一劳动节放假时间为5月1日至5月5日，共5天。4月27日（周日）、5月10日（周六）正常上班。\n\n请大家提前做好工作安排。\n\n祝大家劳动节快乐！', 1, 2, '2025-04-25 10:00:00', 1, 1, 423, '2025-04-25 10:00:00', '2025-04-25 10:00:00');
INSERT INTO `notice` VALUES (5, '技术部2025年Q1技术分享会总结', '2025年第一季度技术分享会已于3月底圆满结束。本次分享会共有5位同事进行了技术分享，主题涵盖Java微服务、Vue3最佳实践、数据库优化等多个方向。\n\n感谢各位讲师的精心准备，感谢所有参与同事的积极互动！\n\n下一季度技术分享会计划于6月份举行，欢迎大家踊跃报名分享！', 3, 1, '2025-04-01 16:00:00', 1, 2, 234, '2025-04-01 16:00:00', '2025-04-01 16:00:00');
INSERT INTO `notice` VALUES (6, '关于下发2025年度培训计划的通知', '各位员工：\n\n为提升员工专业技能和综合素质，公司制定了2025年度培训计划。本年度培训将涵盖专业技能培训、管理能力培训、通用素质培训等多个模块。\n\n请各部门根据工作需要和员工发展需求，合理安排员工参加培训。具体培训时间和安排将提前通知。\n\n如有问题请联系人力资源部。', 2, 2, '2025-02-15 11:00:00', 1, 4, 456, '2025-02-15 11:00:00', '2025-02-15 11:00:00');

SET FOREIGN_KEY_CHECKS = 1;
