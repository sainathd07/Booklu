DELETE FROM public.books;
DELETE FROM public.authors;
DELETE FROM public.publishers;

INSERT INTO public.authors (id, name) VALUES ('913ed357-c8bf-45df-abdf-f247180bff51', 'Mokkapati Narasimha Sastry');
INSERT INTO public.authors (id, name) VALUES ('65ecaab4-9940-413f-83e3-f20b37afbb5c', 'Chalam');
INSERT INTO public.authors (id, name) VALUES ('f1082bce-7b0c-4092-b3f9-e920556f9351', 'Sri Sri');
INSERT INTO public.authors (id, name) VALUES ('aad00042-bb07-42e3-98cd-22570bbcf947', 'Viswanatha Satyanarayana');
INSERT INTO public.authors (id, name) VALUES ('9cf2fdf9-c832-417e-af04-e2cdf476333f', 'Buchi Babu');
INSERT INTO public.authors (id, name) VALUES ('0b05a0e8-3078-44a8-a13d-ca3a999b24cb', 'Sriramana');
INSERT INTO public.authors (id, name) VALUES ('f54888cc-d8d8-4f87-a612-9eccada74881', 'Satyam Sankaramanchi');
INSERT INTO public.authors (id, name) VALUES ('812db166-8f50-4cff-b416-d330e45ea7f4', 'Gurajada Apparao');
INSERT INTO public.authors (id, name) VALUES ('dd7d90c5-5d71-40a6-bade-4a974d436066', 'Adivi Bapiraju');
INSERT INTO public.authors (id, name) VALUES ('02e05c6e-6e1c-4104-9330-2fb637e7fb93', 'Atukuri Molla');
INSERT INTO public.authors (id, name) VALUES ('93a8b91e-3d6b-42ff-93f2-2214e71362c2', 'Gopichand');

INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('26d29242-9f23-48cf-a15b-bd30f5ba6cbe', 'Barrister Parvateesam', 'A classic humorous Telugu novel about the adventures of a naive village youth who travels to England to become a barrister.', '913ed357-c8bf-45df-abdf-f247180bff51', NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('2eceb8ed-829a-481c-a465-f178cb46e5eb', 'Maidhanam', 'A revolutionary novel by Chalam that questioned traditional societal norms and championed women''s liberation and freedom.', '65ecaab4-9940-413f-83e3-f20b37afbb5c', NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('4ff7c554-9c43-42bf-8c42-d4763f8f8b02', 'Maha Prasthanam', 'Maha Prasthanam is an anthology of poems by Telugu poet Sri Sri. It is widely considered an epic of modern Telugu poetry and a masterpiece of the progressive movement.', 'f1082bce-7b0c-4092-b3f9-e920556f9351', NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('006d4fab-f137-4ead-bf88-38ae5e00cf80', 'Veyi Padagalu', 'An epic Telugu novel by Viswanatha Satyanarayana. It is a critical evaluation of the changing society in India, particularly the decline of traditional values.', 'aad00042-bb07-42e3-98cd-22570bbcf947', NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('1f1746a5-3e3c-4fb1-8071-56c723973ff6', 'Keerthi Kireetalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('da372f8a-a828-4b28-bc84-8edfd42f3182', 'Jeevana Tarangalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('96518bd7-d5d0-4e84-be2a-267fc21551f2', 'Chivaraku Migiledi', 'A psychological novel exploring the inner conflicts and philosophical questions of the protagonist.', '9cf2fdf9-c832-417e-af04-e2cdf476333f', NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f0516620-df1e-4660-978b-f87ee5ecdf91', 'Midhunam', 'A heartwarming story about an elderly couple living a self-sufficient and joyful life in their village, celebrating their companionship.', '0b05a0e8-3078-44a8-a13d-ca3a999b24cb', NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('b9655e50-4a3e-4ea1-bb2b-35ea7a346e25', 'Amaravati Kathalu', 'A collection of 100 short stories set in the village of Amaravati, capturing the essence of human emotions and rural life.', 'f54888cc-d8d8-4f87-a612-9eccada74881', NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('48e42963-7d18-4ff6-a3f9-57a60565f8b5', 'Kanyasulkam', 'A famous Telugu play written by Gurajada Apparao. It deals with the social evil of child marriage (Kanyasulkam) prevalent in the society at the time.', '812db166-8f50-4cff-b416-d330e45ea7f4', NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('509f358b-5b1f-4142-a510-f615ac9bc7cf', 'Gona Gannareddy', 'A historical novel based on the life of Gona Ganna Reddy, a rebel chieftain during the Kakatiya dynasty.', 'dd7d90c5-5d71-40a6-bade-4a974d436066', NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('93e12afb-c3b8-4592-aa71-dd8f42b0b59d', 'Narayanarao', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('303f774d-3d36-46c5-8d7d-5f55fc83155a', 'Tuphaan', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('4ad44a75-00d4-4ba5-b7cb-e546d6a17f8d', 'Amsumati', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('16bc25b7-3c2a-4a8c-94de-8f8fc3a0908f', 'Sampengalu Sannajajulu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('321a08d2-8f4a-4dcb-a204-6ebb19bc7a67', 'Molla Ramayanam', 'A prominent Telugu retelling of the epic Ramayana written by the poetess Molla.', '02e05c6e-6e1c-4104-9330-2fb637e7fb93', NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('b1002fcd-b7c7-4a59-8034-40fa7bee2318', 'Bhagavata Purana (Telugu)', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('11dc8d77-3ae9-49f5-a00a-716cfc63a9a3', 'Gayopakhyanam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('8bb47627-f14e-46c7-8825-f717360a4db5', 'Prahasanamulu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('75a70906-38cf-44b5-b923-0ac68bea903f', 'Timiramtho Samaram', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('e8c673a4-356d-44fe-82a1-2235634268df', 'Viswambhara', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('1bb342d6-c05a-417c-a9e2-8f04b4c4ac04', 'Gudiselu Kalipotunnayi', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('85d15a74-5a09-46d9-8105-a039e7a0fbc2', 'Chitraangi', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('c8ae6e6e-3a03-4ecc-bfa2-865ca7ed2bd8', 'Savitri', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('8f48629f-3650-47b9-8f34-7e40a20203c4', 'Janaki', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('b575d4af-460c-41de-8fb2-f8fa373e41d1', 'Ameena', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('41a91958-8ea4-40e0-a0fc-0ccc3fc20f13', 'Brahmaneekam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('44196127-6950-4e63-b823-027c36873ea9', 'Musings', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('26b014d1-6788-44b9-a43e-497f867d65a4', 'Penumarti Viswanatha Sastry Stories', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('57957874-0294-435b-a54e-3c7ea39c0e2a', 'Poga Choorina Aakasam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('1df900c6-7fba-4cb1-96fa-bac6ed98576c', 'Sampoorna Sarat Sahityam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('24e7bfab-6007-484e-8fcb-7fb43a6253d0', 'Aalokanam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('32ae18ff-359a-43c8-b533-304f35cb51f6', 'Aayudham Pattani Yodhudu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('42011ced-4894-4feb-ab0b-7563124d0c43', 'Agnipadham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('54b34f8e-a5b2-47ee-aedc-772e8be44018', 'Amaravathi Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('d43111e8-fe8a-4337-a439-a9859641e4a9', 'Malladi Ramakrishna Sastry Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('e66650f6-c558-4fb6-89f3-8218686e6ad1', 'Palagummi Padmaraju Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('d10d1185-2f50-4fd5-92ad-8d0465804c79', 'Chaganti Somayaji Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('874c7aeb-69a0-4d0d-90c7-fa0efd7552b6', 'Karunakumar Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('e622a6b2-e4c6-4e2a-9a9d-fef435151572', 'Maa Gokhale Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('2326a525-87c1-43eb-aa87-0bfb066daa3e', 'Kalipatnam Rama Rao Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('5a9217c0-6b7f-44a9-b1f3-8ca03db351a5', 'Thripura Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f470177b-0090-46e4-ae9d-6881e3858ce4', 'Allam Rajayya Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('4ab5a2ea-1ff3-4c68-96c5-8748f248d099', 'Sipayi Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('55a68285-f582-457b-92da-2c43cb21ed1d', 'Kaasimajili Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('5616ff6d-4eff-4001-88b6-a223d3a842de', 'Ayodhya Cherina Krishna', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('bde65e75-1170-442e-8296-5b009985977e', 'Amma Diarylo Konni Pageelu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('8e406bf8-2b9e-43df-ae78-5a87a2a11906', 'Ramudi Gundello Ravana', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('4317c8e0-82bf-4f3b-b6de-667e3fd37a30', 'Sankarabharanam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('8e18e8af-557c-4975-be31-c1c4f5a229be', 'Oka Deyyamtho Prema Katha', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('5c523bc2-e0e9-4f2a-94e4-405e47af5693', 'Andari Bandhuvaya', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('45f61948-50ba-4523-8aa0-cb2ad8a47b3d', 'Anveshana', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('d36c5b7d-98f8-4fff-a4aa-46212f7db6fc', 'Aruna', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('683a18f8-525f-4e69-9288-2d5e0c95d912', 'Asamardhuni Jeevayatra', 'The first psychological novel in Telugu literature, dealing with the struggles of an incompetent protagonist.', '93a8b91e-3d6b-42ff-93f2-2214e71362c2', NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('fa58f344-739c-44b6-ba66-98bb88bcdb31', 'Atadu Adavini Jayinchadu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('0d9438fa-dd0d-417a-846f-2cc92aab2303', 'Athadu Ame Oka Kala', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('4e6914e5-9c8a-454f-8995-ec48464a17ba', 'Athmabalam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('5851362a-fe8e-4ced-b8bc-a2e6f6d23b09', 'Athmeeyulu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('b0efd743-2b60-4134-8556-cc9473c9866e', 'Avakasam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('bc1b08d0-c92a-4570-b859-99250dd6b052', 'Avineeti', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('281c042c-d191-491a-b704-7fb8260b76c2', 'Balyam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('18e70117-bca9-4936-9858-eabe90f9834e', 'Bava Bava Panneeru', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('4c6e43d6-a3bf-4748-b6ea-cc77b77b9ac5', 'Bhakta Prahlada', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('1e10865d-c78a-4965-aa5e-20983ab20f70', 'Bharya Bharthalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f81b5e8e-4dc7-48ef-b72a-20f31114869c', 'Bhuvana Vijayam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('44e2107d-4a76-4933-81e2-753090d33f33', 'Brahmaratham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('5fc2fea6-d100-40ad-a9f5-9858c738e6cc', 'Chaduvu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('0eff6b65-f54e-4878-b2d5-3cf39f6025e5', 'Chakravyuham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('d1e5568d-3204-4b21-a51f-3ee1a3fbb2f9', 'Chandamama Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('8502c1fc-5213-4e0a-9183-f6e8fcbc3f11', 'Chandu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('4b370f37-8c13-4a45-ad5d-7577551e287d', 'Cheekati Rajyam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('91749778-1642-4464-9a6b-9d1621e9b9e1', 'Chiluka Gorinka', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('4591ee92-61ec-4aaf-bcda-b6b68666f3ee', 'Chirunavvuto', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f7369d1a-c2b3-484c-a9fc-466ef529a346', 'Chitti Chellelu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('260a4d21-f8f5-4106-b807-96e0f5265ca9', 'Chivariki Migiledi (alt edition)', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('2415b8f0-6670-4525-bed8-4fb2057451f3', 'Dabbuku Lokam Dasoham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('726cd454-1c07-46c1-b48b-5d3fcad3e36e', 'Dampathyam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('45856afd-eede-4ee5-bc08-290648160c7d', 'Daridram', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('560c17b2-d16b-413e-a89f-9a7fcce89442', 'Devadasu (Telugu adaptation)', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('38531c09-3e8d-4bed-8958-06fd92c76ce9', 'Dharmachakram', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('21323e0a-75bb-4830-9de0-ed2afcea7e45', 'Dharmakshetram', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('65176a1f-10b5-4226-b6dd-da6558e1795c', 'Donga Ramudu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('3151fc65-ad8e-4a3a-bc40-5d0c7e70eecf', 'Ekalavya', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('b50a58b8-b280-4b0e-a22b-9dad876ca672', 'Enki Patalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('fd5bfc36-5071-40a7-bdd5-f97cce03f07b', 'Gamyam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('4ebc00d4-d03c-41f9-936f-135f29d0b923', 'Ganga Jamuna', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('08f34caf-aac9-4f48-bb6d-4cd5e864e679', 'Gharana Mogudu (novel version)', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('60246fe8-bc85-4a11-84a8-c881e45b843d', 'Gopala Rao Stories', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('e7160ba6-5613-43e6-b7b8-fa3083e5bd9b', 'Gruhapravesam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('aedf58d9-4827-41b3-8320-2a57103543e1', 'Gundamma Katha', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('a485c7ed-e389-4249-884b-a87c212b2e4b', 'Harischandra', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('7d42b667-0387-4f78-a1df-e114837e9f7e', 'Illalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('63e22be4-68ea-43ae-84f5-bff1c34c7b4f', 'Indradhanussu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('37378b82-89f5-474f-91cb-af787c7164b9', 'Jagadeka Veerudu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('6a424e62-e7f5-4fc5-b100-d7a723e2099f', 'Janmabhoomi', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('70db691a-55c0-4798-9999-074c531eb7ed', 'Jeevana Jyothi', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('15434052-6755-48d7-bb46-8176d771154e', 'Jeevana Rekha', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f474b5e9-a5ae-42c3-ad39-94aee9d18d70', 'Jeevitha Chakram', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('8a50337e-76d9-4e69-b594-06f29068d825', 'Kalasi Unte Kaladu Sukham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('8025d2b7-8d0f-440e-9439-c5f7516b2b4a', 'Kalikaalam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('058947a0-ec86-48f5-b374-0db56f724925', 'Kalyana Mandapam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('a814b24e-b80f-4226-b305-fef224c9fa0d', 'Kanchanamala', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('5b114610-a0d7-4a22-8e51-b26d59c7f8bc', 'Karna', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('943035b5-c35c-48c9-87ce-a6317a440733', 'Karthavyam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('a4919b9d-00f4-43e5-ab0a-ddcdbf2a425b', 'Kathanayakudu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f1c2aad5-129a-490a-a14f-68e438f13b03', 'Kathanika', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('36323d33-9842-48a2-8a04-8e8a5a1bc176', 'Katha Saritsagara (Telugu)', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('d7c834dc-e0dd-4ca7-8588-98dfb34dad5d', 'Kavya Sudha', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('047f1e94-4c5f-429a-9cfd-7d49d9bd7eb5', 'Kinnerasani Patalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('7bad7ee9-f1db-4d59-af93-38088c25ee00', 'Kiranmayi', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('e4e1878a-db7b-4a8b-9fd6-50eee1b68ace', 'Kodalu Diddina Kapuram', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('964d723e-c547-4bbc-9d8d-184a030bb8f7', 'Komaram Bheem', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('807cbfdf-3cdc-4806-b1b8-e5df68a740ad', 'Kotha Jeevitham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('fffd734c-8817-4fed-af4d-c3d92257c77c', 'Kotha Manushulu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('2470a88b-6c75-4937-84a0-1c7562e063a5', 'Krishnaveni', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('3bc7d408-6934-44ac-954d-61abdfcc9931', 'Kshetrayya Patalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('03a5ee58-00ab-4486-bb78-c22f9979c9cf', 'Kumara Sambhavam (Telugu)', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('e4cd03e3-6edf-4f53-83ca-11b967140a23', 'Lakshmi Kataksham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('7efe37bc-75bb-4e63-ae6a-f6f53a9d57c7', 'Lavanya', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('8885602e-a109-48dc-8ea7-5e9c8385f3f2', 'Lokanayakudu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('aea7e267-56d9-400d-ad71-248d0c85e92b', 'Maatru Devo Bhava', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('11acd03a-9c49-4e44-ab06-e67341514284', 'Madhura Swapnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('8bd5183c-4b36-4241-9a63-295f19f736a9', 'Mahabharatam (Telugu)', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('009150e8-5c83-4b03-a81c-03a0d5eab79a', 'Mahatma Gandhi Jeevitha Charitra', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('4c90241c-70b4-4f4c-8ca8-ec0dbb927caf', 'Malliswari', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('35c71244-cd2d-4b6b-8ee9-ee68c6867043', 'Manchi Kutumbam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('d6851ff2-bfd0-4379-81b4-6f51c0fb3e39', 'Manchi Manasulu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('eb5fa77a-97b9-474f-80a9-d84679c0d55a', 'Manchi Rojulu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('33bfe607-8b09-4f15-b041-619da7e7e8c7', 'Manchi Snehitulu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('4435db08-3d75-4d39-b0aa-def600bbafe1', 'Manchi Vadina', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('e6ad5dce-04f2-4cb2-9a9e-ae064dbb3b96', 'Manchi Vidya', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('60cb8936-d080-4029-969c-4c0ad476b7aa', 'Manchi Vyakti', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f6af9153-b232-4432-b3b0-47c79bc101dc', 'Manorama', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('b933bc6e-f758-46b7-ab2b-a10e04343759', 'Manthram', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('11e972c3-d838-48d6-9aec-fbd49ca64bc0', 'Maro Charitra', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('1cb290df-7111-4b3f-884d-c03583117e37', 'Maro Lokam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('bd18981e-e241-47ae-a804-37e1151d613c', 'Mathru Bhoomi', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('6d6b8c2e-58d1-417d-aac6-ccb614ef6bdd', 'Megha Sandesam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f4d6dcad-ee69-41fc-b7c9-189d7c41c921', 'Mogudu Pellalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('7c039b22-4d80-4e0f-898b-67dec41f41f1', 'Mounam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('63cf7b6c-ab21-4b35-acb9-630b9d5c9cad', 'Mrutyunjayudu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('e2e67a02-b5ad-45fc-ad81-6bcf6c0b031e', 'Muddu Bidda', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('74ff50a7-6b26-4e7e-b0ed-e7eb4148b7b4', 'Mugguru Maratilu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('d1ef5094-e381-4419-af85-572ffdd8d8fd', 'Mugguru Ammayilu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('bda50fe3-6230-4044-bd0e-276a0aec31f9', 'Mugguru Abbailu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f9f7e556-4fab-42e2-a4e7-1248765d5f59', 'Naa Illu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('b2b35259-18f1-4098-ae21-2043e7c91027', 'Naa Jeevitham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f6a12802-6cd0-4ab7-918d-cfc4110aed1f', 'Naa Kalalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('4c4eb64c-90b7-42fb-bdd0-9bf55718b355', 'Naa Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('12e32967-d9da-402e-add0-a2e534df7e45', 'Naa Kutumbam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('ce8b3ce0-2960-421d-8e3e-8a2dffaac63c', 'Naa Manasu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f2f87a17-f220-4802-a3d0-5f15ac1b0ddc', 'Naa Prayanam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('7d150a71-43ab-47d5-bc44-5520fe56f92b', 'Naa Sneham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('060e560e-d31a-4115-b6ef-56095d6f679f', 'Naa Swapnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('8e17f0f6-775f-4bde-bbac-fa5c8bf27cd1', 'Naa Udyamam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('02e7f2e1-5515-4298-ae90-7c40b7e97728', 'Naa Valla', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('ecaa7255-e451-48dc-be6a-cd7131e99ba7', 'Naa Viplavam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('4d32f699-f98b-47f3-aff5-7e364e11bdc4', 'Naa Yatra', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('5db3ac7e-1b22-4a42-bd7c-fe241168a209', 'Naa Yugam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('8e2eeea2-9b01-418f-af53-af0ffd665a92', 'Naa Zindagi', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('7959ef03-2486-4f59-8c42-a0bbde1cfa78', 'Naga Devatha', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('a9af11d3-c249-4a2d-9d7b-1d73c88bc709', 'Nagaram', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('098b1148-3b97-4bca-86a4-f87167f4b1fe', 'Nagini', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('310ca456-aadb-494f-a8ac-c5c01eadcaee', 'Nallani Raatri', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('ff600d1c-c812-43ec-9e94-5c3992425047', 'Nari', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('978930f2-00d0-4795-9c10-5f2ee27671ad', 'Nari Shakti', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('2ed9e444-03ef-4a90-b704-f31b66ccf2c3', 'Nari Jeevitham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('5c4a7854-2c0e-4ce4-8258-ac46c6274a55', 'Nari Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('6ff82daa-bf44-4c90-b0b8-e47f42a980b1', 'Nari Manasu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('5d8da25c-f620-4cf9-9eb8-9cf64a31c7b1', 'Nari Swapnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('383d725f-d474-405e-a507-56cf2a7e7e52', 'Nari Viplavam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('39fa5d6e-f727-49f3-b547-7076f15d9146', 'Nari Yugam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('5b79e134-982d-4ed3-8e9d-8d4fefc8f493', 'Navodayam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('8461d644-54ee-4b26-97a5-7370e0d11865', 'Navarasa', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('9b2b757e-3353-4aca-80d6-0a0b7e502f80', 'Navaratnalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('e46ef1c2-1430-4b4e-b8d6-1a3b872c3bd9', 'Navvulu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('c5e17a15-0b39-4a4e-a567-d74280a940a9', 'Nee Kosam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('7e2bc516-afc5-42a8-b02b-a287d959364f', 'Nee Sneham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('bae39f9b-29a1-4095-896e-31074418402d', 'Nee Swapnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f260e0a3-fd5c-4b66-bdd0-baad9e8c55a3', 'Nee Yatra', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('84a91bd3-a735-4796-8f88-d8f0f8863011', 'Neeli Meghalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('32c54da2-be35-4f4d-89e5-4add84de7e1e', 'Neeti Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('95af7dba-3fb0-4900-9736-369917c92701', 'Neeti Deepam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('1df86be5-dedd-4090-b214-d5217263a49e', 'Neeti Margam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('0c55ccef-47c9-4828-ad26-6dbd2408a27a', 'Neeti Viplavam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('605aecc7-3c77-492d-990b-f681956a5145', 'Nenu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('1f420542-efa9-4e2f-bd2e-281687ebc358', 'Nenu Naa', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f0671a7d-4fd0-4430-a198-5745a8968e9b', 'Nenu Nuvvu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('86e8edf3-7835-40c6-8700-8bfe1b7fb99a', 'Nenu Premisthunnanu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('b18a6937-d7c6-4515-81fb-120d6e4c5018', 'Nenu Rachayita', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('2f17ec6a-e7da-4bb2-8b88-18c217d80f16', 'Nenu Samajam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('e311a66f-7a27-466d-92b5-578170132610', 'Nenu Sneham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f88d8d97-1878-460f-9cba-5e26115c35ea', 'Nenu Swapnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('bc4628e7-ccb8-4264-a8b2-7883d41486da', 'Nenu Yuvatha', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('ad0b9d6e-1f36-4dc9-bc30-d2f74330372c', 'Neti Bharatam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('0ef84612-2bba-4c99-9b99-cf2bad0b1cf5', 'Neti Jeevitham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('5daabf37-5a49-45d8-9a5e-d44c5023eddd', 'Neti Samajam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('b62da853-0a6b-494f-b5a2-531e785c3a28', 'Neti Yugam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('b0401e13-3da9-461d-8b0d-56c4e8f8916b', 'Nijam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('996a7f71-d8e5-4f45-9fe8-7fcc88b82362', 'Nijam Cheppalante', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('6c2b1a27-9d85-4fe6-9029-d84a90957455', 'Nindu Jeevitham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('7d5a90a4-579a-4732-833d-922ef476f27a', 'Ninnu Kori', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('236a6c08-53bc-4bd6-8fe5-64c22adcc8fa', 'Ninnu Nenu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('b4ee33b9-fe86-470e-a8a0-ae50a6d43c41', 'Nippu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('51e570b1-2eb2-4759-b4c1-f132605eac12', 'Nippu Ravva', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('be8ea219-92e4-4749-94b4-b324633bfd84', 'Nippu Poolu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('68a218de-5354-4f5e-84db-deac80dcadf4', 'Nippu Viplavam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('1ad5a483-8faa-4540-8106-7e2f4287897e', 'Nippu Yugam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('0afa158a-6cbd-43e2-8b7f-b2f6fc601a54', 'Nirmala', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('0712d4be-83ac-4ea5-a043-399f675ef3b1', 'Nirnayam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('e9c43a0d-dcca-4412-a66b-910c71dd2c6b', 'Nirupama', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('a207a23a-3512-470c-b685-b044dc7a0033', 'Nitya Jeevitham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('90eeb155-ee3a-443d-8c98-cdf681cda2bf', 'Nitya Katha', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('42a3773d-1ffe-45a6-950b-6652ce21aee0', 'Nitya Sneham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('b3d8db6b-c620-4716-97de-e8ba0c58d6df', 'Nitya Swapnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('68fc374c-5ac4-44e6-9ed5-e1768ded0997', 'Nitya Yugam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('ea80de7b-c288-46f7-a9f5-87350f330118', 'Oka Amma', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('41f8a50f-42e1-44ca-91d2-aedd0378b909', 'Oka Abbayi', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('7ece5695-b2b0-4e07-a93e-b6f5fe120f38', 'Oka Ammayi', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('e9a11e63-08b3-427e-abdc-5e1843ea338f', 'Oka Jeevitham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('55c00176-9e63-4964-bc5e-87b1ef89c1e6', 'Oka Katha', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('b40fb8cb-25f8-4e7a-b286-5531f9fb4bc9', 'Oka Kutumbam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('33a1fb7f-d1cb-446d-a242-2b055d6f99e6', 'Oka Manasu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('afceb305-458f-44eb-a1c1-0a4828d7dd1c', 'Oka Prayanam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('5a1fd548-af11-44d7-b12e-f9fe14353377', 'Oka Sneham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('d00cedeb-88e0-422e-bab7-f144f80e3f0c', 'Oka Swapnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('938e93f8-493f-4d38-99ce-dcba54fe03df', 'Oka Yatra', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('d1b540ac-c7d5-4742-954e-f213d2be93f8', 'Oka Yugam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('9815febf-798a-4f4c-bbbd-a5c50626fb51', 'Okka Roju', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('67f39096-45ff-474c-acd5-643c9ecd5bb6', 'Okka Kshanam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('976f8fe7-7763-42a9-8b82-5ec5d54e967f', 'Okka Premam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('583eab20-a992-4d68-a821-2e1de8ab817d', 'Okka Nijam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('43bd1f53-305d-4e5e-aed5-492c8e557961', 'Okka Viplavam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('7548b09e-4e31-4cc6-b006-e3cc88408f4b', 'Okka Jeevi', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('0f07a913-bc90-4e00-9573-eedc6f11b78b', 'Okka Kutumbam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('b8d4f938-ec50-472a-b788-410ee777ea98', 'Okka Ratri', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('249bd449-b073-4b2f-b077-087739d7e0b5', 'Okka Manishi', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('bb2f7b1a-6232-4dab-8a97-395ef6721a4d', 'Okka Satyam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('efac0793-f335-4aec-9b3f-1108b16374ad', 'Okka Jeevitham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('d6a40458-32c9-44be-b499-1a6af08e4528', 'Okka Prayanam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('a04153a9-dd9c-4dd7-b709-4e16ac75ae5a', 'Palletoori Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('506345f1-6619-477c-8918-83b0d24138ff', 'Palle Jeevitham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('5276f849-9d00-40dd-bfcc-bf42b14f8873', 'Palle Sneham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('0213dd91-a2a7-4bd5-ac62-88c3e7c6eba5', 'Palle Swapnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('bf38e47b-3ea9-4c51-b857-c4eb6bdd71ef', 'Palle Yatra', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('310d86c8-aa6d-46ed-84cf-ec810b1edac0', 'Panduga', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('bfe7b8e9-39a0-423e-9101-77a6c3e0b62d', 'Panduranga Mahatyam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('580c3912-4279-4223-b011-44a44a4ad1b1', 'Parivarthana', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('bd545aa5-c8be-46b5-a154-5de3115f2747', 'Parugu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('bb461302-aedc-4d59-b4e1-6d5ff46158d2', 'Parimalam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('9a016dd5-0545-4f1f-a354-e82ace1d7cb4', 'Parinamam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('658dbf49-fc3d-4367-adf3-949526c6b2fb', 'Paripurnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f6e351fb-6384-4c8f-9ecc-5b3e6f695f34', 'Parivaram', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('a39c6e25-0607-44e5-a0c1-7597f05fecfc', 'Parvatam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('12c8ff57-8d97-482e-9607-275e376f627e', 'Pathaalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('414e3a49-da52-4f72-9ae7-d4ab69a5d0e8', 'Patnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('81bd90b1-b711-49ef-8b8f-cc8def3b445e', 'Patnam Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('6bf410e6-176e-4200-a998-d268f4e17c60', 'Patnam Jeevitham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('1acf4d68-d710-4441-86f4-1b2d2b79ce23', 'Patnam Sneham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('2746762d-c5dc-43d1-bc40-09f61253aafc', 'Patnam Swapnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('97c22967-a862-447e-85a8-c26f33136645', 'Patnam Yatra', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('55fac298-47f5-4368-90b9-a1b76f61cb4c', 'Pelli', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('2205c016-3d54-4fa9-a298-e02589bfe759', 'Pelli Choopulu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('d20088a6-384a-4521-88c8-d49172da7524', 'Pelli Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('02d5b0ab-c555-4bfa-9475-8af1e5a834be', 'Pelli Jeevitham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('583082ab-5c06-45ef-92aa-80f4416b2af6', 'Pelli Sneham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('50d0ec1f-8490-49ce-aa16-d7f5a847cbe0', 'Pelli Swapnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('42708f12-8dae-4c33-8c75-15bbe458c784', 'Pelli Yatra', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('26f8da5d-bee5-4ceb-a64d-d92260d535e5', 'Penchadam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('5e272b6d-6830-4bd1-b924-0ff253033c4d', 'Perantalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('605a5b58-ba69-43a9-af9e-58616f0ee99f', 'Peruguthunna Samajam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('dfede8b2-ddc6-47ff-ac98-c9a344d095f3', 'Pillalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f8def99c-70b1-4c34-a55b-21e896d20bd7', 'Pillala Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('44a14885-1066-4a95-9646-4f454e4623ad', 'Pillala Lokam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('85b90020-8c89-4fc3-ac9d-27eb439bf236', 'Pillala Sneham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('7f0a7b1c-a894-4972-8713-1070e524833c', 'Pillala Swapnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('f142d32f-1fd1-4ca9-a0ef-33463c812c41', 'Prapancham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('6c24c600-525a-403d-81b6-28bfcec39693', 'Prapancha Yatra', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('62b4982e-c065-42f3-b6a2-cc26659792af', 'Prapancha Sneham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('98c1c200-f33d-48c0-a487-0a83220015ef', 'Prapancha Swapnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('4c78bd91-57ed-4333-a2a5-904d5ef758b6', 'Prapancha Yugam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('e4ebe064-df00-44cb-be84-edc068faad3c', 'Prayanam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('dfdfdeaf-e0e9-45c4-a9d9-409e9ea6be56', 'Prema', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('999db048-21ca-4f97-b82c-fe9fbc9a5423', 'Prema Kathalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('6ce8b227-e220-4898-a281-2cfb95b420aa', 'Prema Jeevitham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('01c4ee79-a53c-4a7d-902b-f5e872951e41', 'Prema Lekhalu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('814ca24c-5fb2-4969-811a-91bb99556f2c', 'Prema Lokam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('01e059aa-ae8c-47fb-aa18-7501528fa9bc', 'Prema Sneham', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('2bcbe03b-6309-492d-b8f4-f662ff753835', 'Prema Swapnam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('54b2e90a-3a33-41c0-b4be-c8c862e9c665', 'Prema Yatra', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('1a2e76d5-4129-4515-b579-7d4c6b7e0cdb', 'Preminchu', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('8ad61cf3-5c24-481e-83a1-853f0cda9652', 'Prerana', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('7076c47b-b674-4318-bb79-3d08bf7486b6', 'Prayanika', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('76ab05fa-278e-4605-ab57-fc9422722e42', 'Prathi Roju', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('6a8db7c8-fa2b-4019-808c-f676e40b6838', 'Prathi Kshanam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('061adac7-edd7-4c86-989a-2851bd19dda5', 'Prathi Jeevi', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('e0904daf-e63c-4a13-aa7d-c0ac840ba129', 'Prathi Kutumbam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('a5882807-1f00-450d-b09c-cbfbd92b4fea', 'Prathi Manishi', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('37d22ee3-5548-4608-91a2-f8b27fa5d144', 'Prathi Samajam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES 
('80fe7e27-92a7-4bc0-8de2-c38646c5b215', 'Prathi Yugam', NULL, NULL, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);