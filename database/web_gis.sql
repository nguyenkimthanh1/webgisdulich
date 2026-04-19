-- CREATE EXTENSION nếu chưa có
CREATE EXTENSION IF NOT EXISTS postgis WITH SCHEMA public;

-- Xóa bảng (nếu muốn chạy nhiều lần để reset)
DROP TABLE IF EXISTS public.admin CASCADE;
DROP TABLE IF EXISTS public.places CASCADE;

-- Tạo sequence nếu chưa tồn tại
CREATE SEQUENCE IF NOT EXISTS public.admin_id_seq;
CREATE SEQUENCE IF NOT EXISTS public.places_id_seq;

-- Tạo bảng admin
CREATE TABLE public.admin (
    id integer NOT NULL DEFAULT nextval('public.admin_id_seq'),
    username text NOT NULL,
    password text NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT admin_username_key UNIQUE (username)
);

ALTER SEQUENCE public.admin_id_seq OWNED BY public.admin.id;

-- Tạo bảng places
CREATE TABLE public.places (
    id integer NOT NULL DEFAULT nextval('public.places_id_seq'),
    name text NOT NULL,
    category text,
    description text,
    latitude double precision,
    longitude double precision,
    geom geometry(Point,4326),
    image_url text,
    location text,
    PRIMARY KEY (id)
);

ALTER SEQUENCE public.places_id_seq OWNED BY public.places.id;


-- ========== CHÈN DỮ LIỆU CHO admin (INSERT thay cho COPY) ==========
INSERT INTO public.admin (id, username, password) VALUES
(2, 'admin1', '123'),
(1, 'admin', '$2b$10$w3f9S7sB2HyC95YyMKR3ieH8.gUYa3qMt0tRyzvZJqvwUqKhqtK7a');

-- Cập nhật sequence admin
SELECT setval('public.admin_id_seq', (SELECT GREATEST(MAX(id),0) FROM public.admin), true);


-- ========== CHÈN DỮ LIỆU CHO places (INSERT, geom bằng ST_GeomFromEWKB(decode(...,'hex')) ) ==========
INSERT INTO public.places (id, name, category, description, latitude, longitude, geom, image_url, location) VALUES
(1, 'Lăng Bác', 'Di tích lịch sử', 'Nơi an nghỉ của Chủ tịch Hồ Chí Minh, một trong những địa điểm lịch sử quan trọng nhất của Việt Nam.', 21.037147624241317, 105.83475252505619, ST_GeomFromEWKB(decode('0101000020E61000004411F7FD40755A40AEA5DB6D72093540','hex')), 'https://lh3.googleusercontent.com/p/AF1QipNk0hiKji1aeJiKGmyWvsQkokDlNbXQyJufTMiV=w408-h307-k-no', 'Hùng Vương, Điện Biên, Ba Đình, Hà Nội, Việt Nam'),
(2, 'Văn Miếu - Quốc Tử Giám', 'Di tích lịch sử', 'Trường đại học đầu tiên của Việt Nam, nơi thờ Khổng Tử và các danh nhân văn hóa.', 21.028317786727442, 105.83607689574877, ST_GeomFromEWKB(decode('0101000020E6100000FA3EC16A51755A40FEF15EB532073540','hex')), 'https://lh3.googleusercontent.com/p/AF1QipO6afkO-K6SXbrj8NFvzKsFJSHWKbj9vCGxRjUc=w408-h272-k-no', '58 P. Quốc Tử Giám, Văn Miếu, Đống Đa, Hà Nội, Việt Nam'),
(3, 'Hoàng Thành Thăng Long', 'Di tích lịch sử', 'Di tích lịch sử và văn hóa, từng là trung tâm chính trị của Việt Nam qua nhiều triều đại.', 21.035473427045062, 105.84063490363468, ST_GeomFromEWKB(decode('0101000020E61000006EF7729F9C755A4051908E6104093540','hex')), 'https://lh3.googleusercontent.com/p/AF1QipOCl26ad64r-kpHcqMJFbRAoy8rt_OdM5hGDkaf=w408-h306-k-no', '19c Hoàng Diệu, Điện Biên, Ba Đình, Hà Nội 100000, Việt Nam'),
(4, 'Di tích Thành Cổ Loa', 'Di tích lịch sử', 'Thành cổ từ thời An Dương Vương, nổi tiếng với truyền thuyết về nỏ thần.', 21.112379228055875, 105.87175231528258, ST_GeomFromEWKB(decode('0101000020E6100000634C55359C775A406BA63110BA1C3540','hex')), 'https://lh3.googleusercontent.com/p/AF1QipMS302NpdH9DhgZz5RD-rCtUeFOTk_JIgx5rzhn=w408-h306-k-no', 'Cổ Loa, Đông Anh, Hà Nội 100000, Việt Nam'),
(6, 'Chùa Hương', 'Tâm linh', 'Quần thể chùa nằm trong khu vực núi non, nổi tiếng với lễ hội chùa Hương hàng năm.', 20.641212724056313, 105.74293132428535, ST_GeomFromEWKB(decode('0101000020E6100000071DBE96A16F5A40EA211ADD419E3440','hex')), 'https://lh3.googleusercontent.com/p/AF1QipP4kKl_aH4wypBtZ44qJxey1EloMQft6lvymmD6=w426-h240-k-no', 'Hương Sơn, Mỹ Đức, Hà Nội, Việt Nam'),
(7, 'Chùa Trấn Quốc', 'Tâm linh', 'Một trong những ngôi chùa cổ nhất Hà Nội, nằm bên hồ Tây.', 21.04817591869687, 105.83665324494721, ST_GeomFromEWKB(decode('0101000020E610000056F0DB1063755A40CCD42478430C3540','hex')), 'https://lh3.googleusercontent.com/p/AF1QipMIIBxE-PjHQbyYM2GOcXtipK3CNQLoUBOINZy5=w408-h306-k-no', 'Đ. Thanh Niên, Yên Phụ, Tây Hồ, Hà Nội, Việt Nam'),
(8, 'Đền Quán Thánh', 'Tâm linh', 'Ngôi đền thờ Huyền Thiên Trấn Vũ, một trong bốn vị thần trấn giữ kinh thành Thăng Long.', 21.043185420664653, 105.83731800123218, ST_GeomFromEWKB(decode('0101000020E61000006B285A5E5E755A40F9646AB7020B3540','hex')), 'https://lh3.googleusercontent.com/p/AF1QipPdJyppfXY0PHzTUM3rrUrgiMX99mcjQrOD_qBm=w408-h298-k-no', 'Đ. Thanh Niên, Quán Thánh, Ba Đình, Hà Nội 118810, Việt Nam'),
(9, 'Bảo tàng Lịch sử Quốc Gia', 'Bảo tàng', 'Nơi lưu giữ và trưng bày các hiện vật lịch sử của Việt Nam từ thời tiền sử đến hiện đại.', 21.024675684934667, 105.85969227137909, ST_GeomFromEWKB(decode('0101000020E61000004BB846BAD5765A40FAF02C4146063540','hex')), 'https://lh3.googleusercontent.com/p/AF1QipMsrB-8rovct9eVi6wjV_Na9qAN82LBhurcZ5ij=w408-h306-k-no', 'Phan Chu Trinh, Hoàn Kiếm, Hà Nội, Việt Nam'),
(11, 'Bảo tàng Hồ Chí Minh', 'Bảo tàng', 'Nơi trưng bày các hiện vật liên quan đến cuộc đời và sự nghiệp của Chủ tịch Hồ Chí Minh.', 21.035726260485262, 105.83341175705438, ST_GeomFromEWKB(decode('0101000020E61000002068603F1F755A409E3358271D093540','hex')), 'https://lh3.googleusercontent.com/p/AF1QipPrx2pphMs3QOm_f5fsbctacTazvOl-X7pzxBim=w408-h306-k-no', '19 P. Ngọc Hà, Đội Cấn, Ba Đình, Hà Nội 100000, Việt Nam'),
(12, 'Bảo tàng Văn học Việt Nam', 'Bảo tàng', 'Nơi lưu giữ và trưng bày các hiện vật liên quan đến văn học Việt Nam.', 21.071132675336763, 105.82505832082643, ST_GeomFromEWKB(decode('0101000020E61000001C89867B9B745A40319413ED2A123540','hex')), 'https://lh3.googleusercontent.com/p/AF1QipM-LINFuz25byzZ0_Tpdhwl_tjxnzcf1Fb5OtUF=w408-h307-k-no', '275 Đ. Âu Cơ, Quảng An, Tây Hồ, Hà Nội, Việt Nam'),
(13, 'Vườn thú Hà Nội', 'Giải trí', 'Là nơi nuôi dưỡng và trưng bày nhiều loài động vật, là điểm đến hấp dẫn cho gia đình và trẻ em.', 21.030730393207755, 105.8063277147253, ST_GeomFromEWKB(decode('0101000020E61000007465AB2663735A40DBBD816ED4073540','hex')), 'https://lh3.googleusercontent.com/p/AF1QipMFIL7dKXfnid8WWN3mF7rL4dluJkzdTq-xa7lB=w426-h240-k-no', 'Đ. Bưởi, Thủ Lệ, Ba Đình, Hà Nội 100000, Việt Nam'),
(14, 'Công viên nước Hồ Tây', 'Giải trí', 'Khu vui chơi giải trí với nhiều trò chơi dưới nước hấp dẫn.', 21.073156534344484, 105.8172785943938, ST_GeomFromEWKB(decode('0101000020E6100000E47A25DA1F735A40ED8F4138B0123540','hex')), 'https://lh3.googleusercontent.com/p/AF1QipMb5QP6pOATwV7MkSnT10SpCGX6zWzWKAfwRYor=w426-h240-k-no', '614 Đ. Lạc Long Quân, Nhật Tân, Tây Hồ, Hà Nội 100000, Việt Nam'),
(15, 'VinKe & Thủy Cung Vincom Times City', 'Giải trí', 'Khu vui chơi giải trí và thủy cung hiện đại, nơi bạn có thể khám phá thế giới dưới nước.', 20.9965413100439, 105.86844447664622, ST_GeomFromEWKB(decode('0101000020E61000002D9F403363775A401B800D8810FF3440','hex')), 'https://lh3.googleusercontent.com/p/AF1QipMXoLMjY7Fjk8y_YAx-BAxesKg8_L1HAKFRy-qR=w408-h306-k-no', '458 P. Minh Khai, Thanh Lương, Hai Bà Trưng, Hà Nội 100000, Việt Nam'),
(16, 'Bảo Tàng Dân Tộc Học Việt Nam', 'Bảo tàng', 'Trưng bày các hiện vật và văn hóa của các dân tộc Việt Nam.', 21.041177750062968, 105.79854908403524, NULL, 'https://lh3.googleusercontent.com/p/AF1QipOKrjWVpgifTumoXUSydsAStkV9u0dvuAOV2npd=w426-h240-k-no', 'Quan Hoa, Cầu Giấy, Hà Nội, Việt Nam');

-- Cập nhật sequence places
SELECT setval('public.places_id_seq', (SELECT GREATEST(MAX(id),0) FROM public.places), true);