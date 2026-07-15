-- Campus Service Platform Demo Data
-- Generated for realistic operation demo. Repeatable import script.
SET NAMES utf8mb4;
USE `csi_employee`;
SET FOREIGN_KEY_CHECKS = 0;

-- 清理本脚本生成的演示数据，避免重复导入产生重复记录。
DELETE FROM `campus_service_review` WHERE `id` BETWEEN 700001 AND 700150;
DELETE FROM `campus_service_order` WHERE `id` BETWEEN 600001 AND 600200;
DELETE FROM `campus_address` WHERE `id` BETWEEN 800001 AND 800120;
DELETE FROM `comment` WHERE `id` BETWEEN 500001 AND 500120;
DELETE FROM `article` WHERE `id` BETWEEN 400001 AND 400030;
DELETE FROM `notice` WHERE `id` BETWEEN 300001 AND 300020;
DELETE FROM `campus_service` WHERE `id` BETWEEN 200001 AND 200060;
DELETE FROM `employee_role` WHERE `employee_id` BETWEEN 100001 AND 100080;
DELETE FROM `employee` WHERE `id` BETWEEN 100001 AND 100080;
DELETE FROM `article_category` WHERE `id` BETWEEN 90001 AND 90006;

SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO `article_category` (`id`, `name`, `parent_id`, `sort`) VALUES
  (90001, '校园攻略', NULL, 1),
  (90002, '二手经验', NULL, 2),
  (90003, '学习互助', NULL, 3),
  (90004, '活动分享', NULL, 4),
  (90005, '服务评价', NULL, 5),
  (90006, '生活提醒', NULL, 6);

INSERT INTO `employee` (`id`, `username`, `password`, `real_name`, `email`, `phone`, `avatar`, `department_id`, `position`, `status`, `created_at`, `updated_at`) VALUES
  (100001, 'helper001', '123456', '韦以沫', 'helper001@campus.example.com', '13727037615', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper001', 1, '校园服务员', 1, '2026-04-18 19:30:00', '2026-04-18 19:30:00'),
  (100002, 'helper002', '123456', '花清妍', 'helper002@campus.example.com', '13972207470', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper002', 2, '维修协助员', 1, '2026-05-01 02:30:00', '2026-05-01 02:30:00'),
  (100003, 'helper003', '123456', '费宇轩', 'helper003@campus.example.com', '13838784946', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper003', 3, '食堂帮买员', 1, '2026-04-27 22:30:00', '2026-04-27 22:30:00'),
  (100004, 'helper004', '123456', '范欣怡', 'helper004@campus.example.com', '13868537952', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper004', 4, '学习互助志愿者', 1, '2026-05-10 19:30:00', '2026-05-10 19:30:00'),
  (100005, 'helper005', '123456', '鲁若溪', 'helper005@campus.example.com', '13936508412', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper005', 5, '校园代办员', 1, '2026-05-08 19:30:00', '2026-05-08 19:30:00'),
  (100006, 'helper006', '123456', '何浩然', 'helper006@campus.example.com', '13567905440', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper006', 1, '校园服务员', 1, '2026-04-24 03:30:00', '2026-04-24 03:30:00'),
  (100007, 'helper007', '123456', '李清妍', 'helper007@campus.example.com', '13833386768', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper007', 2, '维修协助员', 1, '2026-04-20 18:30:00', '2026-04-20 18:30:00'),
  (100008, 'helper008', '123456', '冯欣怡', 'helper008@campus.example.com', '13736795178', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper008', 3, '食堂帮买员', 1, '2026-04-15 03:30:00', '2026-04-15 03:30:00'),
  (100009, 'helper009', '123456', '范安然', 'helper009@campus.example.com', '13533365285', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper009', 4, '学习互助志愿者', 1, '2026-04-20 22:30:00', '2026-04-20 22:30:00'),
  (100010, 'helper010', '123456', '曹南乔', 'helper010@campus.example.com', '13860960153', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper010', 5, '校园代办员', 1, '2026-04-14 19:30:00', '2026-04-14 19:30:00'),
  (100011, 'helper011', '123456', '魏景行', 'helper011@campus.example.com', '13676979103', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper011', 1, '校园服务员', 1, '2026-04-24 01:30:00', '2026-04-24 01:30:00'),
  (100012, 'helper012', '123456', '马梦瑶', 'helper012@campus.example.com', '13629336854', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper012', 2, '维修协助员', 1, '2026-04-29 02:30:00', '2026-04-29 02:30:00'),
  (100013, 'helper013', '123456', '雷悦宁', 'helper013@campus.example.com', '13912344058', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper013', 3, '食堂帮买员', 1, '2026-04-26 02:30:00', '2026-04-26 02:30:00'),
  (100014, 'helper014', '123456', '赵博文', 'helper014@campus.example.com', '13729376750', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper014', 4, '学习互助志愿者', 1, '2026-05-14 22:30:00', '2026-05-14 22:30:00'),
  (100015, 'helper015', '123456', '马文昊', 'helper015@campus.example.com', '13650236882', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper015', 5, '校园代办员', 1, '2026-05-09 01:30:00', '2026-05-09 01:30:00'),
  (100016, 'helper016', '123456', '孔雅琪', 'helper016@campus.example.com', '13772571039', 'https://api.dicebear.com/7.x/avataaars/svg?seed=helper016', 1, '校园服务员', 1, '2026-05-01 03:30:00', '2026-05-01 03:30:00'),
  (100017, 'student017', '123456', '张书瑶', 'student017@campus.example.com', '13814160251', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student017', 2, '普通学生', 1, '2026-05-07 00:30:00', '2026-05-07 00:30:00'),
  (100018, 'student018', '123456', '谢彦辰', 'student018@campus.example.com', '13672219830', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student018', 3, '校园服务员', 0, '2026-05-13 03:30:00', '2026-05-13 03:30:00'),
  (100019, 'student019', '123456', '陈雅琪', 'student019@campus.example.com', '13740987351', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student019', 4, '维修协助员', 1, '2026-04-20 19:30:00', '2026-04-20 19:30:00'),
  (100020, 'student020', '123456', '李锦程', 'student020@campus.example.com', '13862897283', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student020', 5, '学习互助志愿者', 1, '2026-05-04 02:30:00', '2026-05-04 02:30:00'),
  (100021, 'student021', '123456', '柳天宇', 'student021@campus.example.com', '13669579932', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student021', 1, '社团负责人', 1, '2026-05-07 19:30:00', '2026-05-07 19:30:00'),
  (100022, 'student022', '123456', '沈亦菲', 'student022@campus.example.com', '13637737376', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student022', 2, '班级助理', 1, '2026-04-26 04:30:00', '2026-04-26 04:30:00'),
  (100023, 'student023', '123456', '赵子涵', 'student023@campus.example.com', '13751722880', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student023', 3, '普通学生', 1, '2026-04-27 22:30:00', '2026-04-27 22:30:00'),
  (100024, 'student024', '123456', '鲍天宇', 'student024@campus.example.com', '13681696277', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student024', 4, '校园服务员', 1, '2026-05-13 01:30:00', '2026-05-13 01:30:00'),
  (100025, 'student025', '123456', '严亦菲', 'student025@campus.example.com', '13727474599', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student025', 5, '维修协助员', 1, '2026-05-14 18:30:00', '2026-05-14 18:30:00'),
  (100026, 'student026', '123456', '尤若曦', 'student026@campus.example.com', '13635005175', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student026', 1, '学习互助志愿者', 1, '2026-05-06 18:30:00', '2026-05-06 18:30:00'),
  (100027, 'student027', '123456', '冯书瑶', 'student027@campus.example.com', '13610594393', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student027', 2, '社团负责人', 1, '2026-05-08 00:30:00', '2026-05-08 00:30:00'),
  (100028, 'student028', '123456', '严依琳', 'student028@campus.example.com', '13815533756', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student028', 3, '班级助理', 1, '2026-05-01 23:30:00', '2026-05-01 23:30:00'),
  (100029, 'student029', '123456', '韦梓萱', 'student029@campus.example.com', '13829834788', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student029', 4, '普通学生', 1, '2026-04-22 02:30:00', '2026-04-22 02:30:00'),
  (100030, 'student030', '123456', '施浩然', 'student030@campus.example.com', '13785467665', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student030', 5, '校园服务员', 1, '2026-05-08 22:30:00', '2026-05-08 22:30:00'),
  (100031, 'student031', '123456', '陈晨曦', 'student031@campus.example.com', '13831045468', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student031', 1, '维修协助员', 1, '2026-04-26 21:30:00', '2026-04-26 21:30:00'),
  (100032, 'student032', '123456', '秦雨欣', 'student032@campus.example.com', '13695021020', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student032', 2, '学习互助志愿者', 1, '2026-04-23 18:30:00', '2026-04-23 18:30:00'),
  (100033, 'student033', '123456', '邹嘉言', 'student033@campus.example.com', '13959039041', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student033', 3, '社团负责人', 1, '2026-04-14 23:30:00', '2026-04-14 23:30:00'),
  (100034, 'student034', '123456', '褚清妍', 'student034@campus.example.com', '13933430769', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student034', 4, '班级助理', 1, '2026-04-23 22:30:00', '2026-04-23 22:30:00'),
  (100035, 'student035', '123456', '魏子墨', 'student035@campus.example.com', '13733378652', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student035', 5, '普通学生', 1, '2026-05-14 19:30:00', '2026-05-14 19:30:00'),
  (100036, 'student036', '123456', '柳皓轩', 'student036@campus.example.com', '13682058282', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student036', 1, '校园服务员', 1, '2026-05-02 00:30:00', '2026-05-02 00:30:00'),
  (100037, 'student037', '123456', '何依琳', 'student037@campus.example.com', '13997052857', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student037', 2, '维修协助员', 1, '2026-05-08 18:30:00', '2026-05-08 18:30:00'),
  (100038, 'student038', '123456', '陶锦程', 'student038@campus.example.com', '13779074299', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student038', 3, '学习互助志愿者', 1, '2026-05-02 18:30:00', '2026-05-02 18:30:00'),
  (100039, 'student039', '123456', '喻文昊', 'student039@campus.example.com', '13982553147', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student039', 4, '社团负责人', 1, '2026-05-09 02:30:00', '2026-05-09 02:30:00'),
  (100040, 'student040', '123456', '张宇轩', 'student040@campus.example.com', '13595506842', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student040', 5, '班级助理', 0, '2026-04-22 19:30:00', '2026-04-22 19:30:00'),
  (100041, 'student041', '123456', '任悦宁', 'student041@campus.example.com', '13677040675', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student041', 1, '普通学生', 1, '2026-05-07 18:30:00', '2026-05-07 18:30:00'),
  (100042, 'student042', '123456', '奚悦宁', 'student042@campus.example.com', '13574837219', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student042', 2, '校园服务员', 1, '2026-05-11 01:30:00', '2026-05-11 01:30:00'),
  (100043, 'student043', '123456', '杨思远', 'student043@campus.example.com', '13952185024', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student043', 3, '维修协助员', 1, '2026-05-11 01:30:00', '2026-05-11 01:30:00'),
  (100044, 'student044', '123456', '方思琪', 'student044@campus.example.com', '13967153535', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student044', 4, '学习互助志愿者', 1, '2026-05-02 22:30:00', '2026-05-02 22:30:00'),
  (100045, 'student045', '123456', '杨奕辰', 'student045@campus.example.com', '13930664100', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student045', 5, '社团负责人', 1, '2026-04-22 22:30:00', '2026-04-22 22:30:00'),
  (100046, 'student046', '123456', '吕子墨', 'student046@campus.example.com', '13930977276', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student046', 1, '班级助理', 1, '2026-04-19 21:30:00', '2026-04-19 21:30:00'),
  (100047, 'student047', '123456', '葛彦辰', 'student047@campus.example.com', '13746678860', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student047', 2, '普通学生', 1, '2026-04-27 20:30:00', '2026-04-27 20:30:00'),
  (100048, 'student048', '123456', '金可欣', 'student048@campus.example.com', '13973457407', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student048', 3, '校园服务员', 1, '2026-04-30 20:30:00', '2026-04-30 20:30:00'),
  (100049, 'student049', '123456', '汤若溪', 'student049@campus.example.com', '13511771323', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student049', 4, '维修协助员', 1, '2026-05-01 18:30:00', '2026-05-01 18:30:00'),
  (100050, 'student050', '123456', '赵宇轩', 'student050@campus.example.com', '13821612000', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student050', 5, '学习互助志愿者', 1, '2026-04-28 02:30:00', '2026-04-28 02:30:00'),
  (100051, 'student051', '123456', '张佳宁', 'student051@campus.example.com', '13764441757', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student051', 1, '社团负责人', 1, '2026-05-12 22:30:00', '2026-05-12 22:30:00'),
  (100052, 'student052', '123456', '秦嘉怡', 'student052@campus.example.com', '13680710545', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student052', 2, '班级助理', 1, '2026-05-05 02:30:00', '2026-05-05 02:30:00'),
  (100053, 'student053', '123456', '陈思琪', 'student053@campus.example.com', '13923791652', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student053', 3, '普通学生', 1, '2026-05-12 02:30:00', '2026-05-12 02:30:00'),
  (100054, 'student054', '123456', '鲍梓萱', 'student054@campus.example.com', '13636820244', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student054', 4, '校园服务员', 1, '2026-05-01 20:30:00', '2026-05-01 20:30:00'),
  (100055, 'student055', '123456', '苏沐阳', 'student055@campus.example.com', '13992212611', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student055', 5, '维修协助员', 1, '2026-05-13 23:30:00', '2026-05-13 23:30:00'),
  (100056, 'student056', '123456', '潘承泽', 'student056@campus.example.com', '13784892811', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student056', 1, '学习互助志愿者', 1, '2026-05-14 04:30:00', '2026-05-14 04:30:00'),
  (100057, 'student057', '123456', '钱一诺', 'student057@campus.example.com', '13543666534', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student057', 2, '社团负责人', 1, '2026-05-02 20:30:00', '2026-05-02 20:30:00'),
  (100058, 'student058', '123456', '鲁俊杰', 'student058@campus.example.com', '13831820351', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student058', 3, '班级助理', 1, '2026-05-09 21:30:00', '2026-05-09 21:30:00'),
  (100059, 'student059', '123456', '唐清妍', 'student059@campus.example.com', '13729103922', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student059', 4, '普通学生', 1, '2026-04-24 18:30:00', '2026-04-24 18:30:00'),
  (100060, 'student060', '123456', '俞子墨', 'student060@campus.example.com', '13573991104', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student060', 5, '校园服务员', 1, '2026-05-05 19:30:00', '2026-05-05 19:30:00'),
  (100061, 'student061', '123456', '鲁锦程', 'student061@campus.example.com', '13566521848', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student061', 1, '维修协助员', 1, '2026-04-15 02:30:00', '2026-04-15 02:30:00'),
  (100062, 'student062', '123456', '尤子涵', 'student062@campus.example.com', '13674082357', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student062', 2, '学习互助志愿者', 1, '2026-05-14 04:30:00', '2026-05-14 04:30:00'),
  (100063, 'student063', '123456', '柳锦程', 'student063@campus.example.com', '13940456293', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student063', 3, '社团负责人', 1, '2026-04-23 22:30:00', '2026-04-23 22:30:00'),
  (100064, 'student064', '123456', '陈诗涵', 'student064@campus.example.com', '13867798367', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student064', 4, '班级助理', 0, '2026-05-14 18:30:00', '2026-05-14 18:30:00'),
  (100065, 'student065', '123456', '吴景行', 'student065@campus.example.com', '13783807950', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student065', 5, '普通学生', 1, '2026-04-16 00:30:00', '2026-04-16 00:30:00'),
  (100066, 'student066', '123456', '喻梦瑶', 'student066@campus.example.com', '13721941247', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student066', 1, '校园服务员', 1, '2026-04-17 01:30:00', '2026-04-17 01:30:00'),
  (100067, 'student067', '123456', '马博文', 'student067@campus.example.com', '13858795703', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student067', 2, '维修协助员', 1, '2026-05-02 19:30:00', '2026-05-02 19:30:00'),
  (100068, 'student068', '123456', '苗泽宇', 'student068@campus.example.com', '13530481926', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student068', 3, '学习互助志愿者', 1, '2026-04-23 04:30:00', '2026-04-23 04:30:00'),
  (100069, 'student069', '123456', '魏书瑶', 'student069@campus.example.com', '13663136804', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student069', 4, '社团负责人', 1, '2026-05-08 23:30:00', '2026-05-08 23:30:00'),
  (100070, 'student070', '123456', '章若溪', 'student070@campus.example.com', '13945830972', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student070', 5, '班级助理', 1, '2026-04-21 23:30:00', '2026-04-21 23:30:00'),
  (100071, 'student071', '123456', '谢博文', 'student071@campus.example.com', '13545780047', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student071', 1, '普通学生', 1, '2026-05-13 02:30:00', '2026-05-13 02:30:00'),
  (100072, 'student072', '123456', '马佳宁', 'student072@campus.example.com', '13563408474', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student072', 2, '校园服务员', 1, '2026-04-22 01:30:00', '2026-04-22 01:30:00'),
  (100073, 'student073', '123456', '吕博文', 'student073@campus.example.com', '13758261664', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student073', 3, '维修协助员', 1, '2026-04-28 03:30:00', '2026-04-28 03:30:00'),
  (100074, 'student074', '123456', '苏语嫣', 'student074@campus.example.com', '13951468675', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student074', 4, '学习互助志愿者', 1, '2026-05-08 01:30:00', '2026-05-08 01:30:00'),
  (100075, 'student075', '123456', '吴彦辰', 'student075@campus.example.com', '13956932757', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student075', 5, '社团负责人', 1, '2026-05-09 03:30:00', '2026-05-09 03:30:00'),
  (100076, 'student076', '123456', '卫晨曦', 'student076@campus.example.com', '13828384180', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student076', 1, '班级助理', 1, '2026-04-25 22:30:00', '2026-04-25 22:30:00'),
  (100077, 'student077', '123456', '马书瑶', 'student077@campus.example.com', '13925324103', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student077', 2, '普通学生', 1, '2026-04-19 19:30:00', '2026-04-19 19:30:00'),
  (100078, 'student078', '123456', '凤悦宁', 'student078@campus.example.com', '13560642894', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student078', 3, '校园服务员', 1, '2026-04-25 23:30:00', '2026-04-25 23:30:00'),
  (100079, 'student079', '123456', '薛承泽', 'student079@campus.example.com', '13622030347', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student079', 4, '维修协助员', 1, '2026-04-23 03:30:00', '2026-04-23 03:30:00'),
  (100080, 'student080', '123456', '邹书瑶', 'student080@campus.example.com', '13661840573', 'https://api.dicebear.com/7.x/avataaars/svg?seed=student080', 5, '学习互助志愿者', 1, '2026-05-10 18:30:00', '2026-05-10 18:30:00');

-- 演示用户角色绑定：服务人员绑定 SERVICE_PROVIDER，其他用户绑定 STUDENT；如果角色不存在则跳过。
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100001, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100002, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100003, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100004, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100005, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100006, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100007, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100008, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100009, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100010, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100011, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100012, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100013, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100014, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100015, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100016, `id` FROM `sys_role` WHERE `role_code` = 'SERVICE_PROVIDER';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100017, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100018, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100019, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100020, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100021, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100022, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100023, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100024, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100025, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100026, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100027, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100028, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100029, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100030, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100031, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100032, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100033, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100034, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100035, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100036, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100037, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100038, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100039, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100040, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100041, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100042, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100043, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100044, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100045, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100046, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100047, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100048, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100049, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100050, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100051, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100052, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100053, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100054, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100055, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100056, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100057, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100058, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100059, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100060, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100061, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100062, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100063, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100064, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100065, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100066, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100067, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100068, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100069, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100070, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100071, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100072, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100073, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100074, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100075, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100076, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100077, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100078, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100079, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';
INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`) SELECT 100080, `id` FROM `sys_role` WHERE `role_code` = 'STUDENT';

INSERT INTO `campus_service` (`id`, `name`, `category`, `description`, `base_price`, `cover_image`, `sort`, `status`, `created_at`, `updated_at`) VALUES
  (200001, '东门快递代取', '快递代取', '从东门驿站取件送到宿舍楼下。', '2.17', 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800', 1, 1, '2026-05-30 23:05:00', '2026-05-30 23:05:00'),
  (200002, '西门快递代取', '快递代取', '适合大件包裹和多件快递。', '5.65', 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800', 2, 1, '2026-06-22 21:50:00', '2026-06-22 21:50:00'),
  (200003, '晚间快递代取', '快递代取', '晚课后取件，送到指定楼栋。', '4.61', 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800', 3, 1, '2026-04-22 22:05:00', '2026-04-22 22:05:00'),
  (200004, '雨天快递帮取', '快递代取', '下雨天代取包裹，减少排队。', '4.11', 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800', 4, 1, '2026-05-15 06:30:00', '2026-05-15 06:30:00'),
  (200005, '宿舍楼下送件', '快递代取', '快递站到宿舍楼大厅配送。', '5.75', 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800', 5, 1, '2026-05-12 18:20:00', '2026-05-12 18:20:00'),
  (200006, '多件快递集中取', '快递代取', '一次取多件，适合网购集中到货。', '5.33', 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800', 6, 1, '2026-06-22 09:15:00', '2026-06-22 09:15:00'),
  (200007, '生鲜快递及时取', '快递代取', '冷链或生鲜包裹优先送达。', '5.33', 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800', 7, 1, '2026-07-03 21:40:00', '2026-07-03 21:40:00'),
  (200008, '东门快递代取 2组', '快递代取', '从东门驿站取件送到宿舍楼下。', '5.77', 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800', 8, 1, '2026-04-21 22:20:00', '2026-04-21 22:20:00'),
  (200009, '西门快递代取 2组', '快递代取', '适合大件包裹和多件快递。', '3.14', 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800', 9, 1, '2026-04-17 03:30:00', '2026-04-17 03:30:00'),
  (200010, '晚间快递代取 2组', '快递代取', '晚课后取件，送到指定楼栋。', '2.23', 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800', 10, 1, '2026-04-14 22:50:00', '2026-04-14 22:50:00'),
  (200011, '雨天快递帮取 2组', '快递代取', '下雨天代取包裹，减少排队。', '5.49', 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800', 11, 1, '2026-04-21 23:20:00', '2026-04-21 23:20:00'),
  (200012, '宿舍楼下送件 2组', '快递代取', '快递站到宿舍楼大厅配送。', '3.71', 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800', 12, 1, '2026-05-04 22:05:00', '2026-05-04 22:05:00'),
  (200013, '多件快递集中取 2组', '快递代取', '一次取多件，适合网购集中到货。', '2.61', 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800', 13, 1, '2026-07-12 03:30:00', '2026-07-12 03:30:00'),
  (200014, '生鲜快递及时取 2组', '快递代取', '冷链或生鲜包裹优先送达。', '4.41', 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800', 14, 1, '2026-06-30 21:50:00', '2026-06-30 21:50:00'),
  (200015, '第一食堂帮买', '食堂帮买', '早餐午餐晚餐都可帮带。', '7.93', 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=800', 15, 1, '2026-04-22 08:20:00', '2026-04-22 08:20:00'),
  (200016, '第二食堂帮买', '食堂帮买', '热门窗口餐食代买。', '8.38', 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=800', 16, 1, '2026-05-30 20:50:00', '2026-05-30 20:50:00'),
  (200017, '晚自习夜宵帮带', '食堂帮买', '夜宵、饮品、便利店用品帮带。', '4.63', 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=800', 17, 1, '2026-06-09 23:15:00', '2026-06-09 23:15:00'),
  (200018, '雨天餐食帮带', '食堂帮买', '雨天不用排队，送到楼下。', '8.94', 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=800', 18, 1, '2026-06-23 17:35:00', '2026-06-23 17:35:00'),
  (200019, '社团活动餐食代买', '食堂帮买', '活动人数较多时可提前预约。', '4.53', 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=800', 19, 1, '2026-06-27 22:45:00', '2026-06-27 22:45:00'),
  (200020, '便利店用品帮买', '食堂帮买', '纸巾、水、零食等日用品帮带。', '4.75', 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=800', 20, 1, '2026-06-30 08:50:00', '2026-06-30 08:50:00'),
  (200021, '第一食堂帮买 2组', '食堂帮买', '早餐午餐晚餐都可帮带。', '5.48', 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=800', 21, 1, '2026-04-23 06:35:00', '2026-04-23 06:35:00'),
  (200022, '第二食堂帮买 2组', '食堂帮买', '热门窗口餐食代买。', '4.09', 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=800', 22, 1, '2026-04-22 05:10:00', '2026-04-22 05:10:00'),
  (200023, '晚自习夜宵帮带 2组', '食堂帮买', '夜宵、饮品、便利店用品帮带。', '4.95', 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=800', 23, 1, '2026-06-20 03:05:00', '2026-06-20 03:05:00'),
  (200024, '雨天餐食帮带 2组', '食堂帮买', '雨天不用排队，送到楼下。', '7.45', 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=800', 24, 1, '2026-06-16 00:35:00', '2026-06-16 00:35:00'),
  (200025, '社团活动餐食代买 2组', '食堂帮买', '活动人数较多时可提前预约。', '3.45', 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=800', 25, 1, '2026-07-02 20:05:00', '2026-07-02 20:05:00'),
  (200026, '便利店用品帮买 2组', '食堂帮买', '纸巾、水、零食等日用品帮带。', '8.84', 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=800', 26, 1, '2026-06-01 00:05:00', '2026-06-01 00:05:00'),
  (200027, '宿舍网络报修', '宿舍报修', '网络不稳、断网问题在线登记。', '0.00', 'https://images.unsplash.com/photo-1581090464777-f3220bbe1b8b?w=800', 27, 1, '2026-05-14 07:50:00', '2026-05-14 07:50:00'),
  (200028, '水电问题报修', '宿舍报修', '水龙头、插座、灯具问题登记。', '0.00', 'https://images.unsplash.com/photo-1581090464777-f3220bbe1b8b?w=800', 28, 1, '2026-05-08 07:50:00', '2026-05-08 07:50:00'),
  (200029, '门锁钥匙报修', '宿舍报修', '门锁卡顿、钥匙异常快速登记。', '0.00', 'https://images.unsplash.com/photo-1581090464777-f3220bbe1b8b?w=800', 29, 1, '2026-05-02 03:35:00', '2026-05-02 03:35:00'),
  (200030, '空调风扇报修', '宿舍报修', '宿舍制冷和通风设备问题。', '0.00', 'https://images.unsplash.com/photo-1581090464777-f3220bbe1b8b?w=800', 30, 1, '2026-06-13 21:25:00', '2026-06-13 21:25:00'),
  (200031, '公共区域报修', '宿舍报修', '楼道灯、洗衣机、饮水机问题反馈。', '0.00', 'https://images.unsplash.com/photo-1581090464777-f3220bbe1b8b?w=800', 31, 1, '2026-05-06 02:35:00', '2026-05-06 02:35:00'),
  (200032, '宿舍网络报修 2组', '宿舍报修', '网络不稳、断网问题在线登记。', '0.00', 'https://images.unsplash.com/photo-1581090464777-f3220bbe1b8b?w=800', 32, 1, '2026-05-13 07:05:00', '2026-05-13 07:05:00'),
  (200033, '水电问题报修 2组', '宿舍报修', '水龙头、插座、灯具问题登记。', '0.00', 'https://images.unsplash.com/photo-1581090464777-f3220bbe1b8b?w=800', 33, 1, '2026-05-09 04:35:00', '2026-05-09 04:35:00'),
  (200034, '门锁钥匙报修 2组', '宿舍报修', '门锁卡顿、钥匙异常快速登记。', '0.00', 'https://images.unsplash.com/photo-1581090464777-f3220bbe1b8b?w=800', 34, 0, '2026-04-23 20:25:00', '2026-04-23 20:25:00'),
  (200035, '空调风扇报修 2组', '宿舍报修', '宿舍制冷和通风设备问题。', '0.00', 'https://images.unsplash.com/photo-1581090464777-f3220bbe1b8b?w=800', 35, 1, '2026-04-27 07:10:00', '2026-04-27 07:10:00'),
  (200036, '公共区域报修 2组', '宿舍报修', '楼道灯、洗衣机、饮水机问题反馈。', '0.00', 'https://images.unsplash.com/photo-1581090464777-f3220bbe1b8b?w=800', 36, 1, '2026-04-19 07:05:00', '2026-04-19 07:05:00'),
  (200037, '教材资料转让', '二手交易', '教材、试卷资料、考证书籍登记。', '1.10', 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800', 37, 1, '2026-05-07 01:40:00', '2026-05-07 01:40:00'),
  (200038, '数码配件转让', '二手交易', '耳机、键盘、显示器等闲置。', '1.40', 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800', 38, 0, '2026-07-03 03:05:00', '2026-07-03 03:05:00'),
  (200039, '生活用品转让', '二手交易', '收纳、台灯、小电器等用品。', '1.03', 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800', 39, 1, '2026-05-26 05:45:00', '2026-05-26 05:45:00'),
  (200040, '毕业季闲置专区', '二手交易', '毕业搬寝物品集中发布。', '0.47', 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800', 40, 1, '2026-05-25 04:25:00', '2026-05-25 04:25:00'),
  (200041, '自行车转让', '二手交易', '校园通勤车和配件转让。', '1.16', 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800', 41, 1, '2026-04-18 03:00:00', '2026-04-18 03:00:00'),
  (200042, '教材资料转让 2组', '二手交易', '教材、试卷资料、考证书籍登记。', '0.78', 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800', 42, 1, '2026-06-22 00:15:00', '2026-06-22 00:15:00'),
  (200043, '数码配件转让 2组', '二手交易', '耳机、键盘、显示器等闲置。', '1.09', 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800', 43, 1, '2026-05-24 06:20:00', '2026-05-24 06:20:00'),
  (200044, '生活用品转让 2组', '二手交易', '收纳、台灯、小电器等用品。', '0.31', 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800', 44, 1, '2026-06-05 07:45:00', '2026-06-05 07:45:00'),
  (200045, '毕业季闲置专区 2组', '二手交易', '毕业搬寝物品集中发布。', '2.36', 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800', 45, 1, '2026-04-19 02:55:00', '2026-04-19 02:55:00'),
  (200046, '自行车转让 2组', '二手交易', '校园通勤车和配件转让。', '2.70', 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800', 46, 1, '2026-04-17 20:20:00', '2026-04-17 20:20:00'),
  (200047, '课程资料互助', '学习互助', '课程笔记、复习资料、作业思路交流。', '3.12', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 47, 1, '2026-06-18 04:25:00', '2026-06-18 04:25:00'),
  (200048, '四六级学习搭子', '学习互助', '英语听力阅读互助打卡。', '2.75', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 48, 1, '2026-05-11 20:45:00', '2026-05-11 20:45:00'),
  (200049, '编程作业答疑', '学习互助', 'Java、Vue、数据库作业答疑。', '12.72', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 49, 1, '2026-06-26 23:45:00', '2026-06-26 23:45:00'),
  (200050, '考研自习组队', '学习互助', '自习搭子和资料共享。', '13.83', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 50, 1, '2026-05-30 08:20:00', '2026-05-30 08:20:00'),
  (200051, '课程资料互助 2组', '学习互助', '课程笔记、复习资料、作业思路交流。', '14.13', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 51, 1, '2026-06-06 09:25:00', '2026-06-06 09:25:00'),
  (200052, '四六级学习搭子 2组', '学习互助', '英语听力阅读互助打卡。', '2.65', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 52, 1, '2026-07-10 09:05:00', '2026-07-10 09:05:00'),
  (200053, '编程作业答疑 2组', '学习互助', 'Java、Vue、数据库作业答疑。', '13.62', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 53, 1, '2026-05-31 06:50:00', '2026-05-31 06:50:00'),
  (200054, '考研自习组队 2组', '学习互助', '自习搭子和资料共享。', '5.12', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 54, 1, '2026-06-02 18:35:00', '2026-06-02 18:35:00'),
  (200055, '打印装订代办', '校园代办', '资料打印、装订、送达。', '7.10', 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800', 55, 1, '2026-06-25 06:45:00', '2026-06-25 06:45:00'),
  (200056, '表格递交代办', '校园代办', '教务材料、活动表格代交。', '9.69', 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800', 56, 1, '2026-05-05 19:20:00', '2026-05-05 19:20:00'),
  (200057, '活动报名提醒', '校园代办', '讲座、社团、比赛报名提醒。', '9.54', 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800', 57, 1, '2026-06-05 08:05:00', '2026-06-05 08:05:00'),
  (200058, '校园事务咨询', '校园代办', '流程说明、地点查询、办理提醒。', '2.22', 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800', 58, 1, '2026-07-01 18:15:00', '2026-07-01 18:15:00'),
  (200059, '打印装订代办 2组', '校园代办', '资料打印、装订、送达。', '9.48', 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800', 59, 1, '2026-06-03 01:15:00', '2026-06-03 01:15:00'),
  (200060, '表格递交代办 2组', '校园代办', '教务材料、活动表格代交。', '9.14', 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800', 60, 1, '2026-06-22 23:50:00', '2026-06-22 23:50:00');

INSERT INTO `campus_service_order` (`id`, `order_no`, `service_id`, `user_id`, `assignee_id`, `title`, `description`, `pickup_address`, `delivery_address`, `contact_phone`, `appointment_time`, `fee`, `status`, `remark`, `created_at`, `updated_at`) VALUES
  (600001, 'CSD202607070001', 200053, 100074, 100007, 'Java作业思路答疑', '需要今晚一起看题，地点图书馆。', '图书馆北门', '北苑宿舍617室', '13557303131', '2026-07-07 20:25:00', '16.52', 2, '服务正在处理中', '2026-07-07 06:15:00', '2026-07-09 15:45:00'),
  (600002, 'CSD202607090002', 200003, 100020, 100012, '两个包裹送到楼下', '快递站排队较久，希望下午送达。', '第二食堂二楼', '留学生公寓186室', '13746155527', '2026-07-10 05:35:00', '6.08', 2, '服务正在处理中', '2026-07-09 05:45:00', '2026-07-10 11:55:00'),
  (600003, 'CSD202604190003', 200056, 100044, NULL, '活动报名提醒', '资料已经准备好，需要按时递交。', '西门快递站', '海棠公寓608室', '13710951836', '2026-04-20 13:40:00', '12.71', 1, '等待服务人员接单', '2026-04-19 05:30:00', '2026-04-19 05:30:00'),
  (600004, 'CSD202604180004', 200053, 100059, 100010, '四六级听力打卡', '资料比较散，想一起整理成提纲。', '图书馆北门', '6号宿舍楼138室', '13710617209', '2026-04-18 19:50:00', '13.51', 3, '服务已完成', '2026-04-18 08:20:00', '2026-04-20 13:50:00'),
  (600005, 'CSD202605160005', 200019, 100042, 100016, '晚餐帮带到宿舍楼下', '需要饮品和简餐，送到宿舍楼下。', '第二食堂二楼', '海棠公寓284室', '13967904997', '2026-05-17 05:30:00', '5.01', 3, '服务已完成', '2026-05-16 19:40:00', '2026-05-20 09:40:00'),
  (600006, 'CSD202606070006', 200028, 100048, 100014, '门锁开关不顺畅', '不影响安全，但使用起来不方便。', '宿舍楼大厅', '5号宿舍楼344室', '13795915124', '2026-06-08 20:40:00', '0.00', 2, '服务正在处理中', '2026-06-07 20:00:00', '2026-06-07 22:10:00'),
  (600007, 'CSD202606100007', 200028, 100017, 100001, '寝室灯管需要维修', '问题已经出现两天，希望尽快安排处理。', '北门服务点', '3号宿舍楼202室', '13950746037', '2026-06-12 21:30:00', '0.00', 3, '服务已完成', '2026-06-10 21:10:00', '2026-06-11 05:10:00'),
  (600008, 'CSD202605010008', 200005, 100043, 100011, '东门快递麻烦代取', '有一件大包裹，麻烦轻拿轻放。', '第一食堂一楼', '北苑宿舍359室', '13947084498', '2026-05-01 14:15:00', '7.75', 3, '服务已完成', '2026-05-01 08:15:00', '2026-05-02 16:55:00'),
  (600009, 'CSD202606020009', 200057, 100043, NULL, '教务表格代交', '资料已经准备好，需要按时递交。', '北门服务点', '4号宿舍楼367室', '13566645688', '2026-06-04 03:20:00', '13.07', 1, '等待服务人员接单', '2026-06-02 18:50:00', '2026-06-02 18:50:00'),
  (600010, 'CSD202607060010', 200060, 100022, 100011, '教务表格代交', '地点不太熟，希望帮忙确认流程。', '图书馆北门', '4号宿舍楼311室', '13987924477', '2026-07-06 19:25:00', '8.28', 2, '服务正在处理中', '2026-07-06 01:05:00', '2026-07-06 19:35:00'),
  (600011, 'CSD202604150011', 200033, 100046, 100011, '宿舍网络不稳定', '不影响安全，但使用起来不方便。', '东门快递站', '3号宿舍楼449室', '13921225628', '2026-04-16 01:55:00', '0.00', 2, '服务人员已接单，正在联系用户', '2026-04-15 01:45:00', '2026-04-18 06:25:00'),
  (600012, 'CSD202606070012', 200024, 100060, 100007, '第二食堂餐食代买', '社团排练中，麻烦帮买几份晚餐。', '西门快递站', '1号宿舍楼311室', '13523433541', '2026-06-09 22:30:00', '6.45', 2, '服务人员已接单，正在联系用户', '2026-06-07 21:40:00', '2026-06-08 13:50:00'),
  (600013, 'CSD202605230013', 200011, 100052, 100003, '两个包裹送到楼下', '包裹不重，取件码已发，送到宿舍大厅即可。', '第一食堂一楼', '5号宿舍楼614室', '13742227215', '2026-05-24 01:25:00', '6.38', 2, '服务人员已接单，正在联系用户', '2026-05-23 08:35:00', '2026-05-25 00:15:00'),
  (600014, 'CSD202605110014', 200005, 100028, 100005, '两个包裹送到楼下', '快递站排队较久，希望下午送达。', '教学楼A区门口', '6号宿舍楼585室', '13979655685', '2026-05-11 10:50:00', '6.30', 2, '服务正在处理中', '2026-05-11 07:30:00', '2026-05-15 01:00:00'),
  (600015, 'CSD202607050015', 200009, 100077, 100005, '两个包裹送到楼下', '包裹不重，取件码已发，送到宿舍大厅即可。', '东门快递站', '留学生公寓250室', '13782431130', '2026-07-05 12:50:00', '2.61', 2, '服务正在处理中', '2026-07-05 07:20:00', '2026-07-07 19:20:00'),
  (600016, 'CSD202606100016', 200049, 100057, 100003, 'Java作业思路答疑', '资料比较散，想一起整理成提纲。', '北门服务点', '留学生公寓561室', '13891215651', '2026-06-11 22:25:00', '13.48', 2, '服务正在处理中', '2026-06-10 00:55:00', '2026-06-12 16:55:00'),
  (600017, 'CSD202605150017', 200053, 100069, 100009, '数据库复习资料互助', '需要今晚一起看题，地点图书馆。', '西门快递站', '南苑宿舍170室', '13534868099', '2026-05-16 04:40:00', '14.49', 3, '服务已完成', '2026-05-15 04:40:00', '2026-05-16 22:10:00'),
  (600018, 'CSD202606140018', 200025, 100026, 100004, '便利店用品帮带', '需要饮品和简餐，送到宿舍楼下。', '西门快递站', '6号宿舍楼103室', '13920483308', '2026-06-15 13:05:00', '4.38', 2, '服务人员已接单，正在联系用户', '2026-06-14 00:45:00', '2026-06-14 09:05:00'),
  (600019, 'CSD202605090019', 200059, 100032, 100004, '校园地点咨询', '时间比较紧，希望当天完成。', '第二食堂二楼', '海棠公寓600室', '13528883958', '2026-05-09 21:20:00', '9.36', 3, '服务已完成', '2026-05-09 04:40:00', '2026-05-10 10:00:00'),
  (600020, 'CSD202606180020', 200004, 100026, 100011, '两个包裹送到楼下', '有一件大包裹，麻烦轻拿轻放。', '教学楼A区门口', '3号宿舍楼407室', '13877000125', '2026-06-19 04:40:00', '6.23', 2, '服务人员已接单，正在联系用户', '2026-06-18 19:10:00', '2026-06-21 00:50:00'),
  (600021, 'CSD202606150021', 200054, 100046, 100002, '课程笔记整理互助', '需要今晚一起看题，地点图书馆。', '教学楼A区门口', '留学生公寓300室', '13825219090', '2026-06-16 07:05:00', '7.76', 2, '服务人员已接单，正在联系用户', '2026-06-15 07:35:00', '2026-06-18 13:55:00'),
  (600022, 'CSD202605170022', 200041, 100027, 100009, '闲置台灯转让', '附带配件齐全，适合低年级同学。', '第二食堂二楼', '2号宿舍楼403室', '13550170260', '2026-05-18 08:05:00', '3.00', 3, '服务已完成', '2026-05-17 07:35:00', '2026-05-18 17:35:00'),
  (600023, 'CSD202605220023', 200057, 100053, 100009, '校园地点咨询', '时间比较紧，希望当天完成。', '宿舍楼大厅', '2号宿舍楼421室', '13845685609', '2026-05-22 19:10:00', '11.20', 3, '服务已完成', '2026-05-22 08:10:00', '2026-05-25 06:00:00'),
  (600024, 'CSD202606200024', 200030, 100076, 100007, '水龙头漏水登记', '不影响安全，但使用起来不方便。', '图书馆北门', '5号宿舍楼353室', '13653462848', '2026-06-21 13:40:00', '0.00', 3, '服务已完成', '2026-06-20 04:00:00', '2026-06-23 05:10:00'),
  (600025, 'CSD202604270025', 200022, 100079, 100003, '晚餐帮带到宿舍楼下', '需要饮品和简餐，送到宿舍楼下。', '北门服务点', '南苑宿舍103室', '13936137786', '2026-04-28 12:30:00', '6.52', 2, '服务正在处理中', '2026-04-27 06:40:00', '2026-05-01 05:30:00'),
  (600026, 'CSD202606290026', 200016, 100072, 100013, '便利店用品帮带', '下课时间赶不上，麻烦帮带一份套餐。', '北门服务点', '6号宿舍楼212室', '13565049821', '2026-06-29 23:50:00', '10.74', 3, '服务已完成', '2026-06-29 03:00:00', '2026-06-30 17:40:00'),
  (600027, 'CSD202604240027', 200035, 100071, 100008, '宿舍网络不稳定', '麻烦维修人员联系后上门查看。', '西门快递站', '6号宿舍楼554室', '13593928170', '2026-04-25 09:50:00', '0.00', 3, '服务已完成', '2026-04-24 05:40:00', '2026-04-27 20:10:00'),
  (600028, 'CSD202605050028', 200033, 100072, 100007, '水龙头漏水登记', '不影响安全，但使用起来不方便。', '第一食堂一楼', '3号宿舍楼468室', '13999652716', '2026-05-06 20:10:00', '0.00', 3, '服务已完成', '2026-05-05 04:40:00', '2026-05-07 16:30:00'),
  (600029, 'CSD202605170029', 200031, 100068, 100005, '门锁开关不顺畅', '问题已经出现两天，希望尽快安排处理。', '西门快递站', '3号宿舍楼468室', '13790651574', '2026-05-17 21:25:00', '0.00', 3, '服务已完成', '2026-05-17 09:15:00', '2026-05-18 14:55:00'),
  (600030, 'CSD202606220030', 200013, 100022, 100002, '晚课后快递帮带', '包裹不重，取件码已发，送到宿舍大厅即可。', '宿舍楼大厅', '6号宿舍楼572室', '13590842723', '2026-06-22 23:35:00', '5.11', 3, '服务已完成', '2026-06-22 18:45:00', '2026-06-24 03:05:00'),
  (600031, 'CSD202604190031', 200019, 100063, 100011, '活动饮品帮买', '下课时间赶不上，麻烦帮带一份套餐。', '西门快递站', '2号宿舍楼335室', '13538640116', '2026-04-19 21:50:00', '6.56', 2, '服务人员已接单，正在联系用户', '2026-04-19 01:00:00', '2026-04-19 14:10:00'),
  (600032, 'CSD202605180032', 200056, 100043, 100002, '活动报名提醒', '地点不太熟，希望帮忙确认流程。', '西门快递站', '南苑宿舍282室', '13829452160', '2026-05-18 22:05:00', '12.48', 3, '服务已完成', '2026-05-18 01:55:00', '2026-05-21 00:55:00'),
  (600033, 'CSD202606230033', 200028, 100064, NULL, '门锁开关不顺畅', '不影响安全，但使用起来不方便。', '宿舍楼大厅', '4号宿舍楼491室', '13761960114', '2026-06-24 19:40:00', '0.00', 1, '等待服务人员接单', '2026-06-23 23:50:00', '2026-06-23 23:50:00'),
  (600034, 'CSD202607060034', 200001, 100046, NULL, '两个包裹送到楼下', '有一件大包裹，麻烦轻拿轻放。', '东门快递站', '南苑宿舍324室', '13628614216', '2026-07-06 16:15:00', '2.41', 1, '等待服务人员接单', '2026-07-06 06:45:00', '2026-07-06 06:45:00'),
  (600035, 'CSD202604240035', 200038, 100039, 100003, '毕业季用品转让', '可小刀，优先同校同学。', '宿舍楼大厅', '6号宿舍楼622室', '13762611155', '2026-04-24 20:15:00', '3.00', 2, '服务人员已接单，正在联系用户', '2026-04-24 00:25:00', '2026-04-24 11:35:00'),
  (600036, 'CSD202606030036', 200038, 100061, 100016, '教材转让登记', '可小刀，优先同校同学。', '北门服务点', '留学生公寓477室', '13618159037', '2026-06-05 18:45:00', '2.00', 2, '服务人员已接单，正在联系用户', '2026-06-03 22:35:00', '2026-06-05 08:45:00'),
  (600037, 'CSD202605190037', 200012, 100020, 100008, '帮取快递到宿舍楼', '快递站排队较久，希望下午送达。', '图书馆北门', '南苑宿舍448室', '13530540779', '2026-05-20 18:50:00', '6.50', 3, '服务已完成', '2026-05-19 07:10:00', '2026-05-23 06:40:00'),
  (600038, 'CSD202605310038', 200038, 100060, 100001, '闲置台灯转让', '物品保存较好，希望在校园内当面确认。', '图书馆北门', '4号宿舍楼627室', '13650027650', '2026-05-31 13:05:00', '3.00', 2, '服务正在处理中', '2026-05-31 04:25:00', '2026-06-03 15:25:00'),
  (600039, 'CSD202605030039', 200025, 100051, NULL, '活动饮品帮买', '下课时间赶不上，麻烦帮带一份套餐。', '西门快递站', '3号宿舍楼164室', '13638530398', '2026-05-04 20:10:00', '3.71', 1, '等待服务人员接单', '2026-05-03 05:50:00', '2026-05-03 05:50:00'),
  (600040, 'CSD202606270040', 200020, 100069, 100009, '活动饮品帮买', '下课时间赶不上，麻烦帮带一份套餐。', '第一食堂一楼', '4号宿舍楼356室', '13566728216', '2026-06-28 14:10:00', '5.87', 2, '服务正在处理中', '2026-06-27 20:30:00', '2026-06-29 04:40:00'),
  (600041, 'CSD202604220041', 200041, 100066, 100007, '教材转让登记', '附带配件齐全，适合低年级同学。', '图书馆北门', '2号宿舍楼402室', '13615175645', '2026-04-24 05:35:00', '2.00', 2, '服务人员已接单，正在联系用户', '2026-04-22 22:15:00', '2026-04-26 13:25:00'),
  (600042, 'CSD202605070042', 200060, 100034, 100003, '资料打印装订', '时间比较紧，希望当天完成。', '北门服务点', '4号宿舍楼388室', '13822735461', '2026-05-07 16:20:00', '8.46', 2, '服务正在处理中', '2026-05-07 05:50:00', '2026-05-10 21:40:00'),
  (600043, 'CSD202606280043', 200014, 100026, 100010, '晚课后快递帮带', '包裹不重，取件码已发，送到宿舍大厅即可。', '第一食堂一楼', '5号宿舍楼243室', '13822547021', '2026-06-30 20:20:00', '5.61', 2, '服务正在处理中', '2026-06-28 21:10:00', '2026-07-01 22:50:00'),
  (600044, 'CSD202605210044', 200009, 100059, 100010, '晚课后快递帮带', '有一件大包裹，麻烦轻拿轻放。', '第二食堂二楼', '5号宿舍楼427室', '13691675088', '2026-05-21 22:40:00', '6.85', 3, '服务已完成', '2026-05-21 07:30:00', '2026-05-22 06:40:00'),
  (600045, 'CSD202606150045', 200052, 100035, 100004, '数据库复习资料互助', '资料比较散，想一起整理成提纲。', '教学楼A区门口', '北苑宿舍572室', '13647773910', '2026-06-16 22:45:00', '3.13', 3, '服务已完成', '2026-06-15 00:05:00', '2026-06-18 19:25:00'),
  (600046, 'CSD202606130046', 200018, 100031, 100010, '第二食堂餐食代买', '社团排练中，麻烦帮买几份晚餐。', '西门快递站', '南苑宿舍504室', '13929611577', '2026-06-15 14:30:00', '10.76', 3, '服务已完成', '2026-06-13 19:00:00', '2026-06-14 08:10:00'),
  (600047, 'CSD202606110047', 200028, 100073, 100016, '寝室灯管需要维修', '问题已经出现两天，希望尽快安排处理。', '西门快递站', '留学生公寓301室', '13939209437', '2026-06-11 15:30:00', '0.00', 2, '服务人员已接单，正在联系用户', '2026-06-11 07:40:00', '2026-06-12 16:20:00'),
  (600048, 'CSD202605130048', 200010, 100073, 100002, '东门快递麻烦代取', '快递站排队较久，希望下午送达。', '西门快递站', '6号宿舍楼609室', '13552202114', '2026-05-14 05:45:00', '2.59', 2, '服务人员已接单，正在联系用户', '2026-05-13 04:55:00', '2026-05-16 03:35:00'),
  (600049, 'CSD202605310049', 200041, 100020, 100010, '闲置台灯转让', '可小刀，优先同校同学。', '宿舍楼大厅', '留学生公寓127室', '13580176888', '2026-06-01 11:20:00', '5.00', 3, '服务已完成', '2026-05-31 02:00:00', '2026-06-01 03:10:00'),
  (600050, 'CSD202606210050', 200040, 100067, 100010, '教材转让登记', '附带配件齐全，适合低年级同学。', '教学楼A区门口', '5号宿舍楼560室', '13762233138', '2026-06-21 15:25:00', '1.00', 2, '服务人员已接单，正在联系用户', '2026-06-21 01:55:00', '2026-06-24 14:45:00'),
  (600051, 'CSD202604190051', 200022, 100048, 100008, '第二食堂餐食代买', '下课时间赶不上，麻烦帮带一份套餐。', '东门快递站', '1号宿舍楼105室', '13527839512', '2026-04-21 08:00:00', '5.17', 3, '服务已完成', '2026-04-19 22:20:00', '2026-04-22 15:10:00'),
  (600052, 'CSD202606290052', 200060, 100048, 100016, '教务表格代交', '资料已经准备好，需要按时递交。', '宿舍楼大厅', '南苑宿舍349室', '13968882294', '2026-06-30 00:00:00', '9.59', 3, '服务已完成', '2026-06-29 22:20:00', '2026-06-30 00:10:00'),
  (600053, 'CSD202605200053', 200004, 100033, 100007, '帮取快递到宿舍楼', '快递站排队较久，希望下午送达。', '西门快递站', '海棠公寓159室', '13681507352', '2026-05-21 04:30:00', '7.61', 3, '服务已完成', '2026-05-20 07:20:00', '2026-05-20 09:30:00'),
  (600054, 'CSD202605090054', 200012, 100019, NULL, '两个包裹送到楼下', '有一件大包裹，麻烦轻拿轻放。', '西门快递站', '南苑宿舍112室', '13735806989', '2026-05-10 15:50:00', '3.96', 1, '等待服务人员接单', '2026-05-09 18:40:00', '2026-05-09 18:40:00'),
  (600055, 'CSD202607070055', 200037, 100043, 100016, '闲置台灯转让', '附带配件齐全，适合低年级同学。', '第一食堂一楼', '海棠公寓382室', '13866136196', '2026-07-08 20:25:00', '5.00', 3, '服务已完成', '2026-07-07 03:35:00', '2026-07-07 17:15:00'),
  (600056, 'CSD202606050056', 200008, 100020, 100015, '帮取快递到宿舍楼', '有一件大包裹，麻烦轻拿轻放。', '第一食堂一楼', '1号宿舍楼175室', '13744757293', '2026-06-07 01:15:00', '8.60', 3, '服务已完成', '2026-06-05 17:35:00', '2026-06-06 16:15:00'),
  (600057, 'CSD202606020057', 200049, 100039, NULL, 'Java作业思路答疑', '资料比较散，想一起整理成提纲。', '东门快递站', '4号宿舍楼560室', '13545717352', '2026-06-03 09:40:00', '13.11', 1, '等待服务人员接单', '2026-06-02 07:30:00', '2026-06-02 07:30:00'),
  (600058, 'CSD202604270058', 200050, 100076, 100006, '课程笔记整理互助', '资料比较散，想一起整理成提纲。', '第二食堂二楼', '3号宿舍楼523室', '13525721812', '2026-04-28 04:05:00', '13.07', 2, '服务正在处理中', '2026-04-27 03:25:00', '2026-04-29 03:55:00'),
  (600059, 'CSD202604230059', 200018, 100051, 100014, '晚餐帮带到宿舍楼下', '社团排练中，麻烦帮买几份晚餐。', '西门快递站', '5号宿舍楼567室', '13597471957', '2026-04-23 10:25:00', '12.04', 3, '服务已完成', '2026-04-23 02:55:00', '2026-04-23 20:15:00'),
  (600060, 'CSD202605060060', 200048, 100023, 100002, 'Java作业思路答疑', '希望有人帮忙梳理重点和复习节奏。', '北门服务点', '北苑宿舍627室', '13585666672', '2026-05-06 08:45:00', '6.18', 2, '服务人员已接单，正在联系用户', '2026-05-06 05:35:00', '2026-05-10 05:05:00'),
  (600061, 'CSD202606240061', 200057, 100037, 100001, '资料打印装订', '地点不太熟，希望帮忙确认流程。', '第一食堂一楼', '2号宿舍楼200室', '13766606760', '2026-06-25 19:15:00', '9.52', 3, '服务已完成', '2026-06-24 22:55:00', '2026-06-28 04:55:00'),
  (600062, 'CSD202607120062', 200034, 100054, 100005, '寝室灯管需要维修', '问题已经出现两天，希望尽快安排处理。', '宿舍楼大厅', '4号宿舍楼575室', '13984296923', '2026-07-13 04:15:00', '0.00', 2, '服务人员已接单，正在联系用户', '2026-07-12 06:35:00', '2026-07-13 08:03:00'),
  (600063, 'CSD202606130063', 200041, 100052, NULL, '自行车配件交易', '可小刀，优先同校同学。', '宿舍楼大厅', '3号宿舍楼413室', '13871134186', '2026-06-15 03:25:00', '5.00', 0, '用户或服务人员取消', '2026-06-13 22:05:00', '2026-06-15 14:55:00'),
  (600064, 'CSD202606010064', 200058, 100043, 100011, '校园地点咨询', '资料已经准备好，需要按时递交。', '第一食堂一楼', '1号宿舍楼140室', '13667258419', '2026-06-02 14:45:00', '5.59', 2, '服务正在处理中', '2026-06-01 00:15:00', '2026-06-02 17:55:00'),
  (600065, 'CSD202607090065', 200017, 100054, 100008, '第二食堂餐食代买', '下课时间赶不上，麻烦帮带一份套餐。', '图书馆北门', '留学生公寓166室', '13796389852', '2026-07-11 03:25:00', '7.12', 3, '服务已完成', '2026-07-09 04:35:00', '2026-07-11 00:55:00'),
  (600066, 'CSD202605300066', 200019, 100074, 100013, '晚餐帮带到宿舍楼下', '下课时间赶不上，麻烦帮带一份套餐。', '教学楼A区门口', '5号宿舍楼208室', '13554728464', '2026-05-31 14:30:00', '5.72', 3, '服务已完成', '2026-05-30 03:20:00', '2026-06-02 22:00:00'),
  (600067, 'CSD202606270067', 200017, 100052, 100016, '晚餐帮带到宿舍楼下', '需要饮品和简餐，送到宿舍楼下。', '西门快递站', '4号宿舍楼146室', '13556268535', '2026-06-28 22:00:00', '4.19', 3, '服务已完成', '2026-06-27 02:40:00', '2026-06-28 03:40:00'),
  (600068, 'CSD202606150068', 200044, 100028, 100007, '闲置台灯转让', '附带配件齐全，适合低年级同学。', '宿舍楼大厅', '5号宿舍楼193室', '13966153336', '2026-06-16 14:30:00', '1.00', 3, '服务已完成', '2026-06-15 19:00:00', '2026-06-18 17:30:00'),
  (600069, 'CSD202604300069', 200022, 100078, 100008, '晚餐帮带到宿舍楼下', '社团排练中，麻烦帮买几份晚餐。', '第一食堂一楼', '5号宿舍楼573室', '13879217267', '2026-05-01 01:55:00', '4.66', 2, '服务人员已接单，正在联系用户', '2026-04-30 20:15:00', '2026-05-01 10:05:00'),
  (600070, 'CSD202605200070', 200043, 100075, 100012, '闲置台灯转让', '可小刀，优先同校同学。', '宿舍楼大厅', '南苑宿舍551室', '13629767525', '2026-05-20 03:55:00', '3.00', 2, '服务人员已接单，正在联系用户', '2026-05-20 02:35:00', '2026-05-23 13:25:00'),
  (600071, 'CSD202604230071', 200017, 100031, 100013, '第二食堂餐食代买', '需要饮品和简餐，送到宿舍楼下。', '宿舍楼大厅', '6号宿舍楼137室', '13514765957', '2026-04-25 03:00:00', '3.70', 3, '服务已完成', '2026-04-23 23:00:00', '2026-04-27 14:30:00'),
  (600072, 'CSD202604180072', 200040, 100035, 100012, '自行车配件交易', '可小刀，优先同校同学。', '北门服务点', '4号宿舍楼506室', '13872542041', '2026-04-19 04:50:00', '2.00', 3, '服务已完成', '2026-04-18 22:00:00', '2026-04-19 15:40:00'),
  (600073, 'CSD202607090073', 200045, 100069, NULL, '毕业季用品转让', '物品保存较好，希望在校园内当面确认。', '第二食堂二楼', '海棠公寓304室', '13577174193', '2026-07-10 15:05:00', '5.00', 1, '等待服务人员接单', '2026-07-09 23:25:00', '2026-07-09 23:25:00'),
  (600074, 'CSD202606130074', 200058, 100026, 100012, '活动报名提醒', '地点不太熟，希望帮忙确认流程。', '西门快递站', '4号宿舍楼183室', '13788428855', '2026-06-14 01:35:00', '5.71', 2, '服务人员已接单，正在联系用户', '2026-06-13 00:45:00', '2026-06-14 01:45:00'),
  (600075, 'CSD202607100075', 200051, 100066, 100003, 'Java作业思路答疑', '需要今晚一起看题，地点图书馆。', '西门快递站', '6号宿舍楼532室', '13921556644', '2026-07-11 22:20:00', '16.90', 3, '服务已完成', '2026-07-10 21:00:00', '2026-07-13 03:00:00'),
  (600076, 'CSD202606010076', 200008, 100057, 100015, '东门快递麻烦代取', '包裹不重，取件码已发，送到宿舍大厅即可。', '北门服务点', '3号宿舍楼540室', '13819879147', '2026-06-02 16:45:00', '8.77', 3, '服务已完成', '2026-06-01 06:45:00', '2026-06-04 19:05:00'),
  (600077, 'CSD202606050077', 200057, 100060, 100005, '校园地点咨询', '时间比较紧，希望当天完成。', '宿舍楼大厅', '1号宿舍楼271室', '13751026045', '2026-06-05 18:05:00', '11.73', 2, '服务正在处理中', '2026-06-05 01:05:00', '2026-06-05 08:55:00'),
  (600078, 'CSD202605220078', 200003, 100056, NULL, '两个包裹送到楼下', '快递站排队较久，希望下午送达。', '宿舍楼大厅', '1号宿舍楼378室', '13916278232', '2026-05-23 16:35:00', '5.97', 1, '等待服务人员接单', '2026-05-22 23:25:00', '2026-05-22 23:25:00'),
  (600079, 'CSD202605140079', 200010, 100051, 100009, '东门快递麻烦代取', '包裹不重，取件码已发，送到宿舍大厅即可。', '第二食堂二楼', '1号宿舍楼336室', '13893951473', '2026-05-15 10:35:00', '3.48', 3, '服务已完成', '2026-05-14 00:05:00', '2026-05-14 13:45:00'),
  (600080, 'CSD202604160080', 200032, 100046, 100005, '寝室灯管需要维修', '麻烦维修人员联系后上门查看。', '北门服务点', '6号宿舍楼275室', '13522508331', '2026-04-17 14:30:00', '0.00', 3, '服务已完成', '2026-04-16 21:10:00', '2026-04-19 05:50:00'),
  (600081, 'CSD202606160081', 200049, 100018, 100007, '课程笔记整理互助', '希望有人帮忙梳理重点和复习节奏。', '宿舍楼大厅', '3号宿舍楼230室', '13746977274', '2026-06-17 15:45:00', '14.40', 3, '服务已完成', '2026-06-16 19:55:00', '2026-06-19 03:15:00'),
  (600082, 'CSD202604230082', 200011, 100080, 100002, '帮取快递到宿舍楼', '包裹不重，取件码已发，送到宿舍大厅即可。', '第一食堂一楼', '4号宿舍楼157室', '13986872220', '2026-04-23 15:30:00', '8.42', 3, '服务已完成', '2026-04-23 01:10:00', '2026-04-26 05:00:00'),
  (600083, 'CSD202605180083', 200046, 100045, NULL, '闲置台灯转让', '物品保存较好，希望在校园内当面确认。', '东门快递站', '2号宿舍楼191室', '13947333198', '2026-05-20 00:30:00', '5.00', 1, '等待服务人员接单', '2026-05-18 03:40:00', '2026-05-18 03:40:00'),
  (600084, 'CSD202606150084', 200044, 100037, 100009, '闲置台灯转让', '可小刀，优先同校同学。', '图书馆北门', '4号宿舍楼252室', '13553845617', '2026-06-16 23:25:00', '5.00', 3, '服务已完成', '2026-06-15 19:35:00', '2026-06-16 07:35:00'),
  (600085, 'CSD202605200085', 200049, 100073, NULL, '四六级听力打卡', '希望有人帮忙梳理重点和复习节奏。', '西门快递站', '1号宿舍楼305室', '13567024284', '2026-05-20 23:55:00', '16.22', 0, '用户或服务人员取消', '2026-05-20 22:25:00', '2026-05-22 05:15:00'),
  (600086, 'CSD202606090086', 200027, 100067, 100014, '寝室灯管需要维修', '问题已经出现两天，希望尽快安排处理。', '西门快递站', '海棠公寓153室', '13864908918', '2026-06-10 04:20:00', '0.00', 2, '服务正在处理中', '2026-06-09 19:30:00', '2026-06-10 20:20:00'),
  (600087, 'CSD202604250087', 200026, 100030, 100006, '活动饮品帮买', '需要饮品和简餐，送到宿舍楼下。', '北门服务点', '留学生公寓532室', '13831353039', '2026-04-26 02:50:00', '12.42', 3, '服务已完成', '2026-04-25 23:40:00', '2026-04-28 01:50:00'),
  (600088, 'CSD202604290088', 200006, 100061, 100001, '帮取快递到宿舍楼', '有一件大包裹，麻烦轻拿轻放。', '第一食堂一楼', '1号宿舍楼514室', '13981421990', '2026-04-29 16:50:00', '6.69', 2, '服务正在处理中', '2026-04-29 07:00:00', '2026-05-02 12:10:00'),
  (600089, 'CSD202606120089', 200006, 100030, 100012, '两个包裹送到楼下', '包裹不重，取件码已发，送到宿舍大厅即可。', '东门快递站', '4号宿舍楼480室', '13833626345', '2026-06-13 00:05:00', '4.47', 3, '服务已完成', '2026-06-12 08:25:00', '2026-06-13 03:35:00'),
  (600090, 'CSD202604290090', 200025, 100017, 100007, '便利店用品帮带', '社团排练中，麻烦帮买几份晚餐。', '教学楼A区门口', '海棠公寓237室', '13983583222', '2026-04-29 10:10:00', '4.85', 3, '服务已完成', '2026-04-29 00:00:00', '2026-05-01 01:20:00'),
  (600091, 'CSD202606160091', 200037, 100065, 100012, '教材转让登记', '附带配件齐全，适合低年级同学。', '第一食堂一楼', '北苑宿舍439室', '13639985618', '2026-06-16 22:50:00', '5.00', 3, '服务已完成', '2026-06-16 03:40:00', '2026-06-17 08:30:00'),
  (600092, 'CSD202605180092', 200027, 100040, 100016, '寝室灯管需要维修', '麻烦维修人员联系后上门查看。', '教学楼A区门口', '南苑宿舍124室', '13970279064', '2026-05-19 18:40:00', '0.00', 2, '服务人员已接单，正在联系用户', '2026-05-18 17:50:00', '2026-05-20 21:10:00'),
  (600093, 'CSD202607010093', 200059, 100047, NULL, '资料打印装订', '资料已经准备好，需要按时递交。', '图书馆北门', '留学生公寓532室', '13668917989', '2026-07-03 15:15:00', '10.50', 1, '等待服务人员接单', '2026-07-01 20:15:00', '2026-07-01 20:15:00'),
  (600094, 'CSD202606290094', 200044, 100051, 100013, '教材转让登记', '物品保存较好，希望在校园内当面确认。', '第二食堂二楼', '2号宿舍楼430室', '13829331866', '2026-06-30 20:50:00', '0.00', 3, '服务已完成', '2026-06-29 04:40:00', '2026-07-01 05:20:00'),
  (600095, 'CSD202606040095', 200035, 100060, 100012, '寝室灯管需要维修', '问题已经出现两天，希望尽快安排处理。', '第二食堂二楼', '6号宿舍楼252室', '13741012828', '2026-06-05 13:35:00', '0.00', 2, '服务人员已接单，正在联系用户', '2026-06-04 20:15:00', '2026-06-05 19:45:00'),
  (600096, 'CSD202606280096', 200054, 100051, 100010, '四六级听力打卡', '希望有人帮忙梳理重点和复习节奏。', '西门快递站', '北苑宿舍209室', '13777110077', '2026-06-29 17:50:00', '7.38', 3, '服务已完成', '2026-06-28 04:40:00', '2026-06-29 11:30:00'),
  (600097, 'CSD202605230097', 200013, 100052, 100007, '帮取快递到宿舍楼', '包裹不重，取件码已发，送到宿舍大厅即可。', '第一食堂一楼', '1号宿舍楼536室', '13525789163', '2026-05-25 16:45:00', '3.98', 2, '服务人员已接单，正在联系用户', '2026-05-23 19:15:00', '2026-05-25 22:15:00'),
  (600098, 'CSD202605070098', 200049, 100033, 100011, '数据库复习资料互助', '资料比较散，想一起整理成提纲。', '西门快递站', '2号宿舍楼342室', '13725353351', '2026-05-07 23:30:00', '13.23', 3, '服务已完成', '2026-05-07 09:00:00', '2026-05-08 06:50:00'),
  (600099, 'CSD202604140099', 200018, 100039, 100010, '活动饮品帮买', '下课时间赶不上，麻烦帮带一份套餐。', '第二食堂二楼', '5号宿舍楼157室', '13622102719', '2026-04-15 22:05:00', '10.34', 2, '服务正在处理中', '2026-04-14 18:45:00', '2026-04-16 15:45:00'),
  (600100, 'CSD202607040100', 200021, 100055, NULL, '晚餐帮带到宿舍楼下', '下课时间赶不上，麻烦帮带一份套餐。', '教学楼A区门口', '6号宿舍楼382室', '13832033209', '2026-07-05 18:40:00', '6.82', 1, '等待服务人员接单', '2026-07-04 21:40:00', '2026-07-04 21:40:00'),
  (600101, 'CSD202604290101', 200008, 100038, 100007, '两个包裹送到楼下', '有一件大包裹，麻烦轻拿轻放。', '西门快递站', '2号宿舍楼352室', '13792408717', '2026-04-30 03:30:00', '7.68', 3, '服务已完成', '2026-04-29 05:20:00', '2026-05-01 06:00:00'),
  (600102, 'CSD202605010102', 200018, 100060, 100011, '便利店用品帮带', '社团排练中，麻烦帮买几份晚餐。', '图书馆北门', '1号宿舍楼588室', '13850364044', '2026-05-01 16:30:00', '10.06', 2, '服务人员已接单，正在联系用户', '2026-05-01 05:10:00', '2026-05-03 10:50:00'),
  (600103, 'CSD202606280103', 200044, 100041, 100014, '闲置台灯转让', '附带配件齐全，适合低年级同学。', '北门服务点', '北苑宿舍345室', '13958201372', '2026-06-30 08:05:00', '5.00', 3, '服务已完成', '2026-06-28 18:25:00', '2026-06-29 15:55:00'),
  (600104, 'CSD202605280104', 200023, 100028, 100008, '第二食堂餐食代买', '下课时间赶不上，麻烦帮带一份套餐。', '教学楼A区门口', '6号宿舍楼280室', '13646343947', '2026-05-29 19:45:00', '6.49', 3, '服务已完成', '2026-05-28 19:15:00', '2026-05-31 01:55:00'),
  (600105, 'CSD202605080105', 200041, 100018, 100004, '毕业季用品转让', '附带配件齐全，适合低年级同学。', '西门快递站', '海棠公寓273室', '13511086725', '2026-05-10 03:25:00', '0.00', 2, '服务人员已接单，正在联系用户', '2026-05-08 17:55:00', '2026-05-12 15:45:00'),
  (600106, 'CSD202606090106', 200028, 100028, NULL, '宿舍网络不稳定', '麻烦维修人员联系后上门查看。', '东门快递站', '5号宿舍楼418室', '13572213750', '2026-06-10 22:25:00', '0.00', 1, '等待服务人员接单', '2026-06-09 02:25:00', '2026-06-09 02:25:00'),
  (600107, 'CSD202604170107', 200020, 100058, 100002, '第二食堂餐食代买', '需要饮品和简餐，送到宿舍楼下。', '北门服务点', '2号宿舍楼274室', '13542528299', '2026-04-18 06:10:00', '7.65', 3, '服务已完成', '2026-04-17 01:20:00', '2026-04-18 09:40:00'),
  (600108, 'CSD202604190108', 200031, 100048, 100002, '水龙头漏水登记', '问题已经出现两天，希望尽快安排处理。', '宿舍楼大厅', '南苑宿舍469室', '13985038165', '2026-04-20 16:35:00', '0.00', 2, '服务正在处理中', '2026-04-19 02:55:00', '2026-04-21 18:15:00'),
  (600109, 'CSD202607050109', 200010, 100052, 100010, '帮取快递到宿舍楼', '包裹不重，取件码已发，送到宿舍大厅即可。', '北门服务点', '1号宿舍楼516室', '13720809263', '2026-07-05 13:05:00', '4.60', 3, '服务已完成', '2026-07-05 00:45:00', '2026-07-08 09:45:00'),
  (600110, 'CSD202605140110', 200051, 100029, 100006, '数据库复习资料互助', '需要今晚一起看题，地点图书馆。', '东门快递站', '6号宿舍楼484室', '13756127690', '2026-05-16 17:20:00', '15.09', 2, '服务正在处理中', '2026-05-14 22:20:00', '2026-05-18 13:50:00'),
  (600111, 'CSD202606180111', 200024, 100038, 100001, '便利店用品帮带', '需要饮品和简餐，送到宿舍楼下。', '东门快递站', '海棠公寓392室', '13853673014', '2026-06-20 04:35:00', '8.94', 2, '服务正在处理中', '2026-06-18 09:25:00', '2026-06-19 12:25:00'),
  (600112, 'CSD202606230112', 200006, 100038, 100016, '晚课后快递帮带', '有一件大包裹，麻烦轻拿轻放。', '东门快递站', '1号宿舍楼393室', '13517332250', '2026-06-25 01:05:00', '6.73', 2, '服务正在处理中', '2026-06-23 18:15:00', '2026-06-27 18:25:00'),
  (600113, 'CSD202605080113', 200053, 100064, 100014, 'Java作业思路答疑', '希望有人帮忙梳理重点和复习节奏。', '宿舍楼大厅', '6号宿舍楼211室', '13683386830', '2026-05-10 04:45:00', '17.31', 3, '服务已完成', '2026-05-08 23:55:00', '2026-05-09 11:05:00'),
  (600114, 'CSD202607090114', 200010, 100018, 100015, '东门快递麻烦代取', '有一件大包裹，麻烦轻拿轻放。', '图书馆北门', '北苑宿舍510室', '13899972562', '2026-07-11 08:00:00', '3.24', 3, '服务已完成', '2026-07-09 08:40:00', '2026-07-11 18:40:00'),
  (600115, 'CSD202606150115', 200054, 100040, 100001, '课程笔记整理互助', '希望有人帮忙梳理重点和复习节奏。', '第二食堂二楼', '海棠公寓213室', '13772437839', '2026-06-15 22:10:00', '5.81', 3, '服务已完成', '2026-06-15 01:50:00', '2026-06-17 03:30:00'),
  (600116, 'CSD202605250116', 200002, 100063, 100014, '晚课后快递帮带', '快递站排队较久，希望下午送达。', '宿舍楼大厅', '南苑宿舍152室', '13668963207', '2026-05-27 04:30:00', '9.15', 3, '服务已完成', '2026-05-25 04:40:00', '2026-05-25 17:50:00'),
  (600117, 'CSD202605060117', 200042, 100020, NULL, '毕业季用品转让', '可小刀，优先同校同学。', '图书馆北门', '北苑宿舍327室', '13827245611', '2026-05-06 15:35:00', '5.00', 1, '等待服务人员接单', '2026-05-06 07:55:00', '2026-05-06 07:55:00'),
  (600118, 'CSD202606280118', 200035, 100070, 100016, '门锁开关不顺畅', '问题已经出现两天，希望尽快安排处理。', '北门服务点', '南苑宿舍126室', '13966276785', '2026-06-29 19:20:00', '0.00', 2, '服务正在处理中', '2026-06-28 23:50:00', '2026-07-02 20:00:00'),
  (600119, 'CSD202606260119', 200008, 100025, 100010, '帮取快递到宿舍楼', '有一件大包裹，麻烦轻拿轻放。', '教学楼A区门口', '5号宿舍楼573室', '13884408990', '2026-06-27 04:10:00', '4.87', 2, '服务人员已接单，正在联系用户', '2026-06-26 21:30:00', '2026-06-30 19:20:00'),
  (600120, 'CSD202605200120', 200014, 100080, 100007, '东门快递麻烦代取', '快递站排队较久，希望下午送达。', '教学楼A区门口', '南苑宿舍535室', '13685503993', '2026-05-22 16:50:00', '7.35', 3, '服务已完成', '2026-05-20 23:20:00', '2026-05-22 18:30:00'),
  (600121, 'CSD202606280121', 200043, 100064, NULL, '教材转让登记', '附带配件齐全，适合低年级同学。', '北门服务点', '3号宿舍楼117室', '13756752120', '2026-06-30 07:45:00', '3.00', 1, '等待服务人员接单', '2026-06-28 17:45:00', '2026-06-28 17:45:00'),
  (600122, 'CSD202605300122', 200031, 100032, 100008, '门锁开关不顺畅', '问题已经出现两天，希望尽快安排处理。', '教学楼A区门口', '5号宿舍楼272室', '13510061174', '2026-05-31 12:45:00', '0.00', 2, '服务正在处理中', '2026-05-30 01:55:00', '2026-06-02 21:15:00'),
  (600123, 'CSD202604290123', 200019, 100029, NULL, '活动饮品帮买', '下课时间赶不上，麻烦帮带一份套餐。', '图书馆北门', '海棠公寓394室', '13785987216', '2026-04-29 04:50:00', '6.99', 1, '等待服务人员接单', '2026-04-29 01:00:00', '2026-04-29 01:00:00'),
  (600124, 'CSD202604230124', 200010, 100018, 100002, '东门快递麻烦代取', '有一件大包裹，麻烦轻拿轻放。', '东门快递站', '南苑宿舍192室', '13627199997', '2026-04-24 20:35:00', '1.89', 3, '服务已完成', '2026-04-23 04:25:00', '2026-04-26 17:15:00'),
  (600125, 'CSD202604170125', 200018, 100054, NULL, '第二食堂餐食代买', '需要饮品和简餐，送到宿舍楼下。', '第二食堂二楼', '2号宿舍楼149室', '13897747788', '2026-04-19 00:30:00', '10.18', 0, '用户或服务人员取消', '2026-04-17 08:10:00', '2026-04-21 08:50:00'),
  (600126, 'CSD202604250126', 200044, 100067, 100016, '毕业季用品转让', '附带配件齐全，适合低年级同学。', '第二食堂二楼', '1号宿舍楼547室', '13926965620', '2026-04-26 09:25:00', '5.00', 2, '服务正在处理中', '2026-04-25 08:35:00', '2026-04-27 15:15:00'),
  (600127, 'CSD202606060127', 200024, 100040, 100003, '活动饮品帮买', '下课时间赶不上，麻烦帮带一份套餐。', '北门服务点', '2号宿舍楼336室', '13630999348', '2026-06-07 13:00:00', '9.44', 3, '服务已完成', '2026-06-06 01:30:00', '2026-06-06 08:00:00'),
  (600128, 'CSD202605090128', 200048, 100023, 100009, '数据库复习资料互助', '需要今晚一起看题，地点图书馆。', '东门快递站', '2号宿舍楼609室', '13863972365', '2026-05-11 08:00:00', '3.65', 3, '服务已完成', '2026-05-09 23:40:00', '2026-05-11 20:20:00'),
  (600129, 'CSD202604270129', 200040, 100022, NULL, '教材转让登记', '附带配件齐全，适合低年级同学。', '图书馆北门', '南苑宿舍372室', '13597404935', '2026-04-28 20:00:00', '5.00', 1, '等待服务人员接单', '2026-04-27 02:00:00', '2026-04-27 02:00:00'),
  (600130, 'CSD202606260130', 200002, 100056, 100002, '晚课后快递帮带', '包裹不重，取件码已发，送到宿舍大厅即可。', '教学楼A区门口', '5号宿舍楼380室', '13669049878', '2026-06-28 14:35:00', '9.07', 2, '服务正在处理中', '2026-06-26 23:15:00', '2026-06-27 22:05:00'),
  (600131, 'CSD202606090131', 200013, 100034, 100006, '晚课后快递帮带', '包裹不重，取件码已发，送到宿舍大厅即可。', '教学楼A区门口', '5号宿舍楼441室', '13564639288', '2026-06-10 21:20:00', '4.14', 3, '服务已完成', '2026-06-09 22:10:00', '2026-06-10 10:10:00'),
  (600132, 'CSD202604200132', 200019, 100068, 100003, '第二食堂餐食代买', '下课时间赶不上，麻烦帮带一份套餐。', '图书馆北门', '南苑宿舍548室', '13622153707', '2026-04-22 21:35:00', '8.01', 3, '服务已完成', '2026-04-20 23:25:00', '2026-04-24 15:25:00'),
  (600133, 'CSD202605270133', 200032, 100057, 100010, '寝室灯管需要维修', '问题已经出现两天，希望尽快安排处理。', '图书馆北门', '南苑宿舍367室', '13943072970', '2026-05-27 04:15:00', '0.00', 3, '服务已完成', '2026-05-27 02:55:00', '2026-05-29 12:45:00'),
  (600134, 'CSD202605140134', 200018, 100051, NULL, '第二食堂餐食代买', '下课时间赶不上，麻烦帮带一份套餐。', '西门快递站', '6号宿舍楼536室', '13937047577', '2026-05-16 04:20:00', '12.88', 0, '用户或服务人员取消', '2026-05-14 22:50:00', '2026-05-16 14:50:00'),
  (600135, 'CSD202606040135', 200005, 100017, 100010, '晚课后快递帮带', '有一件大包裹，麻烦轻拿轻放。', '北门服务点', '6号宿舍楼281室', '13821489567', '2026-06-06 02:00:00', '6.60', 2, '服务正在处理中', '2026-06-04 19:00:00', '2026-06-07 17:00:00'),
  (600136, 'CSD202605090136', 200003, 100024, 100013, '晚课后快递帮带', '快递站排队较久，希望下午送达。', '第二食堂二楼', '留学生公寓363室', '13578009058', '2026-05-10 05:10:00', '5.29', 2, '服务人员已接单，正在联系用户', '2026-05-09 22:50:00', '2026-05-12 20:40:00'),
  (600137, 'CSD202606270137', 200001, 100076, 100016, '帮取快递到宿舍楼', '有一件大包裹，麻烦轻拿轻放。', '第一食堂一楼', '6号宿舍楼252室', '13625620717', '2026-06-27 18:30:00', '1.65', 3, '服务已完成', '2026-06-27 08:40:00', '2026-06-28 09:50:00'),
  (600138, 'CSD202606020138', 200002, 100040, 100009, '晚课后快递帮带', '快递站排队较久，希望下午送达。', '东门快递站', '3号宿舍楼513室', '13567722907', '2026-06-04 06:15:00', '7.09', 2, '服务人员已接单，正在联系用户', '2026-06-02 17:45:00', '2026-06-04 17:25:00'),
  (600139, 'CSD202605230139', 200050, 100024, 100004, '数据库复习资料互助', '希望有人帮忙梳理重点和复习节奏。', '西门快递站', '北苑宿舍408室', '13991444056', '2026-05-24 17:10:00', '13.61', 2, '服务正在处理中', '2026-05-23 07:20:00', '2026-05-27 07:30:00'),
  (600140, 'CSD202605200140', 200011, 100072, 100001, '东门快递麻烦代取', '快递站排队较久，希望下午送达。', '第二食堂二楼', '5号宿舍楼419室', '13562759957', '2026-05-21 11:00:00', '8.78', 3, '服务已完成', '2026-05-20 02:50:00', '2026-05-20 14:00:00'),
  (600141, 'CSD202605140141', 200032, 100079, NULL, '水龙头漏水登记', '问题已经出现两天，希望尽快安排处理。', '图书馆北门', '5号宿舍楼520室', '13714228828', '2026-05-14 21:40:00', '0.00', 0, '用户或服务人员取消', '2026-05-14 08:00:00', '2026-05-18 05:10:00'),
  (600142, 'CSD202604180142', 200022, 100043, NULL, '便利店用品帮带', '社团排练中，麻烦帮买几份晚餐。', '教学楼A区门口', '2号宿舍楼187室', '13590489772', '2026-04-18 23:35:00', '7.37', 0, '用户或服务人员取消', '2026-04-18 08:45:00', '2026-04-18 14:55:00'),
  (600143, 'CSD202606120143', 200013, 100019, 100002, '晚课后快递帮带', '快递站排队较久，希望下午送达。', '第一食堂一楼', '海棠公寓220室', '13684803722', '2026-06-13 11:20:00', '4.52', 2, '服务人员已接单，正在联系用户', '2026-06-12 01:00:00', '2026-06-15 21:40:00'),
  (600144, 'CSD202605190144', 200002, 100035, 100014, '两个包裹送到楼下', '有一件大包裹，麻烦轻拿轻放。', '第二食堂二楼', '留学生公寓471室', '13627764789', '2026-05-19 19:30:00', '8.99', 3, '服务已完成', '2026-05-19 09:20:00', '2026-05-19 17:00:00'),
  (600145, 'CSD202606080145', 200039, 100060, 100014, '闲置台灯转让', '附带配件齐全，适合低年级同学。', '图书馆北门', '北苑宿舍560室', '13596278171', '2026-06-09 09:15:00', '2.00', 3, '服务已完成', '2026-06-08 05:45:00', '2026-06-08 16:35:00'),
  (600146, 'CSD202606010146', 200003, 100038, 100012, '两个包裹送到楼下', '包裹不重，取件码已发，送到宿舍大厅即可。', '第二食堂二楼', '海棠公寓278室', '13652161806', '2026-06-01 11:25:00', '8.31', 3, '服务已完成', '2026-06-01 01:35:00', '2026-06-02 20:25:00'),
  (600147, 'CSD202607020147', 200039, 100044, 100014, '自行车配件交易', '可小刀，优先同校同学。', '北门服务点', '北苑宿舍393室', '13713767009', '2026-07-04 13:45:00', '0.00', 2, '服务正在处理中', '2026-07-02 21:55:00', '2026-07-04 07:45:00'),
  (600148, 'CSD202604240148', 200015, 100065, 100003, '晚餐帮带到宿舍楼下', '需要饮品和简餐，送到宿舍楼下。', '东门快递站', '2号宿舍楼238室', '13753462667', '2026-04-24 16:30:00', '11.00', 2, '服务正在处理中', '2026-04-24 00:30:00', '2026-04-27 23:30:00'),
  (600149, 'CSD202604220149', 200051, 100020, 100007, 'Java作业思路答疑', '需要今晚一起看题，地点图书馆。', '第一食堂一楼', '5号宿舍楼465室', '13791405593', '2026-04-22 15:05:00', '14.88', 3, '服务已完成', '2026-04-22 07:05:00', '2026-04-24 19:25:00'),
  (600150, 'CSD202606060150', 200036, 100076, 100016, '门锁开关不顺畅', '不影响安全，但使用起来不方便。', '教学楼A区门口', '北苑宿舍229室', '13843963366', '2026-06-08 10:50:00', '0.00', 2, '服务人员已接单，正在联系用户', '2026-06-06 18:00:00', '2026-06-10 14:00:00'),
  (600151, 'CSD202605210151', 200022, 100045, 100011, '晚餐帮带到宿舍楼下', '需要饮品和简餐，送到宿舍楼下。', '第二食堂二楼', '5号宿舍楼282室', '13694960152', '2026-05-22 17:40:00', '3.60', 2, '服务人员已接单，正在联系用户', '2026-05-21 05:20:00', '2026-05-23 18:30:00'),
  (600152, 'CSD202606120152', 200056, 100030, NULL, '教务表格代交', '资料已经准备好，需要按时递交。', '第一食堂一楼', '留学生公寓307室', '13928662584', '2026-06-13 09:50:00', '9.45', 0, '用户或服务人员取消', '2026-06-12 04:20:00', '2026-06-15 11:40:00'),
  (600153, 'CSD202605170153', 200054, 100054, 100010, '数据库复习资料互助', '需要今晚一起看题，地点图书馆。', '第二食堂二楼', '海棠公寓537室', '13743557740', '2026-05-19 15:40:00', '5.91', 3, '服务已完成', '2026-05-17 22:10:00', '2026-05-18 08:50:00'),
  (600154, 'CSD202606190154', 200051, 100050, 100015, 'Java作业思路答疑', '资料比较散，想一起整理成提纲。', '教学楼A区门口', '海棠公寓217室', '13996480403', '2026-06-20 18:45:00', '17.65', 3, '服务已完成', '2026-06-19 05:45:00', '2026-06-19 19:35:00'),
  (600155, 'CSD202607090155', 200032, 100068, 100015, '水龙头漏水登记', '不影响安全，但使用起来不方便。', '第一食堂一楼', '北苑宿舍387室', '13516155629', '2026-07-09 18:00:00', '0.00', 3, '服务已完成', '2026-07-09 07:40:00', '2026-07-12 09:00:00'),
  (600156, 'CSD202606050156', 200049, 100058, 100006, 'Java作业思路答疑', '需要今晚一起看题，地点图书馆。', '北门服务点', '海棠公寓501室', '13543989826', '2026-06-05 23:10:00', '12.06', 2, '服务人员已接单，正在联系用户', '2026-06-05 01:50:00', '2026-06-06 18:10:00'),
  (600157, 'CSD202604280157', 200039, 100060, 100008, '毕业季用品转让', '附带配件齐全，适合低年级同学。', '第二食堂二楼', '1号宿舍楼580室', '13765434307', '2026-04-28 23:40:00', '5.00', 2, '服务人员已接单，正在联系用户', '2026-04-28 21:40:00', '2026-04-29 14:30:00'),
  (600158, 'CSD202605180158', 200039, 100025, 100003, '教材转让登记', '物品保存较好，希望在校园内当面确认。', '北门服务点', '4号宿舍楼277室', '13612889856', '2026-05-19 14:25:00', '3.00', 2, '服务正在处理中', '2026-05-18 07:35:00', '2026-05-20 04:55:00'),
  (600159, 'CSD202605020159', 200049, 100075, 100013, '课程笔记整理互助', '希望有人帮忙梳理重点和复习节奏。', '第二食堂二楼', '2号宿舍楼502室', '13663277338', '2026-05-03 23:25:00', '11.93', 2, '服务人员已接单，正在联系用户', '2026-05-02 01:45:00', '2026-05-04 01:15:00'),
  (600160, 'CSD202604150160', 200054, 100021, 100006, 'Java作业思路答疑', '资料比较散，想一起整理成提纲。', '第二食堂二楼', '北苑宿舍348室', '13550648736', '2026-04-17 08:15:00', '5.54', 2, '服务人员已接单，正在联系用户', '2026-04-15 23:25:00', '2026-04-17 17:15:00'),
  (600161, 'CSD202604270161', 200023, 100064, 100013, '晚餐帮带到宿舍楼下', '社团排练中，麻烦帮买几份晚餐。', '教学楼A区门口', '北苑宿舍478室', '13936508422', '2026-04-27 22:20:00', '7.94', 2, '服务人员已接单，正在联系用户', '2026-04-27 07:20:00', '2026-04-29 20:40:00'),
  (600162, 'CSD202605240162', 200047, 100050, 100006, 'Java作业思路答疑', '需要今晚一起看题，地点图书馆。', '东门快递站', '4号宿舍楼518室', '13953035622', '2026-05-25 06:45:00', '2.95', 2, '服务人员已接单，正在联系用户', '2026-05-24 05:25:00', '2026-05-26 14:05:00'),
  (600163, 'CSD202607040163', 200018, 100047, 100005, '晚餐帮带到宿舍楼下', '社团排练中，麻烦帮买几份晚餐。', '第二食堂二楼', '北苑宿舍534室', '13983599370', '2026-07-05 02:10:00', '8.97', 2, '服务正在处理中', '2026-07-04 19:50:00', '2026-07-06 15:50:00'),
  (600164, 'CSD202604220164', 200020, 100044, 100002, '便利店用品帮带', '需要饮品和简餐，送到宿舍楼下。', '图书馆北门', '5号宿舍楼198室', '13545544684', '2026-04-23 22:35:00', '4.25', 3, '服务已完成', '2026-04-22 23:15:00', '2026-04-24 01:55:00'),
  (600165, 'CSD202605030165', 200059, 100043, 100007, '活动报名提醒', '时间比较紧，希望当天完成。', '教学楼A区门口', '5号宿舍楼404室', '13841876503', '2026-05-04 00:55:00', '11.32', 3, '服务已完成', '2026-05-03 04:15:00', '2026-05-04 09:05:00'),
  (600166, 'CSD202605270166', 200050, 100037, NULL, 'Java作业思路答疑', '资料比较散，想一起整理成提纲。', '东门快递站', '海棠公寓408室', '13872548804', '2026-05-28 14:10:00', '13.18', 0, '用户或服务人员取消', '2026-05-27 08:30:00', '2026-05-30 06:30:00'),
  (600167, 'CSD202606190167', 200011, 100066, 100007, '晚课后快递帮带', '有一件大包裹，麻烦轻拿轻放。', '第一食堂一楼', '3号宿舍楼328室', '13796118373', '2026-06-20 22:45:00', '4.88', 3, '服务已完成', '2026-06-19 06:05:00', '2026-06-21 06:05:00'),
  (600168, 'CSD202607050168', 200053, 100027, 100010, '课程笔记整理互助', '资料比较散，想一起整理成提纲。', '宿舍楼大厅', '海棠公寓213室', '13694200801', '2026-07-05 06:30:00', '16.47', 2, '服务正在处理中', '2026-07-05 01:10:00', '2026-07-06 10:50:00'),
  (600169, 'CSD202606260169', 200010, 100026, 100006, '两个包裹送到楼下', '包裹不重，取件码已发，送到宿舍大厅即可。', '东门快递站', '5号宿舍楼147室', '13787860293', '2026-06-28 08:10:00', '5.35', 3, '服务已完成', '2026-06-26 22:20:00', '2026-06-27 03:30:00'),
  (600170, 'CSD202605130170', 200040, 100028, 100014, '闲置台灯转让', '可小刀，优先同校同学。', '北门服务点', '南苑宿舍608室', '13750093262', '2026-05-14 12:15:00', '1.00', 3, '服务已完成', '2026-05-13 23:25:00', '2026-05-16 21:05:00'),
  (600171, 'CSD202605220171', 200041, 100074, 100016, '自行车配件交易', '附带配件齐全，适合低年级同学。', '北门服务点', '1号宿舍楼624室', '13580256888', '2026-05-23 22:55:00', '0.00', 3, '服务已完成', '2026-05-22 04:55:00', '2026-05-24 16:05:00'),
  (600172, 'CSD202605130172', 200002, 100017, 100016, '晚课后快递帮带', '包裹不重，取件码已发，送到宿舍大厅即可。', '北门服务点', '留学生公寓219室', '13575565798', '2026-05-14 04:10:00', '9.16', 3, '服务已完成', '2026-05-13 21:10:00', '2026-05-15 05:40:00'),
  (600173, 'CSD202607120173', 200029, 100072, 100004, '门锁开关不顺畅', '麻烦维修人员联系后上门查看。', '第二食堂二楼', '2号宿舍楼472室', '13598942585', '2026-07-13 09:11:00', '0.00', 3, '服务已完成', '2026-07-12 18:05:00', '2026-07-13 08:23:00'),
  (600174, 'CSD202605310174', 200003, 100022, 100006, '东门快递麻烦代取', '有一件大包裹，麻烦轻拿轻放。', '第一食堂一楼', '南苑宿舍256室', '13756986963', '2026-06-02 05:10:00', '4.26', 2, '服务正在处理中', '2026-05-31 05:00:00', '2026-06-02 15:30:00'),
  (600175, 'CSD202606200175', 200036, 100047, NULL, '寝室灯管需要维修', '问题已经出现两天，希望尽快安排处理。', '图书馆北门', '1号宿舍楼585室', '13682882772', '2026-06-20 04:00:00', '0.00', 0, '用户或服务人员取消', '2026-06-20 01:20:00', '2026-06-21 07:30:00'),
  (600176, 'CSD202605020176', 200049, 100021, 100009, '课程笔记整理互助', '希望有人帮忙梳理重点和复习节奏。', '北门服务点', '6号宿舍楼536室', '13940854499', '2026-05-04 00:55:00', '13.27', 2, '服务人员已接单，正在联系用户', '2026-05-02 19:55:00', '2026-05-05 04:45:00'),
  (600177, 'CSD202607120177', 200038, 100051, 100014, '教材转让登记', '物品保存较好，希望在校园内当面确认。', '教学楼A区门口', '5号宿舍楼246室', '13577437941', '2026-07-13 08:00:00', '1.00', 2, '服务正在处理中', '2026-07-12 19:35:00', '2026-07-13 09:39:00'),
  (600178, 'CSD202607030178', 200037, 100065, NULL, '教材转让登记', '附带配件齐全，适合低年级同学。', '宿舍楼大厅', '6号宿舍楼127室', '13518603672', '2026-07-05 11:40:00', '3.00', 0, '用户或服务人员取消', '2026-07-03 17:30:00', '2026-07-03 22:40:00'),
  (600179, 'CSD202606060179', 200030, 100038, 100011, '寝室灯管需要维修', '问题已经出现两天，希望尽快安排处理。', '宿舍楼大厅', '6号宿舍楼164室', '13867584474', '2026-06-06 08:05:00', '0.00', 2, '服务正在处理中', '2026-06-06 05:25:00', '2026-06-09 18:25:00'),
  (600180, 'CSD202605060180', 200052, 100030, 100012, '四六级听力打卡', '需要今晚一起看题，地点图书馆。', '教学楼A区门口', '3号宿舍楼464室', '13761769751', '2026-05-08 00:05:00', '4.71', 2, '服务正在处理中', '2026-05-06 08:25:00', '2026-05-06 21:05:00'),
  (600181, 'CSD202605310181', 200017, 100075, 100001, '晚餐帮带到宿舍楼下', '下课时间赶不上，麻烦帮带一份套餐。', '第二食堂二楼', '北苑宿舍178室', '13667397375', '2026-05-31 12:10:00', '4.86', 3, '服务已完成', '2026-05-31 01:40:00', '2026-05-31 03:20:00'),
  (600182, 'CSD202605160182', 200007, 100029, 100002, '两个包裹送到楼下', '包裹不重，取件码已发，送到宿舍大厅即可。', '图书馆北门', '北苑宿舍555室', '13818436761', '2026-05-17 04:55:00', '8.04', 2, '服务人员已接单，正在联系用户', '2026-05-16 05:55:00', '2026-05-17 16:35:00'),
  (600183, 'CSD202606110183', 200048, 100030, 100007, '数据库复习资料互助', '需要今晚一起看题，地点图书馆。', '宿舍楼大厅', '南苑宿舍472室', '13831488144', '2026-06-13 12:45:00', '6.06', 3, '服务已完成', '2026-06-11 18:35:00', '2026-06-12 16:35:00'),
  (600184, 'CSD202604190184', 200010, 100078, 100006, '东门快递麻烦代取', '快递站排队较久，希望下午送达。', '北门服务点', '4号宿舍楼204室', '13911798002', '2026-04-20 07:40:00', '2.21', 3, '服务已完成', '2026-04-19 04:10:00', '2026-04-19 21:30:00'),
  (600185, 'CSD202607120185', 200032, 100074, 100002, '寝室灯管需要维修', '麻烦维修人员联系后上门查看。', '东门快递站', '3号宿舍楼611室', '13865867432', '2026-07-12 23:50:00', '0.00', 3, '服务已完成', '2026-07-12 05:30:00', '2026-07-13 01:00:00'),
  (600186, 'CSD202606100186', 200006, 100049, 100007, '帮取快递到宿舍楼', '包裹不重，取件码已发，送到宿舍大厅即可。', '宿舍楼大厅', '3号宿舍楼217室', '13945240497', '2026-06-10 14:20:00', '8.52', 2, '服务正在处理中', '2026-06-10 07:00:00', '2026-06-11 22:50:00'),
  (600187, 'CSD202606130187', 200009, 100028, 100001, '两个包裹送到楼下', '有一件大包裹，麻烦轻拿轻放。', '教学楼A区门口', '5号宿舍楼146室', '13743717877', '2026-06-15 07:10:00', '4.01', 3, '服务已完成', '2026-06-13 23:50:00', '2026-06-15 12:20:00'),
  (600188, 'CSD202605200188', 200003, 100041, NULL, '晚课后快递帮带', '有一件大包裹，麻烦轻拿轻放。', '西门快递站', '3号宿舍楼470室', '13874969477', '2026-05-21 06:00:00', '6.50', 1, '等待服务人员接单', '2026-05-20 02:20:00', '2026-05-20 02:20:00'),
  (600189, 'CSD202605060189', 200004, 100029, 100006, '东门快递麻烦代取', '有一件大包裹，麻烦轻拿轻放。', '第一食堂一楼', '1号宿舍楼409室', '13684813356', '2026-05-07 11:30:00', '6.24', 3, '服务已完成', '2026-05-06 23:10:00', '2026-05-08 02:20:00'),
  (600190, 'CSD202607100190', 200058, 100022, 100012, '资料打印装订', '时间比较紧，希望当天完成。', '第一食堂一楼', '1号宿舍楼497室', '13511661476', '2026-07-10 17:30:00', '3.53', 2, '服务人员已接单，正在联系用户', '2026-07-10 03:00:00', '2026-07-13 07:42:00'),
  (600191, 'CSD202606240191', 200007, 100062, 100013, '晚课后快递帮带', '有一件大包裹，麻烦轻拿轻放。', '东门快递站', '3号宿舍楼228室', '13772900787', '2026-06-26 14:55:00', '5.85', 3, '服务已完成', '2026-06-24 19:55:00', '2026-06-27 17:55:00'),
  (600192, 'CSD202604160192', 200024, 100079, 100015, '活动饮品帮买', '需要饮品和简餐，送到宿舍楼下。', '教学楼A区门口', '6号宿舍楼109室', '13844356718', '2026-04-16 07:25:00', '6.92', 2, '服务正在处理中', '2026-04-16 01:25:00', '2026-04-18 16:35:00'),
  (600193, 'CSD202606270193', 200045, 100080, NULL, '自行车配件交易', '附带配件齐全，适合低年级同学。', '宿舍楼大厅', '1号宿舍楼191室', '13839224870', '2026-06-28 04:30:00', '1.00', 1, '等待服务人员接单', '2026-06-27 05:30:00', '2026-06-27 05:30:00'),
  (600194, 'CSD202606010194', 200052, 100072, 100006, 'Java作业思路答疑', '资料比较散，想一起整理成提纲。', '第二食堂二楼', '4号宿舍楼614室', '13739948959', '2026-06-03 05:55:00', '1.90', 2, '服务人员已接单，正在联系用户', '2026-06-01 06:35:00', '2026-06-01 21:35:00'),
  (600195, 'CSD202606210195', 200020, 100066, 100016, '活动饮品帮买', '需要饮品和简餐，送到宿舍楼下。', '东门快递站', '南苑宿舍541室', '13534316645', '2026-06-23 03:20:00', '7.55', 2, '服务正在处理中', '2026-06-21 21:00:00', '2026-06-22 22:50:00'),
  (600196, 'CSD202605140196', 200040, 100072, 100002, '毕业季用品转让', '附带配件齐全，适合低年级同学。', '东门快递站', '4号宿舍楼423室', '13531330645', '2026-05-14 21:20:00', '5.00', 3, '服务已完成', '2026-05-14 03:30:00', '2026-05-16 03:40:00'),
  (600197, 'CSD202606030197', 200024, 100080, 100010, '活动饮品帮买', '下课时间赶不上，麻烦帮带一份套餐。', '宿舍楼大厅', '4号宿舍楼625室', '13647767103', '2026-06-03 22:30:00', '8.22', 2, '服务人员已接单，正在联系用户', '2026-06-03 04:50:00', '2026-06-03 11:20:00'),
  (600198, 'CSD202605180198', 200011, 100022, 100011, '两个包裹送到楼下', '快递站排队较久，希望下午送达。', '图书馆北门', '4号宿舍楼505室', '13560868031', '2026-05-19 03:00:00', '9.07', 3, '服务已完成', '2026-05-18 19:40:00', '2026-05-21 12:50:00'),
  (600199, 'CSD202606230199', 200028, 100075, NULL, '水龙头漏水登记', '麻烦维修人员联系后上门查看。', '图书馆北门', '留学生公寓325室', '13752613921', '2026-06-24 03:00:00', '0.00', 1, '等待服务人员接单', '2026-06-23 21:10:00', '2026-06-23 21:10:00'),
  (600200, 'CSD202607010200', 200050, 100045, 100002, '数据库复习资料互助', '需要今晚一起看题，地点图书馆。', '图书馆北门', '3号宿舍楼202室', '13681953605', '2026-07-01 21:15:00', '14.35', 3, '服务已完成', '2026-07-01 07:25:00', '2026-07-04 05:35:00');

INSERT INTO `campus_service_review` (`id`, `order_id`, `service_id`, `user_id`, `assignee_id`, `rating`, `content`, `status`, `created_at`, `updated_at`) VALUES
  (700001, 600004, 200053, 100059, 100010, 4, '响应很快，沟通也清楚，整个过程很省心。', 1, '2026-04-20 13:40:00', '2026-04-20 13:40:00'),
  (700002, 600005, 200019, 100042, 100016, 5, '服务态度很好，时间也比较准，下次还会用。', 1, '2026-05-20 01:30:00', '2026-05-20 01:30:00'),
  (700003, 600007, 200028, 100017, 100001, 5, '处理得很细致，遇到问题会主动说明。', 1, '2026-06-12 05:20:00', '2026-06-12 05:20:00'),
  (700004, 600008, 200005, 100043, 100011, 5, '比自己跑一趟方便多了，价格也合理。', 1, '2026-05-01 22:05:00', '2026-05-01 22:05:00'),
  (700005, 600017, 200053, 100069, 100009, 5, '沟通顺畅，完成后还拍照确认，挺安心。', 1, '2026-05-19 04:30:00', '2026-05-19 04:30:00'),
  (700006, 600019, 200059, 100032, 100004, 4, '速度不错，适合上课时间比较满的时候。', 1, '2026-05-13 04:40:00', '2026-05-13 04:40:00'),
  (700007, 600022, 200041, 100027, 100009, 5, '整体体验很好，校园里的小需求终于方便了。', 1, '2026-05-19 08:45:00', '2026-05-19 08:45:00'),
  (700008, 600023, 200057, 100053, 100009, 5, '服务人员很负责，临时改时间也帮忙协调了。', 1, '2026-05-26 01:20:00', '2026-05-26 01:20:00'),
  (700009, 600024, 200030, 100076, 100007, 4, '信息填写清楚后处理很快，没有反复沟通。', 1, '2026-06-24 09:40:00', '2026-06-24 09:40:00'),
  (700010, 600026, 200016, 100072, 100013, 4, '比预期更快完成，细节处理得不错。', 1, '2026-07-02 00:00:00', '2026-07-02 00:00:00'),
  (700011, 600027, 200035, 100071, 100008, 4, '流程简单，能看到状态变化，心里有数。', 1, '2026-04-25 14:40:00', '2026-04-25 14:40:00'),
  (700012, 600028, 200033, 100072, 100007, 5, '同学接单很认真，位置找得也很准确。', 1, '2026-05-07 17:00:00', '2026-05-07 17:00:00'),
  (700013, 600029, 200031, 100068, 100005, 4, '帮我节省了不少时间，尤其是赶作业的时候。', 1, '2026-05-17 20:05:00', '2026-05-17 20:05:00'),
  (700014, 600030, 200013, 100022, 100002, 5, '订单说明写完后很快有人联系，体验自然。', 1, '2026-06-25 00:45:00', '2026-06-25 00:45:00'),
  (700015, 600032, 200056, 100043, 100002, 4, '完成质量不错，评价前也确认了结果。', 1, '2026-05-18 10:25:00', '2026-05-18 10:25:00'),
  (700016, 600037, 200012, 100020, 100008, 5, '这类服务很适合校园场景，希望后面继续保持。', 1, '2026-05-21 16:40:00', '2026-05-21 16:40:00'),
  (700017, 600044, 200009, 100059, 100010, 5, '取送过程都比较稳，没有出现遗漏。', 1, '2026-05-22 19:00:00', '2026-05-22 19:00:00'),
  (700018, 600045, 200052, 100035, 100004, 5, '服务说明写得清楚，接单后处理效率高。', 1, '2026-06-18 16:55:00', '2026-06-18 16:55:00'),
  (700019, 600046, 200018, 100031, 100010, 5, '价格透明，适合临时有事走不开的时候。', 1, '2026-06-18 01:10:00', '2026-06-18 01:10:00'),
  (700020, 600049, 200041, 100020, 100010, 5, '反馈及时，完成后还能留评价，挺完整。', 1, '2026-06-03 23:30:00', '2026-06-03 23:30:00'),
  (700021, 600051, 200022, 100048, 100008, 5, '响应很快，沟通也清楚，整个过程很省心。 对同学很友好。', 1, '2026-04-20 17:10:00', '2026-04-20 17:10:00'),
  (700022, 600052, 200060, 100048, 100016, 5, '服务态度很好，时间也比较准，下次还会用。 很适合日常使用。', 1, '2026-07-04 05:00:00', '2026-07-04 05:00:00'),
  (700023, 600053, 200004, 100033, 100007, 3, '处理得很细致，遇到问题会主动说明。 对同学很友好。', 1, '2026-05-23 03:00:00', '2026-05-23 03:00:00'),
  (700024, 600055, 200037, 100043, 100016, 5, '比自己跑一趟方便多了，价格也合理。 对同学很友好。', 1, '2026-07-08 15:05:00', '2026-07-08 15:05:00'),
  (700025, 600056, 200008, 100020, 100015, 5, '沟通顺畅，完成后还拍照确认，挺安心。 很适合日常使用。', 1, '2026-06-10 01:35:00', '2026-06-10 01:35:00'),
  (700026, 600059, 200018, 100051, 100014, 5, '速度不错，适合上课时间比较满的时候。 很适合日常使用。', 1, '2026-04-23 20:05:00', '2026-04-23 20:05:00'),
  (700027, 600061, 200057, 100037, 100001, 5, '整体体验很好，校园里的小需求终于方便了。 服务记录也很清楚。', 1, '2026-06-26 08:45:00', '2026-06-26 08:45:00'),
  (700028, 600065, 200017, 100054, 100008, 4, '服务人员很负责，临时改时间也帮忙协调了。 很适合日常使用。', 1, '2026-07-11 22:45:00', '2026-07-11 22:45:00'),
  (700029, 600066, 200019, 100074, 100013, 4, '信息填写清楚后处理很快，没有反复沟通。 服务记录也很清楚。', 1, '2026-05-31 14:50:00', '2026-05-31 14:50:00'),
  (700030, 600067, 200017, 100052, 100016, 5, '比预期更快完成，细节处理得不错。 服务记录也很清楚。', 1, '2026-06-28 07:40:00', '2026-06-28 07:40:00'),
  (700031, 600068, 200044, 100028, 100007, 5, '流程简单，能看到状态变化，心里有数。 服务记录也很清楚。', 1, '2026-06-17 04:10:00', '2026-06-17 04:10:00'),
  (700032, 600071, 200017, 100031, 100013, 5, '同学接单很认真，位置找得也很准确。 细节比想象中好。', 1, '2026-04-27 06:00:00', '2026-04-27 06:00:00'),
  (700033, 600072, 200040, 100035, 100012, 5, '帮我节省了不少时间，尤其是赶作业的时候。 细节比想象中好。', 1, '2026-04-21 19:00:00', '2026-04-21 19:00:00'),
  (700034, 600075, 200051, 100066, 100003, 5, '订单说明写完后很快有人联系，体验自然。 服务记录也很清楚。', 1, '2026-07-13 08:00:00', '2026-07-13 08:00:00'),
  (700035, 600076, 200008, 100057, 100015, 5, '完成质量不错，评价前也确认了结果。 对同学很友好。', 1, '2026-06-02 21:35:00', '2026-06-02 21:35:00'),
  (700036, 600079, 200010, 100051, 100009, 5, '这类服务很适合校园场景，希望后面继续保持。 细节比想象中好。', 1, '2026-05-17 17:55:00', '2026-05-17 17:55:00'),
  (700037, 600080, 200032, 100046, 100005, 4, '取送过程都比较稳，没有出现遗漏。 服务记录也很清楚。', 1, '2026-04-18 23:10:00', '2026-04-18 23:10:00'),
  (700038, 600081, 200049, 100018, 100007, 5, '服务说明写得清楚，接单后处理效率高。 对同学很友好。', 1, '2026-06-21 13:05:00', '2026-06-21 13:05:00'),
  (700039, 600082, 200011, 100080, 100002, 4, '价格透明，适合临时有事走不开的时候。 服务记录也很清楚。', 1, '2026-04-23 04:10:00', '2026-04-23 04:10:00'),
  (700040, 600084, 200044, 100037, 100009, 4, '反馈及时，完成后还能留评价，挺完整。 很适合日常使用。', 1, '2026-06-17 13:25:00', '2026-06-17 13:25:00'),
  (700041, 600087, 200026, 100030, 100006, 5, '响应很快，沟通也清楚，整个过程很省心。 服务记录也很清楚。', 1, '2026-04-27 03:20:00', '2026-04-27 03:20:00'),
  (700042, 600089, 200006, 100030, 100012, 5, '服务态度很好，时间也比较准，下次还会用。 很适合日常使用。', 1, '2026-06-12 17:05:00', '2026-06-12 17:05:00'),
  (700043, 600090, 200025, 100017, 100007, 5, '处理得很细致，遇到问题会主动说明。 很适合日常使用。', 1, '2026-05-02 09:10:00', '2026-05-02 09:10:00'),
  (700044, 600091, 200037, 100065, 100012, 4, '比自己跑一趟方便多了，价格也合理。 很适合日常使用。', 1, '2026-06-19 03:40:00', '2026-06-19 03:40:00'),
  (700045, 600094, 200044, 100051, 100013, 5, '沟通顺畅，完成后还拍照确认，挺安心。 对同学很友好。', 1, '2026-06-29 17:00:00', '2026-06-29 17:00:00'),
  (700046, 600096, 200054, 100051, 100010, 5, '速度不错，适合上课时间比较满的时候。 很适合日常使用。', 1, '2026-07-02 16:10:00', '2026-07-02 16:10:00'),
  (700047, 600098, 200049, 100033, 100011, 5, '整体体验很好，校园里的小需求终于方便了。 很适合日常使用。', 1, '2026-05-10 05:00:00', '2026-05-10 05:00:00'),
  (700048, 600101, 200008, 100038, 100007, 5, '服务人员很负责，临时改时间也帮忙协调了。 服务记录也很清楚。', 1, '2026-04-30 18:30:00', '2026-04-30 18:30:00'),
  (700049, 600103, 200044, 100041, 100014, 4, '信息填写清楚后处理很快，没有反复沟通。 细节比想象中好。', 1, '2026-07-02 15:35:00', '2026-07-02 15:35:00'),
  (700050, 600104, 200023, 100028, 100008, 5, '比预期更快完成，细节处理得不错。 很适合日常使用。', 1, '2026-05-30 10:45:00', '2026-05-30 10:45:00'),
  (700051, 600107, 200020, 100058, 100002, 4, '流程简单，能看到状态变化，心里有数。 细节比想象中好。', 1, '2026-04-21 14:50:00', '2026-04-21 14:50:00'),
  (700052, 600109, 200010, 100052, 100010, 5, '同学接单很认真，位置找得也很准确。 对同学很友好。', 1, '2026-07-06 07:35:00', '2026-07-06 07:35:00'),
  (700053, 600113, 200053, 100064, 100014, 4, '帮我节省了不少时间，尤其是赶作业的时候。 细节比想象中好。', 1, '2026-05-10 08:25:00', '2026-05-10 08:25:00'),
  (700054, 600114, 200010, 100018, 100015, 5, '订单说明写完后很快有人联系，体验自然。 对同学很友好。', 1, '2026-07-10 20:20:00', '2026-07-10 20:20:00'),
  (700055, 600115, 200054, 100040, 100001, 5, '完成质量不错，评价前也确认了结果。 对同学很友好。', 1, '2026-06-17 03:10:00', '2026-06-17 03:10:00'),
  (700056, 600116, 200002, 100063, 100014, 5, '这类服务很适合校园场景，希望后面继续保持。 服务记录也很清楚。', 1, '2026-05-29 23:10:00', '2026-05-29 23:10:00'),
  (700057, 600120, 200014, 100080, 100007, 5, '取送过程都比较稳，没有出现遗漏。 对同学很友好。', 1, '2026-05-23 12:50:00', '2026-05-23 12:50:00'),
  (700058, 600124, 200010, 100018, 100002, 5, '服务说明写得清楚，接单后处理效率高。 对同学很友好。', 1, '2026-04-23 21:55:00', '2026-04-23 21:55:00'),
  (700059, 600127, 200024, 100040, 100003, 5, '价格透明，适合临时有事走不开的时候。 对同学很友好。', 1, '2026-06-09 05:10:00', '2026-06-09 05:10:00'),
  (700060, 600128, 200048, 100023, 100009, 5, '反馈及时，完成后还能留评价，挺完整。 对同学很友好。', 1, '2026-05-13 20:00:00', '2026-05-13 20:00:00'),
  (700061, 600131, 200013, 100034, 100006, 5, '响应很快，沟通也清楚，整个过程很省心。 细节比想象中好。', 1, '2026-06-11 05:30:00', '2026-06-11 05:30:00'),
  (700062, 600132, 200019, 100068, 100003, 5, '服务态度很好，时间也比较准，下次还会用。 对同学很友好。', 1, '2026-04-22 22:45:00', '2026-04-22 22:45:00'),
  (700063, 600133, 200032, 100057, 100010, 5, '处理得很细致，遇到问题会主动说明。 细节比想象中好。', 1, '2026-05-29 18:35:00', '2026-05-29 18:35:00'),
  (700064, 600137, 200001, 100076, 100016, 5, '比自己跑一趟方便多了，价格也合理。 很适合日常使用。', 1, '2026-06-28 22:20:00', '2026-06-28 22:20:00'),
  (700065, 600140, 200011, 100072, 100001, 5, '沟通顺畅，完成后还拍照确认，挺安心。 服务记录也很清楚。', 1, '2026-05-24 15:20:00', '2026-05-24 15:20:00'),
  (700066, 600144, 200002, 100035, 100014, 5, '速度不错，适合上课时间比较满的时候。 细节比想象中好。', 1, '2026-05-23 23:10:00', '2026-05-23 23:10:00'),
  (700067, 600145, 200039, 100060, 100014, 5, '整体体验很好，校园里的小需求终于方便了。 细节比想象中好。', 1, '2026-06-10 10:55:00', '2026-06-10 10:55:00'),
  (700068, 600146, 200003, 100038, 100012, 5, '服务人员很负责，临时改时间也帮忙协调了。 服务记录也很清楚。', 1, '2026-06-02 19:15:00', '2026-06-02 19:15:00'),
  (700069, 600149, 200051, 100020, 100007, 5, '信息填写清楚后处理很快，没有反复沟通。 细节比想象中好。', 1, '2026-04-23 06:35:00', '2026-04-23 06:35:00'),
  (700070, 600153, 200054, 100054, 100010, 5, '比预期更快完成，细节处理得不错。 服务记录也很清楚。', 1, '2026-05-19 10:40:00', '2026-05-19 10:40:00'),
  (700071, 600154, 200051, 100050, 100015, 3, '流程简单，能看到状态变化，心里有数。 服务记录也很清楚。', 1, '2026-06-21 08:25:00', '2026-06-21 08:25:00'),
  (700072, 600155, 200032, 100068, 100015, 5, '同学接单很认真，位置找得也很准确。 细节比想象中好。', 1, '2026-07-09 17:00:00', '2026-07-09 17:00:00'),
  (700073, 600164, 200020, 100044, 100002, 5, '帮我节省了不少时间，尤其是赶作业的时候。 很适合日常使用。', 1, '2026-04-25 14:25:00', '2026-04-25 14:25:00'),
  (700074, 600165, 200059, 100043, 100007, 5, '订单说明写完后很快有人联系，体验自然。 细节比想象中好。', 1, '2026-05-07 15:15:00', '2026-05-07 15:15:00'),
  (700075, 600167, 200011, 100066, 100007, 5, '完成质量不错，评价前也确认了结果。 很适合日常使用。', 1, '2026-06-21 12:45:00', '2026-06-21 12:45:00'),
  (700076, 600169, 200010, 100026, 100006, 5, '这类服务很适合校园场景，希望后面继续保持。 很适合日常使用。', 1, '2026-06-28 04:30:00', '2026-06-28 04:30:00'),
  (700077, 600170, 200040, 100028, 100014, 5, '取送过程都比较稳，没有出现遗漏。 很适合日常使用。', 1, '2026-05-16 23:55:00', '2026-05-16 23:55:00'),
  (700078, 600171, 200041, 100074, 100016, 5, '服务说明写得清楚，接单后处理效率高。 细节比想象中好。', 1, '2026-05-22 22:35:00', '2026-05-22 22:35:00'),
  (700079, 600172, 200002, 100017, 100016, 4, '价格透明，适合临时有事走不开的时候。 服务记录也很清楚。', 1, '2026-05-15 00:20:00', '2026-05-15 00:20:00'),
  (700080, 600173, 200029, 100072, 100004, 5, '反馈及时，完成后还能留评价，挺完整。 对同学很友好。', 1, '2026-07-13 09:07:00', '2026-07-13 09:07:00'),
  (700081, 600181, 200017, 100075, 100001, 5, '响应很快，沟通也清楚，整个过程很省心。 很适合日常使用。', 1, '2026-06-04 07:50:00', '2026-06-04 07:50:00'),
  (700082, 600183, 200048, 100030, 100007, 5, '服务态度很好，时间也比较准，下次还会用。 服务记录也很清楚。', 1, '2026-06-13 15:55:00', '2026-06-13 15:55:00'),
  (700083, 600184, 200010, 100078, 100006, 5, '处理得很细致，遇到问题会主动说明。 很适合日常使用。', 1, '2026-04-21 14:20:00', '2026-04-21 14:20:00'),
  (700084, 600185, 200032, 100074, 100002, 5, '比自己跑一趟方便多了，价格也合理。 细节比想象中好。', 1, '2026-07-13 08:08:00', '2026-07-13 08:08:00'),
  (700085, 600187, 200009, 100028, 100001, 5, '沟通顺畅，完成后还拍照确认，挺安心。 细节比想象中好。', 1, '2026-06-18 19:10:00', '2026-06-18 19:10:00'),
  (700086, 600189, 200004, 100029, 100006, 5, '速度不错，适合上课时间比较满的时候。 细节比想象中好。', 1, '2026-05-07 03:00:00', '2026-05-07 03:00:00'),
  (700087, 600191, 200007, 100062, 100013, 5, '整体体验很好，校园里的小需求终于方便了。 服务记录也很清楚。', 1, '2026-06-25 01:55:00', '2026-06-25 01:55:00'),
  (700088, 600196, 200040, 100072, 100002, 4, '服务人员很负责，临时改时间也帮忙协调了。 细节比想象中好。', 1, '2026-05-18 19:10:00', '2026-05-18 19:10:00'),
  (700089, 600198, 200011, 100022, 100011, 4, '信息填写清楚后处理很快，没有反复沟通。 很适合日常使用。', 1, '2026-05-21 01:50:00', '2026-05-21 01:50:00'),
  (700090, 600200, 200050, 100045, 100002, 5, '比预期更快完成，细节处理得不错。 对同学很友好。', 1, '2026-07-02 09:35:00', '2026-07-02 09:35:00'),
  (700091, 600001, 200053, 100074, 100007, 5, '流程简单，能看到状态变化，心里有数。 对同学很友好。', 1, '2026-07-07 10:15:00', '2026-07-07 10:15:00'),
  (700092, 600002, 200003, 100020, 100012, 4, '同学接单很认真，位置找得也很准确。 细节比想象中好。', 1, '2026-07-13 03:35:00', '2026-07-13 03:35:00'),
  (700093, 600006, 200028, 100048, 100014, 5, '帮我节省了不少时间，尤其是赶作业的时候。 对同学很友好。', 1, '2026-06-09 13:30:00', '2026-06-09 13:30:00'),
  (700094, 600010, 200060, 100022, 100011, 5, '订单说明写完后很快有人联系，体验自然。 细节比想象中好。', 1, '2026-07-06 22:45:00', '2026-07-06 22:45:00'),
  (700095, 600011, 200033, 100046, 100011, 5, '完成质量不错，评价前也确认了结果。 细节比想象中好。', 1, '2026-04-15 09:35:00', '2026-04-15 09:35:00'),
  (700096, 600012, 200024, 100060, 100007, 4, '这类服务很适合校园场景，希望后面继续保持。 对同学很友好。', 1, '2026-06-11 14:30:00', '2026-06-11 14:30:00'),
  (700097, 600013, 200011, 100052, 100003, 4, '取送过程都比较稳，没有出现遗漏。 细节比想象中好。', 1, '2026-05-27 15:05:00', '2026-05-27 15:05:00'),
  (700098, 600014, 200005, 100028, 100005, 4, '服务说明写得清楚，接单后处理效率高。 很适合日常使用。', 1, '2026-05-12 21:40:00', '2026-05-12 21:40:00'),
  (700099, 600015, 200009, 100077, 100005, 5, '价格透明，适合临时有事走不开的时候。 很适合日常使用。', 1, '2026-07-06 14:40:00', '2026-07-06 14:40:00'),
  (700100, 600016, 200049, 100057, 100003, 4, '反馈及时，完成后还能留评价，挺完整。 细节比想象中好。', 1, '2026-06-13 17:05:00', '2026-06-13 17:05:00'),
  (700101, 600018, 200025, 100026, 100004, 5, '响应很快，沟通也清楚，整个过程很省心。 服务记录也很清楚。', 1, '2026-06-14 10:35:00', '2026-06-14 10:35:00'),
  (700102, 600020, 200004, 100026, 100011, 4, '服务态度很好，时间也比较准，下次还会用。 细节比想象中好。', 1, '2026-06-21 19:20:00', '2026-06-21 19:20:00'),
  (700103, 600021, 200054, 100046, 100002, 4, '处理得很细致，遇到问题会主动说明。 细节比想象中好。', 1, '2026-06-18 09:15:00', '2026-06-18 09:15:00'),
  (700104, 600025, 200022, 100079, 100003, 5, '比自己跑一趟方便多了，价格也合理。 很适合日常使用。', 1, '2026-04-28 06:10:00', '2026-04-28 06:10:00'),
  (700105, 600031, 200019, 100063, 100011, 5, '沟通顺畅，完成后还拍照确认，挺安心。 服务记录也很清楚。', 1, '2026-04-22 18:10:00', '2026-04-22 18:10:00'),
  (700106, 600035, 200038, 100039, 100003, 5, '速度不错，适合上课时间比较满的时候。 对同学很友好。', 1, '2026-04-26 07:05:00', '2026-04-26 07:05:00'),
  (700107, 600036, 200038, 100061, 100016, 3, '整体体验很好，校园里的小需求终于方便了。 服务记录也很清楚。', 1, '2026-06-06 19:05:00', '2026-06-06 19:05:00'),
  (700108, 600038, 200038, 100060, 100001, 5, '服务人员很负责，临时改时间也帮忙协调了。 对同学很友好。', 1, '2026-06-03 10:45:00', '2026-06-03 10:45:00'),
  (700109, 600040, 200020, 100069, 100009, 5, '信息填写清楚后处理很快，没有反复沟通。 对同学很友好。', 1, '2026-07-01 18:00:00', '2026-07-01 18:00:00'),
  (700110, 600041, 200041, 100066, 100007, 5, '比预期更快完成，细节处理得不错。 对同学很友好。', 1, '2026-04-23 13:05:00', '2026-04-23 13:05:00'),
  (700111, 600042, 200060, 100034, 100003, 4, '流程简单，能看到状态变化，心里有数。 很适合日常使用。', 1, '2026-05-10 05:00:00', '2026-05-10 05:00:00'),
  (700112, 600043, 200014, 100026, 100010, 4, '同学接单很认真，位置找得也很准确。 细节比想象中好。', 1, '2026-07-02 11:10:00', '2026-07-02 11:10:00'),
  (700113, 600047, 200028, 100073, 100016, 5, '帮我节省了不少时间，尤其是赶作业的时候。 细节比想象中好。', 1, '2026-06-16 00:00:00', '2026-06-16 00:00:00'),
  (700114, 600048, 200010, 100073, 100002, 5, '订单说明写完后很快有人联系，体验自然。 对同学很友好。', 1, '2026-05-16 12:25:00', '2026-05-16 12:25:00'),
  (700115, 600050, 200040, 100067, 100010, 5, '完成质量不错，评价前也确认了结果。 细节比想象中好。', 1, '2026-06-25 13:05:00', '2026-06-25 13:05:00'),
  (700116, 600058, 200050, 100076, 100006, 5, '这类服务很适合校园场景，希望后面继续保持。 细节比想象中好。', 1, '2026-05-01 13:55:00', '2026-05-01 13:55:00'),
  (700117, 600060, 200048, 100023, 100002, 5, '取送过程都比较稳，没有出现遗漏。 很适合日常使用。', 1, '2026-05-07 14:15:00', '2026-05-07 14:15:00'),
  (700118, 600062, 200034, 100054, 100005, 3, '服务说明写得清楚，接单后处理效率高。 很适合日常使用。', 1, '2026-07-12 12:15:00', '2026-07-12 12:15:00'),
  (700119, 600064, 200058, 100043, 100011, 5, '价格透明，适合临时有事走不开的时候。 很适合日常使用。', 1, '2026-06-05 12:55:00', '2026-06-05 12:55:00'),
  (700120, 600069, 200022, 100078, 100008, 5, '反馈及时，完成后还能留评价，挺完整。 对同学很友好。', 1, '2026-05-03 17:55:00', '2026-05-03 17:55:00'),
  (700121, 600070, 200043, 100075, 100012, 4, '响应很快，沟通也清楚，整个过程很省心。 很适合日常使用。', 1, '2026-05-24 01:55:00', '2026-05-24 01:55:00'),
  (700122, 600074, 200058, 100026, 100012, 5, '服务态度很好，时间也比较准，下次还会用。 对同学很友好。', 1, '2026-06-16 22:55:00', '2026-06-16 22:55:00'),
  (700123, 600077, 200057, 100060, 100005, 5, '处理得很细致，遇到问题会主动说明。 细节比想象中好。', 1, '2026-06-09 20:55:00', '2026-06-09 20:55:00'),
  (700124, 600086, 200027, 100067, 100014, 5, '比自己跑一趟方便多了，价格也合理。 很适合日常使用。', 1, '2026-06-11 05:00:00', '2026-06-11 05:00:00'),
  (700125, 600088, 200006, 100061, 100001, 4, '沟通顺畅，完成后还拍照确认，挺安心。 细节比想象中好。', 1, '2026-04-30 23:30:00', '2026-04-30 23:30:00'),
  (700126, 600092, 200027, 100040, 100016, 4, '速度不错，适合上课时间比较满的时候。 细节比想象中好。', 1, '2026-05-23 08:10:00', '2026-05-23 08:10:00'),
  (700127, 600095, 200035, 100060, 100012, 5, '整体体验很好，校园里的小需求终于方便了。 服务记录也很清楚。', 1, '2026-06-09 15:35:00', '2026-06-09 15:35:00'),
  (700128, 600097, 200013, 100052, 100007, 3, '服务人员很负责，临时改时间也帮忙协调了。 服务记录也很清楚。', 1, '2026-05-27 07:55:00', '2026-05-27 07:55:00'),
  (700129, 600099, 200018, 100039, 100010, 5, '信息填写清楚后处理很快，没有反复沟通。 对同学很友好。', 1, '2026-04-15 15:55:00', '2026-04-15 15:55:00'),
  (700130, 600102, 200018, 100060, 100011, 5, '比预期更快完成，细节处理得不错。 服务记录也很清楚。', 1, '2026-05-05 06:50:00', '2026-05-05 06:50:00'),
  (700131, 600105, 200041, 100018, 100004, 5, '流程简单，能看到状态变化，心里有数。 很适合日常使用。', 1, '2026-05-11 08:25:00', '2026-05-11 08:25:00'),
  (700132, 600108, 200031, 100048, 100002, 4, '同学接单很认真，位置找得也很准确。 细节比想象中好。', 1, '2026-04-22 08:45:00', '2026-04-22 08:45:00'),
  (700133, 600110, 200051, 100029, 100006, 4, '帮我节省了不少时间，尤其是赶作业的时候。 很适合日常使用。', 1, '2026-05-17 16:50:00', '2026-05-17 16:50:00'),
  (700134, 600111, 200024, 100038, 100001, 5, '订单说明写完后很快有人联系，体验自然。 很适合日常使用。', 1, '2026-06-23 06:15:00', '2026-06-23 06:15:00'),
  (700135, 600112, 200006, 100038, 100016, 5, '完成质量不错，评价前也确认了结果。 对同学很友好。', 1, '2026-06-26 08:35:00', '2026-06-26 08:35:00'),
  (700136, 600118, 200035, 100070, 100016, 5, '这类服务很适合校园场景，希望后面继续保持。 服务记录也很清楚。', 1, '2026-07-02 11:20:00', '2026-07-02 11:20:00'),
  (700137, 600119, 200008, 100025, 100010, 3, '取送过程都比较稳，没有出现遗漏。 服务记录也很清楚。', 1, '2026-06-29 21:00:00', '2026-06-29 21:00:00'),
  (700138, 600122, 200031, 100032, 100008, 5, '服务说明写得清楚，接单后处理效率高。 服务记录也很清楚。', 1, '2026-06-01 09:05:00', '2026-06-01 09:05:00'),
  (700139, 600126, 200044, 100067, 100016, 4, '价格透明，适合临时有事走不开的时候。 对同学很友好。', 1, '2026-04-27 21:35:00', '2026-04-27 21:35:00'),
  (700140, 600130, 200002, 100056, 100002, 4, '反馈及时，完成后还能留评价，挺完整。 对同学很友好。', 1, '2026-06-29 02:55:00', '2026-06-29 02:55:00'),
  (700141, 600135, 200005, 100017, 100010, 5, '响应很快，沟通也清楚，整个过程很省心。 细节比想象中好。', 1, '2026-06-09 10:10:00', '2026-06-09 10:10:00'),
  (700142, 600136, 200003, 100024, 100013, 5, '服务态度很好，时间也比较准，下次还会用。 服务记录也很清楚。', 1, '2026-05-11 00:40:00', '2026-05-11 00:40:00'),
  (700143, 600138, 200002, 100040, 100009, 5, '处理得很细致，遇到问题会主动说明。 服务记录也很清楚。', 1, '2026-06-06 00:05:00', '2026-06-06 00:05:00'),
  (700144, 600139, 200050, 100024, 100004, 5, '比自己跑一趟方便多了，价格也合理。 很适合日常使用。', 1, '2026-05-28 01:40:00', '2026-05-28 01:40:00'),
  (700145, 600143, 200013, 100019, 100002, 5, '沟通顺畅，完成后还拍照确认，挺安心。 很适合日常使用。', 1, '2026-06-13 09:00:00', '2026-06-13 09:00:00'),
  (700146, 600147, 200039, 100044, 100014, 4, '速度不错，适合上课时间比较满的时候。 细节比想象中好。', 1, '2026-07-05 21:15:00', '2026-07-05 21:15:00'),
  (700147, 600148, 200015, 100065, 100003, 5, '整体体验很好，校园里的小需求终于方便了。 细节比想象中好。', 1, '2026-04-27 22:30:00', '2026-04-27 22:30:00'),
  (700148, 600150, 200036, 100076, 100016, 4, '服务人员很负责，临时改时间也帮忙协调了。 对同学很友好。', 1, '2026-06-08 09:20:00', '2026-06-08 09:20:00'),
  (700149, 600151, 200022, 100045, 100011, 5, '信息填写清楚后处理很快，没有反复沟通。 对同学很友好。', 1, '2026-05-25 05:20:00', '2026-05-25 05:20:00'),
  (700150, 600156, 200049, 100058, 100006, 3, '比预期更快完成，细节处理得不错。 很适合日常使用。', 1, '2026-06-06 23:30:00', '2026-06-06 23:30:00');

INSERT INTO `campus_address` (`id`, `user_id`, `contact_name`, `contact_phone`, `building`, `room_no`, `detail_address`, `is_default`, `status`, `created_at`, `updated_at`) VALUES
  (800001, 100017, '张书瑶', '13814160251', '6号宿舍楼', '602', '6号宿舍楼602室', 1, 1, '2026-05-26 02:45:00', '2026-05-26 02:45:00'),
  (800002, 100018, '谢彦辰', '13672219830', '1号宿舍楼', '202', '1号宿舍楼202室', 1, 1, '2026-06-26 06:45:00', '2026-06-26 06:45:00'),
  (800003, 100019, '陈雅琪', '13740987351', '教学楼A区', '一楼大厅', '教学楼A区一楼大厅', 1, 1, '2026-05-08 20:05:00', '2026-05-08 20:05:00'),
  (800004, 100020, '李锦程', '13862897283', '西门快递站', '门口', '西门快递站门口', 1, 1, '2026-04-20 01:10:00', '2026-04-20 01:10:00'),
  (800005, 100021, '柳天宇', '13669579932', '创新创业中心', '门口', '创新创业中心门口', 1, 1, '2026-06-02 18:30:00', '2026-06-02 18:30:00'),
  (800006, 100022, '沈亦菲', '13637737376', '2号宿舍楼', '604', '2号宿舍楼604室', 1, 1, '2026-06-19 21:30:00', '2026-06-19 21:30:00'),
  (800007, 100023, '赵子涵', '13751722880', '1号宿舍楼', '102', '1号宿舍楼102室', 1, 1, '2026-05-27 00:00:00', '2026-05-27 00:00:00'),
  (800008, 100024, '鲍天宇', '13681696277', '3号宿舍楼', '218', '3号宿舍楼218室', 1, 1, '2026-06-25 04:25:00', '2026-06-25 04:25:00'),
  (800009, 100025, '严亦菲', '13727474599', '4号宿舍楼', '412', '4号宿舍楼412室', 1, 1, '2026-05-29 02:00:00', '2026-05-29 02:00:00'),
  (800010, 100026, '尤若曦', '13635005175', '2号宿舍楼', '316', '2号宿舍楼316室', 1, 1, '2026-04-25 03:30:00', '2026-04-25 03:30:00'),
  (800011, 100027, '冯书瑶', '13610594393', '教学楼B区', '门口', '教学楼B区门口', 1, 1, '2026-06-17 18:35:00', '2026-06-17 18:35:00'),
  (800012, 100028, '严依琳', '13815533756', '3号宿舍楼', '405', '3号宿舍楼405室', 1, 1, '2026-07-02 20:10:00', '2026-07-02 20:10:00'),
  (800013, 100029, '韦梓萱', '13829834788', '海棠公寓', '319', '海棠公寓319室', 1, 1, '2026-05-18 22:15:00', '2026-05-18 22:15:00'),
  (800014, 100030, '施浩然', '13785467665', '南苑宿舍', '527', '南苑宿舍527室', 1, 1, '2026-04-21 23:15:00', '2026-04-21 23:15:00'),
  (800015, 100031, '陈晨曦', '13831045468', '南苑宿舍', '326', '南苑宿舍326室', 1, 1, '2026-07-12 21:35:00', '2026-07-12 21:35:00'),
  (800016, 100032, '秦雨欣', '13695021020', '北苑宿舍', '506', '北苑宿舍506室', 1, 1, '2026-05-23 04:05:00', '2026-05-23 04:05:00'),
  (800017, 100033, '邹嘉言', '13959039041', '海棠公寓', '402', '海棠公寓402室', 1, 1, '2026-04-28 00:45:00', '2026-04-28 00:45:00'),
  (800018, 100034, '褚清妍', '13933430769', '南苑宿舍', '514', '南苑宿舍514室', 1, 1, '2026-05-22 08:15:00', '2026-05-22 08:15:00'),
  (800019, 100035, '魏子墨', '13733378652', '海棠公寓', '613', '海棠公寓613室', 1, 1, '2026-05-02 08:50:00', '2026-05-02 08:50:00'),
  (800020, 100036, '柳皓轩', '13682058282', '海棠公寓', '109', '海棠公寓109室', 1, 1, '2026-05-26 21:45:00', '2026-05-26 21:45:00'),
  (800021, 100037, '何依琳', '13997052857', '2号宿舍楼', '207', '2号宿舍楼207室', 1, 1, '2026-05-27 03:45:00', '2026-05-27 03:45:00'),
  (800022, 100038, '陶锦程', '13779074299', '北苑宿舍', '516', '北苑宿舍516室', 1, 1, '2026-07-06 04:40:00', '2026-07-06 04:40:00'),
  (800023, 100039, '喻文昊', '13982553147', '3号宿舍楼', '529', '3号宿舍楼529室', 1, 1, '2026-06-11 21:15:00', '2026-06-11 21:15:00'),
  (800024, 100040, '张宇轩', '13595506842', '4号宿舍楼', '508', '4号宿舍楼508室', 1, 1, '2026-07-12 07:30:00', '2026-07-12 07:30:00'),
  (800025, 100041, '任悦宁', '13677040675', '1号宿舍楼', '122', '1号宿舍楼122室', 1, 1, '2026-06-15 06:45:00', '2026-06-15 06:45:00'),
  (800026, 100042, '奚悦宁', '13574837219', '3号宿舍楼', '401', '3号宿舍楼401室', 1, 1, '2026-06-22 22:30:00', '2026-06-22 22:30:00'),
  (800027, 100043, '杨思远', '13952185024', '6号宿舍楼', '329', '6号宿舍楼329室', 1, 1, '2026-06-15 19:20:00', '2026-06-15 19:20:00'),
  (800028, 100044, '方思琪', '13967153535', '第二食堂', '二楼平台', '第二食堂二楼平台', 1, 1, '2026-04-21 07:15:00', '2026-04-21 07:15:00'),
  (800029, 100045, '杨奕辰', '13930664100', '北苑宿舍', '425', '北苑宿舍425室', 1, 1, '2026-05-10 03:05:00', '2026-05-10 03:05:00'),
  (800030, 100046, '吕子墨', '13930977276', '5号宿舍楼', '104', '5号宿舍楼104室', 1, 1, '2026-05-22 02:15:00', '2026-05-22 02:15:00'),
  (800031, 100047, '葛彦辰', '13746678860', '海棠公寓', '515', '海棠公寓515室', 1, 1, '2026-05-04 07:30:00', '2026-05-04 07:30:00'),
  (800032, 100048, '金可欣', '13973457407', '南苑宿舍', '615', '南苑宿舍615室', 1, 1, '2026-06-15 01:50:00', '2026-06-15 01:50:00'),
  (800033, 100049, '汤若溪', '13511771323', '4号宿舍楼', '412', '4号宿舍楼412室', 1, 1, '2026-05-06 03:45:00', '2026-05-06 03:45:00'),
  (800034, 100050, '赵宇轩', '13821612000', '第一食堂', '南门', '第一食堂南门', 1, 1, '2026-05-03 21:00:00', '2026-05-03 21:00:00'),
  (800035, 100051, '张佳宁', '13764441757', '北苑宿舍', '117', '北苑宿舍117室', 1, 1, '2026-05-28 02:10:00', '2026-05-28 02:10:00'),
  (800036, 100052, '秦嘉怡', '13680710545', '2号宿舍楼', '626', '2号宿舍楼626室', 1, 1, '2026-06-02 02:40:00', '2026-06-02 02:40:00'),
  (800037, 100053, '陈思琪', '13923791652', '6号宿舍楼', '416', '6号宿舍楼416室', 1, 1, '2026-06-04 20:30:00', '2026-06-04 20:30:00'),
  (800038, 100054, '鲍梓萱', '13636820244', '东门快递站', '南门', '东门快递站南门', 1, 1, '2026-06-20 06:30:00', '2026-06-20 06:30:00'),
  (800039, 100055, '苏沐阳', '13992212611', '3号宿舍楼', '326', '3号宿舍楼326室', 1, 1, '2026-05-14 01:10:00', '2026-05-14 01:10:00'),
  (800040, 100056, '潘承泽', '13784892811', '大学生活动中心', '北门', '大学生活动中心北门', 1, 1, '2026-05-06 20:15:00', '2026-05-06 20:15:00'),
  (800041, 100057, '钱一诺', '13543666534', '3号宿舍楼', '405', '3号宿舍楼405室', 1, 1, '2026-05-12 18:50:00', '2026-05-12 18:50:00'),
  (800042, 100058, '鲁俊杰', '13831820351', '体育馆', '门口', '体育馆门口', 1, 1, '2026-04-24 03:40:00', '2026-04-24 03:40:00'),
  (800043, 100059, '唐清妍', '13729103922', '北苑宿舍', '603', '北苑宿舍603室', 1, 1, '2026-07-08 21:55:00', '2026-07-08 21:55:00'),
  (800044, 100060, '俞子墨', '13573991104', '北门服务点', '自习区', '北门服务点自习区', 1, 1, '2026-04-25 22:45:00', '2026-04-25 22:45:00'),
  (800045, 100061, '鲁锦程', '13566521848', '第二食堂', '北门', '第二食堂北门', 1, 1, '2026-06-01 07:45:00', '2026-06-01 07:45:00'),
  (800046, 100062, '尤子涵', '13674082357', '6号宿舍楼', '325', '6号宿舍楼325室', 1, 1, '2026-05-20 01:45:00', '2026-05-20 01:45:00'),
  (800047, 100063, '柳锦程', '13940456293', '北苑宿舍', '222', '北苑宿舍222室', 1, 1, '2026-04-18 05:25:00', '2026-04-18 05:25:00'),
  (800048, 100064, '陈诗涵', '13867798367', '留学生公寓', '428', '留学生公寓428室', 1, 1, '2026-06-02 07:40:00', '2026-06-02 07:40:00'),
  (800049, 100065, '吴景行', '13783807950', '3号宿舍楼', '223', '3号宿舍楼223室', 1, 1, '2026-05-06 09:15:00', '2026-05-06 09:15:00'),
  (800050, 100066, '喻梦瑶', '13721941247', '1号宿舍楼', '311', '1号宿舍楼311室', 1, 1, '2026-05-26 05:50:00', '2026-05-26 05:50:00'),
  (800051, 100067, '马博文', '13858795703', '留学生公寓', '602', '留学生公寓602室', 1, 1, '2026-07-03 08:55:00', '2026-07-03 08:55:00'),
  (800052, 100068, '苗泽宇', '13530481926', '4号宿舍楼', '211', '4号宿舍楼211室', 1, 1, '2026-06-03 05:45:00', '2026-06-03 05:45:00'),
  (800053, 100069, '魏书瑶', '13663136804', '4号宿舍楼', '629', '4号宿舍楼629室', 1, 1, '2026-05-28 20:00:00', '2026-05-28 20:00:00'),
  (800054, 100070, '章若溪', '13945830972', '西门快递站', '门口', '西门快递站门口', 1, 1, '2026-06-13 07:30:00', '2026-06-13 07:30:00'),
  (800055, 100071, '谢博文', '13545780047', '留学生公寓', '523', '留学生公寓523室', 1, 1, '2026-04-30 05:10:00', '2026-04-30 05:10:00'),
  (800056, 100072, '马佳宁', '13563408474', '海棠公寓', '523', '海棠公寓523室', 1, 1, '2026-04-25 04:50:00', '2026-04-25 04:50:00'),
  (800057, 100073, '吕博文', '13758261664', '大学生活动中心', '二楼平台', '大学生活动中心二楼平台', 1, 1, '2026-04-20 03:30:00', '2026-04-20 03:30:00'),
  (800058, 100074, '苏语嫣', '13951468675', '2号宿舍楼', '522', '2号宿舍楼522室', 1, 1, '2026-06-01 18:50:00', '2026-06-01 18:50:00'),
  (800059, 100075, '吴彦辰', '13956932757', '2号宿舍楼', '524', '2号宿舍楼524室', 1, 1, '2026-06-29 01:00:00', '2026-06-29 01:00:00'),
  (800060, 100076, '卫晨曦', '13828384180', '南苑宿舍', '214', '南苑宿舍214室', 1, 1, '2026-07-03 20:55:00', '2026-07-03 20:55:00'),
  (800061, 100077, '马书瑶', '13925324103', '第二食堂', '北门', '第二食堂北门', 1, 1, '2026-06-15 07:55:00', '2026-06-15 07:55:00'),
  (800062, 100078, '凤悦宁', '13560642894', '6号宿舍楼', '611', '6号宿舍楼611室', 1, 1, '2026-04-29 21:15:00', '2026-04-29 21:15:00'),
  (800063, 100079, '薛承泽', '13622030347', '2号宿舍楼', '228', '2号宿舍楼228室', 1, 1, '2026-06-02 23:05:00', '2026-06-02 23:05:00'),
  (800064, 100080, '邹书瑶', '13661840573', '2号宿舍楼', '407', '2号宿舍楼407室', 1, 1, '2026-07-03 04:20:00', '2026-07-03 04:20:00'),
  (800065, 100001, '韦以沫', '13727037615', '留学生公寓', '119', '留学生公寓119室', 1, 1, '2026-04-19 00:35:00', '2026-04-19 00:35:00'),
  (800066, 100002, '花清妍', '13972207470', '1号宿舍楼', '411', '1号宿舍楼411室', 1, 1, '2026-05-19 02:45:00', '2026-05-19 02:45:00'),
  (800067, 100003, '费宇轩', '13838784946', '3号宿舍楼', '305', '3号宿舍楼305室', 1, 1, '2026-06-10 01:45:00', '2026-06-10 01:45:00'),
  (800068, 100004, '范欣怡', '13868537952', '6号宿舍楼', '306', '6号宿舍楼306室', 1, 1, '2026-04-21 22:30:00', '2026-04-21 22:30:00'),
  (800069, 100005, '鲁若溪', '13936508412', '6号宿舍楼', '614', '6号宿舍楼614室', 1, 1, '2026-05-23 02:30:00', '2026-05-23 02:30:00'),
  (800070, 100006, '何浩然', '13567905440', '东门快递站', '二楼平台', '东门快递站二楼平台', 1, 1, '2026-04-19 21:30:00', '2026-04-19 21:30:00'),
  (800071, 100007, '李清妍', '13833386768', '海棠公寓', '404', '海棠公寓404室', 1, 1, '2026-06-27 06:10:00', '2026-06-27 06:10:00'),
  (800072, 100008, '冯欣怡', '13736795178', '1号宿舍楼', '415', '1号宿舍楼415室', 1, 1, '2026-05-08 05:20:00', '2026-05-08 05:20:00'),
  (800073, 100009, '范安然', '13533365285', '大学生活动中心', '南门', '大学生活动中心南门', 1, 1, '2026-06-29 05:55:00', '2026-06-29 05:55:00'),
  (800074, 100010, '曹南乔', '13860960153', '6号宿舍楼', '403', '6号宿舍楼403室', 1, 1, '2026-05-13 05:35:00', '2026-05-13 05:35:00'),
  (800075, 100011, '魏景行', '13676979103', '海棠公寓', '215', '海棠公寓215室', 1, 1, '2026-07-09 09:10:00', '2026-07-09 09:10:00'),
  (800076, 100012, '马梦瑶', '13629336854', '1号宿舍楼', '425', '1号宿舍楼425室', 1, 1, '2026-05-27 20:40:00', '2026-05-27 20:40:00'),
  (800077, 100013, '雷悦宁', '13912344058', '1号宿舍楼', '326', '1号宿舍楼326室', 1, 1, '2026-05-31 03:25:00', '2026-05-31 03:25:00'),
  (800078, 100014, '赵博文', '13729376750', '4号宿舍楼', '618', '4号宿舍楼618室', 1, 1, '2026-07-04 06:10:00', '2026-07-04 06:10:00'),
  (800079, 100015, '马文昊', '13650236882', '海棠公寓', '206', '海棠公寓206室', 1, 1, '2026-06-11 01:05:00', '2026-06-11 01:05:00'),
  (800080, 100016, '孔雅琪', '13772571039', '5号宿舍楼', '617', '5号宿舍楼617室', 1, 1, '2026-05-11 03:10:00', '2026-05-11 03:10:00'),
  (800081, 100071, '谢博文', '13545780047', '海棠公寓', '529', '海棠公寓529室', 0, 1, '2026-04-14 19:55:00', '2026-04-14 19:55:00'),
  (800082, 100042, '奚悦宁', '13574837219', '留学生公寓', '513', '留学生公寓513室', 0, 1, '2026-07-07 18:25:00', '2026-07-07 18:25:00'),
  (800083, 100038, '陶锦程', '13779074299', '教学楼B区', '自习区', '教学楼B区自习区', 0, 1, '2026-06-13 06:25:00', '2026-06-13 06:25:00'),
  (800084, 100011, '魏景行', '13676979103', '东门快递站', '一楼大厅', '东门快递站一楼大厅', 0, 1, '2026-07-04 22:20:00', '2026-07-04 22:20:00'),
  (800085, 100053, '陈思琪', '13923791652', '留学生公寓', '619', '留学生公寓619室', 0, 1, '2026-05-04 23:10:00', '2026-05-04 23:10:00'),
  (800086, 100003, '费宇轩', '13838784946', '4号宿舍楼', '407', '4号宿舍楼407室', 0, 1, '2026-06-30 03:45:00', '2026-06-30 03:45:00'),
  (800087, 100016, '孔雅琪', '13772571039', '1号宿舍楼', '408', '1号宿舍楼408室', 0, 1, '2026-05-29 18:30:00', '2026-05-29 18:30:00'),
  (800088, 100027, '冯书瑶', '13610594393', '6号宿舍楼', '217', '6号宿舍楼217室', 0, 1, '2026-07-06 08:45:00', '2026-07-06 08:45:00'),
  (800089, 100058, '鲁俊杰', '13831820351', '3号宿舍楼', '318', '3号宿舍楼318室', 0, 1, '2026-05-08 07:55:00', '2026-05-08 07:55:00'),
  (800090, 100042, '奚悦宁', '13574837219', '南苑宿舍', '124', '南苑宿舍124室', 0, 1, '2026-05-21 06:15:00', '2026-05-21 06:15:00'),
  (800091, 100040, '张宇轩', '13595506842', '北苑宿舍', '418', '北苑宿舍418室', 0, 1, '2026-06-29 18:10:00', '2026-06-29 18:10:00'),
  (800092, 100006, '何浩然', '13567905440', '体育馆', '二楼平台', '体育馆二楼平台', 0, 1, '2026-05-15 21:30:00', '2026-05-15 21:30:00'),
  (800093, 100053, '陈思琪', '13923791652', '3号宿舍楼', '315', '3号宿舍楼315室', 0, 1, '2026-05-28 22:40:00', '2026-05-28 22:40:00'),
  (800094, 100064, '陈诗涵', '13867798367', '2号宿舍楼', '622', '2号宿舍楼622室', 0, 1, '2026-06-16 21:50:00', '2026-06-16 21:50:00'),
  (800095, 100042, '奚悦宁', '13574837219', '北苑宿舍', '301', '北苑宿舍301室', 0, 1, '2026-06-14 18:25:00', '2026-06-14 18:25:00'),
  (800096, 100009, '范安然', '13533365285', '图书馆', '北门', '图书馆北门', 0, 1, '2026-04-29 08:10:00', '2026-04-29 08:10:00'),
  (800097, 100001, '韦以沫', '13727037615', '教学楼B区', '门口', '教学楼B区门口', 0, 1, '2026-05-28 22:40:00', '2026-05-28 22:40:00'),
  (800098, 100070, '章若溪', '13945830972', '留学生公寓', '528', '留学生公寓528室', 0, 1, '2026-07-10 01:45:00', '2026-07-10 01:45:00'),
  (800099, 100013, '雷悦宁', '13912344058', '北门服务点', '一楼大厅', '北门服务点一楼大厅', 0, 1, '2026-07-09 08:50:00', '2026-07-09 08:50:00'),
  (800100, 100053, '陈思琪', '13923791652', '6号宿舍楼', '322', '6号宿舍楼322室', 0, 1, '2026-06-20 19:55:00', '2026-06-20 19:55:00'),
  (800101, 100052, '秦嘉怡', '13680710545', '4号宿舍楼', '208', '4号宿舍楼208室', 0, 1, '2026-06-07 08:40:00', '2026-06-07 08:40:00'),
  (800102, 100075, '吴彦辰', '13956932757', '实验楼', '二楼平台', '实验楼二楼平台', 0, 1, '2026-04-18 07:55:00', '2026-04-18 07:55:00'),
  (800103, 100011, '魏景行', '13676979103', '留学生公寓', '112', '留学生公寓112室', 0, 1, '2026-05-17 04:15:00', '2026-05-17 04:15:00'),
  (800104, 100056, '潘承泽', '13784892811', '体育馆', '一楼大厅', '体育馆一楼大厅', 0, 1, '2026-04-22 08:30:00', '2026-04-22 08:30:00'),
  (800105, 100042, '奚悦宁', '13574837219', '北苑宿舍', '625', '北苑宿舍625室', 0, 1, '2026-05-12 18:15:00', '2026-05-12 18:15:00'),
  (800106, 100008, '冯欣怡', '13736795178', '北苑宿舍', '424', '北苑宿舍424室', 0, 1, '2026-07-08 08:55:00', '2026-07-08 08:55:00'),
  (800107, 100003, '费宇轩', '13838784946', '西门快递站', '一楼大厅', '西门快递站一楼大厅', 0, 1, '2026-06-29 03:45:00', '2026-06-29 03:45:00'),
  (800108, 100074, '苏语嫣', '13951468675', '教学楼A区', '一楼大厅', '教学楼A区一楼大厅', 0, 1, '2026-05-24 21:05:00', '2026-05-24 21:05:00'),
  (800109, 100013, '雷悦宁', '13912344058', '大学生活动中心', '南门', '大学生活动中心南门', 0, 1, '2026-06-16 20:25:00', '2026-06-16 20:25:00'),
  (800110, 100076, '卫晨曦', '13828384180', '海棠公寓', '229', '海棠公寓229室', 0, 1, '2026-05-22 04:55:00', '2026-05-22 04:55:00'),
  (800111, 100035, '魏子墨', '13733378652', '6号宿舍楼', '129', '6号宿舍楼129室', 0, 1, '2026-06-17 21:30:00', '2026-06-17 21:30:00'),
  (800112, 100033, '邹嘉言', '13959039041', '西门快递站', '一楼大厅', '西门快递站一楼大厅', 0, 1, '2026-05-29 01:05:00', '2026-05-29 01:05:00'),
  (800113, 100052, '秦嘉怡', '13680710545', '4号宿舍楼', '218', '4号宿舍楼218室', 0, 1, '2026-04-20 19:25:00', '2026-04-20 19:25:00'),
  (800114, 100033, '邹嘉言', '13959039041', '1号宿舍楼', '213', '1号宿舍楼213室', 0, 1, '2026-05-24 08:20:00', '2026-05-24 08:20:00'),
  (800115, 100008, '冯欣怡', '13736795178', '南苑宿舍', '615', '南苑宿舍615室', 0, 1, '2026-04-18 20:00:00', '2026-04-18 20:00:00'),
  (800116, 100024, '鲍天宇', '13681696277', '4号宿舍楼', '128', '4号宿舍楼128室', 0, 1, '2026-06-04 08:45:00', '2026-06-04 08:45:00'),
  (800117, 100024, '鲍天宇', '13681696277', '北苑宿舍', '508', '北苑宿舍508室', 0, 1, '2026-06-02 03:00:00', '2026-06-02 03:00:00'),
  (800118, 100013, '雷悦宁', '13912344058', '3号宿舍楼', '422', '3号宿舍楼422室', 0, 1, '2026-05-01 22:15:00', '2026-05-01 22:15:00'),
  (800119, 100044, '方思琪', '13967153535', '1号宿舍楼', '403', '1号宿舍楼403室', 0, 1, '2026-05-19 20:00:00', '2026-05-19 20:00:00'),
  (800120, 100051, '张佳宁', '13764441757', '北门服务点', '门口', '北门服务点门口', 0, 1, '2026-07-03 03:35:00', '2026-07-03 03:35:00');

INSERT INTO `notice` (`id`, `title`, `content`, `type`, `priority`, `publish_time`, `status`, `author_id`, `view_count`, `created_at`, `updated_at`) VALUES
  (300001, '东门快递站高峰取件提醒', '东门快递站高峰取件提醒。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 1, 3, '2026-06-05 23:30:00', 1, 100008, 2427, '2026-06-05 23:30:00', '2026-06-05 23:30:00'),
  (300002, '雨天校园配送服务调整', '雨天校园配送服务调整。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 3, 1, '2026-06-05 18:35:00', 1, 100012, 1296, '2026-06-05 18:35:00', '2026-06-05 18:35:00'),
  (300003, '宿舍网络集中维护通知', '宿舍网络集中维护通知。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 1, 2, '2026-04-21 20:30:00', 1, 100012, 2266, '2026-04-21 20:30:00', '2026-04-21 20:30:00'),
  (300004, '期末周学习互助专区开放', '期末周学习互助专区开放。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 1, 1, '2026-07-11 03:40:00', 1, 100012, 223, '2026-07-11 03:40:00', '2026-07-11 03:40:00'),
  (300005, '毕业季二手交易安全提示', '毕业季二手交易安全提示。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 1, 1, '2026-05-11 07:10:00', 1, 100015, 625, '2026-05-11 07:10:00', '2026-05-11 07:10:00'),
  (300006, '校园代办服务流程更新', '校园代办服务流程更新。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 1, 1, '2026-05-01 03:20:00', 1, 100006, 372, '2026-05-01 03:20:00', '2026-05-01 03:20:00'),
  (300007, '暑期留校服务时间安排', '暑期留校服务时间安排。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 1, 2, '2026-05-13 07:10:00', 1, 100008, 1299, '2026-05-13 07:10:00', '2026-05-13 07:10:00'),
  (300008, '食堂帮买服务文明提醒', '食堂帮买服务文明提醒。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 2, 1, '2026-06-28 01:05:00', 1, 100012, 2504, '2026-06-28 01:05:00', '2026-06-28 01:05:00'),
  (300009, '报修工单处理时段说明', '报修工单处理时段说明。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 2, 1, '2026-04-23 18:20:00', 1, 100013, 1923, '2026-04-23 18:20:00', '2026-04-23 18:20:00'),
  (300010, '校园服务人员招募通知', '校园服务人员招募通知。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 1, 2, '2026-06-10 09:25:00', 1, 100009, 2340, '2026-06-10 09:25:00', '2026-06-10 09:25:00'),
  (300011, '图书馆周边取送点调整', '图书馆周边取送点调整。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 3, 1, '2026-06-17 07:30:00', 1, 100001, 2214, '2026-06-17 07:30:00', '2026-06-17 07:30:00'),
  (300012, '端午假期服务安排', '端午假期服务安排。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 3, 2, '2026-04-17 00:15:00', 1, 100010, 1179, '2026-04-17 00:15:00', '2026-04-17 00:15:00'),
  (300013, '晚间配送安全提醒', '晚间配送安全提醒。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 2, 2, '2026-05-04 01:05:00', 1, 100008, 340, '2026-05-04 01:05:00', '2026-05-04 01:05:00'),
  (300014, '校园服务评价规则说明', '校园服务评价规则说明。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 2, 1, '2026-06-14 04:50:00', 1, 100008, 2166, '2026-06-14 04:50:00', '2026-06-14 04:50:00'),
  (300015, '新生常用地址填写指南', '新生常用地址填写指南。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 1, 1, '2026-05-22 23:10:00', 1, 100009, 1273, '2026-05-22 23:10:00', '2026-05-22 23:10:00'),
  (300016, '课堂签到功能使用提醒', '课堂签到功能使用提醒。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 1, 2, '2026-07-02 01:30:00', 1, 100008, 660, '2026-07-02 01:30:00', '2026-07-02 01:30:00'),
  (300017, '二手物品发布规范', '二手物品发布规范。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 3, 3, '2026-06-09 18:35:00', 1, 100011, 130, '2026-06-09 18:35:00', '2026-06-09 18:35:00'),
  (300018, '快递生鲜件及时取件提醒', '快递生鲜件及时取件提醒。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 2, 3, '2026-06-03 19:05:00', 1, 100003, 1458, '2026-06-03 19:05:00', '2026-06-03 19:05:00'),
  (300019, '校园服务满意度问卷', '校园服务满意度问卷。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 2, 2, '2026-06-09 06:50:00', 1, 100016, 832, '2026-06-09 06:50:00', '2026-06-09 06:50:00'),
  (300020, '平台账号安全提醒', '平台账号安全提醒。请同学们根据实际需求合理使用校园服务，提交需求时填写清楚地点、时间和联系方式，方便服务人员快速处理。', 2, 2, '2026-05-23 18:10:00', 1, 100008, 2258, '2026-05-23 18:10:00', '2026-05-23 18:10:00');

INSERT INTO `article` (`id`, `title`, `content`, `summary`, `cover_image`, `author_id`, `category_id`, `view_count`, `like_count`, `status`, `created_at`, `updated_at`) VALUES
  (400001, '新生开学第一周常用服务清单', '新生开学第一周常用服务清单

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '从真实使用体验出发，分享更省心的处理方法。', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 100001, 90001, 675, 324, 1, '2026-04-20 23:25:00', '2026-04-20 23:25:00'),
  (400002, '东门快递站取件高峰怎么避开', '东门快递站取件高峰怎么避开

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '从真实使用体验出发，分享更省心的处理方法。', 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800', 100020, 90002, 1748, 87, 1, '2026-04-15 17:45:00', '2026-04-15 17:45:00'),
  (400003, '宿舍报修填写越清楚处理越快', '宿舍报修填写越清楚处理越快

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '整理校园生活里的高频场景，帮助同学少走弯路。', 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800', 100002, 90003, 4085, 308, 1, '2026-05-12 17:30:00', '2026-05-12 17:30:00'),
  (400004, '毕业季闲置物品转让指南', '毕业季闲置物品转让指南

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '把流程、注意事项和常见问题集中说明。', 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800', 100028, 90004, 927, 306, 1, '2026-04-27 04:30:00', '2026-04-27 04:30:00'),
  (400005, '如何找到靠谱的学习搭子', '如何找到靠谱的学习搭子

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '把流程、注意事项和常见问题集中说明。', 'https://images.unsplash.com/photo-1552664730-d307ca884978?w=800', 100032, 90005, 2321, 235, 1, '2026-05-24 04:45:00', '2026-05-24 04:45:00'),
  (400006, '晚自习后点校园服务要注意什么', '晚自习后点校园服务要注意什么

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '从真实使用体验出发，分享更省心的处理方法。', 'https://images.unsplash.com/photo-1552664730-d307ca884978?w=800', 100004, 90006, 947, 110, 1, '2026-05-07 02:00:00', '2026-05-07 02:00:00'),
  (400007, '食堂帮买怎么写备注最省事', '食堂帮买怎么写备注最省事

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '把流程、注意事项和常见问题集中说明。', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 100035, 90001, 3766, 293, 1, '2026-05-16 00:50:00', '2026-05-16 00:50:00'),
  (400008, '图书馆自习资料整理经验', '图书馆自习资料整理经验

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '从真实使用体验出发，分享更省心的处理方法。', 'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?w=800', 100023, 90002, 1923, 269, 1, '2026-04-16 08:55:00', '2026-04-16 08:55:00'),
  (400009, '二手教材交易前要确认这些信息', '二手教材交易前要确认这些信息

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '适合新生和日常高频使用场景阅读。', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 100036, 90003, 4196, 276, 1, '2026-06-20 01:30:00', '2026-06-20 01:30:00'),
  (400010, '宿舍网络问题自查小技巧', '宿舍网络问题自查小技巧

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '适合新生和日常高频使用场景阅读。', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 100007, 90004, 3747, 314, 1, '2026-06-16 00:35:00', '2026-06-16 00:35:00'),
  (400011, '校园代办适合哪些场景', '校园代办适合哪些场景

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '从真实使用体验出发，分享更省心的处理方法。', 'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?w=800', 100017, 90005, 231, 119, 1, '2026-04-27 23:25:00', '2026-04-27 23:25:00'),
  (400012, '社团活动物资采购经验', '社团活动物资采购经验

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '适合新生和日常高频使用场景阅读。', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 100017, 90006, 2556, 162, 1, '2026-06-01 00:25:00', '2026-06-01 00:25:00'),
  (400013, '期末周复习互助安排建议', '期末周复习互助安排建议

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '整理校园生活里的高频场景，帮助同学少走弯路。', 'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?w=800', 100026, 90001, 1438, 216, 1, '2026-05-19 00:35:00', '2026-05-19 00:35:00'),
  (400014, '雨天校园配送小贴士', '雨天校园配送小贴士

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '适合新生和日常高频使用场景阅读。', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 100017, 90002, 1068, 224, 1, '2026-07-10 19:55:00', '2026-07-10 19:55:00'),
  (400015, '如何保护自己的联系方式', '如何保护自己的联系方式

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '从真实使用体验出发，分享更省心的处理方法。', 'https://images.unsplash.com/photo-1552664730-d307ca884978?w=800', 100012, 90003, 2517, 26, 1, '2026-04-21 01:20:00', '2026-04-21 01:20:00'),
  (400016, '服务评价为什么很重要', '服务评价为什么很重要

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '整理校园生活里的高频场景，帮助同学少走弯路。', 'https://images.unsplash.com/photo-1552664730-d307ca884978?w=800', 100006, 90004, 4071, 174, 1, '2026-06-08 20:40:00', '2026-06-08 20:40:00'),
  (400017, '常用地址怎么填更准确', '常用地址怎么填更准确

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '适合新生和日常高频使用场景阅读。', 'https://images.unsplash.com/photo-1552664730-d307ca884978?w=800', 100037, 90005, 4124, 56, 1, '2026-06-05 22:00:00', '2026-06-05 22:00:00'),
  (400018, '课堂签到功能使用说明', '课堂签到功能使用说明

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '从真实使用体验出发，分享更省心的处理方法。', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 100036, 90006, 2547, 76, 1, '2026-04-26 08:40:00', '2026-04-26 08:40:00'),
  (400019, '校园维修常见问题汇总', '校园维修常见问题汇总

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '从真实使用体验出发，分享更省心的处理方法。', 'https://images.unsplash.com/photo-1552664730-d307ca884978?w=800', 100010, 90001, 1053, 69, 1, '2026-06-06 22:45:00', '2026-06-06 22:45:00'),
  (400020, '学生服务人员接单经验分享', '学生服务人员接单经验分享

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '从真实使用体验出发，分享更省心的处理方法。', 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800', 100040, 90002, 1458, 219, 1, '2026-07-02 01:40:00', '2026-07-02 01:40:00'),
  (400021, '闲置数码配件交易注意事项', '闲置数码配件交易注意事项

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '把流程、注意事项和常见问题集中说明。', 'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?w=800', 100005, 90003, 2609, 321, 1, '2026-06-14 21:15:00', '2026-06-14 21:15:00'),
  (400022, '打印装订前最好检查这些细节', '打印装订前最好检查这些细节

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '从真实使用体验出发，分享更省心的处理方法。', 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800', 100030, 90004, 4166, 316, 1, '2026-04-28 21:55:00', '2026-04-28 21:55:00'),
  (400023, '快递生鲜件取送注意事项', '快递生鲜件取送注意事项

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '整理校园生活里的高频场景，帮助同学少走弯路。', 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800', 100034, 90005, 3276, 314, 1, '2026-06-08 21:00:00', '2026-06-08 21:00:00'),
  (400024, '宿舍搬寝物品整理攻略', '宿舍搬寝物品整理攻略

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '适合新生和日常高频使用场景阅读。', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 100032, 90006, 3768, 107, 1, '2026-06-21 17:30:00', '2026-06-21 17:30:00'),
  (400025, '晚间服务安全使用建议', '晚间服务安全使用建议

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '适合新生和日常高频使用场景阅读。', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 100014, 90001, 3811, 301, 1, '2026-05-06 23:45:00', '2026-05-06 23:45:00'),
  (400026, '如何提高需求被接单的速度', '如何提高需求被接单的速度

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '把流程、注意事项和常见问题集中说明。', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 100029, 90002, 2444, 274, 1, '2026-06-27 18:30:00', '2026-06-27 18:30:00'),
  (400027, '校园服务平台使用反馈整理', '校园服务平台使用反馈整理

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '适合新生和日常高频使用场景阅读。', 'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?w=800', 100006, 90003, 2554, 83, 1, '2026-05-12 01:35:00', '2026-05-12 01:35:00'),
  (400028, '学习资料共享的边界和礼貌', '学习资料共享的边界和礼貌

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '整理校园生活里的高频场景，帮助同学少走弯路。', 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800', 100019, 90004, 733, 272, 1, '2026-05-20 04:15:00', '2026-05-20 04:15:00'),
  (400029, '活动报名代办流程说明', '活动报名代办流程说明

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '把流程、注意事项和常见问题集中说明。', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800', 100017, 90005, 1273, 353, 1, '2026-06-11 20:50:00', '2026-06-11 20:50:00'),
  (400030, '校园生活效率提升方法', '校园生活效率提升方法

这篇内容来自校园服务平台的真实使用场景整理，重点说明下单前需要准备的信息、服务过程中需要注意的细节，以及完成后如何确认结果。

建议同学们填写需求时尽量写清楚时间、地点、联系人和特殊要求，这样服务人员可以更快判断是否能接单，也能减少沟通成本。', '从真实使用体验出发，分享更省心的处理方法。', 'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?w=800', 100031, 90006, 4007, 353, 1, '2026-05-01 23:10:00', '2026-05-01 23:10:00');

INSERT INTO `comment` (`id`, `article_id`, `user_id`, `content`, `parent_id`, `like_count`, `status`, `created_at`, `updated_at`) VALUES
  (500001, 400021, 100008, '这个提醒很实用，刚好最近用得到。', NULL, 43, 1, '2026-06-25 15:55:00', '2026-06-25 15:55:00'),
  (500002, 400006, 100066, '地址写清楚之后接单确实快了很多。', NULL, 45, 1, '2026-05-15 01:30:00', '2026-05-15 01:30:00'),
  (500003, 400028, 100057, '希望后面能多一些类似的经验整理。', NULL, 19, 1, '2026-05-28 20:15:00', '2026-05-28 20:15:00'),
  (500004, 400029, 100077, '这个流程比我之前理解的清楚。', NULL, 29, 1, '2026-06-15 02:30:00', '2026-06-15 02:30:00'),
  (500005, 400007, 100027, '评论区也可以补充一些常见问题。', NULL, 22, 1, '2026-05-23 06:10:00', '2026-05-23 06:10:00'),
  (500006, 400006, 100080, '已经收藏，开学季很需要。', NULL, 0, 1, '2026-05-09 23:50:00', '2026-05-09 23:50:00'),
  (500007, 400018, 100043, '服务人员回复及时的话体验会好很多。', NULL, 42, 1, '2026-04-29 02:10:00', '2026-04-29 02:10:00'),
  (500008, 400005, 100017, '同意，联系方式和时间一定要写准确。', NULL, 43, 1, '2026-05-24 18:05:00', '2026-05-24 18:05:00'),
  (500009, 400016, 100020, '对新生很友好，少问很多路。', NULL, 15, 1, '2026-06-10 11:20:00', '2026-06-10 11:20:00'),
  (500010, 400013, 100017, '建议再加一个截图示例会更直观。', NULL, 9, 1, '2026-05-26 11:45:00', '2026-05-26 11:45:00'),
  (500011, 400014, 100058, '校园里这种小服务真的很有必要。', NULL, 9, 1, '2026-07-12 09:25:00', '2026-07-12 09:25:00'),
  (500012, 400017, 100001, '看完之后知道怎么发布需求了。', NULL, 19, 1, '2026-06-11 18:30:00', '2026-06-11 18:30:00'),
  (500013, 400023, 100012, '这个提醒很实用，刚好最近用得到。', NULL, 12, 1, '2026-06-19 17:10:00', '2026-06-19 17:10:00'),
  (500014, 400011, 100051, '地址写清楚之后接单确实快了很多。', NULL, 20, 1, '2026-05-08 02:25:00', '2026-05-08 02:25:00'),
  (500015, 400007, 100015, '补充一句：希望后面能多一些类似的经验整理。', 500005, 19, 1, '2026-05-18 06:10:00', '2026-05-18 06:10:00'),
  (500016, 400013, 100016, '这个流程比我之前理解的清楚。', NULL, 39, 1, '2026-05-21 19:55:00', '2026-05-21 19:55:00'),
  (500017, 400020, 100043, '评论区也可以补充一些常见问题。', NULL, 19, 1, '2026-07-04 09:30:00', '2026-07-04 09:30:00'),
  (500018, 400023, 100004, '已经收藏，开学季很需要。', NULL, 23, 1, '2026-06-11 07:50:00', '2026-06-11 07:50:00'),
  (500019, 400010, 100038, '服务人员回复及时的话体验会好很多。', NULL, 14, 1, '2026-06-22 10:45:00', '2026-06-22 10:45:00'),
  (500020, 400016, 100054, '同意，联系方式和时间一定要写准确。', NULL, 35, 1, '2026-06-18 09:00:00', '2026-06-18 09:00:00'),
  (500021, 400010, 100066, '对新生很友好，少问很多路。', NULL, 37, 1, '2026-06-19 05:25:00', '2026-06-19 05:25:00'),
  (500022, 400005, 100030, '建议再加一个截图示例会更直观。', NULL, 6, 1, '2026-06-03 16:45:00', '2026-06-03 16:45:00'),
  (500023, 400015, 100065, '校园里这种小服务真的很有必要。', NULL, 39, 1, '2026-04-27 09:40:00', '2026-04-27 09:40:00'),
  (500024, 400025, 100025, '看完之后知道怎么发布需求了。', NULL, 45, 1, '2026-05-17 21:55:00', '2026-05-17 21:55:00'),
  (500025, 400019, 100051, '这个提醒很实用，刚好最近用得到。', NULL, 0, 1, '2026-06-18 20:45:00', '2026-06-18 20:45:00'),
  (500026, 400021, 100065, '地址写清楚之后接单确实快了很多。', NULL, 43, 1, '2026-06-16 06:45:00', '2026-06-16 06:45:00'),
  (500027, 400019, 100075, '希望后面能多一些类似的经验整理。', NULL, 13, 1, '2026-06-09 15:45:00', '2026-06-09 15:45:00'),
  (500028, 400007, 100062, '这个流程比我之前理解的清楚。', NULL, 40, 1, '2026-05-25 13:20:00', '2026-05-25 13:20:00'),
  (500029, 400019, 100016, '回复一下：评论区也可以补充一些常见问题。', 500027, 12, 1, '2026-06-19 04:15:00', '2026-06-19 04:15:00'),
  (500030, 400001, 100057, '已经收藏，开学季很需要。', NULL, 31, 1, '2026-04-21 08:45:00', '2026-04-21 08:45:00'),
  (500031, 400017, 100025, '服务人员回复及时的话体验会好很多。', NULL, 33, 1, '2026-06-09 21:30:00', '2026-06-09 21:30:00'),
  (500032, 400027, 100063, '同意，联系方式和时间一定要写准确。', NULL, 15, 1, '2026-05-21 00:15:00', '2026-05-21 00:15:00'),
  (500033, 400018, 100030, '补充一句：对新生很友好，少问很多路。', 500007, 28, 1, '2026-05-04 17:50:00', '2026-05-04 17:50:00'),
  (500034, 400022, 100052, '建议再加一个截图示例会更直观。', NULL, 10, 1, '2026-05-03 06:25:00', '2026-05-03 06:25:00'),
  (500035, 400019, 100051, '我也觉得：校园里这种小服务真的很有必要。', 500027, 25, 1, '2026-06-13 18:05:00', '2026-06-13 18:05:00'),
  (500036, 400030, 100032, '看完之后知道怎么发布需求了。', NULL, 41, 1, '2026-05-05 18:50:00', '2026-05-05 18:50:00'),
  (500037, 400023, 100059, '这个提醒很实用，刚好最近用得到。', NULL, 41, 1, '2026-06-09 12:10:00', '2026-06-09 12:10:00'),
  (500038, 400024, 100054, '地址写清楚之后接单确实快了很多。', NULL, 5, 1, '2026-06-30 14:30:00', '2026-06-30 14:30:00'),
  (500039, 400017, 100003, '希望后面能多一些类似的经验整理。', NULL, 35, 1, '2026-06-13 12:50:00', '2026-06-13 12:50:00'),
  (500040, 400005, 100042, '我也觉得：这个流程比我之前理解的清楚。', 500022, 6, 1, '2026-05-30 19:45:00', '2026-05-30 19:45:00'),
  (500041, 400016, 100016, '评论区也可以补充一些常见问题。', NULL, 40, 1, '2026-06-12 00:00:00', '2026-06-12 00:00:00'),
  (500042, 400008, 100042, '已经收藏，开学季很需要。', NULL, 45, 1, '2026-04-27 08:55:00', '2026-04-27 08:55:00'),
  (500043, 400008, 100060, '服务人员回复及时的话体验会好很多。', NULL, 1, 1, '2026-04-26 06:15:00', '2026-04-26 06:15:00'),
  (500044, 400016, 100053, '同意，联系方式和时间一定要写准确。', NULL, 16, 1, '2026-06-16 14:40:00', '2026-06-16 14:40:00'),
  (500045, 400001, 100001, '对新生很友好，少问很多路。', NULL, 41, 1, '2026-04-25 21:45:00', '2026-04-25 21:45:00'),
  (500046, 400001, 100040, '建议再加一个截图示例会更直观。', NULL, 19, 1, '2026-04-21 18:25:00', '2026-04-21 18:25:00'),
  (500047, 400002, 100033, '校园里这种小服务真的很有必要。', NULL, 21, 1, '2026-04-19 10:35:00', '2026-04-19 10:35:00'),
  (500048, 400009, 100001, '看完之后知道怎么发布需求了。', NULL, 27, 1, '2026-06-30 20:00:00', '2026-06-30 20:00:00'),
  (500049, 400009, 100056, '这个提醒很实用，刚好最近用得到。', NULL, 44, 1, '2026-06-20 18:00:00', '2026-06-20 18:00:00'),
  (500050, 400023, 100062, '地址写清楚之后接单确实快了很多。', NULL, 2, 1, '2026-06-17 01:00:00', '2026-06-17 01:00:00'),
  (500051, 400018, 100003, '希望后面能多一些类似的经验整理。', NULL, 18, 1, '2026-04-28 14:20:00', '2026-04-28 14:20:00'),
  (500052, 400001, 100063, '这个流程比我之前理解的清楚。', NULL, 8, 1, '2026-04-21 23:55:00', '2026-04-21 23:55:00'),
  (500053, 400027, 100075, '评论区也可以补充一些常见问题。', NULL, 25, 1, '2026-05-16 11:25:00', '2026-05-16 11:25:00'),
  (500054, 400001, 100040, '已经收藏，开学季很需要。', NULL, 9, 1, '2026-04-30 20:35:00', '2026-04-30 20:35:00'),
  (500055, 400011, 100064, '服务人员回复及时的话体验会好很多。', NULL, 37, 1, '2026-04-28 18:55:00', '2026-04-28 18:55:00'),
  (500056, 400002, 100038, '我也觉得：同意，联系方式和时间一定要写准确。', 500047, 11, 1, '2026-04-27 21:35:00', '2026-04-27 21:35:00'),
  (500057, 400007, 100030, '补充一句：对新生很友好，少问很多路。', 500005, 20, 1, '2026-05-22 23:20:00', '2026-05-22 23:20:00'),
  (500058, 400004, 100018, '建议再加一个截图示例会更直观。', NULL, 45, 1, '2026-05-01 19:50:00', '2026-05-01 19:50:00'),
  (500059, 400007, 100008, '校园里这种小服务真的很有必要。', NULL, 26, 1, '2026-05-24 08:40:00', '2026-05-24 08:40:00'),
  (500060, 400002, 100046, '看完之后知道怎么发布需求了。', NULL, 1, 1, '2026-04-26 19:05:00', '2026-04-26 19:05:00'),
  (500061, 400019, 100061, '这个提醒很实用，刚好最近用得到。', NULL, 5, 1, '2026-06-07 16:25:00', '2026-06-07 16:25:00'),
  (500062, 400022, 100011, '地址写清楚之后接单确实快了很多。', NULL, 15, 1, '2026-05-10 03:15:00', '2026-05-10 03:15:00'),
  (500063, 400029, 100004, '我也觉得：希望后面能多一些类似的经验整理。', 500004, 42, 1, '2026-06-18 19:50:00', '2026-06-18 19:50:00'),
  (500064, 400010, 100039, '这个流程比我之前理解的清楚。', NULL, 12, 1, '2026-06-23 13:25:00', '2026-06-23 13:25:00'),
  (500065, 400027, 100061, '补充一句：评论区也可以补充一些常见问题。', 500053, 10, 1, '2026-05-16 08:15:00', '2026-05-16 08:15:00'),
  (500066, 400012, 100033, '已经收藏，开学季很需要。', NULL, 12, 1, '2026-06-11 16:25:00', '2026-06-11 16:25:00'),
  (500067, 400021, 100026, '服务人员回复及时的话体验会好很多。', NULL, 10, 1, '2026-06-16 11:15:00', '2026-06-16 11:15:00'),
  (500068, 400025, 100018, '同意，联系方式和时间一定要写准确。', NULL, 1, 1, '2026-05-07 14:15:00', '2026-05-07 14:15:00'),
  (500069, 400025, 100035, '对新生很友好，少问很多路。', NULL, 34, 1, '2026-05-14 10:55:00', '2026-05-14 10:55:00'),
  (500070, 400019, 100020, '建议再加一个截图示例会更直观。', NULL, 35, 1, '2026-06-18 04:45:00', '2026-06-18 04:45:00'),
  (500071, 400017, 100049, '校园里这种小服务真的很有必要。', NULL, 20, 1, '2026-06-08 18:40:00', '2026-06-08 18:40:00'),
  (500072, 400007, 100077, '看完之后知道怎么发布需求了。', NULL, 17, 1, '2026-05-19 17:40:00', '2026-05-19 17:40:00'),
  (500073, 400025, 100053, '这个提醒很实用，刚好最近用得到。', NULL, 1, 1, '2026-05-08 10:45:00', '2026-05-08 10:45:00'),
  (500074, 400020, 100078, '地址写清楚之后接单确实快了很多。', NULL, 39, 1, '2026-07-05 04:30:00', '2026-07-05 04:30:00'),
  (500075, 400006, 100070, '希望后面能多一些类似的经验整理。', NULL, 23, 1, '2026-05-11 05:20:00', '2026-05-11 05:20:00'),
  (500076, 400010, 100020, '我也觉得：这个流程比我之前理解的清楚。', 500064, 41, 1, '2026-06-28 12:55:00', '2026-06-28 12:55:00'),
  (500077, 400003, 100071, '评论区也可以补充一些常见问题。', NULL, 38, 1, '2026-05-20 20:30:00', '2026-05-20 20:30:00'),
  (500078, 400007, 100065, '我也觉得：已经收藏，开学季很需要。', 500072, 2, 1, '2026-05-20 05:20:00', '2026-05-20 05:20:00'),
  (500079, 400007, 100066, '服务人员回复及时的话体验会好很多。', NULL, 29, 1, '2026-05-18 15:50:00', '2026-05-18 15:50:00'),
  (500080, 400008, 100067, '补充一句：同意，联系方式和时间一定要写准确。', 500043, 44, 1, '2026-04-24 00:55:00', '2026-04-24 00:55:00'),
  (500081, 400013, 100003, '对新生很友好，少问很多路。', NULL, 11, 1, '2026-05-27 10:25:00', '2026-05-27 10:25:00'),
  (500082, 400026, 100035, '建议再加一个截图示例会更直观。', NULL, 16, 1, '2026-06-29 16:10:00', '2026-06-29 16:10:00'),
  (500083, 400010, 100045, '补充一句：校园里这种小服务真的很有必要。', 500076, 15, 1, '2026-06-24 03:55:00', '2026-06-24 03:55:00'),
  (500084, 400013, 100042, '看完之后知道怎么发布需求了。', NULL, 41, 1, '2026-05-26 19:45:00', '2026-05-26 19:45:00'),
  (500085, 400002, 100009, '这个提醒很实用，刚好最近用得到。', NULL, 20, 1, '2026-04-21 07:25:00', '2026-04-21 07:25:00'),
  (500086, 400004, 100001, '回复一下：地址写清楚之后接单确实快了很多。', 500058, 14, 1, '2026-04-28 23:00:00', '2026-04-28 23:00:00'),
  (500087, 400010, 100063, '希望后面能多一些类似的经验整理。', NULL, 20, 1, '2026-06-18 22:15:00', '2026-06-18 22:15:00'),
  (500088, 400027, 100041, '这个流程比我之前理解的清楚。', NULL, 12, 1, '2026-05-19 13:45:00', '2026-05-19 13:45:00'),
  (500089, 400021, 100067, '评论区也可以补充一些常见问题。', NULL, 36, 1, '2026-06-17 08:25:00', '2026-06-17 08:25:00'),
  (500090, 400028, 100001, '已经收藏，开学季很需要。', NULL, 26, 1, '2026-05-29 18:45:00', '2026-05-29 18:45:00'),
  (500091, 400011, 100027, '服务人员回复及时的话体验会好很多。', NULL, 22, 1, '2026-05-09 16:35:00', '2026-05-09 16:35:00'),
  (500092, 400026, 100017, '同意，联系方式和时间一定要写准确。', NULL, 18, 1, '2026-07-04 10:30:00', '2026-07-04 10:30:00'),
  (500093, 400028, 100027, '对新生很友好，少问很多路。', NULL, 28, 1, '2026-05-22 12:15:00', '2026-05-22 12:15:00'),
  (500094, 400020, 100027, '建议再加一个截图示例会更直观。', NULL, 23, 1, '2026-07-09 23:00:00', '2026-07-09 23:00:00'),
  (500095, 400026, 100074, '校园里这种小服务真的很有必要。', NULL, 40, 1, '2026-07-06 16:20:00', '2026-07-06 16:20:00'),
  (500096, 400020, 100056, '看完之后知道怎么发布需求了。', NULL, 28, 1, '2026-07-04 16:50:00', '2026-07-04 16:50:00'),
  (500097, 400014, 100020, '这个提醒很实用，刚好最近用得到。', NULL, 35, 1, '2026-07-13 07:50:00', '2026-07-13 07:50:00'),
  (500098, 400015, 100074, '地址写清楚之后接单确实快了很多。', NULL, 45, 1, '2026-05-03 08:10:00', '2026-05-03 08:10:00'),
  (500099, 400022, 100031, '希望后面能多一些类似的经验整理。', NULL, 6, 1, '2026-05-09 06:25:00', '2026-05-09 06:25:00'),
  (500100, 400010, 100034, '这个流程比我之前理解的清楚。', NULL, 29, 1, '2026-06-18 04:45:00', '2026-06-18 04:45:00'),
  (500101, 400028, 100010, '补充一句：评论区也可以补充一些常见问题。', 500003, 35, 1, '2026-05-29 00:05:00', '2026-05-29 00:05:00'),
  (500102, 400002, 100048, '补充一句：已经收藏，开学季很需要。', 500085, 20, 1, '2026-04-24 17:05:00', '2026-04-24 17:05:00'),
  (500103, 400027, 100072, '服务人员回复及时的话体验会好很多。', NULL, 29, 1, '2026-05-20 12:05:00', '2026-05-20 12:05:00'),
  (500104, 400010, 100018, '我也觉得：同意，联系方式和时间一定要写准确。', 500021, 7, 1, '2026-06-18 23:55:00', '2026-06-18 23:55:00'),
  (500105, 400006, 100051, '对新生很友好，少问很多路。', NULL, 32, 1, '2026-05-10 11:30:00', '2026-05-10 11:30:00'),
  (500106, 400020, 100060, '建议再加一个截图示例会更直观。', NULL, 14, 1, '2026-07-03 14:20:00', '2026-07-03 14:20:00'),
  (500107, 400014, 100052, '校园里这种小服务真的很有必要。', NULL, 42, 1, '2026-07-13 09:31:00', '2026-07-13 09:31:00'),
  (500108, 400014, 100027, '看完之后知道怎么发布需求了。', NULL, 27, 1, '2026-07-13 08:16:00', '2026-07-13 08:16:00'),
  (500109, 400017, 100004, '这个提醒很实用，刚好最近用得到。', NULL, 16, 1, '2026-06-14 00:10:00', '2026-06-14 00:10:00'),
  (500110, 400017, 100046, '地址写清楚之后接单确实快了很多。', NULL, 12, 1, '2026-06-15 02:10:00', '2026-06-15 02:10:00'),
  (500111, 400021, 100062, '我也觉得：希望后面能多一些类似的经验整理。', 500067, 42, 1, '2026-06-27 00:55:00', '2026-06-27 00:55:00'),
  (500112, 400009, 100038, '这个流程比我之前理解的清楚。', NULL, 12, 1, '2026-06-26 02:00:00', '2026-06-26 02:00:00'),
  (500113, 400016, 100056, '评论区也可以补充一些常见问题。', NULL, 10, 1, '2026-06-16 21:20:00', '2026-06-16 21:20:00'),
  (500114, 400024, 100024, '已经收藏，开学季很需要。', NULL, 44, 1, '2026-07-03 08:20:00', '2026-07-03 08:20:00'),
  (500115, 400009, 100036, '服务人员回复及时的话体验会好很多。', NULL, 7, 1, '2026-06-24 07:50:00', '2026-06-24 07:50:00'),
  (500116, 400002, 100023, '同意，联系方式和时间一定要写准确。', NULL, 43, 1, '2026-04-20 21:15:00', '2026-04-20 21:15:00'),
  (500117, 400015, 100030, '补充一句：对新生很友好，少问很多路。', 500098, 22, 1, '2026-04-21 02:30:00', '2026-04-21 02:30:00'),
  (500118, 400021, 100008, '建议再加一个截图示例会更直观。', NULL, 34, 1, '2026-06-22 03:05:00', '2026-06-22 03:05:00'),
  (500119, 400024, 100014, '校园里这种小服务真的很有必要。', NULL, 28, 1, '2026-06-24 22:40:00', '2026-06-24 22:40:00'),
  (500120, 400008, 100028, '看完之后知道怎么发布需求了。', NULL, 20, 1, '2026-04-25 14:05:00', '2026-04-25 14:05:00');

SET FOREIGN_KEY_CHECKS = 1;
