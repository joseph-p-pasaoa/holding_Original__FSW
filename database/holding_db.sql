/*
Database Init + Seed | HOLDING Web App
GROUP 3: Douglas MacKrell, Briahana Maugé, Joseph P. Pasaoa, Kathy Puma
*/


/* CREATE DATABASE */
DROP DATABASE IF EXISTS holding_db;
CREATE DATABASE holding_db;
\c holding_db;

CREATE TABLE users
(
   user_id SERIAL PRIMARY KEY,
   username VARCHAR(16),
   password TEXT,
   firstname VARCHAR(36),
   lastname VARCHAR(36),
   age INT,
   avatar TEXT
);

CREATE TABLE posts
(
   post_id SERIAL PRIMARY KEY,
   poster_id INT REFERENCES users(user_id) ON DELETE CASCADE,
   body TEXT,
   time_post text DEFAULT NOW()
);

CREATE TABLE comments
(
   comment_id SERIAL PRIMARY KEY,
   commenter_id INT REFERENCES users(user_id) ON DELETE CASCADE,
   post_id INT REFERENCES posts(post_id) ON DELETE CASCADE,
   body TEXT,
   time_comment text DEFAULT NOW()
);

CREATE TABLE likes
(
   like_id SERIAL PRIMARY KEY,
   liker_id INT REFERENCES users(user_id) ON DELETE CASCADE,
   post_id INT REFERENCES posts(post_id) ON DELETE CASCADE,
   UNIQUE (liker_id, post_id)
);

CREATE TABLE albums
(
   album_id SERIAL PRIMARY KEY,
   creator_id INT REFERENCES users(user_id) ON DELETE CASCADE,
   album_title VARCHAR(140)
);

CREATE TABLE photos
(
   photo_id SERIAL PRIMARY KEY,
   album_id INT REFERENCES albums(album_id) ON DELETE CASCADE,
   photo_title VARCHAR(140),
   photo_url TEXT
);

CREATE TABLE holds
(
   hold_id SERIAL PRIMARY KEY,
   password TEXT,
   description VARCHAR(500),
   max_users INT,
   name VARCHAR(36)
);

CREATE TABLE user_holds
(
   holds_user_id INT REFERENCES users(user_id) ON DELETE CASCADE,
   holds_hold_id INT REFERENCES holds(hold_id) ON DELETE CASCADE
);

/* SEED DATA */
/* Demo logins for local use (fictional). The table stores only scrypt hashes.
   notsheik / Wisdom
   ElfWithSword / Courage
   gerudoMaster / Power
   NEIGH / nay nay
   Super Mario / MamaMia
   Player 2 / PlAyEr1
   Toadstool / password
   TheVeryBest / LkeNo1EvrWuz
   StarGirl / TokaPeePee
   RockMaster / J33lyD0nut
*/
INSERT INTO users
   (username, password, firstname, lastname, age, avatar)
VALUES
   ('notsheik', '8546be02374fe9082cd5aeabbcc77d2e:9c882e4a3651de04e4346c4d72b6aab2110eee4eb5a10f78591b0b57f76c182a863d946c2318563de0eb9f4d95a4f1291a58433ab7d5a5e66fa51ee2e7bdf8ca', 'Zelda', 'Queensworth', 23, '../../database/photoDbSim/avatars/zelda by manreeree.jpg'),
   ('ElfWithSword', '61434280d79cc75df46c35d24559e807:ac12c20b142de0cf0ba87cdbee1e48e5802175359f058505a2849e04129a2e3b49189233d23b7105c5964f6f622749748e8ea8f42f05e09c6c3a2a3b7975571b', 'Link', 'Masterswordsman', 19, '../../database/photoDbSim/avatars/Link Avatar.jpg'),
   ('gerudoMaster', '81d6d329d01ebdde77c6de3004980f4b:c367e1873a76416ff3661d4e788968d3b09a534171f167607768d28321a0065fe015e140e9e20a7b6d6d6840b65c0c9b232ca3a0856b46fe382c11e581e1934a', 'Ganon', 'Dorf', 35, '../../database/photoDbSim/avatars/Ganon-Avatar1.jpeg'),
   ('NEIGH', '5bd638640acf50799ca0c398ae6ad28d:b37a28bff451e99597caa7e313e84d049327458ff09e3f5e010ec152a5079a45564a81884f93b94f1a61bfac406737276b0fa7406adf65139d1fb77cb24b2587', 'Epona', 'Horse', 36, '../../database/photoDbSim/avatars/Epona-Avatar.png'),
   ('Super Mario', '55980233229d4fc1dd250e03c3768fbe:eb31d8fffd7980db857b7f231472ad887ec2a6469fcb5b2a3da1f3d010a181897e63d0c89c0d643f766366a63c2e629b3c7ea1aa6b34ddb3d7a2aebd76b4d5a1', 'Mario', 'Mario', 31, '../../database/photoDbSim/avatars/Mario-Avatar.jpg'),
   ('Player 2', '578406969fc6a46dcdc8263da4e2960b:d291b9953c7e6f780688f70172e6bfb84e3b8749085406c15f6972ea8d640d6f9524395e3fb4cf7b13d2a96c80d5801de08c5d0c02ad7e7fd98543ff1399b8e6', 'Luigi', 'Mario', 25, '../../database/photoDbSim/avatars/luigi-circle.jpg'),
   ('Toadstool', 'd3b31f3527b2790e00269ef96fac25ab:bfc88ed6fcc0bd7749f49522c33adf3e09fc25a06ac623c97912f4ade3f78bac4eaf9daa06346c9ca6d2ab06c2d068423fa2cea6a0af08f3ec87dadbe7c86c05', 'Princess', 'Peach', 21, '../../database/photoDbSim/avatars/Peach-Avatar.jpg'),
   ('TheVeryBest', 'dfc166f1e4f535ee560cca2a643b9676:75b401811a4b6438a1642b8c412ac010c2832276f67f8760c30a5df18445fc8476f618dbba4cb8702bc2edc72106bc0979cb0b661628e4e99b3b1045e7759564', 'Ash', 'Ketchum', 14, '../../database/photoDbSim/avatars/Ash-Avatar.png'),
   ('StarGirl', 'f916dff0c1962a8bcab71a28049c2116:5f866c18aad2122afb725f241730f89d3b3338284bc21a7d0ef7dd77168e44ac53026a0cd3d7571ebe2781d9a372327a535fca2af1238ba57632fab9f83bb5e8', 'Misty', 'Mysterious', 15, '../../database/photoDbSim/avatars/Misty_Burnt_Bike.png'),
   ('RockMaster', '0bfbeeac729a54d7b119e9c4e82ff960:e5d2d042abf56b3244cbde208530ec223d22e47170c345d2c0ac699a9f4f454e46f517be1f49090fa2723374a9219a26fe244412301621659145353be569e123', 'Brock', 'Sampson', 19, '../../database/photoDbSim/avatars/brockcharacter.jpg');

INSERT INTO posts
   (poster_id, body)
VALUES
   (2, 'People say I don''t talk much. I guess they don''t follow me on holDING!'),
   (1, 'Stuck in this castle. AGAIN.'),
   (3, 'Just one more piece of the triforce, and I will be unstoppable'),
   (3, 'Yes, I want chicken nuggets, mom'),
   (3, 'How do you delete a ding on this site?'),
   (5, 'Sometimes I wish the princess was in THIS castle.'),
   (5, 'FUN FACT: Fire Flowers taste like Mint!'),
   (6, 'Haunted Mansion? It''s free real estate.'),
   (6, 'It''s easy being green.'),
   (7, 'Who wants cake?!'),
   (8, 'Only 732 more Pokemon to catch!'),
   (7, 'Where is my knight and shining plumber to come rescue me from this castle?'),
   (8, 'On my way to the Gym!'),
   (9, 'Bike 4 Sale, slightly used.'),
   (7, 'I need to get my dress in a different color!'),
   (4, 'Apples apples apples. Carrot?'),
   (10, 'My DMs are open, Nurse Joy.'),

   (10, 'Officer Jenny, U up?');

INSERT INTO comments
   (commenter_id, post_id, body)
VALUES(1, 2, 'I''d like to see you talk my way out of this mess.'),
   (1, 3, 'LOL'),
   (2, 1, 'Well EXCUSE ME, Princess.'),
   (2, 3, 'You''re going down!'),
   (2, 5, 'You press the button that says DELETE USER.'),
   (2, 6, 'Who''s a good horse?! YOU ARE!!'),
   (3, 1, 'HOW DO YOU MAKE A DING PRIVATE? NO ONE READ THIS.'),
   (4, 2, 'Apple?'),
   (5, 11, 'Me! Mario! Let''s-a GO!'),
   (5, 1, 'I can-a help with that.'),
   (5, 9, 'You need to stop. This-a is an intervention.'),
   (6, 8, 'MARIO! Stop trying to trick people into eating those things!'),
   (6, 14, 'If it''s still for sale, I''m interested!'),
   (7, 5, 'You seem trustworthy, so just stop by my castle and I''ll show you how. The gate password is 1234.'),
   (7, 9, 'Ghosts are too scary for me!'),
   (8, 3, 'I suggest getting a jacket you can pin them to. That''s where I keep my Gym Badges!'),
   (8, 14, 'I said I was sorry!'),
   (8, 16, 'Brock, you''re posting in the wrong HOLD.'),
   (9, 6, 'What a pretty horse!'),
   (9, 15, 'Pink is the best!'),
   (10, 1, 'WOW! YOU ARE SO BEAUTIFUL, HAS ANYONE EVER TOLD YOU THAT?'),
   (10, 7, 'They never are, buddy. They never are.');

INSERT INTO likes
   (liker_id, post_id)
VALUES(1, 4),
   (2, 1),
   (2, 2),
   (2, 3),
   (2, 4),
   (2, 5),
   (2, 6),
   (2, 7),
   (2, 8),
   (2, 9),
   (2, 10),
   (2, 11),
   (2, 12),
   (2, 13),
   (2, 14),
   (2, 15),
   (2, 16),
   (3, 3),
   (4, 1),
   (4, 2),
   (5, 1),
   (5, 9),
   (5, 10),
   (6, 2),
   (6, 6),
   (6, 7),
   (6, 8),
   (6, 11),
   (6, 14),
   (7, 1),
   (7, 3),
   (7, 4),
   (7, 5),
   (7, 7),
   (7, 8),
   (7, 15),
   (7, 16),
   (8, 6),
   (8, 14),
   (8, 15),
   (8, 16),
   (9, 2),
   (9, 6),
   (9, 8),
   (9, 9),
   (9, 12),
   (9, 13),
   (10, 1),
   (10, 11);

INSERT INTO albums
   (creator_id, album_title)
VALUES(1, 'Castle Pics'),
   (2, 'Pots I''ve smashed'),
   (3, 'Selfies'),
   (4, 'Foodie-isms'),
   (4, 'Profile Photos'),
   (3, 'friends'),
   (4, 'field shots'),
   (4, 'artwork of the most awesome horse eva'),
   (4, 'trip to botw'),
   (5, 'Selfies'),
   (5, 'Family'),
   (3, 'Pasta'),
   (6, 'Family'),
   (6, 'Plumbing Mishaps'),
   (6, 'Ghosts And Other Dead People I Know'),
   (7, 'Castle Blueprints'),
   (7, 'My Favorite Secret Entrances'),
   (8, 'Pokemon'),
   (8, 'More Pokemon'),
   (9, 'The Great Lakes'),
   (9, 'Water Dancing'),
   (10, 'Ladies'),
   (10, 'Ladies, Vol 2.');

INSERT INTO photos
   (album_id, photo_title, photo_url)
VALUES
   (1, 'Pretty Parapet', '../../database/photoDbSim/albums/parapet.jpg'),
   (2, 'This was a big one', '../../database/photoDbSim/albums/clay-pot.jpg'),
   (2, 'This one had a rupee inside!', '../../database/photoDbSim/albums/vintage-clay-pot.jpeg'),
   (3, 'I GET SWEATY AFTER WORKING OUT SO MUCH', '../../database/photoDbSim/albums/hydrated.png'),
   (3, 'SOMETIMES I JUST LIKE TO HUG', '../../database/photoDbSim/albums/hugs.png'),
   (4, 'Apple', '../../database/photoDbSim/albums/apples-in-box.png'),
   (4, 'Carrot', '../../database/photoDbSim/albums/carrots.jpg'),
   (5, 'my good side', '../../database/photoDbSim/albums/hc-epona-horse-c-ben-blackall.jpg'),
   (5, 'high school portrait', '../../database/photoDbSim/albums/Inspection_b.jpg'),
   (6, 'morvan', '../../database/photoDbSim/albums/9-10-17_Morvan_c.jpeg'),
   (6, 'aonbarr fell asleep!', '../../database/photoDbSim/albums/Aonbarr_sleeping_7-4-14.jpeg'),
   (7, 'link and me epicness of epicness', '../../database/photoDbSim/albums/link and epona.jpg'),
   (7, 'glamour musculature!', '../../database/photoDbSim/albums/Keidranx.jpg'),
   (8, 'Ayo B''s sketch', '../../database/photoDbSim/albums/Ayo B.jpg'),
   (8, 'Rhiannon''s sculpture', '../../database/photoDbSim/albums/Rhiannon(Epona).jpg'),
   (9, 'horse be horsing', '../../database/photoDbSim/albums/epona-breath-of-the-wild-3.jpg'),
   (9, 'showing some skin', '../../database/photoDbSim/albums/Epona-Breath-of-the-Wild.jpg'),
   (9, 'cool horses dont look at splosions', '../../database/photoDbSim/albums/LoZ_wronghorse.jpg'),
   (9, 'wind in my mane!!!', '../../database/photoDbSim/albums/tlozbotw-run.jpg'),
   (10, 'It''s a ME', 'https://cdn.arstechnica.net/wp-content/uploads/2017/09/mario-collage-800x450.jpg'),
   (10, 'Stop and smell-a the roses', 'https://mario.nintendo.com/assets/img/home/fb-mario-pose_2x.png'),
   (11, 'My Bro!', 'https://nintendosoup.com/wp-content/uploads/2018/10/luigi-super-mario-party.jpg'),
   (11, 'Luigi gets so-a scared', 'https://cdn.wccftech.com/wp-content/uploads/2019/07/WCCFluigismansion31.jpg'),
   (12, 'Ravioli', 'https://www.donnafugata.it/wp-content/uploads/2016/08/ravioli.jpg'),
   (12, 'Lasagna', 'https://www.tasteofhome.com/wp-content/uploads/0001/01/The-Best-Ever-Lasagna_EXPS_THD18_233582_E08_01_2b-696x696.jpg'),
   (13, 'Mario wins the race again', 'https://cdn.vox-cdn.com/thumbor/ItgQB6vbeE99EEUXR83NsU_kbdg=/0x0:2048x2048/1820x1213/filters:focal(861x861:1187x1187):format(webp)/cdn.vox-cdn.com/uploads/chorus_image/image/65327601/mobile_MarioKartTour_screen_07_png_jpgcopy.0.jpg'),
   (13, 'Men at work', 'https://supermariomaker.nintendo.com/assets/img/buy/char-mario-luigi-2x.png'),
   (14, 'Quick Fix', 'https://www.familyhandyman.com/wp-content/uploads/2017/10/Duct-tape-drains.jpg'),
   (14, 'Toad''s Shower', 'https://www.familyhandyman.com/wp-content/uploads/2017/10/Low-Shower.jpg'),
   (15, 'Man at Arms', 'http://images.nintendolife.com/cf1b6818b1948/switch-luigismansion3-e3-artwork-140.large.jpg'),
   (15, 'Sucks to be him', 'http://images.nintendolife.com/fcd959f5c572c/switch-luigismansion3-e3-artwork-137.large.jpg'),
   (16, 'Mushroom Kingdom', 'https://jhmrad.com/wp-content/uploads/real-castle-blueprints-romantic-retreat_29940-670x400.jpg'),
   (16, 'Summer Castle', 'http://www.0onegames.com/images/product_pres/blu43/shot01.jpg'),
   (17, 'Opens right into my bedroom!', 'https://preview.redd.it/ch400mpthcd11.jpg?width=640&crop=smart&auto=webp&s=648d88eb96064fe1056bba3e910847a58bdbc3dc'),
   (17, 'Gets me past the castle guards! ;)', 'https://www.newslinq.com/wp-content/uploads/2017/01/secret-entrance-2.jpg'),
   (18, 'Bulbasaur', 'https://www.thefactsite.com/wp-content/uploads/2018/04/Bulbasaur-facts.jpg'),
   (18, 'Charmander', 'https://cdn.vox-cdn.com/thumbor/Pgdis0zYgwp1PfGrqXbAQzsXayc=/0x0:898x504/1820x1213/filters:focal(378x181:520x323):format(webp)/cdn.vox-cdn.com/uploads/chorus_image/image/57504397/Screen_Shot_2017_11_07_at_1.39.21_PM.0.png'),
   (19, 'Squirtle', 'https://cdn.vox-cdn.com/thumbor/jBIzWLPmABAW32GI_LS4Whz-0YY=/0x0:951x724/1820x1213/filters:focal(397x384:549x536):format(webp)/cdn.vox-cdn.com/uploads/chorus_image/image/54808171/Screen_Shot_2017_05_16_at_1.32.45_PM.0.png'),
   (19, 'Pikachu', 'https://i.kym-cdn.com/entries/icons/original/000/027/475/Screen_Shot_2018-10-25_at_11.02.15_AM.png'),
   (20, 'Lake Erie', 'https://greatlakes.org/wp-content/uploads/2017/10/Lake-Erie-algal-bloom-Aerial-Associates-Photography.jpg'),
   (20, 'Lake Superior', 'https://www.cleanwateraction.org/sites/default/files/images/features/water_MN_great%20lakes_Lake%20superior_Split-Rock-Lighthouse-000069674007_Full.jpg'),
   (21, 'Splash City', 'https://media.tacdn.com/media/attractions-splice-spp-674x446/07/01/2d/0c.jpg'),
   (21, 'The Splash Sisters', 'https://i.dailymail.co.uk/i/pix/2012/08/06/article-0-146959EC000005DC-587_964x636.jpg'),
   (22, 'Joy', 'https://princessofdragons.files.wordpress.com/2016/04/800px-nurse_joy.png'),
   (22, 'Joy At Work', 'http://images6.fanpop.com/image/photos/32900000/Nurse-Joy-girls-of-pokemon-32920705-342-192.jpg'),
   (23, 'Jenny', 'https://cdn.bulbagarden.net/upload/thumb/4/4d/Officer_Jenny.png/730px-Officer_Jenny.png'),
   (23, 'Jenny At Work', 'https://cdn.bulbagarden.net/upload/2/22/Jenny_Blue.png'),
   (3, 'Me', '../../database/photoDbSim/albums/Ganon-Avatar1.jpeg');

INSERT INTO holds
   (password, description, max_users, name)
VALUES
   ('d071aa602e3394db4d52ec259e9c47c5:086668bcd1f2cb9787703ef0d3311c575c47c026dc21579a0bb304459deb465104921055063c924febb48eb48c8e77fb9b3857fdf09eafa182d6b8ff324492df', 'Blue is the best color there is! Here in The Blue Boys, your favorite colors must be as follows: Blue. That''s it. All colors are welcome, but we celebrate blue hue here.', 2, 'The Blue Boys'),
   ('3453cfa33a43d5270f6235af4eb22bf5:122301ba8d0401e9c3f75990cb2b51084f592e619d3a7fdd16a3d8027da4e0bdcbae01ea0dfd7f4abcefab1bb352e35890a38c552f4c1d2ca57628b7d2dcf707', 'Castles are the best! We just can''t get enough of castles in this group. Parapets, Drawbridges, Moats, Turrets, Flying Buttresses - the list goes on! Join this hold if you''d like to stay on top of the lastest castle news!', 4, 'Castle Creeps'),
   ('b51409bc498fb7041293e6fd5b442336:48e2a684406eb6a1dac46d46faae98225b4b0000f3a0c633a65f1907710285a53c614afc5c3176652c8a5eecaf80c1eefcfe57714a90ac02b5a137815b09e2a9', 'Do you like cars? BECAUSE WE DO! All kinds of cars! Big cars to karts, we''ve got it covered in this Hold! Join us for some fast and furious conversation!', 3, 'Car Talk'),
   ('ea67983a5b69f0652d5d97eed58b9b1e:d22daa41a86ab2d9976988b416e1cd96683fc7ab740a1d940869fd9596b45626b437be9c717fa31f047ca6b69e1faaa6932f6bd55c01dbb0b16ce375141f523a', 'My Little Pony is the best show on TV, and this is a Hold that celebrates that fact! Here we share our favorite episodes and talk about what friendship means to us. Everypony is welcome!', 10, 'My Little Pony Superfans'),
   ('a0eb7f24446ba897c1b42f6cdeee1be8:10b1abf92d02c15871242e0df4ada49b57668753049f7fd42bf29446addf9947111e7c8a5bbc28cd0a8126f245004815feaf67aaf6ebe039905c56895059de77', 'Some thirst for power, and we know how to wet that whistle! Fire Flowers, Invincibility Stars, Feathers, Leaves, Master Swords, Heart Containers, Berries - WE CONSUME THEM ALL! Feel the energy!!!', 7, 'Powerup Players'),
   ('b671ce90390a25955fbefd6ab4da0190:3c8574b68c560b85593a90e18e5f468dcc00493b1b79610cb04c6a6f1d5348d0c35759cc58122a6a3876f8ffd15e9dc2bf8ebe069c5c64b41039ce6b2c6f9369', 'It can be hard for those of us who are always guided with the broken controller saved for guests and younger siblings. For those of you, the Player 2 Support Group is here. Please join this private hold for frank and safe conversation about how YOU feel.', 3, 'Supporting Players'),
   ('f01985482e19c5acd17be7708d867958:c2cd72717e42069bdf03e25019789a7b36f1454c04e8b2eda3d22d1fb47a385235f960d89fdcd96e6d226e9ebd8e61115a5b98ada627c9b374382b8206e33d5e', 'Get down and dirty with Princess Toadstool''s personal Hold! Swap recipes and secrets with the QUEEN of baking! I can increase your baking skills faster than you can get into my castle through the unguarded portcullis on the East side of my castle!', 100, 'Get Baked'),
   ('58f7b9a6380ba3ac81375caf3dc3ba59:885df95a399f54fb242c0f1d1d5de8f0bb06fd8cf9bdbd01b9d3fc8019515861444f55903b42572c88d12a4ba45a4c6e5e1075da1a4a8526c88fb0b5d969992d', 'I made this Hold to share my best catches, but I''d love to see yours too! I need every tip and trick I can get on my quest to be the very best like no one ever was! To catch them all and understand the power that''s inside of Pokemon. Join me!', 5, 'Gotta Catch ''Em All'),
   ('9f00a8902669e444f57a7a24e4f8b68f:1a05b85413a2439e29cd2edea17b94e75aad7186ac96f22e8cce3f6eb63ebc38d4cd951ea62d2157f2fba7f27bf1182e35e50ee345a701f997af5696a398f2f6', 'Oceanic Research And Study (or ORAS) for short, is the primary focus of this Hold. Please join us for stimulating coversation about the seven seas and even some larger lakes and the Pokeon that inhabit them. Off topic conversation is NOT ALLOWED, and you WILL be removed from my Hold if you break this rule.', 5, 'Water Watchers'),
   ('6bdf88204762cbad779c353eec71de2b:dc9937442afd8352ac0f397f156e4f601416943f9d5869ec137b9005008704e5f6c4d58f192889da8fdd8babbe126a47e715166a4f85b1a192c3a0a9c4791427', 'Welcome to the Legends of Rock! Here we talk about all types of sedemetary. It''s elementary! From Granite to Onyx, we investigate both regular rocks and rock pokemon, as well as finding new stragtiges for battling. Rock Facts Only (no rock music please)!!!', 10, 'Legends Of Rock'),
   ('fe818c8f331934aeb846ed0ab9fdb600:04acedf7275698a4311bf33501fcf47bd4d091be7d156e4558b13e4f4c0db45262f2361fe02c7948963ba816730efadbcbe3699b039e330e720023454db4a9a6', 'I can''t Majora''s Mask my love for my LoZ fam. They''re my Link To The Past! Wherever our adventures take us - like that weird one with the train that I can''t remember the title of - we always stay tight. My family is like a breath of the wild', 4, 'Legend Of Zelda'),
   ('7780b00132979d409bb78870b335d63a:b7efe354d588a981d38d71e00383857cfa5e4d3c6b8268ec5884333e6bc80c155f8761fd0ada192b25a81c093f52b5f3d0cfd1773fbd6bcc371490e537bbcd69', 'Mama Mia! We''re the Mario Brothers and plumbin''s our game. We''re not like the others who get all the fame! If your sink is in trouble, you can call us on the double - We''re faster than the others, you''ll be hooked on the brothers!', 3, 'Super Mario Brothers'),
   ('35c3cff513eafa132dc711d413aafcfc:2a8c0df5123dff30c46eda0d26f589e6606a22515527f9013c17babef303a91e732f816a2fbe0e4ece7885e6487b46fa1954ca04b33a024cf90ede60530e67e1', 'Electrode, Diglett, Nidoran, Mankey, Venusaur, Rattatta, Fearow, Pidgey, Seaking, Jolteon, Dragonite, Gastly, Ponyta, Vaporeon, Poliwrath, Butterfree! Venomoth, Poliwag, Nidorino, Golduck, Ivysaur, Grimer, Victreebel, Moltres, Nidoking, Farfetch''d, Abra, Jigglypuff, Kingler, Rhyhorn, Clefable, Wigglytuff', 3, 'Pokemon Red/Blue');

INSERT INTO user_holds
   (holds_user_id, holds_hold_id)
VALUES
   (1, 1),
   (1, 2),
   (1, 11),
   (2, 11),
   (3, 1),
   (3, 2),
   (3, 3),
   (3, 4),
   (3, 11),
   (4, 3),
   (5, 2),
   (5, 5),
   (5, 7),
   (5, 1),
   (5, 12),
   (6, 3),
   (6, 5),
   (6, 6),
   (6, 7),
   (6, 1),
   (6, 12),
   (7, 4),
   (8, 4),
   (9, 4),
   (10, 7),
   (10, 8),
   (10, 9),
   (10, 10),
   (10, 1);

/* QUERIES */

SELECT *
FROM users;

SELECT *
FROM posts;

SELECT *
FROM comments;

SELECT *
FROM likes;

SELECT *
FROM albums;

SELECT *
FROM photos;

SELECT *
FROM holds;

SELECT *
FROM user_holds;