-- 校园生活服务平台内容替换脚本
-- 生成时间: 2026-07-13
-- 作用: 替换旧版通告、技术类文章、评论和文章分类为校园服务平台内容
USE `csi_employee`;
DELIMITER //
DROP PROCEDURE IF EXISTS replace_campus_content//
CREATE PROCEDURE replace_campus_content()
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
  START TRANSACTION;

  -- 删除旧企业化文章评论和本脚本旧数据
  DELETE FROM `comment` WHERE `id` BETWEEN 950001 AND 950120 OR `article_id` BETWEEN 940001 AND 940030 OR `article_id` BETWEEN 400001 AND 400030 OR `article_id` IN (1,2,3,4,5,6,7,8);
  -- 删除旧企业化文章和历史演示文章
  DELETE FROM `article` WHERE `id` BETWEEN 940001 AND 940030 OR `id` BETWEEN 400001 AND 400030 OR `id` IN (1,2,3,4,5,6,7,8) OR `title` REGEXP 'Vue3|Spring Boot|Docker|MySQL|产品经理|职场|工作效率|端午节活动|技术|项目优化';
  -- 删除旧企业化文章分类和历史演示分类
  DELETE FROM `article_category` WHERE `id` BETWEEN 92001 AND 92008 OR `id` BETWEEN 90001 AND 90008 OR `id` IN (1,2,3,4,5,6,7,8,9) OR `name` IN ('技术分享','Java开发','前端开发','数据库','Docker','职场心得','产品设计',CONCAT('人力','资源'));
  -- 删除旧企业化通告和历史演示通告
  DELETE FROM `notice` WHERE `id` BETWEEN 930001 AND 930020 OR `id` BETWEEN 300001 AND 300020 OR `id` IN (1,2,3,4,5,6) OR `title` REGEXP CONCAT('员','工|公','司|技术','部|培训|体检|季度|劳动节|春节|CSI','员','工');

  -- 补充校园发布人和学生作者账号，保证 author_id/user_id 有效
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910001,'campus_affairs','123456','学生工作处','student-affairs@campus.local','18800001001','/campus-content/article-placeholder.jpg',NULL,'校园发布账号',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910002,'logistics_center','123456','后勤服务中心','logistics@campus.local','18800001002','/campus-content/article-placeholder.jpg',NULL,'校园发布账号',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910003,'it_center','123456','信息化中心','it@campus.local','18800001003','/campus-content/article-placeholder.jpg',NULL,'校园发布账号',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910004,'library_center','123456','图书馆','library@campus.local','18800001004','/campus-content/article-placeholder.jpg',NULL,'校园发布账号',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910005,'youth_league','123456','校团委','youth@campus.local','18800001005','/campus-content/article-placeholder.jpg',NULL,'校园发布账号',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910006,'academic_office','123456','教务处','academic@campus.local','18800001006','/campus-content/article-placeholder.jpg',NULL,'校园发布账号',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910007,'security_office','123456','校园安全中心','security@campus.local','18800001007','/campus-content/article-placeholder.jpg',NULL,'校园发布账号',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910008,'financial_aid','123456','学生资助中心','aid@campus.local','18800001008','/campus-content/article-placeholder.jpg',NULL,'校园发布账号',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910101,'haifeng_student','123456','海风同学','haifeng@campus.local','18800001101','/campus-content/article-placeholder.jpg',NULL,'学生作者',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910102,'library_volunteer','123456','图书馆志愿队','libvol@campus.local','18800001102','/campus-content/article-placeholder.jpg',NULL,'学生组织',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910103,'north_dorm_notes','123456','北苑生活社','northdorm@campus.local','18800001103','/campus-content/article-placeholder.jpg',NULL,'学生组织',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910104,'green_campus_team','123456','绿岛志愿队','green@campus.local','18800001104','/campus-content/article-placeholder.jpg',NULL,'学生组织',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910105,'study_partner','123456','学习互助小组','study@campus.local','18800001105','/campus-content/article-placeholder.jpg',NULL,'学生组织',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910106,'market_keeper','123456','闲置市集观察员','market@campus.local','18800001106','/campus-content/article-placeholder.jpg',NULL,'学生作者',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910107,'canteen_walk','123456','食堂漫步者','canteen@campus.local','18800001107','/campus-content/article-placeholder.jpg',NULL,'学生作者',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910108,'career_station','123456','就业服务站','career@campus.local','18800001108','/campus-content/article-placeholder.jpg',NULL,'校园组织',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910109,'sports_club','123456','运动场预约小助手','sports@campus.local','18800001109','/campus-content/article-placeholder.jpg',NULL,'校园组织',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;
  INSERT INTO `employee` (`id`,`username`,`password`,`real_name`,`email`,`phone`,`avatar`,`department_id`,`position`,`status`,`created_at`,`updated_at`) VALUES (910110,'freshman_guide','123456','新生向导团','freshman@campus.local','18800001110','/campus-content/article-placeholder.jpg',NULL,'学生组织',1,'2026-04-04 09:00:00','2026-07-12 09:00:00') ON DUPLICATE KEY UPDATE `real_name`=VALUES(`real_name`),`email`=VALUES(`email`),`phone`=VALUES(`phone`),`avatar`=VALUES(`avatar`),`position`=VALUES(`position`),`status`=1;

  -- 校园文章分类
  INSERT INTO `article_category` (`id`,`name`,`parent_id`,`sort`) VALUES (92001,'校园生活',NULL,1);
  INSERT INTO `article_category` (`id`,`name`,`parent_id`,`sort`) VALUES (92002,'学习互助',NULL,2);
  INSERT INTO `article_category` (`id`,`name`,`parent_id`,`sort`) VALUES (92003,'社团活动',NULL,3);
  INSERT INTO `article_category` (`id`,`name`,`parent_id`,`sort`) VALUES (92004,'志愿服务',NULL,4);
  INSERT INTO `article_category` (`id`,`name`,`parent_id`,`sort`) VALUES (92005,'二手经验',NULL,5);
  INSERT INTO `article_category` (`id`,`name`,`parent_id`,`sort`) VALUES (92006,'新生指南',NULL,6);
  INSERT INTO `article_category` (`id`,`name`,`parent_id`,`sort`) VALUES (92007,'实习就业',NULL,7);
  INSERT INTO `article_category` (`id`,`name`,`parent_id`,`sort`) VALUES (92008,'生活攻略',NULL,8);

  -- 校园通告 20 条
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930001,'关于校园网络设备维护的通知','7月15日22:00至7月16日02:00，信息化中心将对教学楼、图书馆和学生宿舍区域的核心网络设备进行维护。维护期间校园网可能出现短时中断，请正在进行线上学习、资料上传或远程会议的同学提前保存资料。维护完成后如仍无法联网，可通过校园服务平台提交网络报修，信息化中心会按宿舍楼和教学区域分批处理。',1,2,'2026-07-08 10:07:00',1,910003,326,'2026-07-08 10:07:00','2026-07-08 10:07:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930002,'学生宿舍北区停水检修提醒','7月18日09:00至13:00，后勤服务中心将对北区学生宿舍供水管线进行检修，涉及1至4号宿舍楼。请相关楼栋同学提前储备用水，检修期间不要开启洗衣机和热水设备。若恢复供水后发现水压异常或管道渗漏，请及时在平台选择校园报修提交楼栋、房间号和联系方式。',1,3,'2026-07-04 11:14:00',1,910002,482,'2026-07-04 11:14:00','2026-07-04 11:14:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930003,'暑假期间图书馆开放安排','暑假期间图书馆主馆一至三层阅览区每日08:30至21:00开放，自习预约系统正常使用。特藏阅览室、研讨间和电子阅览区实行预约开放，入馆同学须携带校园卡并保持座位整洁。需要归还图书的同学可使用一楼自助还书机，假期内产生的借阅咨询可通过平台留言。',2,2,'2026-07-01 12:21:00',1,910004,518,'2026-07-01 12:21:00','2026-07-01 12:21:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930004,'食堂晚餐营业时间临时调整','因暑期留校学生人数变化，第一食堂晚餐营业时间自7月20日起调整为17:00至19:30，第二食堂保留部分窗口至20:30。请同学们根据课程、实习和值班安排错峰就餐。若有代买、病号餐或特殊饮食需求，可在校园服务平台发布需求，服务人员接单后按约定地点送达。',1,1,'2026-06-25 13:28:00',1,910002,276,'2026-06-25 13:28:00','2026-06-25 13:28:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930005,'校园快递服务点营业时间调整','为配合暑期快递量变化，校门口快递服务点自7月22日起营业时间调整为09:30至18:30，智能柜仍可24小时取件。大件包裹请在营业时间内领取，易碎物品请现场验收。需要代取服务的同学请在平台准确填写取件码、服务点和送达地点，避免信息不完整导致延误。',2,1,'2026-06-22 14:35:00',1,910002,365,'2026-06-22 14:35:00','2026-06-22 14:35:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930006,'2026年秋季社团招新预告','校团委计划于9月初组织秋季社团集中招新，参与社团包括公益实践、体育运动、语言文化、艺术创作和创新创业等方向。各社团可提前在平台社区发布招新介绍、活动照片和报名方式。新生可先关注感兴趣的社团文章，正式报名通道开放后再提交申请。',3,1,'2026-06-16 15:42:00',1,910005,602,'2026-06-16 15:42:00','2026-06-16 15:42:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930007,'暑期留校学生安全须知','暑期留校期间，请同学们遵守宿舍管理要求，不私拉电线、不使用违规电器，离开房间时关闭电源和门窗。晚间外出请结伴同行并保持通讯畅通。遇到门禁、照明、网络或水电问题，可通过校园服务平台提交报修或联系值班老师。紧急情况请第一时间拨打校园安保电话。',1,3,'2026-06-12 16:49:00',1,910007,744,'2026-06-12 16:49:00','2026-06-12 16:49:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930008,'秋季教材领取安排','2026年秋季教材将于8月28日至8月31日在教学楼A区一层发放。请各班学习委员按学院通知分批领取，个人补领时间为9月1日14:00至17:00。领取时请核对教材名称、数量和班级信息，发现缺页、破损或错领可现场登记，后续补换信息将在平台通告中更新。',1,2,'2026-06-07 09:56:00',1,910006,291,'2026-06-07 09:56:00','2026-06-07 09:56:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930009,'校园志愿服务报名开启','本学期校园迎新志愿服务报名已开启，服务内容包括校门引导、宿舍路线指引、行李协助和信息咨询。报名对象为全校在读学生，报名截止时间为8月20日18:00。通过审核的同学需参加统一培训，志愿时长将在活动结束后统一录入。欢迎有时间、有耐心的同学加入。',2,1,'2026-06-01 10:03:00',1,910005,389,'2026-06-01 10:03:00','2026-06-01 10:03:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930010,'体育场馆预约规则更新','为提高场馆使用效率，体育馆羽毛球场、篮球半场和健身房自8月1日起实行分时预约。每名同学每日最多预约两个时段，预约后请按时到场签到。连续两次爽约将暂停一周预约权限。团体活动请提前三天提交申请，场地确认结果会通过平台通知。',2,1,'2026-05-28 11:10:00',1,910109,411,'2026-05-28 11:10:00','2026-05-28 11:10:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930011,'校园失物招领集中登记提醒','近期图书馆、食堂和操场拾获校园卡、耳机、水杯等物品较多。请遗失物品的同学到校园安全中心登记核对，也可在平台查看失物招领信息。领取时需说明遗失时间、地点和物品特征。拾获物品的同学可交至各楼宇值班点，感谢大家共同维护校园秩序。',1,1,'2026-05-24 12:17:00',1,910007,233,'2026-05-24 12:17:00','2026-05-24 12:17:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930012,'奖助学金申请材料提交提醒','本学年奖助学金申请材料提交时间为8月5日至8月18日。申请同学需准备成绩证明、家庭情况说明、获奖证明等材料，并按学院要求提交纸质版和电子版。逾期系统将关闭补交入口。材料审核期间请保持电话畅通，相关进度可在平台通告和学院通知中查看。',1,2,'2026-05-19 13:24:00',1,910008,526,'2026-05-19 13:24:00','2026-05-19 13:24:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930013,'毕业生校园账号停用说明','2026届毕业生校园统一身份认证账号将于8月31日后转为校友访问状态，校园网、图书借阅和部分业务系统权限将同步调整。请毕业生在停用前备份网盘资料、邮箱附件和电子成绩单。确需延长访问权限的同学，请向学院提交说明并由学院统一报送信息化中心。',2,2,'2026-05-14 14:31:00',1,910003,347,'2026-05-14 14:31:00','2026-05-14 14:31:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930014,'教学楼部分教室临时调整','因教学楼B区部分教室进行投影设备检修，7月16日至7月19日期间B203、B204、B305课程临时调整至A区对应教室。请相关任课教师和同学以教务系统课表为准，提前确认上课地点。若遇到设备无法使用，请通过平台提交教室设备报修。',1,2,'2026-05-11 15:38:00',1,910006,218,'2026-05-11 15:38:00','2026-05-11 15:38:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930015,'图书馆研讨间预约开放通知','图书馆二层研讨间预约功能已恢复开放，支持2至8人学习小组使用。预约人需在使用前十分钟到馆签到，使用结束后请带走个人物品并恢复桌椅摆放。研讨间仅用于学习讨论和项目交流，不得进行商业活动或长时间占座。',2,1,'2026-05-07 16:45:00',1,910004,305,'2026-05-07 16:45:00','2026-05-07 16:45:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930016,'校园卡补办窗口暑期安排','暑期校园卡补办窗口每周一、三、五09:00至11:30开放，地点为学生事务中心一楼。补办时请携带身份证或学生证，卡片遗失后建议及时冻结余额。无法到场的同学可委托同班同学代办，需提供本人授权说明和有效证件照片。',1,1,'2026-05-04 09:52:00',1,910001,257,'2026-05-04 09:52:00','2026-05-04 09:52:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930017,'迎新期间校内交通管制公告','迎新期间，校门至学生宿舍主干道将分时段实施交通管制。8月30日至9月1日每日07:00至18:00，社会车辆须按指定路线临停即走，校内电动车请避开迎新通道。志愿者和工作人员需佩戴工作证。请师生合理安排出行路线，共同保障新生报到秩序。',2,3,'2026-05-01 10:59:00',1,910007,621,'2026-05-01 10:59:00','2026-05-01 10:59:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930018,'心理健康咨询预约方式更新','学生心理健康中心预约方式已更新，同学可通过学院辅导员、电话预约或校园服务平台留言预约。咨询内容严格保密，服务对象为全校在读学生。若出现持续失眠、情绪低落或学习压力过大等情况，建议及时寻求帮助。预约成功后请按时到达咨询室。',1,1,'2026-04-27 11:06:00',1,910001,288,'2026-04-27 11:06:00','2026-04-27 11:06:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930019,'校园二手市集线下交流日','校团委将于7月27日16:00至19:00在生活广场组织校园二手市集线下交流日，鼓励同学们带来闲置书籍、宿舍小物和学习用品进行交换。参与同学需提前登记摊位，现场不得销售危险物品、食品和来源不明商品。线上交易仍建议通过平台保留沟通记录。',3,1,'2026-04-22 12:13:00',1,910005,459,'2026-04-22 12:13:00','2026-04-22 12:13:00');
  INSERT INTO `notice` (`id`,`title`,`content`,`type`,`priority`,`publish_time`,`status`,`author_id`,`view_count`,`created_at`,`updated_at`) VALUES (930020,'暑期教室自习开放区域说明','暑期开放自习教室为教学楼A101、A102、A201和图书馆一层公共阅览区，开放时间为08:00至22:00。请同学们保持安静，不用书包长期占座，离开时带走垃圾和个人物品。若发现空调、照明或桌椅损坏，请通过平台提交维修需求。',2,1,'2026-04-16 13:20:00',1,910006,392,'2026-04-16 13:20:00','2026-04-16 13:20:00');

  -- 校园文章 30 条
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940001,'新生宿舍入住准备清单','新生报到前，最怕的不是东西少带，而是带了一堆用不上的物品。建议先确认宿舍床铺尺寸、衣柜空间和学院报到流程，再根据实际需要准备床垫、床单、衣架、收纳盒、拖鞋和常用药品。电器类物品要遵守宿舍管理要求，不要携带违规大功率设备。

报到当天可以把证件、录取材料和校园卡放在随身包里，行李箱只放生活用品，避免在报到点反复翻找。若家长车辆无法进入宿舍区，可提前查看校内接驳点，必要时通过校园服务平台发布行李协助需求。

入住后先检查门锁、灯具、水龙头、床板和网络接口，如发现损坏及时拍照并提交宿舍报修。室友到齐后，可以共同约定卫生值日、安静时间和公共区域使用规则。好的宿舍生活不是一天形成的，但从第一天就把沟通和规则说清楚，会让后面的相处轻松很多。','从床品尺寸到插排收纳，再到报到当天的路线确认，这份清单整理了新生入住前最容易遗漏的准备事项。','/campus-content/campus-dorm.jpg',910110,92006,141,18,1,'2026-06-28 09:11:00','2026-06-29 11:13:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940002,'如何高效使用校园图书馆','很多同学只在考试周才想到图书馆，其实平时用好图书馆，可以省下不少找资料和复习的时间。进入图书馆前，建议先在系统里查看座位余量，避开上午十点和下午三点的高峰。需要小组讨论时，不要在普通阅览区低声争论，可以提前预约研讨间。

查资料时，可以从馆藏检索开始，再使用学校购买的中文期刊、电子书和论文数据库。第一次使用数据库可能会觉得复杂，图书馆主页通常有检索指南，也可以向咨询台老师求助。做课程论文时，尽量保留检索关键词和引用来源，后期整理参考文献会方便很多。

离开座位超过规定时间要及时释放座位，不要用书包长时间占位。图书归还可以使用自助机，遇到逾期、破损或找不到书的情况，及时和工作人员沟通。图书馆是大家共享的学习空间，安静、整洁和守时，就是对其他同学最大的友好。','图书馆不只是借书的地方，预约座位、数据库检索、研讨间和自助打印都能帮你提高学习效率。','/campus-content/campus-library.jpg',910102,92002,236,34,1,'2026-06-20 10:22:00','2026-06-21 12:26:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940003,'校园二手交易避坑指南','校园二手交易的优点是距离近、沟通方便，但也不能只看一句“几乎全新”就直接付款。交易前建议让对方提供实拍图、购买时间、使用频率和明显瑕疵说明。电子产品要确认电池、屏幕、充电口和配件是否正常，教材和资料要确认版本是否与课程一致。

价格方面，可以参考原价、使用时间和同类平台价格，不要因为急用就忽略明显偏高的报价。交易地点建议选择宿舍楼下、图书馆门口或生活广场等公共区域，贵重物品最好当面验货后再付款。

如果通过平台联系，尽量保留聊天记录、订单信息和交付照片。发现描述与实物差距过大时，要冷静沟通，不要私下争吵。校园闲置交易的本质是互相方便，诚实描述、合理定价、当面确认，能让这件事变得更轻松也更安全。','闲置交易可以省钱也能减少浪费，但交易前确认物品状态、价格和交付方式很重要。','/campus-content/campus-market.jpg',910106,92005,328,41,1,'2026-06-12 11:33:00','2026-06-13 13:39:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940004,'大学生志愿服务活动纪实','迎新那天的校园总是格外忙碌，校门口、报到点、宿舍楼和快递服务点都需要志愿者协助。我们小组负责从校门到宿舍区的路线引导，最常被问到的问题是“学院报到点在哪”“校园卡在哪里领”“行李可以放哪里”。看似简单的问题，对第一次进校的新生来说都很重要。

为了减少拥堵，我们提前熟悉了校内路线，把常见地点做成便签图，还在服务台准备了饮用水和临时雨具。遇到行动不便或行李较多的同学，大家会轮流帮忙送到宿舍楼下。服务结束时虽然很累，但看到新生和家长说谢谢，会觉得这几个小时非常值得。

志愿服务不是口号，它往往发生在很小的动作里：指一次路、搬一个箱子、解释一遍流程。校园服务平台后续也可以把志愿报名、任务安排和时长记录接入进来，让更多同学参与到可持续的校园互助中。','一次迎新志愿服务从路线指引开始，也让参与者重新理解校园互助和公共服务的意义。','/campus-content/campus-volunteer.jpg',910104,92004,187,29,1,'2026-06-02 12:44:00','2026-06-03 14:52:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940005,'期末复习时间安排方法','期末复习最容易出现的问题，是把所有课程都放到最后一周处理。建议先把课程按难度和考试时间排序，分成“需要理解”“需要背诵”“需要刷题”三类。需要理解的课程尽早开始，先补齐概念和例题；需要背诵的内容可以拆成每天固定量；需要刷题的课程要留出订正时间。

每天安排任务时，不要写“复习高数”这种大目标，可以改成“完成第三章错题整理”“背完两页名词解释”。任务越具体，越容易判断是否完成。学习地点也要根据状态选择，精力好时去图书馆做难题，状态一般时在宿舍整理笔记。

复习期间要保留休息和运动时间。连续熬夜会让第二天效率下降，最后反而记不住。考试前一天重点看错题、公式和老师强调过的内容，不要临时打开全新资料。稳定的节奏比临时冲刺更可靠。','期末复习不要只靠熬夜，把课程分层、任务拆小、留出回顾时间，效率会稳定很多。','/campus-content/campus-study.jpg',910105,92002,421,56,1,'2026-05-06 13:55:00','2026-05-07 15:05:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940006,'校园跑腿服务使用指南','校园跑腿服务适合处理一些距离近但自己暂时不方便完成的小事，例如快递代取、资料递送、食堂帮买和临时物品转交。发布需求时，最重要的是信息完整：取件地点、送达地点、期望时间、联系方式和注意事项都要写清楚。

如果是快递代取，建议只提供必要取件信息，不要把个人隐私截图全部发出。物品较贵或易碎时，需要在说明里提醒服务人员当面确认。食堂帮买则要写明窗口、菜品、忌口和可接受替代方案。

接单后可以通过平台查看订单状态，遇到时间变化及时沟通。服务完成后认真评价，不只是给服务人员反馈，也能帮助后续同学判断服务质量。跑腿服务的核心是信任，清楚描述需求、准时确认交付，会让双方体验都更好。','发布代取、代送或代买需求时，把地点、时间和物品信息写清楚，接单会更顺利。','/campus-content/campus-express.jpg',910101,92008,215,27,1,'2026-07-01 14:06:00','2026-07-02 16:18:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940007,'宿舍网络常见问题解决办法','宿舍网络出现问题时，可以先确认是不是个别设备异常。手机和电脑都无法联网，可能是楼层网络或认证系统问题；只有一台设备异常，则先检查无线开关、IP设置和浏览器认证页面。很多同学登录认证后直接关闭页面，后续掉线时不知道原因，其实重新打开认证入口就能恢复。

如果提示账号在线数量已满，可以退出其他设备或等待系统同步。信号弱时，尽量避开墙角和金属遮挡区域，不要私接路由器影响楼层网络稳定。

需要报修时，请写清宿舍楼、房间号、网络类型、错误提示和出现时间，最好附上截图。信息越完整，信息化中心越容易判断是账号问题、线路问题还是设备问题。平台报修会保留处理记录，也方便后续跟进。','网络断连、认证失败和信号弱是宿舍常见问题，先排查设备再提交报修能节省处理时间。','/campus-content/campus-dorm.jpg',910003,92008,302,33,1,'2026-06-24 15:17:00','2026-06-25 17:31:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940008,'食堂错峰就餐攻略','食堂高峰通常集中在上午最后一节课后和傍晚六点前后。如果课程允许，可以提前十分钟或延后半小时就餐，排队体验会好很多。第一食堂适合快速解决主食，第二食堂窗口更分散，适合和同学边走边选。

想减少选择时间，可以提前收藏常去窗口，熟悉每个窗口的出餐速度。遇到雨天、考试周和大型活动，外带人数会增加，建议提前下单或选择人少的楼层。

如果自己正在开会、值班或身体不舒服，可以通过平台发布食堂帮买需求。需求说明里写清窗口、菜品、口味、预算和送达地点，能减少来回确认。错峰不是为了赶时间，而是让吃饭这件小事更从容。','错开下课后半小时，提前确认窗口和菜品，可以明显减少排队时间。','/campus-content/campus-canteen.jpg',910107,92008,199,24,1,'2026-07-05 16:28:00','2026-07-06 18:44:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940009,'学生社团招新体验分享','第一次参加社团招新，很容易被热闹的摊位和精美海报吸引。但真正决定你能否长期参与的，往往是活动频率、训练时间和成员氛围。建议先列出自己感兴趣的方向，再去现场和学长学姐聊具体活动内容。

如果一个社团每周活动两到三次，而你的课程和兼职已经很满，就要认真考虑时间是否允许。也可以先参加体验活动，再决定是否正式加入。不要因为朋友加入就跟着报名，社团应该服务于你的兴趣和成长。

报名后，建议主动参与一次完整活动，看看自己是否适应团队节奏。社团能带来朋友、能力和作品，但前提是你真的愿意投入。选择少而合适的社团，比一次报很多最后都不去更有价值。','社团招新不只是看海报，提前了解活动频率和自己的时间安排，选择会更稳。','/campus-content/campus-club.jpg',910101,92003,267,35,1,'2026-06-21 17:39:00','2026-06-22 10:57:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940010,'毕业季闲置物品处理建议','毕业季整理宿舍时，很多人会发现自己攒了太多书、收纳盒、小家电和生活用品。建议先按三类处理：状态较新的物品可以放到校园二手区出售；适合新生使用但价值不高的物品可以赠送；破损或无法继续使用的物品按学校回收点要求处理。

发布闲置时，标题写清品牌、规格和使用情况，图片尽量拍到细节。价格不要设置得过高，毕业季时间紧，合理定价更容易成交。大件物品可以约在宿舍楼下交易，避免搬运太远。

离校前一周是交易高峰，建议提前整理，不要等到退宿当天才处理。闲置流转不仅能回收一部分成本，也能让后来同学少花钱、少浪费。','毕业离校前整理闲置，按可出售、可赠送、可回收分类处理，会轻松很多。','/campus-content/campus-market.jpg',910106,92005,356,47,1,'2026-06-06 08:50:00','2026-06-07 11:10:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940011,'一次校园公益活动记录','上个月，我们参加了一次校园公益活动，主题是旧书整理和社区陪伴。上午的任务是在图书捐赠点分类整理教材、文学书和儿童读物，下午则把适合阅读推广的书带到社区活动室。

整理旧书看起来简单，其实需要判断版本、破损程度和适用年龄。大家分工后效率明显提高，有人负责登记，有人负责擦拭，有人负责打包。下午的阅读陪伴环节更考验耐心，我们和小朋友一起读故事，也帮老人整理手机里的常用服务入口。

这次活动让我意识到，公益不是遥远的事情，它可以从一本书、一次陪伴开始。校园平台如果能把公益活动发布、报名、签到和反馈串起来，会让更多同学更容易参与。','从旧书整理到社区陪伴，校园公益活动让大家看到专业学习之外的另一种连接。','/campus-content/campus-volunteer.jpg',910104,92004,178,21,1,'2026-05-25 09:01:00','2026-05-26 12:23:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940012,'如何安全完成校园闲置交易','校园闲置交易虽然发生在熟悉的环境里，也要保持基本安全意识。首先，交易地点尽量选择生活广场、宿舍楼下、图书馆门口等人流较多的位置，不建议到陌生宿舍或偏僻区域单独交易。

其次，付款前要验货。电子产品检查开机、充电、屏幕和配件；衣物检查尺码和瑕疵；书籍资料检查版本和页码。卖家也要如实说明使用情况，不要故意隐藏问题。

最后，尽量通过平台沟通，保留价格、时间、地点和物品状态记录。若交易后出现争议，清楚的沟通记录能帮助双方解决问题。安全交易不是不信任，而是让双方都更放心。','校园交易距离近，但仍要注意公共地点、验货付款和沟通记录。','/campus-content/campus-market.jpg',910007,92005,239,30,1,'2026-06-17 10:12:00','2026-06-18 13:36:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940013,'校园报修提交要点','宿舍门锁、水电、网络、桌椅和公共照明问题都可以通过平台提交报修。很多报修处理慢，并不是工作人员不处理，而是信息不完整。例如只写“灯坏了”，却没有楼栋、房间、具体位置和可联系时间，工作人员就需要反复确认。

建议报修时使用“地点+问题+影响”的写法，例如“3号宿舍楼502卫生间水龙头持续漏水，影响洗漱”。如果能上传照片，尽量拍清楚故障位置和整体环境。

提交后注意查看处理状态，维修人员联系时及时接听电话。若问题已自行解决，也可以主动取消或补充说明。清楚的报修信息能减少沟通成本，也能让后勤服务更快到位。','报修时写清位置、故障现象和可联系时间，处理速度通常会更快。','/campus-content/campus-dorm.jpg',910002,92008,184,19,1,'2026-07-08 11:23:00','2026-07-09 14:49:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940014,'图书馆自习座位使用礼仪','图书馆座位紧张时，最影响体验的不是人多，而是长期占座。预约座位后请按时到馆签到，临时离开要按规则保留座位，长时间离开则及时释放。用书包、水杯占座一整天，对其他同学并不公平。

自习区请保持安静，电话可以到走廊或指定区域接听。键盘声音较大的同学建议使用静音键盘或选择讨论区。饮料和简单零食要注意卫生，不要把气味重的食物带进阅览区。

离开时带走草稿纸、纸巾和水瓶，把桌面恢复干净。图书馆的秩序不是靠提醒维持，而是靠每个使用者的自觉。','安静、守时、不占座，是图书馆里最朴素也最重要的规则。','/campus-content/campus-library.jpg',910102,92002,291,44,1,'2026-06-30 12:34:00','2026-07-01 15:02:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940015,'课程资料共享注意事项','课程资料共享能帮助同学节省整理时间，但也要注意边界。老师课件、课堂录音、电子教材和习题答案并不都适合公开传播。分享前应确认资料来源，涉及版权或个人信息的内容不要随意上传。

共享笔记时，可以标明课程名称、授课学期、适用章节和自己的整理方式，方便后来同学判断是否适合。收到资料的同学也不要盲目依赖，最好结合教材和课堂要求重新整理。

如果在平台发布学习互助需求，建议把问题描述清楚，例如“想找高数第三章极限题型整理”，比“求资料”更容易得到有效帮助。共享的目的不是偷懒，而是让学习资源流动起来。','共享资料前先确认来源和版本，不传播侵权内容，也不把个人信息外泄。','/campus-content/campus-study.jpg',910105,92002,173,16,1,'2026-07-02 13:45:00','2026-07-03 16:15:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940016,'校园服务评价怎么写更有用','服务完成后，很多同学只点一个星级就结束了。其实一条具体评价能帮助后来用户判断，也能让服务人员知道哪里做得好。评价时可以从三个方面写：响应速度、沟通态度和完成质量。

例如快递代取，可以说明是否准时、包装是否完好；宿舍报修可以说明问题是否解决、现场是否整洁；学习互助可以说明讲解是否清楚、资料是否有用。不要因为个人情绪写夸张评价，也不要泄露他人电话、宿舍号等隐私。

平台评价越真实，服务质量越容易提升。对认真完成服务的人，具体肯定比一句“不错”更有价值。','评价不是随手打分，写清速度、沟通和完成质量，能帮助平台改进服务。','/campus-content/campus-study.jpg',910101,92008,138,12,1,'2026-07-10 14:56:00','2026-07-11 17:28:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940017,'课堂签到入口使用说明','平台里的课堂签到功能主要用于老师组织课堂出勤、活动集合和临时点名。学生进入签到页面后，应根据老师要求在规定时间内完成操作，不要代签或重复提交。若因网络原因无法打开页面，可以先向老师说明，再尝试刷新或切换网络。

管理员或教师可以查看签到记录，了解班级出勤情况。对学生来说，签到记录也能帮助回顾自己近期课堂参与情况。

需要注意的是，签到功能只是教学管理的一部分，不应被当作唯一评价依据。系统保留记录，是为了减少纸质登记和人工统计，让课堂流程更顺畅。','课堂签到保留教学使用场景，进入页面后按老师要求完成签到或查看记录。','/campus-content/campus-study.jpg',910006,92008,166,14,1,'2026-07-06 15:07:00','2026-07-07 18:41:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940018,'校园快递代取信息怎么填','发布快递代取需求时，最关键的是信息准确。标题可以写“南门快递点代取到3号宿舍”，说明里写清取件码、包裹大小、是否易碎、期望送达时间和联系电话。若包裹需要身份证或人脸核验，就不适合委托代取。

为了保护隐私，不建议把完整快递短信截图直接发到公开区域，可以只填写必要字段。送达地点尽量选择宿舍楼下、学院楼门口等方便确认的位置。

收到包裹后当面检查外包装，确认无误再完成订单。服务人员如果发现包裹异常，也应及时拍照沟通。信息写得清楚，双方都会省心。','取件码、服务点、送达楼栋和联系方式写完整，代取体验会稳定很多。','/campus-content/campus-express.jpg',910101,92008,248,27,1,'2026-06-27 16:18:00','2026-06-28 10:54:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940019,'社团活动报名前要看什么','校园社团活动类型很多，有讲座、比赛、体验课、公益服务和户外活动。报名之前，建议先看清活动时间是否和课程冲突，地点是否需要提前到达，是否有人数限制，以及是否需要自带材料。

如果活动需要缴纳材料费，要确认费用用途和退款规则。户外活动还要关注天气、交通和安全说明。报名成功后如果临时不能参加，尽量提前取消，把名额留给其他同学。

一个活动是否值得参加，不只看海报好不好看，还要看它是否符合你的兴趣和时间安排。认真报名、准时参加，是对组织者和其他参与者的尊重。','报名活动前先看时间、地点、人数限制和是否需要自带材料。','/campus-content/campus-club.jpg',910005,92003,183,25,1,'2026-06-23 17:29:00','2026-06-24 11:07:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940020,'宿舍公共空间整理小建议','宿舍公共空间最容易引发矛盾，比如外卖盒放太久、鞋架混乱、阳台堆满纸箱、卫生间用品没有归位。解决这些问题并不需要复杂制度，关键是大家先约定基本规则。

可以把公共区域分成几个部分：门口、阳台、卫生间、桌面和垃圾桶。每个区域明确什么能放、放多久、谁负责清理。值日表不一定要很正式，但要保证每个人都有参与。

遇到问题时，尽量先沟通具体事情，不要上升到个人态度。宿舍是每天都要回去的地方，干净、安静和互相体谅，会让生活舒服很多。','公共桌面、阳台和卫生间保持清爽，宿舍关系会少很多摩擦。','/campus-content/campus-dorm.jpg',910103,92001,112,9,1,'2026-07-09 08:40:00','2026-07-10 12:20:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940021,'校内常用地址收藏方法','平台里的常用地址功能适合保存宿舍楼、教学楼、实验室、快递服务点和常用集合地点。第一次使用时，可以把地址写得具体一些，例如“3号宿舍楼东门”或“教学楼A区一层大厅”，这样服务人员更容易找到。

如果宿舍搬迁、课程教室变化或联系方式更换，要及时更新地址。不要把他人的电话作为自己的常用联系方式，也不要在公开备注里写过多隐私信息。

常用地址看起来只是一个小功能，但在发布需求、报修、跑腿配送时能减少很多重复输入。越是常用的小信息，越值得提前整理好。','把宿舍、教学楼和快递点提前保存，下单或报修时不用重复填写。','/campus-content/campus-library.jpg',910101,92001,126,11,1,'2026-07-11 09:51:00','2026-07-12 13:33:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940022,'学生兼职信息辨别提醒','临近假期，兼职信息会明显增多。看到“高薪日结”“无需经验”“先交押金”等描述时，一定要提高警惕。正规兼职通常会说明工作地点、工作内容、时间安排、薪酬结算方式和联系人单位。

不要为了报名随意发送身份证、银行卡、学生证照片，也不要提前缴纳培训费、服装费或保证金。涉及线下面试时，尽量选择白天和公共场所，必要时告知同学或家人行程。

学校就业服务站和学院发布的实习兼职信息相对更可靠。遇到可疑信息，可以向辅导员或就业服务站咨询。赚钱很重要，但安全和个人信息保护更重要。','校内外兼职要核实发布来源，不提前缴费，不随意提交证件照片。','/campus-content/campus-career.jpg',910108,92007,205,23,1,'2026-06-15 10:02:00','2026-06-16 14:46:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940023,'实习简历准备从哪里开始','准备实习简历时，很多同学会写“认真负责、学习能力强、沟通能力好”，但这些词如果没有具体经历支撑，说服力并不强。建议先整理自己的课程项目、社团经历、竞赛经历、志愿服务和兼职经历，再从中筛选与岗位相关的内容。

每段经历尽量写清背景、你做了什么、用了什么方法、结果如何。例如“负责活动报名统计，整理300名参与者信息，设计表格减少重复登记”，比“参与活动组织”更具体。

简历排版保持一页为主，联系方式清楚，文件名使用“姓名+岗位+学校”。投递前让同学或老师帮忙看一遍错别字和逻辑。简历不是越花哨越好，清楚、真实、可验证最重要。','简历先写清教育经历、项目经历和可证明能力，不要堆空泛形容词。','/campus-content/campus-career.jpg',910108,92007,312,39,1,'2026-06-10 11:13:00','2026-06-11 15:59:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940024,'校园公益时长记录说明','志愿服务时长通常需要报名、签到、服务确认和活动反馈几个环节。报名成功后，请关注活动通知，按要求准时到达集合地点。活动现场签到不要代签，服务结束后也要确认签退，避免后续统计缺失。

如果活动中途因特殊原因离开，应主动向负责人说明。服务结束后的反馈表不是形式，它能帮助组织者改进流程，也能记录你在活动中的实际参与情况。

平台后续会逐步整合志愿报名和时长查询，减少纸质表格传递。对参与者来说，及时确认每个环节，就是保护自己的服务记录。','参与志愿服务后及时确认签到和反馈，便于后续统一记录时长。','/campus-content/campus-volunteer.jpg',910104,92004,143,17,1,'2026-07-07 12:24:00','2026-07-08 16:12:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940025,'雨天校园出行小贴士','雨天校园最容易拥堵的地方是食堂门口、宿舍楼下和快递服务点。出门前可以先看天气和课程地点，尽量提前十分钟出发。骑车同学要放慢速度，避开积水路段，雨衣和书包防水袋比临时打伞更稳妥。

如果需要代取快递或帮买餐食，发布时间要比平时提前一些，并在说明里写清物品是否怕水。服务人员也应注意包装保护和路面安全，不要为了赶时间冒险。

雨天会让校园生活多一点不便，但提前准备、互相体谅，很多小问题都能顺利解决。','雨天路滑、外卖和快递也容易延迟，提前安排会少很多慌乱。','/campus-content/campus-stadium.jpg',910103,92001,97,8,1,'2026-07-12 13:35:00','2026-07-13 09:01:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940026,'体育场地预约经验分享','羽毛球场、篮球半场和健身房在傍晚时段最难约。想提高成功率，可以提前关注开放时间，在系统放号后尽快预约。多人活动最好先确定参与人数，再选择合适场地，避免预约过大或过小。

预约成功后请按时到场签到，不要把场地长期空置。如果临时有事，及时取消，让其他同学有机会使用。遇到设备损坏、灯光异常或场地积水，可以向场馆工作人员说明，也可以通过平台提交反馈。

公共场地的公平使用靠规则，也靠大家自觉。准时、守约、用完恢复场地，是最基本的运动礼仪。','热门场地提前预约，取消也要及时操作，大家都能更公平地使用资源。','/campus-content/campus-stadium.jpg',910109,92001,154,20,1,'2026-07-03 14:46:00','2026-07-04 18:38:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940027,'如何写清楚学习互助需求','发布学习互助需求时，很多同学只写“求高数辅导”或“有没有人教一下”，这样的信息太宽泛，别人很难判断能不能帮。更好的写法是说明课程名称、章节范围、具体问题、希望线上还是线下、预计用多长时间。

例如“想请同学讲解线性代数矩阵对角化部分，主要卡在例题第三步，今晚图书馆或线上都可以”。这样的需求更容易匹配到合适的人。

接受帮助后，也要提前准备教材、笔记和问题列表，不要把时间都用在翻资料上。学习互助不是替你完成作业，而是帮你理解方法。需求越清楚，互助越高效。','描述课程、章节、卡住的问题和期望帮助方式，比一句“求辅导”更有效。','/campus-content/campus-study.jpg',910105,92002,187,22,1,'2026-06-26 15:57:00','2026-06-27 10:51:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940028,'校园生活服务平台使用建议','校园生活服务平台把服务下单、通告查看、社区文章和课堂签到放在同一个入口。未登录时可以浏览公开内容，注册登录后才能发布需求、管理订单和参与互动。这样的设计可以保护个人信息，也能保证服务流程有记录可追踪。

第一次使用时，建议先完善联系方式和常用地址，再浏览服务列表。需要帮助时选择对应服务，填写标题、地点、时间和说明。服务完成后及时确认和评价。

通告页面适合查看学校和各单位发布的信息，文章页面则更偏经验分享。平台不是简单的后台管理页面，而是把校园里的具体需求和可提供帮助的人连接起来。越多人规范使用，平台越能发挥价值。','服务、通告、文章和签到都集中在同一入口，按场景使用会更方便。','/campus-content/article-placeholder.jpg',910001,92008,221,29,1,'2026-06-29 16:08:00','2026-06-30 11:04:00');
  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940029,'校内资料打印和装订提醒','期末和论文提交前，打印店经常排队。打印前建议先把文件转成PDF，确认页码、字体和图片是否正常显示。需要双面打印、彩印或装订时，在文件名或备注里写清楚，避免现场反复沟通。

如果是课程资料或小组报告，最好提前一天打印，不要卡在上课前十分钟。多人共用一份材料时，可以先确认份数和分发方式。

平台后续可以把资料代送和打印需求结合起来，但无论线上还是线下，文件清楚、要求明确，才是减少出错的关键。','打印资料前确认页数、单双面和装订方式，避免临时排队返工。','/campus-content/campus-study.jpg',910101,92001,132,13,1,'2026-07-04 17:19:00','2026-07-05 12:17:00');

  -- 文章评论 120 条，每篇文章 4 条，关联有效文章和用户
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950001,940001,910102,'看完《新生宿舍入住准备清单》很有收获，准备按里面的方法试一下。',NULL,3,1,'2026-06-28 12:05:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950002,940001,910103,'收藏了，开学前照着检查一遍应该能少漏不少东西。',NULL,5,1,'2026-06-29 13:14:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950003,940001,910104,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,7,1,'2026-06-30 14:23:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950004,940001,910105,'希望平台以后能把这些入口放得更明显，新生会更容易找到。',NULL,9,1,'2026-07-01 15:32:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950005,940002,910103,'看完《如何高效使用校园图书馆》很有收获，准备按里面的方法试一下。',NULL,6,1,'2026-06-20 12:10:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950006,940002,910104,'建议再补充一下办理时间，有些窗口中午是不开放的。',NULL,8,1,'2026-06-21 13:19:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950007,940002,910105,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,10,1,'2026-06-22 14:28:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950008,940002,910106,'这篇适合转给班群，很多同学应该都会用得上。',NULL,12,1,'2026-06-23 15:37:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950009,940003,910104,'看完《校园二手交易避坑指南》很有收获，准备按里面的方法试一下。',NULL,9,1,'2026-06-12 12:15:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950010,940003,910105,'写得很具体，尤其是安全和隐私那部分，确实容易被忽略。',NULL,11,1,'2026-06-13 13:24:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950011,940003,910106,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,13,1,'2026-06-14 14:33:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950012,940003,910107,'评论区有没有同学补充一下南区的情况？不同楼栋可能不太一样。',NULL,15,1,'2026-06-15 15:42:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950013,940004,910105,'看完《大学生志愿服务活动纪实》很有收获，准备按里面的方法试一下。',NULL,12,1,'2026-06-02 12:20:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950014,940004,910106,'我们宿舍也遇到过类似情况，按这个方法处理会顺很多。',NULL,14,1,'2026-06-03 13:29:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950015,940004,910107,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,16,1,'2026-06-04 14:38:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950016,940004,910108,'亲测提前预约真的有用，临时去基本很难有位置。',NULL,0,1,'2026-06-05 15:47:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950017,940005,910106,'看完《期末复习时间安排方法》很有收获，准备按里面的方法试一下。',NULL,15,1,'2026-05-06 12:25:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950018,940005,910107,'希望平台以后能把这些入口放得更明显，新生会更容易找到。',NULL,17,1,'2026-05-07 13:34:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950019,940005,910108,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,1,1,'2026-05-08 14:43:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950020,940005,910109,'内容很贴近校园生活，不像以前那些看不懂的技术文章。',NULL,3,1,'2026-05-09 15:52:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950021,940006,910107,'看完《校园跑腿服务使用指南》很有收获，准备按里面的方法试一下。',NULL,0,1,'2026-07-01 12:30:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950022,940006,910108,'这篇适合转给班群，很多同学应该都会用得上。',NULL,2,1,'2026-07-02 13:39:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950023,940006,910109,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,4,1,'2026-07-03 14:48:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950024,940006,910110,'这个提醒很实用，之前我就是因为没写清地点来回沟通了好几次。',NULL,6,1,'2026-07-04 15:57:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950025,940007,910108,'看完《宿舍网络常见问题解决办法》很有收获，准备按里面的方法试一下。',NULL,3,1,'2026-06-24 12:35:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950026,940007,910109,'评论区有没有同学补充一下南区的情况？不同楼栋可能不太一样。',NULL,5,1,'2026-06-25 13:44:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950027,940007,910110,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,7,1,'2026-06-26 14:53:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950028,940007,910101,'收藏了，开学前照着检查一遍应该能少漏不少东西。',NULL,9,1,'2026-06-27 15:02:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950029,940008,910109,'看完《食堂错峰就餐攻略》很有收获，准备按里面的方法试一下。',NULL,6,1,'2026-07-05 12:40:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950030,940008,910110,'亲测提前预约真的有用，临时去基本很难有位置。',NULL,8,1,'2026-07-06 13:49:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950031,940008,910101,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,10,1,'2026-07-07 14:58:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950032,940008,910102,'建议再补充一下办理时间，有些窗口中午是不开放的。',NULL,12,1,'2026-07-08 15:07:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950033,940009,910110,'看完《学生社团招新体验分享》很有收获，准备按里面的方法试一下。',NULL,9,1,'2026-06-21 12:45:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950034,940009,910101,'内容很贴近校园生活，不像以前那些看不懂的技术文章。',NULL,11,1,'2026-06-22 13:54:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950035,940009,910102,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,13,1,'2026-06-23 14:03:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950036,940009,910103,'写得很具体，尤其是安全和隐私那部分，确实容易被忽略。',NULL,15,1,'2026-06-24 15:12:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950037,940010,910101,'看完《毕业季闲置物品处理建议》很有收获，准备按里面的方法试一下。',NULL,12,1,'2026-06-06 12:50:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950038,940010,910102,'这个提醒很实用，之前我就是因为没写清地点来回沟通了好几次。',NULL,14,1,'2026-06-07 13:59:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950039,940010,910103,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,16,1,'2026-06-08 14:08:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950040,940010,910104,'我们宿舍也遇到过类似情况，按这个方法处理会顺很多。',NULL,0,1,'2026-06-09 15:17:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950041,940011,910102,'看完《一次校园公益活动记录》很有收获，准备按里面的方法试一下。',NULL,15,1,'2026-05-25 12:55:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950042,940011,910103,'收藏了，开学前照着检查一遍应该能少漏不少东西。',NULL,17,1,'2026-05-26 13:04:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950043,940011,910104,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,1,1,'2026-05-27 14:13:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950044,940011,910105,'希望平台以后能把这些入口放得更明显，新生会更容易找到。',NULL,3,1,'2026-05-28 15:22:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950045,940012,910103,'看完《如何安全完成校园闲置交易》很有收获，准备按里面的方法试一下。',NULL,0,1,'2026-06-17 12:00:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950046,940012,910104,'建议再补充一下办理时间，有些窗口中午是不开放的。',NULL,2,1,'2026-06-18 13:09:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950047,940012,910105,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,4,1,'2026-06-19 14:18:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950048,940012,910106,'这篇适合转给班群，很多同学应该都会用得上。',NULL,6,1,'2026-06-20 15:27:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950049,940013,910104,'看完《校园报修提交要点》很有收获，准备按里面的方法试一下。',NULL,3,1,'2026-07-08 12:05:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950050,940013,910105,'写得很具体，尤其是安全和隐私那部分，确实容易被忽略。',NULL,5,1,'2026-07-09 13:14:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950051,940013,910106,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,7,1,'2026-07-10 14:23:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950052,940013,910107,'评论区有没有同学补充一下南区的情况？不同楼栋可能不太一样。',NULL,9,1,'2026-07-11 15:32:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950053,940014,910105,'看完《图书馆自习座位使用礼仪》很有收获，准备按里面的方法试一下。',NULL,6,1,'2026-06-30 12:10:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950054,940014,910106,'我们宿舍也遇到过类似情况，按这个方法处理会顺很多。',NULL,8,1,'2026-07-01 13:19:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950055,940014,910107,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,10,1,'2026-07-02 14:28:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950056,940014,910108,'亲测提前预约真的有用，临时去基本很难有位置。',NULL,12,1,'2026-07-03 15:37:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950057,940015,910106,'看完《课程资料共享注意事项》很有收获，准备按里面的方法试一下。',NULL,9,1,'2026-07-02 12:15:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950058,940015,910107,'希望平台以后能把这些入口放得更明显，新生会更容易找到。',NULL,11,1,'2026-07-03 13:24:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950059,940015,910108,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,13,1,'2026-07-04 14:33:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950060,940015,910109,'内容很贴近校园生活，不像以前那些看不懂的技术文章。',NULL,15,1,'2026-07-05 15:42:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950061,940016,910107,'看完《校园服务评价怎么写更有用》很有收获，准备按里面的方法试一下。',NULL,12,1,'2026-07-10 12:20:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950062,940016,910108,'这篇适合转给班群，很多同学应该都会用得上。',NULL,14,1,'2026-07-11 13:29:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950063,940016,910109,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,16,1,'2026-07-12 14:38:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950064,940016,910110,'这个提醒很实用，之前我就是因为没写清地点来回沟通了好几次。',NULL,0,1,'2026-07-13 09:02:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950065,940017,910108,'看完《课堂签到入口使用说明》很有收获，准备按里面的方法试一下。',NULL,15,1,'2026-07-06 12:25:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950066,940017,910109,'评论区有没有同学补充一下南区的情况？不同楼栋可能不太一样。',NULL,17,1,'2026-07-07 13:34:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950067,940017,910110,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,1,1,'2026-07-08 14:43:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950068,940017,910101,'收藏了，开学前照着检查一遍应该能少漏不少东西。',NULL,3,1,'2026-07-09 15:52:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950069,940018,910109,'看完《校园快递代取信息怎么填》很有收获，准备按里面的方法试一下。',NULL,0,1,'2026-06-27 12:30:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950070,940018,910110,'亲测提前预约真的有用，临时去基本很难有位置。',NULL,2,1,'2026-06-28 13:39:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950071,940018,910101,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,4,1,'2026-06-29 14:48:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950072,940018,910102,'建议再补充一下办理时间，有些窗口中午是不开放的。',NULL,6,1,'2026-06-30 15:57:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950073,940019,910110,'看完《社团活动报名前要看什么》很有收获，准备按里面的方法试一下。',NULL,3,1,'2026-06-23 12:35:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950074,940019,910101,'内容很贴近校园生活，不像以前那些看不懂的技术文章。',NULL,5,1,'2026-06-24 13:44:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950075,940019,910102,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,7,1,'2026-06-25 14:53:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950076,940019,910103,'写得很具体，尤其是安全和隐私那部分，确实容易被忽略。',NULL,9,1,'2026-06-26 15:02:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950077,940020,910101,'看完《宿舍公共空间整理小建议》很有收获，准备按里面的方法试一下。',NULL,6,1,'2026-07-09 12:40:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950078,940020,910102,'这个提醒很实用，之前我就是因为没写清地点来回沟通了好几次。',NULL,8,1,'2026-07-10 13:49:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950079,940020,910103,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,10,1,'2026-07-11 14:58:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950080,940020,910104,'我们宿舍也遇到过类似情况，按这个方法处理会顺很多。',NULL,12,1,'2026-07-12 15:07:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950081,940021,910102,'看完《校内常用地址收藏方法》很有收获，准备按里面的方法试一下。',NULL,9,1,'2026-07-11 12:45:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950082,940021,910103,'收藏了，开学前照着检查一遍应该能少漏不少东西。',NULL,11,1,'2026-07-12 13:54:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950083,940021,910104,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,13,1,'2026-07-13 09:03:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950084,940021,910105,'希望平台以后能把这些入口放得更明显，新生会更容易找到。',NULL,15,1,'2026-07-13 09:04:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950085,940022,910103,'看完《学生兼职信息辨别提醒》很有收获，准备按里面的方法试一下。',NULL,12,1,'2026-06-15 12:50:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950086,940022,910104,'建议再补充一下办理时间，有些窗口中午是不开放的。',NULL,14,1,'2026-06-16 13:59:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950087,940022,910105,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,16,1,'2026-06-17 14:08:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950088,940022,910106,'这篇适合转给班群，很多同学应该都会用得上。',NULL,0,1,'2026-06-18 15:17:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950089,940023,910104,'看完《实习简历准备从哪里开始》很有收获，准备按里面的方法试一下。',NULL,15,1,'2026-06-10 12:55:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950090,940023,910105,'写得很具体，尤其是安全和隐私那部分，确实容易被忽略。',NULL,17,1,'2026-06-11 13:04:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950091,940023,910106,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,1,1,'2026-06-12 14:13:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950092,940023,910107,'评论区有没有同学补充一下南区的情况？不同楼栋可能不太一样。',NULL,3,1,'2026-06-13 15:22:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950093,940024,910105,'看完《校园公益时长记录说明》很有收获，准备按里面的方法试一下。',NULL,0,1,'2026-07-07 12:00:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950094,940024,910106,'我们宿舍也遇到过类似情况，按这个方法处理会顺很多。',NULL,2,1,'2026-07-08 13:09:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950095,940024,910107,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,4,1,'2026-07-09 14:18:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950096,940024,910108,'亲测提前预约真的有用，临时去基本很难有位置。',NULL,6,1,'2026-07-10 15:27:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950097,940025,910106,'看完《雨天校园出行小贴士》很有收获，准备按里面的方法试一下。',NULL,3,1,'2026-07-12 12:05:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950098,940025,910107,'希望平台以后能把这些入口放得更明显，新生会更容易找到。',NULL,5,1,'2026-07-13 09:05:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950099,940025,910108,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,7,1,'2026-07-13 09:06:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950100,940025,910109,'内容很贴近校园生活，不像以前那些看不懂的技术文章。',NULL,9,1,'2026-07-13 09:07:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950101,940026,910107,'看完《体育场地预约经验分享》很有收获，准备按里面的方法试一下。',NULL,6,1,'2026-07-03 12:10:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950102,940026,910108,'这篇适合转给班群，很多同学应该都会用得上。',NULL,8,1,'2026-07-04 13:19:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950103,940026,910109,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,10,1,'2026-07-05 14:28:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950104,940026,910110,'这个提醒很实用，之前我就是因为没写清地点来回沟通了好几次。',NULL,12,1,'2026-07-06 15:37:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950105,940027,910108,'看完《如何写清楚学习互助需求》很有收获，准备按里面的方法试一下。',NULL,9,1,'2026-06-26 12:15:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950106,940027,910109,'评论区有没有同学补充一下南区的情况？不同楼栋可能不太一样。',NULL,11,1,'2026-06-27 13:24:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950107,940027,910110,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,13,1,'2026-06-28 14:33:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950108,940027,910101,'收藏了，开学前照着检查一遍应该能少漏不少东西。',NULL,15,1,'2026-06-29 15:42:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950109,940028,910109,'看完《校园生活服务平台使用建议》很有收获，准备按里面的方法试一下。',NULL,12,1,'2026-06-29 12:20:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950110,940028,910110,'亲测提前预约真的有用，临时去基本很难有位置。',NULL,14,1,'2026-06-30 13:29:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950111,940028,910101,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,16,1,'2026-07-01 14:38:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950112,940028,910102,'建议再补充一下办理时间，有些窗口中午是不开放的。',NULL,0,1,'2026-07-02 15:47:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950113,940029,910110,'看完《校内资料打印和装订提醒》很有收获，准备按里面的方法试一下。',NULL,15,1,'2026-07-04 12:25:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950114,940029,910101,'内容很贴近校园生活，不像以前那些看不懂的技术文章。',NULL,17,1,'2026-07-05 13:34:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950115,940029,910102,'这个话题挺贴近我们平时的校园生活，建议后面可以再写一篇进阶版。',NULL,1,1,'2026-07-06 14:43:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950116,940029,910103,'写得很具体，尤其是安全和隐私那部分，确实容易被忽略。',NULL,3,1,'2026-07-07 15:52:00',NULL);

  INSERT INTO `article` (`id`,`title`,`content`,`summary`,`cover_image`,`author_id`,`category_id`,`view_count`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (940030,'校园夜间自习安全提醒','夜间自习能让人保持专注，但也要把安全和作息放在前面。选择自习地点时，建议优先选择图书馆开放区域、教学楼指定自习室或学院公共学习空间，不要独自停留在偏僻楼层。

离开自习室前要确认随身物品，尤其是校园卡、电脑、耳机和充电器。回宿舍路上尽量结伴同行，遇到照明不足或道路维修区域，选择主干道绕行。若发现教室门锁、照明、空调或插座存在安全隐患，可以通过校园服务平台提交报修。

复习期间也不要长期熬夜。把任务拆成几个小目标，每完成一段就休息十分钟，比连续坐到凌晨更稳定。安全、效率和身体状态是长期学习的基础，夜间自习不是比谁睡得更晚，而是让有限时间真正产生效果。','夜间自习建议选择开放区域，结伴返回宿舍，并及时反馈教室照明、门锁和插座等安全问题。','/campus-content/campus-library.jpg',910001,92001,164,18,1,'2026-06-25 09:30:00','2026-06-26 09:45:00');
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950117,940030,910102,'晚上从图书馆回宿舍确实最好结伴，尤其是下雨天。',NULL,6,1,'2026-06-26 09:20:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950118,940030,910105,'建议自习室开放时间也可以放到平台上，查起来更方便。',NULL,8,1,'2026-06-27 09:35:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950119,940030,910107,'提醒很及时，之前有教室插座松动，报修后处理得挺快。',NULL,5,1,'2026-06-28 09:50:00',NULL);
  INSERT INTO `comment` (`id`,`article_id`,`user_id`,`content`,`parent_id`,`like_count`,`status`,`created_at`,`updated_at`) VALUES (950120,940030,910110,'复习还是要注意作息，连续熬夜第二天效率真的会下降。',NULL,7,1,'2026-06-29 09:10:00',NULL);

  -- 补强校园文章正文和摘要长度，满足正文500至1000字、摘要40至80字的课程要求
  UPDATE `article` SET `summary`='从床品尺寸到插排收纳，再到报到当天的路线确认，这份清单整理了新生入住前最容易遗漏的准备事项。', `content`='新生报到前，最怕的不是东西少带，而是带了一堆用不上的物品。建议先确认宿舍床铺尺寸、衣柜空间和学院报到流程，再根据实际需要准备床垫、床单、衣架、收纳盒、拖鞋和常用药品。电器类物品要遵守宿舍管理要求，不要携带违规大功率设备。

报到当天可以把证件、录取材料和校园卡放在随身包里，行李箱只放生活用品，避免在报到点反复翻找。若家长车辆无法进入宿舍区，可提前查看校内接驳点，必要时通过校园服务平台发布行李协助需求。

入住后先检查门锁、灯具、水龙头、床板和网络接口，如发现损坏及时拍照并提交宿舍报修。室友到齐后，可以共同约定卫生值日、安静时间和公共区域使用规则。好的宿舍生活不是一天形成的，但从第一天就把沟通和规则说清楚，会让后面的相处轻松很多。

围绕“新生宿舍入住准备清单”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。新生阶段对校园路线、宿舍规则和服务入口都不熟悉。把准备工作拆成清单，可以避免到校后手忙脚乱，也能更快适应新的生活节奏。

平台适合集中查看通告、服务入口和经验文章。新生遇到不熟悉的流程，可以先搜索相关内容，再决定是否发布求助需求。

涉及证件、银行卡和账号的信息要妥善保管，不随意拍照发送，也不要把密码告诉他人。' WHERE `id`=940001;
  UPDATE `article` SET `summary`='图书馆不只是借书的地方，预约座位、数据库检索、研讨间和自助打印都能帮你提高学习效率。', `content`='很多同学只在考试周才想到图书馆，其实平时用好图书馆，可以省下不少找资料和复习的时间。进入图书馆前，建议先在系统里查看座位余量，避开上午十点和下午三点的高峰。需要小组讨论时，不要在普通阅览区低声争论，可以提前预约研讨间。

查资料时，可以从馆藏检索开始，再使用学校购买的中文期刊、电子书和论文数据库。第一次使用数据库可能会觉得复杂，图书馆主页通常有检索指南，也可以向咨询台老师求助。做课程论文时，尽量保留检索关键词和引用来源，后期整理参考文献会方便很多。

离开座位超过规定时间要及时释放座位，不要用书包长时间占位。图书归还可以使用自助机，遇到逾期、破损或找不到书的情况，及时和工作人员沟通。图书馆是大家共享的学习空间，安静、整洁和守时，就是对其他同学最大的友好。

围绕“如何高效使用校园图书馆”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。学习互助最重要的是把问题说具体，把资料来源讲清楚。无论是自习、复习还是课程资料共享，都应该尊重课堂要求和同学时间，避免把互助变成简单搬运。

平台中的文章、评论和学习互助入口可以形成经验沉淀。发布需求时写清课程、章节、时间和期望方式，接受帮助后及时评价，能让下一位同学更容易判断。' WHERE `id`=940002;
  UPDATE `article` SET `summary`='闲置交易可以省钱也能减少浪费，但交易前确认物品状态、价格和交付方式很重要，适合进行校园闲置交易前参考。', `content`='校园二手交易的优点是距离近、沟通方便，但也不能只看一句“几乎全新”就直接付款。交易前建议让对方提供实拍图、购买时间、使用频率和明显瑕疵说明。电子产品要确认电池、屏幕、充电口和配件是否正常，教材和资料要确认版本是否与课程一致。

价格方面，可以参考原价、使用时间和同类平台价格，不要因为急用就忽略明显偏高的报价。交易地点建议选择宿舍楼下、图书馆门口或生活广场等公共区域，贵重物品最好当面验货后再付款。

如果通过平台联系，尽量保留聊天记录、订单信息和交付照片。发现描述与实物差距过大时，要冷静沟通，不要私下争吵。校园闲置交易的本质是互相方便，诚实描述、合理定价、当面确认，能让这件事变得更轻松也更安全。

围绕“校园二手交易避坑指南”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。校园闲置交易距离近、沟通快，但也需要清楚描述、公共地点交付和保留记录。越是熟人环境，越要把交易边界说清楚。

平台记录可以帮助双方保留沟通和交易过程。发布闲置时写清成色、价格和交付方式，购买时当面确认，能减少后续争议。

贵重物品不要提前大额转账，交付尽量选择图书馆、食堂门口等公共区域，确认无误后再完成交易。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940003;
  UPDATE `article` SET `summary`='一次迎新志愿服务从路线指引开始，也让参与者重新理解校园互助和公共服务的意义，适合关注志愿服务和公益记录的同学参考。', `content`='迎新那天的校园总是格外忙碌，校门口、报到点、宿舍楼和快递服务点都需要志愿者协助。我们小组负责从校门到宿舍区的路线引导，最常被问到的问题是“学院报到点在哪”“校园卡在哪里领”“行李可以放哪里”。看似简单的问题，对第一次进校的新生来说都很重要。

为了减少拥堵，我们提前熟悉了校内路线，把常见地点做成便签图，还在服务台准备了饮用水和临时雨具。遇到行动不便或行李较多的同学，大家会轮流帮忙送到宿舍楼下。服务结束时虽然很累，但看到新生和家长说谢谢，会觉得这几个小时非常值得。

志愿服务不是口号，它往往发生在很小的动作里：指一次路、搬一个箱子、解释一遍流程。校园服务平台后续也可以把志愿报名、任务安排和时长记录接入进来，让更多同学参与到可持续的校园互助中。

围绕“大学生志愿服务活动纪实”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。志愿服务强调真实参与和持续反馈。每一次签到、分工、服务记录和活动复盘，都会影响后续公益时长统计和组织经验沉淀。

平台可以记录活动信息、报名状态和服务反馈。对组织者来说，这些记录方便复盘；对参与同学来说，也能清楚看到自己真实完成了哪些服务。

活动中如遇临时调整，要听从负责人安排，不擅自离岗；记录服务时也要真实，不把公益时长当成形式。' WHERE `id`=940004;
  UPDATE `article` SET `summary`='期末复习不要只靠熬夜，把课程分层、任务拆小、留出回顾时间，效率会稳定很多，适合需要提高学习效率的同学参考。', `content`='期末复习最容易出现的问题，是把所有课程都放到最后一周处理。建议先把课程按难度和考试时间排序，分成“需要理解”“需要背诵”“需要刷题”三类。需要理解的课程尽早开始，先补齐概念和例题；需要背诵的内容可以拆成每天固定量；需要刷题的课程要留出订正时间。

每天安排任务时，不要写“复习高数”这种大目标，可以改成“完成第三章错题整理”“背完两页名词解释”。任务越具体，越容易判断是否完成。学习地点也要根据状态选择，精力好时去图书馆做难题，状态一般时在宿舍整理笔记。

复习期间要保留休息和运动时间。连续熬夜会让第二天效率下降，最后反而记不住。考试前一天重点看错题、公式和老师强调过的内容，不要临时打开全新资料。稳定的节奏比临时冲刺更可靠。

围绕“期末复习时间安排方法”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。学习互助最重要的是把问题说具体，把资料来源讲清楚。无论是自习、复习还是课程资料共享，都应该尊重课堂要求和同学时间，避免把互助变成简单搬运。

平台中的文章、评论和学习互助入口可以形成经验沉淀。发布需求时写清课程、章节、时间和期望方式，接受帮助后及时评价，能让下一位同学更容易判断。

如果内容涉及课程资料、作业答案或课堂录音，要先确认是否适合公开传播，避免侵犯版权或影响课程秩序。' WHERE `id`=940005;
  UPDATE `article` SET `summary`='发布代取、代送或代买需求时，把地点、时间和物品信息写清楚，接单会更顺利，适合使用校园服务前快速了解流程。', `content`='校园跑腿服务适合处理一些距离近但自己暂时不方便完成的小事，例如快递代取、资料递送、食堂帮买和临时物品转交。发布需求时，最重要的是信息完整：取件地点、送达地点、期望时间、联系方式和注意事项都要写清楚。

如果是快递代取，建议只提供必要取件信息，不要把个人隐私截图全部发出。物品较贵或易碎时，需要在说明里提醒服务人员当面确认。食堂帮买则要写明窗口、菜品、忌口和可接受替代方案。

接单后可以通过平台查看订单状态，遇到时间变化及时沟通。服务完成后认真评价，不只是给服务人员反馈，也能帮助后续同学判断服务质量。跑腿服务的核心是信任，清楚描述需求、准时确认交付，会让双方体验都更好。

围绕“校园跑腿服务使用指南”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。生活攻略的价值在于把具体步骤讲清楚。地点、时间、联系方式、注意事项和异常处理都写明白，平台服务才能真正提高效率。

平台的订单、通告、评论和常用地址可以串起来使用。先看说明，再发布需求，完成后评价，才能形成完整服务闭环。

服务过程中如果时间、地点或需求发生变化，要及时沟通确认，避免让接单人白跑，也避免留下安全隐患。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940006;
  UPDATE `article` SET `summary`='网络断连、认证失败和信号弱是宿舍常见问题，先排查设备再提交报修能节省处理时间，适合使用校园服务前快速了解流程。', `content`='宿舍网络出现问题时，可以先确认是不是个别设备异常。手机和电脑都无法联网，可能是楼层网络或认证系统问题；只有一台设备异常，则先检查无线开关、IP设置和浏览器认证页面。很多同学登录认证后直接关闭页面，后续掉线时不知道原因，其实重新打开认证入口就能恢复。

如果提示账号在线数量已满，可以退出其他设备或等待系统同步。信号弱时，尽量避开墙角和金属遮挡区域，不要私接路由器影响楼层网络稳定。

需要报修时，请写清宿舍楼、房间号、网络类型、错误提示和出现时间，最好附上截图。信息越完整，信息化中心越容易判断是账号问题、线路问题还是设备问题。平台报修会保留处理记录，也方便后续跟进。

围绕“宿舍网络常见问题解决办法”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。生活攻略的价值在于把具体步骤讲清楚。地点、时间、联系方式、注意事项和异常处理都写明白，平台服务才能真正提高效率。

平台的订单、通告、评论和常用地址可以串起来使用。先看说明，再发布需求，完成后评价，才能形成完整服务闭环。

服务过程中如果时间、地点或需求发生变化，要及时沟通确认，避免让接单人白跑，也避免留下安全隐患。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940007;
  UPDATE `article` SET `summary`='错开下课后半小时，提前确认窗口和菜品，可以明显减少排队时间，适合使用校园服务前快速了解流程。', `content`='食堂高峰通常集中在上午最后一节课后和傍晚六点前后。如果课程允许，可以提前十分钟或延后半小时就餐，排队体验会好很多。第一食堂适合快速解决主食，第二食堂窗口更分散，适合和同学边走边选。

想减少选择时间，可以提前收藏常去窗口，熟悉每个窗口的出餐速度。遇到雨天、考试周和大型活动，外带人数会增加，建议提前下单或选择人少的楼层。

如果自己正在开会、值班或身体不舒服，可以通过平台发布食堂帮买需求。需求说明里写清窗口、菜品、口味、预算和送达地点，能减少来回确认。错峰不是为了赶时间，而是让吃饭这件小事更从容。

围绕“食堂错峰就餐攻略”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。生活攻略的价值在于把具体步骤讲清楚。地点、时间、联系方式、注意事项和异常处理都写明白，平台服务才能真正提高效率。

平台的订单、通告、评论和常用地址可以串起来使用。先看说明，再发布需求，完成后评价，才能形成完整服务闭环。

服务过程中如果时间、地点或需求发生变化，要及时沟通确认，避免让接单人白跑，也避免留下安全隐患。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940008;
  UPDATE `article` SET `summary`='社团招新不只是看海报，提前了解活动频率和自己的时间安排，选择会更稳，适合准备参加校园活动的同学参考。', `content`='第一次参加社团招新，很容易被热闹的摊位和精美海报吸引。但真正决定你能否长期参与的，往往是活动频率、训练时间和成员氛围。建议先列出自己感兴趣的方向，再去现场和学长学姐聊具体活动内容。

如果一个社团每周活动两到三次，而你的课程和兼职已经很满，就要认真考虑时间是否允许。也可以先参加体验活动，再决定是否正式加入。不要因为朋友加入就跟着报名，社团应该服务于你的兴趣和成长。

报名后，建议主动参与一次完整活动，看看自己是否适应团队节奏。社团能带来朋友、能力和作品，但前提是你真的愿意投入。选择少而合适的社团，比一次报很多最后都不去更有价值。

围绕“学生社团招新体验分享”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。社团活动不仅看热闹程度，也要看时间安排、参与成本和安全要求。报名之前先了解流程，参加之后认真反馈，活动组织才会越来越规范。

通过平台查看活动公告、报名说明和活动回顾，可以减少信息分散。组织者也可以根据评论和参与反馈调整后续安排，让活动不只停留在一次宣传。

涉及户外、夜间或人数较多的活动，要关注集合地点、返程安排和负责人联系方式，必要时提前告知同学或室友。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940009;
  UPDATE `article` SET `summary`='毕业离校前整理闲置，按可出售、可赠送、可回收分类处理，会轻松很多，适合进行校园闲置交易前参考。', `content`='毕业季整理宿舍时，很多人会发现自己攒了太多书、收纳盒、小家电和生活用品。建议先按三类处理：状态较新的物品可以放到校园二手区出售；适合新生使用但价值不高的物品可以赠送；破损或无法继续使用的物品按学校回收点要求处理。

发布闲置时，标题写清品牌、规格和使用情况，图片尽量拍到细节。价格不要设置得过高，毕业季时间紧，合理定价更容易成交。大件物品可以约在宿舍楼下交易，避免搬运太远。

离校前一周是交易高峰，建议提前整理，不要等到退宿当天才处理。闲置流转不仅能回收一部分成本，也能让后来同学少花钱、少浪费。

围绕“毕业季闲置物品处理建议”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。校园闲置交易距离近、沟通快，但也需要清楚描述、公共地点交付和保留记录。越是熟人环境，越要把交易边界说清楚。

平台记录可以帮助双方保留沟通和交易过程。发布闲置时写清成色、价格和交付方式，购买时当面确认，能减少后续争议。

贵重物品不要提前大额转账，交付尽量选择图书馆、食堂门口等公共区域，确认无误后再完成交易。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940010;
  UPDATE `article` SET `summary`='从旧书整理到社区陪伴，校园公益活动让大家看到专业学习之外的另一种连接，适合关注志愿服务和公益记录的同学参考。', `content`='上个月，我们参加了一次校园公益活动，主题是旧书整理和社区陪伴。上午的任务是在图书捐赠点分类整理教材、文学书和儿童读物，下午则把适合阅读推广的书带到社区活动室。

整理旧书看起来简单，其实需要判断版本、破损程度和适用年龄。大家分工后效率明显提高，有人负责登记，有人负责擦拭，有人负责打包。下午的阅读陪伴环节更考验耐心，我们和小朋友一起读故事，也帮老人整理手机里的常用服务入口。

这次活动让我意识到，公益不是遥远的事情，它可以从一本书、一次陪伴开始。校园平台如果能把公益活动发布、报名、签到和反馈串起来，会让更多同学更容易参与。

围绕“一次校园公益活动记录”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。志愿服务强调真实参与和持续反馈。每一次签到、分工、服务记录和活动复盘，都会影响后续公益时长统计和组织经验沉淀。

平台可以记录活动信息、报名状态和服务反馈。对组织者来说，这些记录方便复盘；对参与同学来说，也能清楚看到自己真实完成了哪些服务。

活动中如遇临时调整，要听从负责人安排，不擅自离岗；记录服务时也要真实，不把公益时长当成形式。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940011;
  UPDATE `article` SET `summary`='校园交易距离近，但仍要注意公共地点、验货付款和沟通记录，适合进行校园闲置交易前参考。', `content`='校园闲置交易虽然发生在熟悉的环境里，也要保持基本安全意识。首先，交易地点尽量选择生活广场、宿舍楼下、图书馆门口等人流较多的位置，不建议到陌生宿舍或偏僻区域单独交易。

其次，付款前要验货。电子产品检查开机、充电、屏幕和配件；衣物检查尺码和瑕疵；书籍资料检查版本和页码。卖家也要如实说明使用情况，不要故意隐藏问题。

最后，尽量通过平台沟通，保留价格、时间、地点和物品状态记录。若交易后出现争议，清楚的沟通记录能帮助双方解决问题。安全交易不是不信任，而是让双方都更放心。

围绕“如何安全完成校园闲置交易”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。校园闲置交易距离近、沟通快，但也需要清楚描述、公共地点交付和保留记录。越是熟人环境，越要把交易边界说清楚。

平台记录可以帮助双方保留沟通和交易过程。发布闲置时写清成色、价格和交付方式，购买时当面确认，能减少后续争议。

贵重物品不要提前大额转账，交付尽量选择图书馆、食堂门口等公共区域，确认无误后再完成交易。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940012;
  UPDATE `article` SET `summary`='报修时写清位置、故障现象和可联系时间，处理速度通常会更快，适合使用校园服务前快速了解流程。', `content`='宿舍门锁、水电、网络、桌椅和公共照明问题都可以通过平台提交报修。很多报修处理慢，并不是工作人员不处理，而是信息不完整。例如只写“灯坏了”，却没有楼栋、房间、具体位置和可联系时间，工作人员就需要反复确认。

建议报修时使用“地点+问题+影响”的写法，例如“3号宿舍楼502卫生间水龙头持续漏水，影响洗漱”。如果能上传照片，尽量拍清楚故障位置和整体环境。

提交后注意查看处理状态，维修人员联系时及时接听电话。若问题已自行解决，也可以主动取消或补充说明。清楚的报修信息能减少沟通成本，也能让后勤服务更快到位。

围绕“校园报修提交要点”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。生活攻略的价值在于把具体步骤讲清楚。地点、时间、联系方式、注意事项和异常处理都写明白，平台服务才能真正提高效率。

平台的订单、通告、评论和常用地址可以串起来使用。先看说明，再发布需求，完成后评价，才能形成完整服务闭环。

服务过程中如果时间、地点或需求发生变化，要及时沟通确认，避免让接单人白跑，也避免留下安全隐患。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940013;
  UPDATE `article` SET `summary`='安静、守时、不占座，是图书馆里最朴素也最重要的规则，适合需要提高学习效率的同学参考。', `content`='图书馆座位紧张时，最影响体验的不是人多，而是长期占座。预约座位后请按时到馆签到，临时离开要按规则保留座位，长时间离开则及时释放。用书包、水杯占座一整天，对其他同学并不公平。

自习区请保持安静，电话可以到走廊或指定区域接听。键盘声音较大的同学建议使用静音键盘或选择讨论区。饮料和简单零食要注意卫生，不要把气味重的食物带进阅览区。

离开时带走草稿纸、纸巾和水瓶，把桌面恢复干净。图书馆的秩序不是靠提醒维持，而是靠每个使用者的自觉。

围绕“图书馆自习座位使用礼仪”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。学习互助最重要的是把问题说具体，把资料来源讲清楚。无论是自习、复习还是课程资料共享，都应该尊重课堂要求和同学时间，避免把互助变成简单搬运。

平台中的文章、评论和学习互助入口可以形成经验沉淀。发布需求时写清课程、章节、时间和期望方式，接受帮助后及时评价，能让下一位同学更容易判断。

如果内容涉及课程资料、作业答案或课堂录音，要先确认是否适合公开传播，避免侵犯版权或影响课程秩序。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940014;
  UPDATE `article` SET `summary`='共享资料前先确认来源和版本，不传播侵权内容，也不把个人信息外泄，适合需要提高学习效率的同学参考。', `content`='课程资料共享能帮助同学节省整理时间，但也要注意边界。老师课件、课堂录音、电子教材和习题答案并不都适合公开传播。分享前应确认资料来源，涉及版权或个人信息的内容不要随意上传。

共享笔记时，可以标明课程名称、授课学期、适用章节和自己的整理方式，方便后来同学判断是否适合。收到资料的同学也不要盲目依赖，最好结合教材和课堂要求重新整理。

如果在平台发布学习互助需求，建议把问题描述清楚，例如“想找高数第三章极限题型整理”，比“求资料”更容易得到有效帮助。共享的目的不是偷懒，而是让学习资源流动起来。

围绕“课程资料共享注意事项”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。学习互助最重要的是把问题说具体，把资料来源讲清楚。无论是自习、复习还是课程资料共享，都应该尊重课堂要求和同学时间，避免把互助变成简单搬运。

平台中的文章、评论和学习互助入口可以形成经验沉淀。发布需求时写清课程、章节、时间和期望方式，接受帮助后及时评价，能让下一位同学更容易判断。

如果内容涉及课程资料、作业答案或课堂录音，要先确认是否适合公开传播，避免侵犯版权或影响课程秩序。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940015;
  UPDATE `article` SET `summary`='评价不是随手打分，写清速度、沟通和完成质量，能帮助平台改进服务，适合使用校园服务前快速了解流程。', `content`='服务完成后，很多同学只点一个星级就结束了。其实一条具体评价能帮助后来用户判断，也能让服务人员知道哪里做得好。评价时可以从三个方面写：响应速度、沟通态度和完成质量。

例如快递代取，可以说明是否准时、包装是否完好；宿舍报修可以说明问题是否解决、现场是否整洁；学习互助可以说明讲解是否清楚、资料是否有用。不要因为个人情绪写夸张评价，也不要泄露他人电话、宿舍号等隐私。

平台评价越真实，服务质量越容易提升。对认真完成服务的人，具体肯定比一句“不错”更有价值。

围绕“校园服务评价怎么写更有用”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。生活攻略的价值在于把具体步骤讲清楚。地点、时间、联系方式、注意事项和异常处理都写明白，平台服务才能真正提高效率。

平台的订单、通告、评论和常用地址可以串起来使用。先看说明，再发布需求，完成后评价，才能形成完整服务闭环。

服务过程中如果时间、地点或需求发生变化，要及时沟通确认，避免让接单人白跑，也避免留下安全隐患。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940016;
  UPDATE `article` SET `summary`='课堂签到保留教学使用场景，进入页面后按老师要求完成签到或查看记录，适合使用校园服务前快速了解流程。', `content`='平台里的课堂签到功能主要用于老师组织课堂出勤、活动集合和临时点名。学生进入签到页面后，应根据老师要求在规定时间内完成操作，不要代签或重复提交。若因网络原因无法打开页面，可以先向老师说明，再尝试刷新或切换网络。

管理员或教师可以查看签到记录，了解班级出勤情况。对学生来说，签到记录也能帮助回顾自己近期课堂参与情况。

需要注意的是，签到功能只是教学管理的一部分，不应被当作唯一评价依据。系统保留记录，是为了减少纸质登记和人工统计，让课堂流程更顺畅。

围绕“课堂签到入口使用说明”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。生活攻略的价值在于把具体步骤讲清楚。地点、时间、联系方式、注意事项和异常处理都写明白，平台服务才能真正提高效率。

平台的订单、通告、评论和常用地址可以串起来使用。先看说明，再发布需求，完成后评价，才能形成完整服务闭环。

服务过程中如果时间、地点或需求发生变化，要及时沟通确认，避免让接单人白跑，也避免留下安全隐患。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。

这部分内容会随着校园服务使用场景继续积累，后续也可以根据同学反馈补充更细的流程、地点和注意事项。' WHERE `id`=940017;
  UPDATE `article` SET `summary`='取件码、服务点、送达楼栋和联系方式写完整，代取体验会稳定很多，适合使用校园服务前快速了解流程。', `content`='发布快递代取需求时，最关键的是信息准确。标题可以写“南门快递点代取到3号宿舍”，说明里写清取件码、包裹大小、是否易碎、期望送达时间和联系电话。若包裹需要身份证或人脸核验，就不适合委托代取。

为了保护隐私，不建议把完整快递短信截图直接发到公开区域，可以只填写必要字段。送达地点尽量选择宿舍楼下、学院楼门口等方便确认的位置。

收到包裹后当面检查外包装，确认无误再完成订单。服务人员如果发现包裹异常，也应及时拍照沟通。信息写得清楚，双方都会省心。

围绕“校园快递代取信息怎么填”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。生活攻略的价值在于把具体步骤讲清楚。地点、时间、联系方式、注意事项和异常处理都写明白，平台服务才能真正提高效率。

平台的订单、通告、评论和常用地址可以串起来使用。先看说明，再发布需求，完成后评价，才能形成完整服务闭环。

服务过程中如果时间、地点或需求发生变化，要及时沟通确认，避免让接单人白跑，也避免留下安全隐患。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。

这部分内容会随着校园服务使用场景继续积累，后续也可以根据同学反馈补充更细的流程、地点和注意事项。' WHERE `id`=940018;
  UPDATE `article` SET `summary`='报名活动前先看时间、地点、人数限制和是否需要自带材料，适合准备参加校园活动的同学参考。', `content`='校园社团活动类型很多，有讲座、比赛、体验课、公益服务和户外活动。报名之前，建议先看清活动时间是否和课程冲突，地点是否需要提前到达，是否有人数限制，以及是否需要自带材料。

如果活动需要缴纳材料费，要确认费用用途和退款规则。户外活动还要关注天气、交通和安全说明。报名成功后如果临时不能参加，尽量提前取消，把名额留给其他同学。

一个活动是否值得参加，不只看海报好不好看，还要看它是否符合你的兴趣和时间安排。认真报名、准时参加，是对组织者和其他参与者的尊重。

围绕“社团活动报名前要看什么”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。社团活动不仅看热闹程度，也要看时间安排、参与成本和安全要求。报名之前先了解流程，参加之后认真反馈，活动组织才会越来越规范。

通过平台查看活动公告、报名说明和活动回顾，可以减少信息分散。组织者也可以根据评论和参与反馈调整后续安排，让活动不只停留在一次宣传。

涉及户外、夜间或人数较多的活动，要关注集合地点、返程安排和负责人联系方式，必要时提前告知同学或室友。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940019;
  UPDATE `article` SET `summary`='公共桌面、阳台和卫生间保持清爽，宿舍关系会少很多摩擦，适合同学们在日常校园生活中提前参考。', `content`='宿舍公共空间最容易引发矛盾，比如外卖盒放太久、鞋架混乱、阳台堆满纸箱、卫生间用品没有归位。解决这些问题并不需要复杂制度，关键是大家先约定基本规则。

可以把公共区域分成几个部分：门口、阳台、卫生间、桌面和垃圾桶。每个区域明确什么能放、放多久、谁负责清理。值日表不一定要很正式，但要保证每个人都有参与。

遇到问题时，尽量先沟通具体事情，不要上升到个人态度。宿舍是每天都要回去的地方，干净、安静和互相体谅，会让生活舒服很多。

围绕“宿舍公共空间整理小建议”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。这类内容看起来都是小事，但往往和宿舍、食堂、教室、操场等高频场景有关。提前了解规则和常见问题，可以减少临时沟通成本，也能让同学之间的互助更顺畅。

在校园服务平台中，可以把相关提醒、报修入口、常用地址和通告信息结合起来使用。遇到问题时不要只在群里询问，尽量通过平台留下清晰记录，方便后续跟进。

同时要注意个人信息保护。宿舍号、手机号、取件码等内容只在必要范围内提供，不要随意发到公开评论区。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940020;
  UPDATE `article` SET `summary`='把宿舍、教学楼和快递点提前保存，下单或报修时不用重复填写，适合同学们在日常校园生活中提前参考。', `content`='平台里的常用地址功能适合保存宿舍楼、教学楼、实验室、快递服务点和常用集合地点。第一次使用时，可以把地址写得具体一些，例如“3号宿舍楼东门”或“教学楼A区一层大厅”，这样服务人员更容易找到。

如果宿舍搬迁、课程教室变化或联系方式更换，要及时更新地址。不要把他人的电话作为自己的常用联系方式，也不要在公开备注里写过多隐私信息。

常用地址看起来只是一个小功能，但在发布需求、报修、跑腿配送时能减少很多重复输入。越是常用的小信息，越值得提前整理好。

围绕“校内常用地址收藏方法”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。这类内容看起来都是小事，但往往和宿舍、食堂、教室、操场等高频场景有关。提前了解规则和常见问题，可以减少临时沟通成本，也能让同学之间的互助更顺畅。

在校园服务平台中，可以把相关提醒、报修入口、常用地址和通告信息结合起来使用。遇到问题时不要只在群里询问，尽量通过平台留下清晰记录，方便后续跟进。

同时要注意个人信息保护。宿舍号、手机号、取件码等内容只在必要范围内提供，不要随意发到公开评论区。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940021;
  UPDATE `article` SET `summary`='校内外兼职要核实发布来源，不提前缴费，不随意提交证件照片，适合准备实习和兼职信息筛选时参考。', `content`='临近假期，兼职信息会明显增多。看到“高薪日结”“无需经验”“先交押金”等描述时，一定要提高警惕。正规兼职通常会说明工作地点、工作内容、时间安排、薪酬结算方式和联系人单位。

不要为了报名随意发送身份证、银行卡、学生证照片，也不要提前缴纳培训费、服装费或保证金。涉及线下面试时，尽量选择白天和公共场所，必要时告知同学或家人行程。

学校就业服务站和学院发布的实习兼职信息相对更可靠。遇到可疑信息，可以向辅导员或就业服务站咨询。赚钱很重要，但安全和个人信息保护更重要。

围绕“学生兼职信息辨别提醒”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。实习和兼职信息要重视来源、合同、薪酬和个人信息保护。不要只看标题里的高薪和轻松，更要判断是否安全、真实和适合自己。

平台文章区适合发布经验提醒和安全案例。涉及求职、兼职或实习的内容，应尽量引用可靠来源，避免传播未经确认的信息。

凡是要求先交押金、刷单返利、出租银行卡或提供敏感证件照片的信息，都应当谨慎对待并及时反馈。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940022;
  UPDATE `article` SET `summary`='简历先写清教育经历、项目经历和可证明能力，不要堆空泛形容词，适合准备实习和兼职信息筛选时参考。', `content`='准备实习简历时，很多同学会写“认真负责、学习能力强、沟通能力好”，但这些词如果没有具体经历支撑，说服力并不强。建议先整理自己的课程项目、社团经历、竞赛经历、志愿服务和兼职经历，再从中筛选与岗位相关的内容。

每段经历尽量写清背景、你做了什么、用了什么方法、结果如何。例如“负责活动报名统计，整理300名参与者信息，设计表格减少重复登记”，比“参与活动组织”更具体。

简历排版保持一页为主，联系方式清楚，文件名使用“姓名+岗位+学校”。投递前让同学或老师帮忙看一遍错别字和逻辑。简历不是越花哨越好，清楚、真实、可验证最重要。

围绕“实习简历准备从哪里开始”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。实习和兼职信息要重视来源、合同、薪酬和个人信息保护。不要只看标题里的高薪和轻松，更要判断是否安全、真实和适合自己。

平台文章区适合发布经验提醒和安全案例。涉及求职、兼职或实习的内容，应尽量引用可靠来源，避免传播未经确认的信息。

凡是要求先交押金、刷单返利、出租银行卡或提供敏感证件照片的信息，都应当谨慎对待并及时反馈。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940023;
  UPDATE `article` SET `summary`='参与志愿服务后及时确认签到和反馈，便于后续统一记录时长，适合关注志愿服务和公益记录的同学参考。', `content`='志愿服务时长通常需要报名、签到、服务确认和活动反馈几个环节。报名成功后，请关注活动通知，按要求准时到达集合地点。活动现场签到不要代签，服务结束后也要确认签退，避免后续统计缺失。

如果活动中途因特殊原因离开，应主动向负责人说明。服务结束后的反馈表不是形式，它能帮助组织者改进流程，也能记录你在活动中的实际参与情况。

平台后续会逐步整合志愿报名和时长查询，减少纸质表格传递。对参与者来说，及时确认每个环节，就是保护自己的服务记录。

围绕“校园公益时长记录说明”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。志愿服务强调真实参与和持续反馈。每一次签到、分工、服务记录和活动复盘，都会影响后续公益时长统计和组织经验沉淀。

平台可以记录活动信息、报名状态和服务反馈。对组织者来说，这些记录方便复盘；对参与同学来说，也能清楚看到自己真实完成了哪些服务。

活动中如遇临时调整，要听从负责人安排，不擅自离岗；记录服务时也要真实，不把公益时长当成形式。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。

这部分内容会随着校园服务使用场景继续积累，后续也可以根据同学反馈补充更细的流程、地点和注意事项。' WHERE `id`=940024;
  UPDATE `article` SET `summary`='雨天路滑、外卖和快递也容易延迟，提前安排会少很多慌乱，适合同学们在日常校园生活中提前参考。', `content`='雨天校园最容易拥堵的地方是食堂门口、宿舍楼下和快递服务点。出门前可以先看天气和课程地点，尽量提前十分钟出发。骑车同学要放慢速度，避开积水路段，雨衣和书包防水袋比临时打伞更稳妥。

如果需要代取快递或帮买餐食，发布时间要比平时提前一些，并在说明里写清物品是否怕水。服务人员也应注意包装保护和路面安全，不要为了赶时间冒险。

雨天会让校园生活多一点不便，但提前准备、互相体谅，很多小问题都能顺利解决。

围绕“雨天校园出行小贴士”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。这类内容看起来都是小事，但往往和宿舍、食堂、教室、操场等高频场景有关。提前了解规则和常见问题，可以减少临时沟通成本，也能让同学之间的互助更顺畅。

在校园服务平台中，可以把相关提醒、报修入口、常用地址和通告信息结合起来使用。遇到问题时不要只在群里询问，尽量通过平台留下清晰记录，方便后续跟进。

同时要注意个人信息保护。宿舍号、手机号、取件码等内容只在必要范围内提供，不要随意发到公开评论区。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940025;
  UPDATE `article` SET `summary`='热门场地提前预约，取消也要及时操作，大家都能更公平地使用资源，适合同学们在日常校园生活中提前参考。', `content`='羽毛球场、篮球半场和健身房在傍晚时段最难约。想提高成功率，可以提前关注开放时间，在系统放号后尽快预约。多人活动最好先确定参与人数，再选择合适场地，避免预约过大或过小。

预约成功后请按时到场签到，不要把场地长期空置。如果临时有事，及时取消，让其他同学有机会使用。遇到设备损坏、灯光异常或场地积水，可以向场馆工作人员说明，也可以通过平台提交反馈。

公共场地的公平使用靠规则，也靠大家自觉。准时、守约、用完恢复场地，是最基本的运动礼仪。

围绕“体育场地预约经验分享”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。这类内容看起来都是小事，但往往和宿舍、食堂、教室、操场等高频场景有关。提前了解规则和常见问题，可以减少临时沟通成本，也能让同学之间的互助更顺畅。

在校园服务平台中，可以把相关提醒、报修入口、常用地址和通告信息结合起来使用。遇到问题时不要只在群里询问，尽量通过平台留下清晰记录，方便后续跟进。

同时要注意个人信息保护。宿舍号、手机号、取件码等内容只在必要范围内提供，不要随意发到公开评论区。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940026;
  UPDATE `article` SET `summary`='描述课程、章节、卡住的问题和期望帮助方式，比一句“求辅导”更有效，适合需要提高学习效率的同学参考。', `content`='发布学习互助需求时，很多同学只写“求高数辅导”或“有没有人教一下”，这样的信息太宽泛，别人很难判断能不能帮。更好的写法是说明课程名称、章节范围、具体问题、希望线上还是线下、预计用多长时间。

例如“想请同学讲解线性代数矩阵对角化部分，主要卡在例题第三步，今晚图书馆或线上都可以”。这样的需求更容易匹配到合适的人。

接受帮助后，也要提前准备教材、笔记和问题列表，不要把时间都用在翻资料上。学习互助不是替你完成作业，而是帮你理解方法。需求越清楚，互助越高效。

围绕“如何写清楚学习互助需求”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。学习互助最重要的是把问题说具体，把资料来源讲清楚。无论是自习、复习还是课程资料共享，都应该尊重课堂要求和同学时间，避免把互助变成简单搬运。

平台中的文章、评论和学习互助入口可以形成经验沉淀。发布需求时写清课程、章节、时间和期望方式，接受帮助后及时评价，能让下一位同学更容易判断。

如果内容涉及课程资料、作业答案或课堂录音，要先确认是否适合公开传播，避免侵犯版权或影响课程秩序。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940027;
  UPDATE `article` SET `summary`='服务、通告、文章和签到都集中在同一入口，按场景使用会更方便，适合使用校园服务前快速了解流程。', `content`='校园生活服务平台把服务下单、通告查看、社区文章和课堂签到放在同一个入口。未登录时可以浏览公开内容，注册登录后才能发布需求、管理订单和参与互动。这样的设计可以保护个人信息，也能保证服务流程有记录可追踪。

第一次使用时，建议先完善联系方式和常用地址，再浏览服务列表。需要帮助时选择对应服务，填写标题、地点、时间和说明。服务完成后及时确认和评价。

通告页面适合查看学校和各单位发布的信息，文章页面则更偏经验分享。平台不是简单的后台管理页面，而是把校园里的具体需求和可提供帮助的人连接起来。越多人规范使用，平台越能发挥价值。

围绕“校园生活服务平台使用建议”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。生活攻略的价值在于把具体步骤讲清楚。地点、时间、联系方式、注意事项和异常处理都写明白，平台服务才能真正提高效率。

平台的订单、通告、评论和常用地址可以串起来使用。先看说明，再发布需求，完成后评价，才能形成完整服务闭环。

服务过程中如果时间、地点或需求发生变化，要及时沟通确认，避免让接单人白跑，也避免留下安全隐患。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940028;
  UPDATE `article` SET `summary`='打印资料前确认页数、单双面和装订方式，避免临时排队返工，适合同学们在日常校园生活中提前参考。', `content`='期末和论文提交前，打印店经常排队。打印前建议先把文件转成PDF，确认页码、字体和图片是否正常显示。需要双面打印、彩印或装订时，在文件名或备注里写清楚，避免现场反复沟通。

如果是课程资料或小组报告，最好提前一天打印，不要卡在上课前十分钟。多人共用一份材料时，可以先确认份数和分发方式。

平台后续可以把资料代送和打印需求结合起来，但无论线上还是线下，文件清楚、要求明确，才是减少出错的关键。

围绕“校内资料打印和装订提醒”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。这类内容看起来都是小事，但往往和宿舍、食堂、教室、操场等高频场景有关。提前了解规则和常见问题，可以减少临时沟通成本，也能让同学之间的互助更顺畅。

在校园服务平台中，可以把相关提醒、报修入口、常用地址和通告信息结合起来使用。遇到问题时不要只在群里询问，尽量通过平台留下清晰记录，方便后续跟进。

同时要注意个人信息保护。宿舍号、手机号、取件码等内容只在必要范围内提供，不要随意发到公开评论区。

最后，建议大家把重要信息收藏或转发给真正需要的人。校园服务平台的价值不是堆功能，而是让需求、提醒、经验和反馈形成闭环，让同学们在遇到问题时知道去哪看、怎么问、如何处理。' WHERE `id`=940029;
  UPDATE `article` SET `summary`='夜间自习建议选择开放区域，结伴返回宿舍，并及时反馈教室照明、门锁和插座等安全问题。', `content`='夜间自习能让人保持专注，但也要把安全和作息放在前面。选择自习地点时，建议优先选择图书馆开放区域、教学楼指定自习室或学院公共学习空间，不要独自停留在偏僻楼层。

离开自习室前要确认随身物品，尤其是校园卡、电脑、耳机和充电器。回宿舍路上尽量结伴同行，遇到照明不足或道路维修区域，选择主干道绕行。若发现教室门锁、照明、空调或插座存在安全隐患，可以通过校园服务平台提交报修。

复习期间也不要长期熬夜。把任务拆成几个小目标，每完成一段就休息十分钟，比连续坐到凌晨更稳定。安全、效率和身体状态是长期学习的基础，夜间自习不是比谁睡得更晚，而是让有限时间真正产生效果。

围绕“校园夜间自习安全提醒”，同学们可以把它当成一个具体场景来理解，而不是只看成一条普通提醒。这类内容看起来都是小事，但往往和宿舍、食堂、教室、操场等高频场景有关。提前了解规则和常见问题，可以减少临时沟通成本，也能让同学之间的互助更顺畅。

在校园服务平台中，可以把相关提醒、报修入口、常用地址和通告信息结合起来使用。遇到问题时不要只在群里询问，尽量通过平台留下清晰记录，方便后续跟进。

同时要注意个人信息保护。宿舍号、手机号、取件码等内容只在必要范围内提供，不要随意发到公开评论区。' WHERE `id`=940030;

  COMMIT;
END//
DELIMITER ;
CALL replace_campus_content();
DROP PROCEDURE IF EXISTS replace_campus_content;
