USE `csi_employee`;

START TRANSACTION;

UPDATE `article` SET `cover_image` = '/images/articles/01-dorm-checklist.webp' WHERE `id` = 940001;
UPDATE `article` SET `cover_image` = '/images/articles/02-library-guide.webp' WHERE `id` = 940002;
UPDATE `article` SET `cover_image` = '/images/articles/03-secondhand-market.webp' WHERE `id` = 940003;
UPDATE `article` SET `cover_image` = '/images/articles/04-volunteer-activity.webp' WHERE `id` = 940004;
UPDATE `article` SET `cover_image` = '/images/articles/05-final-study.webp' WHERE `id` = 940005;
UPDATE `article` SET `cover_image` = '/images/articles/06-campus-service.webp' WHERE `id` = 940006;
UPDATE `article` SET `cover_image` = '/images/articles/07-dorm-network.webp' WHERE `id` = 940007;
UPDATE `article` SET `cover_image` = '/images/articles/08-canteen-guide.webp' WHERE `id` = 940008;
UPDATE `article` SET `cover_image` = '/images/articles/09-club-recruitment.webp' WHERE `id` = 940009;
UPDATE `article` SET `cover_image` = '/images/articles/10-graduation-secondhand.webp' WHERE `id` = 940010;
UPDATE `article` SET `cover_image` = '/images/articles/11-public-welfare.webp' WHERE `id` = 940011;
UPDATE `article` SET `cover_image` = '/images/articles/12-safe-trade.webp' WHERE `id` = 940012;
UPDATE `article` SET `cover_image` = '/images/articles/13-maintenance-request.webp' WHERE `id` = 940013;
UPDATE `article` SET `cover_image` = '/images/articles/14-library-etiquette.webp' WHERE `id` = 940014;
UPDATE `article` SET `cover_image` = '/images/articles/15-course-materials.webp' WHERE `id` = 940015;
UPDATE `article` SET `cover_image` = '/images/articles/16-service-review.webp' WHERE `id` = 940016;
UPDATE `article` SET `cover_image` = '/images/articles/17-class-checkin.webp' WHERE `id` = 940017;
UPDATE `article` SET `cover_image` = '/images/articles/18-express-pickup.webp' WHERE `id` = 940018;
UPDATE `article` SET `cover_image` = '/images/articles/19-club-application.webp' WHERE `id` = 940019;
UPDATE `article` SET `cover_image` = '/images/articles/20-dorm-common-space.webp' WHERE `id` = 940020;
UPDATE `article` SET `cover_image` = '/images/articles/21-campus-address.webp' WHERE `id` = 940021;
UPDATE `article` SET `cover_image` = '/images/articles/22-parttime-safety.webp' WHERE `id` = 940022;
UPDATE `article` SET `cover_image` = '/images/articles/23-resume-start.webp' WHERE `id` = 940023;
UPDATE `article` SET `cover_image` = '/images/articles/24-volunteer-hours.webp' WHERE `id` = 940024;
UPDATE `article` SET `cover_image` = '/images/articles/25-rainy-campus.webp' WHERE `id` = 940025;
UPDATE `article` SET `cover_image` = '/images/articles/26-stadium-booking.webp' WHERE `id` = 940026;
UPDATE `article` SET `cover_image` = '/images/articles/27-study-help.webp' WHERE `id` = 940027;
UPDATE `article` SET `cover_image` = '/images/articles/28-platform-guide.webp' WHERE `id` = 940028;
UPDATE `article` SET `cover_image` = '/images/articles/29-printing-binding.webp' WHERE `id` = 940029;
UPDATE `article` SET `cover_image` = '/images/articles/30-night-study.webp' WHERE `id` = 940030;

UPDATE `employee` SET `avatar` = '/images/articles/avatar-01.webp' WHERE `id` = 910101;
UPDATE `employee` SET `avatar` = '/images/articles/avatar-02.webp' WHERE `id` = 910102;
UPDATE `employee` SET `avatar` = '/images/articles/avatar-03.webp' WHERE `id` = 910103;
UPDATE `employee` SET `avatar` = '/images/articles/avatar-04.webp' WHERE `id` = 910104;
UPDATE `employee` SET `avatar` = '/images/articles/avatar-05.webp' WHERE `id` = 910105;
UPDATE `employee` SET `avatar` = '/images/articles/avatar-06.webp' WHERE `id` = 910106;
UPDATE `employee` SET `avatar` = '/images/articles/avatar-07.webp' WHERE `id` = 910107;
UPDATE `employee` SET `avatar` = '/images/articles/avatar-08.webp' WHERE `id` = 910108;
UPDATE `employee` SET `avatar` = '/images/articles/avatar-09.webp' WHERE `id` = 910109;
UPDATE `employee` SET `avatar` = '/images/articles/avatar-10.webp' WHERE `id` = 910110;

COMMIT;
