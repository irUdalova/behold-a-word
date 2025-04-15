-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: localhost
-- Время создания: Апр 04 2025 г., 15:55
-- Версия сервера: 10.4.28-MariaDB
-- Версия PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `behold_a_word`
--

-- --------------------------------------------------------

--
-- Структура таблицы `favorites`
--

CREATE TABLE `favorites` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `word_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `favorites`
--

INSERT INTO `favorites` (`id`, `user_id`, `word_id`) VALUES
(68, 32, 11),
(69, 32, 1),
(70, 32, 19),
(71, 32, 25),
(72, 32, 26),
(74, 35, 19),
(78, 32, 14),
(79, 35, 25),
(80, 35, 26),
(81, 32, 13),
(82, 32, 27),
(84, 33, 19),
(85, 33, 27);

-- --------------------------------------------------------

--
-- Структура таблицы `tags`
--

CREATE TABLE `tags` (
  `id` int(11) NOT NULL,
  `tag` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `tags`
--

INSERT INTO `tags` (`id`, `tag`) VALUES
(1, 'body'),
(8, 'charming'),
(11, 'concept'),
(7, 'cute'),
(45, 'definition'),
(5, 'garbage'),
(12, 'idea'),
(3, 'insides'),
(9, 'job'),
(26, 'life'),
(10, 'object'),
(6, 'sound'),
(65, 'space'),
(13, 'state'),
(2, 'stomach'),
(4, 'waste'),
(16, 'woe');

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `bio` text DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `profile_img` varchar(255) DEFAULT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `bio`, `password_hash`, `profile_img`, `date_created`) VALUES
(26, 'Irena', 'test4@gmail.com', NULL, '$2y$10$jqS354kQTdU7fTeH7n53/uGWGpqIjMVDFgLWyEnzfakFNc9uZmiFO', NULL, '2024-03-04 10:53:14'),
(32, 'Irynka-Mandarynka', 'newmail@gmail.com', 'For the past five years, I have completed one Iron Man race per year. I find that training for the race keeps me physically and mentally prepared for anything. And i&#039;m happy!', '$2y$10$YQONBEUe8f6wLSJCfTUaBOoOQV5VvKBvidndwwCie1LAJ4N3bz4aC', 'public/uploads/65f80b1e3d24a8.76938555.png', '2024-03-13 15:18:49'),
(33, 'Irynka', 'test-mail@gmail.com', 'I taught myself how to code when I was 15. When I went to college, many of my professors consulted with me to create their lesson plans. I found that to be a great learning experience.', '$2y$10$7g2OGf7A4ZCKEAydlfrGDuRCMU/q4fUzZWiD70t6SsG6FLdTM9M5C', 'public/uploads/67ee85426a41c3.52509488.png', '2024-03-18 11:15:15'),
(35, 'I-Recov', 'recovery-mail@gmail.com', NULL, '$2y$12$2Co4q1lbgxwfO/eBKpxSDO/S.khGzV2AQ74LuFOdZlbBP2GJnnj6e', NULL, '2025-02-26 16:57:20');

-- --------------------------------------------------------

--
-- Структура таблицы `words`
--

CREATE TABLE `words` (
  `id` int(11) NOT NULL,
  `word` varchar(255) NOT NULL,
  `definition` text NOT NULL,
  `example` text NOT NULL,
  `user_id` int(11) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `words`
--

INSERT INTO `words` (`id`, `word`, `definition`, `example`, `user_id`, `date_created`) VALUES
(1, 'gut', 'the tube in the body through which food passes when it leaves the stomach', 'I had a terrible pain in my guts after eating too many plums.', 32, '2024-03-20 15:49:44'),
(2, 'rubbish', 'things that you throw away because you no longer want or need them', 'The streets were littered with rubbish.', 32, '2024-03-20 15:52:03'),
(3, 'deafening', 'very loud', 'The team was greeted by deafening applause from the audience', 32, '2024-03-20 15:53:19'),
(4, 'adorable', 'very attractive and easy to feel love for', 'What an adorable child!', 33, '2024-03-20 15:54:58'),
(5, 'hostess', 'a woman who invites guests to a meal, a party, etc.; a woman who has people staying at her home', 'Many thanks to our host and hostess for such a wonderful evening.', 33, '2024-03-20 15:56:07'),
(6, 'mirror', 'to have features that are similar to somebody/something else and that show what it is like', 'As brothers, they mirror one another in body and face.', 26, '2024-03-20 16:04:15'),
(7, 'paradox', 'a person, thing or situation that has two opposite features and therefore seems strange', 'It is a curious paradox that professional comedians often have unhappy personal lives.', 33, '2024-03-22 13:13:45'),
(8, 'oblivion', 'a state in which you are not aware of what is happening around you, usually because you are unconscious or asleep', 'He often drinks himself into oblivion.', 33, '2024-03-22 13:39:39'),
(11, 'zenith', '​the highest point that the sun or moon reaches in the sky, directly above you', 'The sun rose towards its zenith.', 32, '2024-04-02 13:45:05'),
(13, 'burnout', 'the state of being extremely tired or ill, either physically or mentally, because you have worked too hard', 'Holding such conflicting feelings can lead to severe stress and burnout.', 32, '2024-04-03 14:01:29'),
(14, 'complain', 'to say that you are annoyed, unhappy or not satisfied about somebody/something', 'She never complains, but she&#039;s obviously exhausted.', 32, '2024-04-03 14:03:48'),
(19, 'melancholia', 'a feeling of being very sad that lasts for a long time and often cannot be explained', 'A mood of melancholy descended on us.', 33, '2024-04-09 15:57:28'),
(25, 'eternity', 'time without end, especially life continuing without end after death', 'They believed that their souls would be condemned to burn in hell for eternity..', 33, '2024-05-16 13:58:14'),
(26, 'labyrinth', 'a complicated series of paths, which it is difficult to find your way through', 'We lost our way in the labyrinth of streets.', 33, '2024-05-17 07:17:55'),
(27, 'solitude', 'the state of being alone, especially when you find this pleasant', 'I returned to the solitude of my room.', 32, '2025-03-05 14:58:20');

-- --------------------------------------------------------

--
-- Структура таблицы `words_tags`
--

CREATE TABLE `words_tags` (
  `id` int(11) NOT NULL,
  `word_id` int(11) NOT NULL,
  `tag_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `words_tags`
--

INSERT INTO `words_tags` (`id`, `word_id`, `tag_id`) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 1, 3),
(4, 2, 4),
(5, 2, 5),
(6, 3, 6),
(7, 4, 7),
(8, 4, 8),
(9, 5, 8),
(10, 5, 9),
(11, 6, 8),
(12, 6, 10),
(13, 7, 11),
(14, 7, 12),
(15, 8, 12),
(16, 8, 13),
(20, 11, 13),
(21, 11, 12),
(26, 13, 1),
(27, 13, 13),
(28, 13, 12),
(29, 14, 13),
(30, 14, 1),
(31, 14, 9),
(32, 14, 26),
(118, 19, 26),
(119, 19, 12),
(120, 19, 13),
(121, 19, 6),
(122, 25, 11),
(123, 25, 45),
(124, 25, 12),
(125, 25, 65),
(129, 26, 45),
(130, 26, 65),
(134, 27, 11),
(135, 27, 13),
(136, 27, 45);

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `word_id` (`word_id`);

--
-- Индексы таблицы `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tag` (`tag`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Индексы таблицы `words`
--
ALTER TABLE `words`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `words_tags`
--
ALTER TABLE `words_tags`
  ADD PRIMARY KEY (`id`),
  ADD KEY `word_id` (`word_id`),
  ADD KEY `words_tags_ibfk_2` (`tag_id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `favorites`
--
ALTER TABLE `favorites`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=96;

--
-- AUTO_INCREMENT для таблицы `tags`
--
ALTER TABLE `tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT для таблицы `words`
--
ALTER TABLE `words`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT для таблицы `words_tags`
--
ALTER TABLE `words_tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=137;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`word_id`) REFERENCES `words` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `words`
--
ALTER TABLE `words`
  ADD CONSTRAINT `words_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Ограничения внешнего ключа таблицы `words_tags`
--
ALTER TABLE `words_tags`
  ADD CONSTRAINT `words_tags_ibfk_1` FOREIGN KEY (`word_id`) REFERENCES `words` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `words_tags_ibfk_2` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
