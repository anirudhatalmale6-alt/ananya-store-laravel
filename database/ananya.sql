-- Ananya E-Commerce — MySQL database dump
-- Generated for import into MySQL 5.7+/8.0 (utf8mb4).
-- Accounts: admin@ananya.com / admin123  ·  customer@ananya.com / customer123

SET NAMES utf8mb4;
SET time_zone = '+00:00';
SET FOREIGN_KEY_CHECKS = 0;
SET sql_mode = 'NO_AUTO_VALUE_ON_ZERO';

DROP TABLE IF EXISTS `users`;
DROP TABLE IF EXISTS `sessions`;
DROP TABLE IF EXISTS `products`;
DROP TABLE IF EXISTS `product_images`;
DROP TABLE IF EXISTS `password_reset_tokens`;
DROP TABLE IF EXISTS `orders`;
DROP TABLE IF EXISTS `order_items`;
DROP TABLE IF EXISTS `migrations`;
DROP TABLE IF EXISTS `jobs`;
DROP TABLE IF EXISTS `job_batches`;
DROP TABLE IF EXISTS `failed_jobs`;
DROP TABLE IF EXISTS `categories`;
DROP TABLE IF EXISTS `carts`;
DROP TABLE IF EXISTS `cart_items`;
DROP TABLE IF EXISTS `cache_locks`;
DROP TABLE IF EXISTS `cache`;

-- ----- Table `cache` -----
CREATE TABLE `cache` (`key` varchar(255) not null, `value` text not null, `expiration` int not null, primary key (`key`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE INDEX `cache_expiration_index` on `cache` (`expiration`);

-- ----- Table `cache_locks` -----
CREATE TABLE `cache_locks` (`key` varchar(255) not null, `owner` varchar(255) not null, `expiration` int not null, primary key (`key`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE INDEX `cache_locks_expiration_index` on `cache_locks` (`expiration`);

-- ----- Table `cart_items` -----
CREATE TABLE `cart_items` (`id` bigint unsigned not null auto_increment primary key, `cart_id` bigint unsigned not null, `product_id` bigint unsigned not null, `quantity` int not null default '1', `created_at` datetime, `updated_at` datetime, foreign key(`cart_id`) references `carts`(`id`) on delete cascade, foreign key(`product_id`) references `products`(`id`) on delete cascade) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----- Table `carts` -----
CREATE TABLE `carts` (`id` bigint unsigned not null auto_increment primary key, `user_id` bigint unsigned, `session_id` varchar(255), `created_at` datetime, `updated_at` datetime, foreign key(`user_id`) references `users`(`id`) on delete cascade) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----- Table `categories` -----
CREATE TABLE `categories` (`id` bigint unsigned not null auto_increment primary key, `name` varchar(255) not null, `slug` varchar(255) not null, `description` text, `image` varchar(255), `is_active` tinyint(1) not null default '1', `sort_order` int not null default '0', `created_at` datetime, `updated_at` datetime) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE UNIQUE INDEX `categories_slug_unique` on `categories` (`slug`);

-- ----- Table `failed_jobs` -----
CREATE TABLE `failed_jobs` (`id` bigint unsigned not null auto_increment primary key, `uuid` varchar(255) not null, `connection` varchar(255) not null, `queue` varchar(255) not null, `payload` text not null, `exception` text not null, `failed_at` datetime not null default CURRENT_TIMESTAMP) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE INDEX `failed_jobs_connection_queue_failed_at_index` on `failed_jobs` (`connection`, `queue`, `failed_at`);
CREATE UNIQUE INDEX `failed_jobs_uuid_unique` on `failed_jobs` (`uuid`);

-- ----- Table `job_batches` -----
CREATE TABLE `job_batches` (`id` varchar(255) not null, `name` varchar(255) not null, `total_jobs` int not null, `pending_jobs` int not null, `failed_jobs` int not null, `failed_job_ids` text not null, `options` text, `cancelled_at` int, `created_at` int not null, `finished_at` int, primary key (`id`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----- Table `jobs` -----
CREATE TABLE `jobs` (`id` bigint unsigned not null auto_increment primary key, `queue` varchar(255) not null, `payload` text not null, `attempts` int not null, `reserved_at` int, `available_at` int not null, `created_at` int not null) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE INDEX `jobs_queue_index` on `jobs` (`queue`);

-- ----- Table `migrations` -----
CREATE TABLE `migrations` (`id` bigint unsigned not null auto_increment primary key, `migration` varchar(255) not null, `batch` int not null) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----- Table `order_items` -----
CREATE TABLE `order_items` (`id` bigint unsigned not null auto_increment primary key, `order_id` bigint unsigned not null, `product_id` bigint unsigned not null, `product_name` varchar(255) not null, `quantity` int not null, `price` decimal(12,2) not null, `total` decimal(12,2) not null, `created_at` datetime, `updated_at` datetime, foreign key(`order_id`) references `orders`(`id`) on delete cascade, foreign key(`product_id`) references `products`(`id`) on delete cascade) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----- Table `orders` -----
CREATE TABLE `orders` (`id` bigint unsigned not null auto_increment primary key, `order_number` varchar(255) not null, `user_id` bigint unsigned not null, `status` varchar(255) not null default 'pending', `subtotal` decimal(12,2) not null, `tax` decimal(12,2) not null default '0', `shipping_cost` decimal(12,2) not null default '0', `total` decimal(12,2) not null, `shipping_name` varchar(255) not null, `shipping_email` varchar(255) not null, `shipping_phone` varchar(255), `shipping_address` text not null, `shipping_city` varchar(255) not null, `shipping_state` varchar(255), `shipping_zip` varchar(255) not null, `shipping_country` varchar(255) not null, `payment_method` varchar(255), `payment_status` varchar(255) not null default 'pending', `notes` text, `created_at` datetime, `updated_at` datetime, foreign key(`user_id`) references `users`(`id`) on delete cascade) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE UNIQUE INDEX `orders_order_number_unique` on `orders` (`order_number`);

-- ----- Table `password_reset_tokens` -----
CREATE TABLE `password_reset_tokens` (`email` varchar(255) not null, `token` varchar(255) not null, `created_at` datetime, primary key (`email`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----- Table `product_images` -----
CREATE TABLE `product_images` (`id` bigint unsigned not null auto_increment primary key, `product_id` bigint unsigned not null, `image_path` varchar(255) not null, `sort_order` int not null default '0', `created_at` datetime, `updated_at` datetime, foreign key(`product_id`) references `products`(`id`) on delete cascade) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----- Table `products` -----
CREATE TABLE `products` (`id` bigint unsigned not null auto_increment primary key, `category_id` bigint unsigned not null, `name` varchar(255) not null, `slug` varchar(255) not null, `description` text, `short_description` text, `price` decimal(12,2) not null, `sale_price` decimal(12,2), `stock` int not null default '0', `sku` varchar(255), `thumbnail` varchar(255), `weight` decimal(12,2), `is_active` tinyint(1) not null default '1', `is_featured` tinyint(1) not null default '0', `created_at` datetime, `updated_at` datetime, foreign key(`category_id`) references `categories`(`id`) on delete cascade) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE UNIQUE INDEX `products_slug_unique` on `products` (`slug`);
CREATE UNIQUE INDEX `products_sku_unique` on `products` (`sku`);

-- ----- Table `sessions` -----
CREATE TABLE `sessions` (`id` varchar(255) not null, `user_id` bigint unsigned, `ip_address` varchar(255), `user_agent` text, `payload` text not null, `last_activity` int not null, primary key (`id`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE INDEX `sessions_user_id_index` on `sessions` (`user_id`);
CREATE INDEX `sessions_last_activity_index` on `sessions` (`last_activity`);

-- ----- Table `users` -----
CREATE TABLE `users` (`id` bigint unsigned not null auto_increment primary key, `name` varchar(255) not null, `email` varchar(255) not null, `email_verified_at` datetime, `password` varchar(255) not null, `remember_token` varchar(255), `created_at` datetime, `updated_at` datetime, `role` varchar(255) not null default 'customer', `phone` varchar(255), `address` text, `city` varchar(255), `state` varchar(255), `zip` varchar(255), `country` varchar(255)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE UNIQUE INDEX `users_email_unique` on `users` (`email`);

-- ============ DATA ============
-- data for `categories` (6 rows)
INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES (1, 'Kitchen Appliances', 'kitchen-appliances', 'Mixers, grinders & modern kitchen machines', NULL, 1, 0, '2026-07-10 10:02:01', '2026-07-10 10:02:01');
INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES (2, 'Brass Statues', 'brass-statues', 'Handcrafted brass idols & figurines', NULL, 1, 0, '2026-07-10 10:02:01', '2026-07-10 10:02:01');
INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES (3, 'Temple Items', 'temple-items', 'Diyas, lamps & pooja essentials', NULL, 1, 0, '2026-07-10 10:02:01', '2026-07-10 10:02:01');
INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES (4, 'Hotel Kitchen', 'hotel-kitchen', 'Commercial-grade kitchen equipment', NULL, 1, 0, '2026-07-10 10:02:01', '2026-07-10 10:02:01');
INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES (5, 'Sowbhagya Brand', 'sowbhagya-brand', 'Genuine Sowbhagya appliances', NULL, 1, 0, '2026-07-10 10:02:01', '2026-07-10 10:02:01');
INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES (6, 'Cookware & Utensils', 'cookware-utensils', 'Everyday cookware & serving ware', NULL, 1, 0, '2026-07-10 10:02:01', '2026-07-10 10:02:01');

-- data for `migrations` (11 rows)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (1, '0001_01_01_000000_create_users_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (2, '0001_01_01_000001_create_cache_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (3, '0001_01_01_000002_create_jobs_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (4, '2026_06_23_040309_create_categories_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (5, '2026_06_23_040309_create_products_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (6, '2026_06_23_040310_add_role_to_users_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (7, '2026_06_23_040310_create_cart_items_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (8, '2026_06_23_040310_create_carts_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (9, '2026_06_23_040310_create_order_items_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (10, '2026_06_23_040310_create_orders_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (11, '2026_06_23_040310_create_product_images_table', 1);

-- data for `order_items` (2 rows)
INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `quantity`, `price`, `total`, `created_at`, `updated_at`) VALUES (1, 1, 1, 'Sowbhagya Table Top Wet Grinder 2L', 1, 6990, 6990, '2026-07-10 10:02:36', '2026-07-10 10:02:36');
INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `quantity`, `price`, `total`, `created_at`, `updated_at`) VALUES (2, 1, 6, 'Traditional Brass Deepam / Diya (Set of 2)', 2, 999, 1998, '2026-07-10 10:02:36', '2026-07-10 10:02:36');

-- data for `orders` (1 rows)
INSERT INTO `orders` (`id`, `order_number`, `user_id`, `status`, `subtotal`, `tax`, `shipping_cost`, `total`, `shipping_name`, `shipping_email`, `shipping_phone`, `shipping_address`, `shipping_city`, `shipping_state`, `shipping_zip`, `shipping_country`, `payment_method`, `payment_status`, `notes`, `created_at`, `updated_at`) VALUES (1, 'ANZ-1043', 2, 'pending', 8988, 0, 0, 8988, 'Priya Sharma', 'customer@ananya.com', '+91 98765 43210', '12, Anna Nagar', 'Chennai', 'Tamil Nadu', '600040', 'India', 'cod', 'unpaid', NULL, '2026-07-10 10:02:36', '2026-07-10 10:02:36');

-- data for `products` (18 rows)
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (1, 1, 'Sowbhagya Table Top Wet Grinder 2L', 'sowbhagya-table-top-wet-grinder-2l', 'Powerful 150W table-top wet grinder with conical stones for perfectly smooth batter. Ideal for idli & dosa lovers.', 'Powerful 150W table-top wet grinder with conical stones for perfectly smooth bat...', 8990, 6990, 24, 'C2OWBNXM', NULL, NULL, 1, 1, '2026-07-10 10:02:01', '2026-07-10 10:02:01');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (2, 1, 'Sowbhagya Mixer Grinder 750W (3 Jars)', 'sowbhagya-mixer-grinder-750w-3-jars', '750W copper motor mixer grinder with three stainless-steel jars. Handles wet, dry and chutney grinding with ease.', '750W copper motor mixer grinder with three stainless-steel jars. Handles wet, dr...', 5490, 4290, 40, 'BTKAR6CM', NULL, NULL, 1, 1, '2026-07-10 10:02:01', '2026-07-10 10:02:01');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (3, 2, 'Brass Standing Ganesha Idol 9"', 'brass-standing-ganesha-idol-9', 'Hand-finished antique brass Ganesha idol, 9 inches tall. A serene centerpiece for your home mandir or living room.', 'Hand-finished antique brass Ganesha idol, 9 inches tall. A serene centerpiece fo...', 3499, NULL, 15, 'WJZW3HEM', NULL, NULL, 1, 1, '2026-07-10 10:02:01', '2026-07-10 10:02:01');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (4, 2, 'Brass Nataraja Statue 12"', 'brass-nataraja-statue-12', 'Intricately detailed brass Nataraja depicting Lord Shiva\'s cosmic dance. Museum-grade casting and hand polish.', 'Intricately detailed brass Nataraja depicting Lord Shiva\'s cosmic dance. Museum-...', 6799, 5999, 8, 'LEXCXFSV', NULL, NULL, 1, 0, '2026-07-10 10:02:01', '2026-07-10 10:02:01');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (5, 2, 'Brass Lakshmi-Ganesha Pair', 'brass-lakshmi-ganesha-pair', 'Auspicious pair of Lakshmi & Ganesha in solid brass, perfect for Diwali gifting and daily worship.', 'Auspicious pair of Lakshmi & Ganesha in solid brass, perfect for Diwali gifting...', 4299, NULL, 20, 'RYTRSCTT', NULL, NULL, 1, 0, '2026-07-10 10:02:01', '2026-07-10 10:02:01');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (6, 3, 'Traditional Brass Deepam / Diya (Set of 2)', 'traditional-brass-deepam-diya-set-of-2', 'Classic South-Indian brass oil lamps. Beautifully turned stems with a warm, lasting shine.', 'Classic South-Indian brass oil lamps. Beautifully turned stems with a warm, last...', 1299, 999, 60, 'UPIKWHC9', NULL, NULL, 1, 1, '2026-07-10 10:02:01', '2026-07-10 10:02:01');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (7, 3, 'Kuthu Vilakku Brass Temple Lamp 15"', 'kuthu-vilakku-brass-temple-lamp-15', 'Tall standing temple lamp (kuthu vilakku) in heavy brass, 15 inches. Radiates divine ambience during pooja.', 'Tall standing temple lamp (kuthu vilakku) in heavy brass, 15 inches. Radiates di...', 4999, 3999, 12, 'RVNEXBG0', NULL, NULL, 1, 1, '2026-07-10 10:02:01', '2026-07-10 10:02:01');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (8, 3, 'Brass Pooja Thali Set (7 Pieces)', 'brass-pooja-thali-set-7-pieces', 'Complete brass pooja thali with kumkum holder, bell, diya, spoon and accessories for daily rituals.', 'Complete brass pooja thali with kumkum holder, bell, diya, spoon and accessories...', 2199, NULL, 33, 'C8EFAII9', NULL, NULL, 1, 0, '2026-07-10 10:02:02', '2026-07-10 10:02:02');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (9, 4, 'Commercial Idli Steamer 48 Plates', 'commercial-idli-steamer-48-plates', 'Stainless-steel commercial idli steamer, 48-plate capacity. Built for busy hotel & tiffin kitchens.', 'Stainless-steel commercial idli steamer, 48-plate capacity. Built for busy hotel...', 12999, 10999, 6, 'DBGAMHRL', NULL, NULL, 1, 0, '2026-07-10 10:02:02', '2026-07-10 10:02:02');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (10, 4, 'Heavy-Duty 3-Burner Gas Range', 'heavy-duty-3-burner-gas-range', 'Robust three-burner commercial gas range with high-thermal-efficiency burners and a stainless frame.', 'Robust three-burner commercial gas range with high-thermal-efficiency burners an...', 24999, 21999, 4, 'INHJF988', NULL, NULL, 1, 1, '2026-07-10 10:02:02', '2026-07-10 10:02:02');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (11, 4, 'Sowbhagya Tilting Wet Grinder 10L', 'sowbhagya-tilting-wet-grinder-10l', 'Commercial 10-litre tilting wet grinder for restaurants and catering. Effortless batter in bulk.', 'Commercial 10-litre tilting wet grinder for restaurants and catering. Effortless...', 18490, 15990, 5, 'G8K0HXGE', NULL, NULL, 1, 0, '2026-07-10 10:02:02', '2026-07-10 10:02:02');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (12, 5, 'Sowbhagya Instant Rice Cooker 1.8L', 'sowbhagya-instant-rice-cooker-18l', 'Reliable 1.8L automatic rice cooker with keep-warm mode and durable non-stick bowl.', 'Reliable 1.8L automatic rice cooker with keep-warm mode and durable non-stick bo...', 2799, 2199, 50, 'ARV5WFOW', NULL, NULL, 1, 1, '2026-07-10 10:02:02', '2026-07-10 10:02:02');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (13, 5, 'Sowbhagya Induction Cooktop 2000W', 'sowbhagya-induction-cooktop-2000w', 'Energy-efficient 2000W induction cooktop with preset Indian menus and push-button controls.', 'Energy-efficient 2000W induction cooktop with preset Indian menus and push-butto...', 3299, 2599, 28, 'VYVNNKRW', NULL, NULL, 1, 0, '2026-07-10 10:02:02', '2026-07-10 10:02:02');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (14, 5, 'Sowbhagya Juicer Mixer Grinder', 'sowbhagya-juicer-mixer-grinder', 'Versatile juicer + mixer grinder combo with a powerful motor and multiple jars for every prep task.', 'Versatile juicer + mixer grinder combo with a powerful motor and multiple jars f...', 6290, NULL, 18, 'NSFK9J6G', NULL, NULL, 1, 0, '2026-07-10 10:02:02', '2026-07-10 10:02:02');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (15, 6, 'Stainless Steel Cookware Set (5 Pcs)', 'stainless-steel-cookware-set-5-pcs', 'Tri-ply stainless cookware set — kadai, sauce pans and lids with cool-touch handles.', 'Tri-ply stainless cookware set — kadai, sauce pans and lids with cool-touch hand...', 3999, 3199, 22, 'MIOKMG4B', NULL, NULL, 1, 1, '2026-07-10 10:02:02', '2026-07-10 10:02:02');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (16, 6, 'Brass Serving Bowl / Handi (Medium)', 'brass-serving-bowl-handi-medium', 'Traditional brass serving handi with tin lining, ideal for authentic serving and gifting.', 'Traditional brass serving handi with tin lining, ideal for authentic serving and...', 1599, NULL, 30, 'UGFWLYAP', NULL, NULL, 1, 0, '2026-07-10 10:02:02', '2026-07-10 10:02:02');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (17, 6, 'Non-Stick Dosa Tawa 30cm', 'non-stick-dosa-tawa-30cm', 'Wide 30cm non-stick dosa tawa with even heat distribution for crisp, restaurant-style dosas.', 'Wide 30cm non-stick dosa tawa with even heat distribution for crisp, restaurant-...', 1199, 899, 45, 'JUMGSYXB', NULL, NULL, 1, 0, '2026-07-10 10:02:02', '2026-07-10 10:02:02');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `stock`, `sku`, `thumbnail`, `weight`, `is_active`, `is_featured`, `created_at`, `updated_at`) VALUES (18, 3, 'Brass Wall-Hanging Bell (Ghanti)', 'brass-wall-hanging-bell-ghanti', 'Melodious solid-brass temple bell with ornate detailing for your pooja room entrance.', 'Melodious solid-brass temple bell with ornate detailing for your pooja room entr...', 899, NULL, 38, 'HXD2PKFV', NULL, NULL, 1, 0, '2026-07-10 10:02:02', '2026-07-10 10:02:02');

-- data for `users` (2 rows)
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `phone`, `address`, `city`, `state`, `zip`, `country`) VALUES (1, 'Store Admin', 'admin@ananya.com', NULL, '$2y$12$1jsMW0OuC0zybYi/61wotuWLK3Y9dJkYn7Dpw25ePCw6J.cJ3JhVW', NULL, '2026-07-10 10:02:01', '2026-07-10 10:02:01', 'admin', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `phone`, `address`, `city`, `state`, `zip`, `country`) VALUES (2, 'Priya Sharma', 'customer@ananya.com', NULL, '$2y$12$hgmxFeWhHfdxPvOauJnZhOECfxMHjS0aPuAf07wtzbLi7wQj9wz2i', NULL, '2026-07-10 10:02:01', '2026-07-10 10:02:01', 'customer', '+91 98765 43210', '12, Anna Nagar', 'Chennai', 'Tamil Nadu', '600040', 'India');

SET FOREIGN_KEY_CHECKS = 1;
