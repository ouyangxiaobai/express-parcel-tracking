CREATE TABLE `ylrc_address_center` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `address` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `district` varchar(255) NOT NULL,
  `home_user_type` int(11) NOT NULL,
  `landline` varchar(255) NOT NULL,
  `mobile` varchar(255) NOT NULL,
  `province` varchar(255) NOT NULL,
  `home_user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKfuu8fy8y5294hqwybdlyc53ku` (`home_user_id`),
  CONSTRAINT `FKfuu8fy8y5294hqwybdlyc53ku` FOREIGN KEY (`home_user_id`) REFERENCES `ylrc_home_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_aging_query` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `destination` varchar(80) NOT NULL,
  `eta` int(11) NOT NULL,
  `origin` varchar(80) NOT NULL,
  `price_per_kilogram` double NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_branch_apply_for` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `address` varchar(255) NOT NULL,
  `admin_name` varchar(255) NOT NULL,
  `branch_apply_for_status` int(11) NOT NULL,
  `branch_name` varchar(255) NOT NULL,
  `branch_type` int(11) NOT NULL,
  `id_card` varchar(255) NOT NULL,
  `longitude_and_latitude` varchar(255) NOT NULL,
  `mobile` varchar(255) NOT NULL,
  `office_address` varchar(255) NOT NULL,
  `query_phone` varchar(255) NOT NULL,
  `reject_reason` varchar(255) DEFAULT NULL,
  `home_user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK6iexp4je22j26vd3mjo9w4dkj` (`home_user_id`),
  CONSTRAINT `FK6iexp4je22j26vd3mjo9w4dkj` FOREIGN KEY (`home_user_id`) REFERENCES `ylrc_home_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_buy_off` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `operation` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `buy_off_express_mail_order_id` bigint(20) DEFAULT NULL,
  `buy_off_user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKimioie0138r4plx2aw0hdn7tg` (`buy_off_express_mail_order_id`),
  KEY `FK6dow4uqsx78tn0p6lwujxc1xe` (`buy_off_user_id`),
  CONSTRAINT `FK6dow4uqsx78tn0p6lwujxc1xe` FOREIGN KEY (`buy_off_user_id`) REFERENCES `ylrc_user` (`id`),
  CONSTRAINT `FKimioie0138r4plx2aw0hdn7tg` FOREIGN KEY (`buy_off_express_mail_order_id`) REFERENCES `ylrc_express_mail_order` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_complaint` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `content` varchar(255) DEFAULT NULL,
  `home_user_type` int(11) DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `waybill_number` varchar(255) DEFAULT NULL,
  `home_user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKarrgd24tdl9svemrou8364lkq` (`home_user_id`),
  CONSTRAINT `FKarrgd24tdl9svemrou8364lkq` FOREIGN KEY (`home_user_id`) REFERENCES `ylrc_home_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_database_bak` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `filename` varchar(32) NOT NULL,
  `filepath` varchar(128) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_express_mail_order` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `item_type` varchar(70) NOT NULL,
  `item_weight` double NOT NULL,
  `order_status` int(11) DEFAULT NULL,
  `payment_method` int(11) NOT NULL,
  `pick_up_time` datetime DEFAULT NULL,
  `recipients_address` varchar(70) NOT NULL,
  `recipients_full_address` varchar(30) NOT NULL,
  `recipients_landline_number` varchar(18) DEFAULT NULL,
  `recipients_mobile` varchar(12) DEFAULT NULL,
  `recipients_name` varchar(20) NOT NULL,
  `remark` varchar(266) DEFAULT NULL,
  `send_address` varchar(70) NOT NULL,
  `send_full_address` varchar(30) NOT NULL,
  `sender_email` varchar(80) NOT NULL,
  `sender_landline_number` varchar(18) DEFAULT NULL,
  `sender_mobile` varchar(12) DEFAULT NULL,
  `sender_name` varchar(20) NOT NULL,
  `waybill_number` varchar(30) NOT NULL,
  `home_user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_em409oyw68ahw9brkvfkse4yx` (`waybill_number`),
  KEY `FK6wynqekkig7xakds1shv9r5c0` (`home_user_id`),
  CONSTRAINT `FK6wynqekkig7xakds1shv9r5c0` FOREIGN KEY (`home_user_id`) REFERENCES `ylrc_home_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_home_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `birthday` date DEFAULT NULL,
  `mobile` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `sex` int(11) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `status` int(11) DEFAULT NULL,
  `detailed_address` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_home_user_address` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `address` varchar(255) NOT NULL,
  `detailed_address` varchar(255) NOT NULL,
  `home_user_type` int(11) DEFAULT NULL,
  `is_default` int(11) DEFAULT NULL,
  `mobile` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `home_user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK2k9c48p1y774fqojyp33d2kdf` (`home_user_id`),
  CONSTRAINT `FK2k9c48p1y774fqojyp33d2kdf` FOREIGN KEY (`home_user_id`) REFERENCES `ylrc_home_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_home_user_id_card` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `id_card` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `sex` int(11) NOT NULL,
  `home_user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKddhp7cjgcv4uwquao7tb8n53s` (`home_user_id`),
  CONSTRAINT `FKddhp7cjgcv4uwquao7tb8n53s` FOREIGN KEY (`home_user_id`) REFERENCES `ylrc_home_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `name` varchar(18) NOT NULL,
  `url` varchar(128) DEFAULT NULL,
  `icon` varchar(32) DEFAULT NULL,
  `sort` int(11) NOT NULL,
  `parent_id` bigint(20) DEFAULT NULL,
  `is_bitton` bit(1) NOT NULL,
  `is_show` bit(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKsbtnjocfrq29e8taxdwo21gic` (`parent_id`),
  CONSTRAINT `FKsbtnjocfrq29e8taxdwo21gic` FOREIGN KEY (`parent_id`) REFERENCES `ylrc_menu` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_operater_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `content` varchar(128) NOT NULL,
  `operator` varchar(18) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_process_records` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `operation` int(11) DEFAULT NULL,
  `travel_position` int(11) DEFAULT NULL,
  `express_mail_order_id` bigint(20) DEFAULT NULL,
  `next_branch_id` bigint(20) DEFAULT NULL,
  `received_branch_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK885gaum7lsks1a34hosaovmv4` (`express_mail_order_id`),
  KEY `FKjobl0ywxlkbu727e05v3c2tek` (`next_branch_id`),
  KEY `FKdhcwfp4srflo7jq3p2aegigwf` (`received_branch_id`),
  CONSTRAINT `FK885gaum7lsks1a34hosaovmv4` FOREIGN KEY (`express_mail_order_id`) REFERENCES `ylrc_express_mail_order` (`id`),
  CONSTRAINT `FKdhcwfp4srflo7jq3p2aegigwf` FOREIGN KEY (`received_branch_id`) REFERENCES `ylrc_user` (`id`),
  CONSTRAINT `FKjobl0ywxlkbu727e05v3c2tek` FOREIGN KEY (`next_branch_id`) REFERENCES `ylrc_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_role` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `name` varchar(18) NOT NULL,
  `remark` varchar(128) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `role_type` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_role_authorities` (
  `role_id` bigint(20) NOT NULL,
  `authorities_id` bigint(20) NOT NULL,
  KEY `FKhj7ap1o1cjrl7enr9arf5f2qp` (`authorities_id`),
  KEY `FKg3xdaexmr0x1qx8omhvjtk46d` (`role_id`),
  CONSTRAINT `FKg3xdaexmr0x1qx8omhvjtk46d` FOREIGN KEY (`role_id`) REFERENCES `ylrc_role` (`id`),
  CONSTRAINT `FKhj7ap1o1cjrl7enr9arf5f2qp` FOREIGN KEY (`authorities_id`) REFERENCES `ylrc_menu` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `ylrc_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime NOT NULL,
  `update_time` datetime NOT NULL,
  `head_pic` varchar(128) DEFAULT NULL,
  `mobile` varchar(12) DEFAULT NULL,
  `password` varchar(32) NOT NULL,
  `sex` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `username` varchar(18) NOT NULL,
  `role_id` bigint(20) DEFAULT NULL,
  `user_type` int(11) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `branch_type` int(11) DEFAULT NULL,
  `office_address` varchar(255) DEFAULT NULL,
  `id_card` varchar(255) DEFAULT NULL,
  `longitude_and_latitude` varchar(255) DEFAULT NULL,
  `branch_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_btsosjytrl4hu7fnm1intcpo8` (`username`),
  KEY `FKg09b8o67eu61st68rv6nk8npj` (`role_id`),
  CONSTRAINT `FKg09b8o67eu61st68rv6nk8npj` FOREIGN KEY (`role_id`) REFERENCES `ylrc_role` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8;