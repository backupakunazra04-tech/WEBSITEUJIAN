--
-- PostgreSQL database dump
--

\restrict G2i54ndZxJ1gGYJDfWX81OjwvHcXmfnQKQJpJvpAZb6zghqmhsIrE4rfhAZldCa

-- Dumped from database version 17.11
-- Dumped by pg_dump version 19.0

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: Answer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Answer" (id, "participantId", "questionId", jawaban, "isCorrect", "nilaiEssay", "komentarGuru", "updatedAt") FROM stdin;
cmx2vqttl000f08l2ja9dqlml	cmx2voir9000208jvyuihyn98	cmx2toez5001v08jnt399465p	cmx2tof4q001y08jnrrt0p1tp	\N	\N	\N	2026-11-30 06:21:19.933
cmx2v8oz6000008l2jivjtzco	cmx2v33rr000008ighsrn7klj	cmx2n19fy00g307jw90w4vuyx	cmx2n19ll00g607jwa5wd4bds	f	\N	\N	2026-11-30 06:07:50.531
cmx2v8sxo000208l2sc5ihnty	cmx2v33rr000008ighsrn7klj	cmx2n0ioq00cl07jwkjmqw9q8	cmx2n0iuc00cn07jwjte51cuj	t	\N	\N	2026-11-30 06:07:50.745
cmx2vou0o000508ig5brxsn8s	cmx2vojfl000308jvw8k2zufj	cmx2tos8z003p08jnysvlfw61	cmx2tosel003r08jn45azyzkt	\N	\N	\N	2026-11-30 06:19:46.296
cmx2vooty000308igojny63ek	cmx2voir9000208jvyuihyn98	cmx2totfj003v08jnkoq0zzrj	cmx2totlc003x08jnnqg63rq0	\N	\N	\N	2026-11-30 06:20:01.755
cmx2vqvfv000i08l23117n352	cmx2vojfl000308jvw8k2zufj	cmx2to5hd000j08jnmd7bogba	cmx2to5my000k08jncqib3heo	\N	\N	\N	2026-11-30 06:21:21.451
cmx2vpb0z000508jvmx575zjf	cmx2vo7zh000008jvfsudgtd5	cmx2tog5f002108jnw4wp4rr9	cmx2togb0002308jn83ua40cw	t	\N	\N	2026-11-30 06:26:35.453
cmx2vptyw000708jvh67fw3bs	cmx2vo7zh000008jvfsudgtd5	cmx2to6oe000p08jnqb5zq94k	cmx2to6ty000r08jnh93muo7d	f	\N	\N	2026-11-30 06:26:35.852
cmx2vpz5a000808jvo6vft6wx	cmx2vpoqd000d08igzkil7k7r	cmx2tp0kq004v08jnx3t4hopx	cmx2tp0qb004x08jnvkm06c2m	\N	\N	\N	2026-11-30 06:20:39.598
cmx2vq1ep000a08jv61cvxp6j	cmx2vpoqd000d08igzkil7k7r	cmx2to6oe000p08jnqb5zq94k	cmx2to6ty000q08jn1zk7hi9u	\N	\N	\N	2026-11-30 06:20:42.529
cmx2vqvt4000j08l209g482xs	cmx2voir9000208jvyuihyn98	cmx2to4ar000d08jn2mc62m8e	cmx2to4gb000f08jntky9cpdf	\N	\N	\N	2026-11-30 06:21:21.928
cmx2vqyne000k08l2j6qj4gul	cmx2voir9000208jvyuihyn98	cmx2tooop003708jnw25zfhf5	cmx2toou9003908jnf6vjdy91	\N	\N	\N	2026-11-30 06:21:25.61
cmx2vr8nx001608igd3c2xowu	cmx2voir9000208jvyuihyn98	cmx2tp43l005d08jnamptap9w	cmx2tp495005e08jn3ojuu650,cmx2tp495005h08jnyp7zon7w	\N	\N	\N	2026-11-30 06:21:45.74
cmx2vru8e002008igioqq1yck	cmx2vpkom000c08ig9cq8p03u	cmx2tp5cb005j08jnbv8ai222	cmx2tp5hv005k08jn6b6ic10l:true,cmx2tp5hv005m08jnc7b09j9c:true,cmx2tp5hv005l08jnzodyavbq:true	\N	\N	\N	2026-11-30 06:22:44.243
cmx2vrhq0001708ig2ju7szil	cmx2voir9000208jvyuihyn98	cmx2toa8a001708jnv648dmj1	cmx2toadv001808jnzkv8kkq2	\N	\N	\N	2026-11-30 06:21:50.328
cmx2vsqhz000w08l2swd2omam	cmx2vsdpu001w08jvrs6wf8od	cmx2to6oe000p08jnqb5zq94k	cmx2to6ty000q08jn1zk7hi9u	\N	\N	\N	2026-11-30 06:24:29.982
cmx2vr2gf000l08igs9jzckqy	cmx2voir9000208jvyuihyn98	cmx2to7vc000v08jn74xpnoj6	cmx2to80w001008jnjp6gxp14	\N	\N	\N	2026-11-30 06:21:30.543
cmx2voi26000108jvn9ywsdiu	cmx2vo7zh000008jvfsudgtd5	cmx2tovu7004708jn1xvo8380	cmx2tovzr004a08jn2thsd2w4	f	\N	\N	2026-11-30 06:26:34.257
cmx2vr4qn000o08igw1shj0si	cmx2voir9000208jvyuihyn98	cmx2tog5f002108jnw4wp4rr9	cmx2togb0002308jn83ua40cw	\N	\N	\N	2026-11-30 06:21:33.503
cmx2vrtti001w08igkck22tgs	cmx2voir9000208jvyuihyn98	cmx2tp6ji005n08jnfkwam0te	cmx2tp6p2005q08jnrlqehxcr:true,cmx2tp6p2005p08jn30hg2eq9:false,cmx2tp6p2005o08jncziwud70:true	\N	\N	\N	2026-11-30 06:22:08.133
cmx2vqer1000t08jv3taqrp3s	cmx2vo7zh000008jvfsudgtd5	cmx2toulx004108jnli62xmji	cmx2tourj004408jn7h15pvrl	t	\N	\N	2026-11-30 06:26:37.247
cmx2vraso000z08jvt7tfxsmh	cmx2vpkom000c08ig9cq8p03u	cmx2toa8a001708jnv648dmj1	cmx2toadv001808jnzkv8kkq2	\N	\N	\N	2026-11-30 06:21:41.352
cmx2vryqq002n08ig72vszzsg	cmx2voir9000208jvyuihyn98	cmx2tp1q5005108jnwsdayjmg	cmx2tp1vq005608jnp64z2lim	\N	\N	\N	2026-11-30 06:22:12.386
cmx2vs26h001s08jvxhzwerjk	cmx2voir9000208jvyuihyn98	cmx2tobf0001d08jnw39v7vvz	cmx2tobkl001g08jnxr8n78li	\N	\N	\N	2026-11-30 06:22:16.841
cmx2vs4dc001u08jvpau5czac	cmx2voir9000208jvyuihyn98	cmx2toy8x004j08jndo27h8mw	cmx2toyeh004k08jne1bljyy7	\N	\N	\N	2026-11-30 06:22:19.68
cmx2vq5g9000108l2pbdcox8s	cmx2vojfl000308jvw8k2zufj	cmx2tp7p2005r08jnlta8rxon	biji,akar,kayu,daun,buah	\N	\N	\N	2026-11-30 06:20:59.622
cmx2vqlrf000c08l2tjc9mit3	cmx2vojfl000308jvw8k2zufj	cmx2to6oe000p08jnqb5zq94k	cmx2to6ty000q08jn1zk7hi9u	\N	\N	\N	2026-11-30 06:21:15.568
cmx2vs6as002q08ignfjy39yn	cmx2voir9000208jvyuihyn98	cmx2to6oe000p08jnqb5zq94k	cmx2to6ty000q08jn1zk7hi9u	\N	\N	\N	2026-11-30 06:22:22.18
cmx2vsjg5003508ignrhq0lsq	cmx2voir9000208jvyuihyn98	cmx2tonij003108jnuvhoblt9	cmx2tonof003208jnzhc52493	\N	\N	\N	2026-11-30 06:22:39.221
cmx2vsncw000u08l2d8oa2vvg	cmx2vs2u1001t08jvu97xdqdt	cmx2to921001108jndb15i8cd	cmx2to97l001308jn9terpzj1	\N	\N	\N	2026-11-30 06:22:44.288
cmx2vs9hb002s08igix9dnh1g	cmx2voir9000208jvyuihyn98	cmx2tox29004d08jnetzbgmio	cmx2tox7u004g08jnu32dx83j	\N	\N	\N	2026-11-30 06:22:26.303
cmx2vrm8o001e08jvnv1c2pb9	cmx2vo7zh000008jvfsudgtd5	cmx2tol3k002p08jnjnpfamr6	cmx2tol94002q08jnxzxdeqbj	t	\N	\N	2026-11-30 06:26:38.044
cmx2vsb35002t08igjg11xp4n	cmx2voir9000208jvyuihyn98	cmx2tods1001p08jn5uhytgss	cmx2todxl001q08jnxb7guf6u	\N	\N	\N	2026-11-30 06:22:28.385
cmx2vskc3000r08l2ven3x5sz	cmx2vs2u1001t08jvu97xdqdt	cmx2to35b000708jn1pdbfpt8	cmx2to3av000808jn2qwjlhye	\N	\N	\N	2026-11-30 06:22:40.371
cmx2vrlbl001k08igmf4j07pf	cmx2voir9000208jvyuihyn98	cmx2tozfd004p08jnkac1vyso	cmx2tozkx004r08jnuginu1h7	\N	\N	\N	2026-11-30 06:21:54.993
cmx2vsmk1000s08l2hxmhyug5	cmx2voir9000208jvyuihyn98	cmx2tp0kq004v08jnx3t4hopx	cmx2tp0qb004y08jnbi4u9buc	\N	\N	\N	2026-11-30 06:22:43.249
cmx2vsrxp000x08l28rj89l91	cmx2vs2u1001t08jvu97xdqdt	cmx2tojy3002j08jnra7xz63w	cmx2tok3n002k08jny9025qv4	\N	\N	\N	2026-11-30 06:22:50.221
cmx2vsspf000z08l2e6jb4l0m	cmx2voir9000208jvyuihyn98	cmx2tol3k002p08jnjnpfamr6	cmx2tol94002r08jn23esj69e	\N	\N	\N	2026-11-30 06:22:51.219
cmx2von4u000208ig5nuynlqf	cmx2vo7zh000008jvfsudgtd5	cmx2to35b000708jn1pdbfpt8	cmx2to3av000808jn2qwjlhye	t	\N	\N	2026-11-30 06:26:34.457
cmx2vovsa000608igb21sm1a1	cmx2vo7zh000008jvfsudgtd5	cmx2toiqs002d08jn2lu5w2b6	cmx2toiwc002f08jnm6r78dnw	t	\N	\N	2026-11-30 06:26:34.855
cmx2vp18k000408jvo0vnravl	cmx2vo7zh000008jvfsudgtd5	cmx2tobf0001d08jnw39v7vvz	cmx2tobkl001f08jna5myqedg	f	\N	\N	2026-11-30 06:26:35.055
cmx2vp7hi000808ig1yj2bb6o	cmx2vo7zh000008jvfsudgtd5	cmx2tp2wk005708jnv1o4tm6y	cmx2tp324005808jnfve91m45,cmx2tp324005a08jnc4h5da6u,cmx2tp324005b08jndyfqufoo	t	\N	\N	2026-11-30 06:26:35.254
cmx2vpivs000b08ig6n2djvdm	cmx2vo7zh000008jvfsudgtd5	cmx2topvb003d08jngwwfw8d3	cmx2toq0w003f08jn54ade1qd	t	\N	\N	2026-11-30 06:26:35.652
cmx2vpx2y000e08igkcsgisee	cmx2vo7zh000008jvfsudgtd5	cmx2tohg1002708jncm16530j	cmx2tohll002a08jn5gti5pj3	t	\N	\N	2026-11-30 06:26:36.052
cmx2vpzjy000908jvdihgydyr	cmx2vo7zh000008jvfsudgtd5	cmx2to1z4000108jnzr6sm9xa	cmx2to24u000508jng78w6igq	f	\N	\N	2026-11-30 06:26:36.251
cmx2vq4af000008l21szudu8f	cmx2vo7zh000008jvfsudgtd5	cmx2tonij003108jnuvhoblt9	cmx2tonof003208jnzhc52493	t	\N	\N	2026-11-30 06:26:36.45
cmx2vsf4c001x08jvni1dvt6p	cmx2vo7zh000008jvfsudgtd5	cmx2to4ar000d08jn2mc62m8e	cmx2to4gb000f08jntky9cpdf	t	\N	\N	2026-11-30 06:26:36.649
cmx2vqa9d000608l2zs0ngcng	cmx2vo7zh000008jvfsudgtd5	cmx2tocko001j08jnc1fqn3wa	cmx2tocq8001k08jnh4326kd7	f	\N	\N	2026-11-30 06:26:36.849
cmx2vr0rt000l08l2qmxj30kt	cmx2vo7zh000008jvfsudgtd5	cmx2to921001108jndb15i8cd	cmx2to97l001208jnfxotymr5	f	\N	\N	2026-11-30 06:26:37.048
cmx2vqq4p000f08ig1xuljni1	cmx2vo7zh000008jvfsudgtd5	cmx2tooop003708jnw25zfhf5	cmx2toou9003808jni1ozs12r	t	\N	\N	2026-11-30 06:26:37.447
cmx2vqtd9000e08l2mwuaiwzn	cmx2vo7zh000008jvfsudgtd5	cmx2tojy3002j08jnra7xz63w	cmx2tok3n002k08jny9025qv4	f	\N	\N	2026-11-30 06:26:37.646
cmx2vs5tk002o08igad7j6wdu	cmx2vo7zh000008jvfsudgtd5	cmx2tp5cb005j08jnbv8ai222	cmx2tp5hv005l08jnzodyavbq:false,cmx2tp5hv005m08jnc7b09j9c:true,cmx2tp5hv005k08jn6b6ic10l:true	t	\N	\N	2026-11-30 06:26:37.845
cmx2vsutf001008l2jkc23sp4	cmx2voir9000208jvyuihyn98	cmx2tojy3002j08jnra7xz63w	cmx2tok3n002l08jnrnn7mn4p	\N	\N	\N	2026-11-30 06:22:53.955
cmx2vtx9t003s08ig9xb6wiay	cmx2vsdpu001w08jvrs6wf8od	cmx2tp2wk005708jnv1o4tm6y	cmx2tp324005808jnfve91m45,cmx2tp324005c08jnz0nmrazb	\N	\N	\N	2026-11-30 06:23:46.609
cmx2vszab001608l2o7fhjb4w	cmx2vo7zh000008jvfsudgtd5	cmx2toa8a001708jnv648dmj1	cmx2toadv001808jnzkv8kkq2	f	\N	\N	2026-11-30 06:26:38.442
cmx2vswmv001408l2c2fau58s	cmx2vpkom000c08ig9cq8p03u	cmx2tox29004d08jnetzbgmio	cmx2tox7u004g08jnu32dx83j	\N	\N	\N	2026-11-30 06:22:56.311
cmx2vsxz8001508l2zzesvfgr	cmx2voir9000208jvyuihyn98	cmx2tohg1002708jncm16530j	cmx2tohll002a08jn5gti5pj3	\N	\N	\N	2026-11-30 06:22:58.052
cmx2vt1ae003708ig3j83y704	cmx2vs69w002p08igm64btboq	cmx2n0f5m00c307jwt43u0ie1	cmx2n0fb900c407jwfj4miss5	\N	\N	\N	2026-11-30 06:23:02.342
cmx2vr15n000m08l2laogey0h	cmx2vojfl000308jvw8k2zufj	cmx2tp9se005t08jnnk51fta0	Persatuan dan kesatuan sangat penting karena Indonesia merupakan negara yang sangat majemuk dengan keberagaman suku, agama, ras, bahasa, dan budaya. Tanpa adanya persatuan dan kesatuan, perbedaan tersebut berpotensi memicu konflik dan perpecahan bangsa.	\N	\N	\N	2026-11-30 06:23:09.098
cmx2vt8fi001708l2dqrjmz6n	cmx2vsdpu001w08jvrs6wf8od	cmx2tos8z003p08jnysvlfw61	cmx2tosel003t08jns3z1ze0y	\N	\N	\N	2026-11-30 06:23:11.598
cmx2vt9u8001808l2cd8u01ev	cmx2vpkom000c08ig9cq8p03u	cmx2to35b000708jn1pdbfpt8	cmx2to3av000908jny4ogvk3m	\N	\N	\N	2026-11-30 06:23:13.424
cmx2vtzga003t08igrlf0l7t1	cmx2vs2u1001t08jvu97xdqdt	cmx2tonij003108jnuvhoblt9	cmx2tonof003208jnzhc52493	\N	\N	\N	2026-11-30 06:23:46.618
cmx2vt1kd003908iguvfs8qpo	cmx2voir9000208jvyuihyn98	cmx2tp5cb005j08jnbv8ai222	cmx2tp5hv005m08jnc7b09j9c:true,cmx2tp5hv005l08jnzodyavbq:false,cmx2tp5hv005k08jn6b6ic10l:true	\N	\N	\N	2026-11-30 06:23:19.079
cmx2vuvhk000607jwpsnf01mw	cmx2vs2u1001t08jvu97xdqdt	cmx2tozfd004p08jnkac1vyso	cmx2tozkx004r08jnuginu1h7	\N	\N	\N	2026-11-30 06:24:31.012
cmx2vu2uy001y08l2pw28k4qe	cmx2vs2u1001t08jvu97xdqdt	cmx2toy8x004j08jndo27h8mw	cmx2toyeh004k08jne1bljyy7	\N	\N	\N	2026-11-30 06:23:51.034
cmx2vtd59002108jv00rjszz5	cmx2vs2u1001t08jvu97xdqdt	cmx2tp2wk005708jnv1o4tm6y	cmx2tp324005b08jndyfqufoo,cmx2tp324005908jnyrt6px23,cmx2tp324005a08jnc4h5da6u,cmx2tp324005808jnfve91m45	\N	\N	\N	2026-11-30 06:23:20.039
cmx2vtg6f001h08l2duajycn5	cmx2voir9000208jvyuihyn98	cmx2to1z4000108jnzr6sm9xa	cmx2to24u000508jng78w6igq	\N	\N	\N	2026-11-30 06:23:21.639
cmx2vtbw9002008jv3o2tzj6u	cmx2vojfl000308jvw8k2zufj	cmx2tocko001j08jnc1fqn3wa	cmx2tocq8001n08jn2brpuxjq	\N	\N	\N	2026-11-30 06:23:23.256
cmx2vtsnh001o08l2zhvfgegg	cmx2vo7zh000008jvfsudgtd5	cmx2tombg002v08jnnq9zepeb	cmx2tomh0002w08jnwv54pjx5	t	\N	\N	2026-11-30 06:26:39.439
cmx2vtg05001g08l280sus7ut	cmx2vpkom000c08ig9cq8p03u	cmx2tp6ji005n08jnfkwam0te	cmx2tp6p2005p08jn30hg2eq9:true,cmx2tp6p2005q08jnrlqehxcr:false,cmx2tp6p2005o08jncziwud70:true	\N	\N	\N	2026-11-30 06:23:24.912
cmx2vtkg3003i08ig1z3z7h34	cmx2vsdpu001w08jvrs6wf8od	cmx2tonij003108jnuvhoblt9	cmx2tonof003208jnzhc52493	\N	\N	\N	2026-11-30 06:23:27.863
cmx2vu6dc002508jviw84li6c	cmx2vs2u1001t08jvu97xdqdt	cmx2tooop003708jnw25zfhf5	cmx2toou9003808jni1ozs12r	\N	\N	\N	2026-11-30 06:23:55.584
cmx2vtfmo001f08l20skuprty	cmx2vs69w002p08igm64btboq	cmx2msg5w002t08le0riakyiv	cmx2msgbe002v08lec8llxe71	\N	\N	\N	2026-11-30 06:23:30.215
cmx2vtopf003l08ig7qv4a9hg	cmx2vpkom000c08ig9cq8p03u	cmx2toy8x004j08jndo27h8mw	cmx2toyeh004k08jne1bljyy7	\N	\N	\N	2026-11-30 06:23:32.691
cmx2vtqq1001m08l213qrs77x	cmx2vsdpu001w08jvrs6wf8od	cmx2tocko001j08jnc1fqn3wa	cmx2tocq8001k08jnh4326kd7	\N	\N	\N	2026-11-30 06:23:36.935
cmx2vtsm4001n08l2dyzg9b7f	cmx2vt11b003608iglc6l1zck	cmx2toy8x004j08jndo27h8mw	cmx2toyeh004k08jne1bljyy7	\N	\N	\N	2026-11-30 06:23:37.756
cmx2vtsow001p08l2di7upbzy	cmx2vs2u1001t08jvu97xdqdt	cmx2tohg1002708jncm16530j	cmx2tohll002a08jn5gti5pj3	\N	\N	\N	2026-11-30 06:23:37.856
cmx2vtv4m003o08igcg92r80u	cmx2vs2u1001t08jvu97xdqdt	cmx2tog5f002108jnw4wp4rr9	cmx2togb0002308jn83ua40cw	\N	\N	\N	2026-11-30 06:23:41.014
cmx2vtx78003r08igvqe7jv0x	cmx2vpkom000c08ig9cq8p03u	cmx2topvb003d08jngwwfw8d3	cmx2toq0w003e08jnw0wr7o5x	\N	\N	\N	2026-11-30 06:23:43.7
cmx2vtxp9001q08l24g9xia1m	cmx2vs69w002p08igm64btboq	cmx2ms1el000t08lev4iy64yc	cmx2ms1k4000u08leum3fdfv5	\N	\N	\N	2026-11-30 06:23:44.349
cmx2vusau004908igp912zw3m	cmx2vtw59003q08igczt6wdz8	cmx2ms1el000t08lev4iy64yc	cmx2ms1k4000u08leum3fdfv5	\N	\N	\N	2026-11-30 06:24:24.006
cmx2vupqx000207jwggtiov07	cmx2vs2u1001t08jvu97xdqdt	cmx2tp1q5005108jnwsdayjmg	cmx2tp1vq005608jnp64z2lim,cmx2tp1vq005408jnuuhhmp2m,cmx2tp1vq005208jn35acafni	\N	\N	\N	2026-11-30 06:24:24.786
cmx2vuvbe000507jw3l7dfsxd	cmx2vojfl000308jvw8k2zufj	cmx2tovu7004708jn1xvo8380	cmx2tovzr004908jnz20ravyn	\N	\N	\N	2026-11-30 06:24:27.914
cmx2vuep2002n08jvre08dsev	cmx2vtz98001t08l2fwjokx1i	cmx2tojy3002j08jnra7xz63w	cmx2tok3n002k08jny9025qv4	\N	\N	\N	2026-11-30 06:24:06.374
cmx2vukts004108igcftec5yf	cmx2vtw59003q08igczt6wdz8	cmx2n0f5m00c307jwt43u0ie1	cmx2n0fb900c407jwfj4miss5	\N	\N	\N	2026-11-30 06:24:14.32
cmx2vsvt4001208l2nhn4sjq9	cmx2vo7zh000008jvfsudgtd5	cmx2tp1q5005108jnwsdayjmg	cmx2tp1vq005408jnuuhhmp2m,cmx2tp1vq005608jnp64z2lim,cmx2tp1vq005208jn35acafni	t	\N	\N	2026-11-30 06:26:38.243
cmx2vu8fj002708jv2k49b0xd	cmx2vs69w002p08igm64btboq	cmx2mst2j004h08lejh71vfo1	cmx2mst81004k08le475utcfg	\N	\N	\N	2026-11-30 06:24:01.84
cmx2vukv8002r08l2119pgr0m	cmx2vo7zh000008jvfsudgtd5	cmx2to5hd000j08jnmd7bogba	cmx2to5my000k08jncqib3heo	t	\N	\N	2026-11-30 06:26:40.037
cmx2vuoav000107jwxbxsc40y	cmx2vtw59003q08igczt6wdz8	cmx2msg5w002t08le0riakyiv	cmx2msgbe002u08ler5hboast	\N	\N	\N	2026-11-30 06:24:18.823
cmx2vui92002r08jvqi9wbpcs	cmx2vs2u1001t08jvu97xdqdt	cmx2to4ar000d08jn2mc62m8e	cmx2to4gb000f08jntky9cpdf	\N	\N	\N	2026-11-30 06:24:10.982
cmx2vupzp000307jw8p4n4io6	cmx2vtvd7003p08igempm92u6	cmx2msqon004508le8agy8i9r	cmx2msqu5004708len2baz6ls	\N	\N	\N	2026-11-30 06:24:21.013
cmx2vt1gv003808ig1whiuqf0	cmx2vsdpu001w08jvrs6wf8od	cmx2toa8a001708jnv648dmj1	cmx2toadv001c08jnkrzzqavi	\N	\N	\N	2026-11-30 06:24:51.452
cmx2vuwfv000807jwi6bag87t	cmx2vtvd7003p08igempm92u6	cmx2ms1el000t08lev4iy64yc	cmx2ms1k4000u08leum3fdfv5	\N	\N	\N	2026-11-30 06:24:29.371
cmx2vuxz3000c07jw2phozru2	cmx2vtw59003q08igczt6wdz8	cmx2mso38003t08le2zdc0wa3	cmx2mso8q003y08leww5j6vhf	\N	\N	\N	2026-11-30 06:24:31.359
cmx2vv0nf004e08ig81o83zaw	cmx2vs2u1001t08jvu97xdqdt	cmx2tods1001p08jn5uhytgss	cmx2todxl001q08jnxb7guf6u	\N	\N	\N	2026-11-30 06:24:34.827
cmx2vt6ki003e08ig5i055war	cmx2vo7zh000008jvfsudgtd5	cmx2tos8z003p08jnysvlfw61	cmx2tosel003u08jncj6es6wv	f	\N	\N	2026-11-30 06:26:38.642
cmx2vtaxe001908l2r3f2o7ha	cmx2vo7zh000008jvfsudgtd5	cmx2toy8x004j08jndo27h8mw	cmx2toyeh004k08jne1bljyy7	t	\N	\N	2026-11-30 06:26:38.841
cmx2vtgo2002308jvf2siq6qc	cmx2vo7zh000008jvfsudgtd5	cmx2tox29004d08jnetzbgmio	cmx2tox7u004g08jnu32dx83j	t	\N	\N	2026-11-30 06:26:39.041
cmx2vu0ub001v08l2jr4apvbn	cmx2vo7zh000008jvfsudgtd5	cmx2tp6ji005n08jnfkwam0te	cmx2tp6p2005o08jncziwud70:true,cmx2tp6p2005p08jn30hg2eq9:false,cmx2tp6p2005q08jnrlqehxcr:true	t	\N	\N	2026-11-30 06:26:39.24
cmx2vun3t000007jwphxo3svu	cmx2vo7zh000008jvfsudgtd5	cmx2tor1s003j08jnu1twjxkm	cmx2tor7f003l08jnz5p1nhfj	t	\N	\N	2026-11-30 06:26:39.638
cmx2vu9uv002a08jvk1i27bdr	cmx2vo7zh000008jvfsudgtd5	cmx2tp43l005d08jnamptap9w	cmx2tp495005g08jnhy97tjb7,cmx2tp495005i08jnnpvcu1ey	f	\N	\N	2026-11-30 06:26:39.838
cmx2vuyn6004d08igrtat6dhi	cmx2vo7zh000008jvfsudgtd5	cmx2tp0kq004v08jnx3t4hopx	cmx2tp0qb004y08jnbi4u9buc	t	\N	\N	2026-11-30 06:26:40.237
cmx2vv2ud002u08jv712uonkt	cmx2vs2u1001t08jvu97xdqdt	cmx2tor1s003j08jnu1twjxkm	cmx2tor7f003l08jnz5p1nhfj	\N	\N	\N	2026-11-30 06:24:37.669
cmx2vv30q002y08jvm6lozhaq	cmx2vtw59003q08igczt6wdz8	cmx2msrwl004b08lev0mlnukh	cmx2mss23004e08lemm9u6h3f	\N	\N	\N	2026-11-30 06:24:37.898
cmx2vv1hs004f08igacpskrun	cmx2vtz98001t08l2fwjokx1i	cmx2tp8r9005s08jnxy9ab541	3 faktor yang mempengaruhi pertumbuhan negara ada, kestabilan ekonomi masyarakat, kesejahteraan hidup masyarakat, pemerataan lowongan kerja. 	\N	\N	\N	2026-11-30 06:26:22.212
cmx2vv2nu004i08igmkba2oxb	cmx2vo7zh000008jvfsudgtd5	cmx2tozfd004p08jnkac1vyso	cmx2tozkx004r08jnuginu1h7	t	\N	\N	2026-11-30 06:26:40.436
cmx2vv5yg004r08ig30flrjgv	cmx2vs2u1001t08jvu97xdqdt	cmx2to6oe000p08jnqb5zq94k	cmx2to6ty000q08jn1zk7hi9u	\N	\N	\N	2026-11-30 06:24:41.704
cmx2vv6s6004y08ig548ov48a	cmx2vo7zh000008jvfsudgtd5	cmx2toez5001v08jnt399465p	cmx2tof4q001y08jnrrt0p1tp	t	\N	\N	2026-11-30 06:26:40.635
cmx2vvf0e005908ig45n9a598	cmx2vo7zh000008jvfsudgtd5	cmx2totfj003v08jnkoq0zzrj	cmx2totlc003x08jnnqg63rq0	t	\N	\N	2026-11-30 06:26:40.834
cmx2vvk5q000g07jwhvmsbkj7	cmx2vo7zh000008jvfsudgtd5	cmx2tods1001p08jn5uhytgss	cmx2todxl001q08jnxb7guf6u	t	\N	\N	2026-11-30 06:26:41.033
cmx2vvrxc001407jw2cmzy0m5	cmx2vo7zh000008jvfsudgtd5	cmx2tp7p2005r08jnlta8rxon	.	f	\N	\N	2026-11-30 06:26:41.232
cmx2vvo7p000v07jwjqfj88qg	cmx2vo7zh000008jvfsudgtd5	cmx2tpat3005u08jnqqwurc1e	.	f	\N	\N	2026-11-30 06:26:41.432
cmx2vvtxz001f07jw6xtge68m	cmx2vo7zh000008jvfsudgtd5	cmx2tpbuh005v08jn0ll4dcz8	.	f	\N	\N	2026-11-30 06:26:41.631
cmx2vw159003c08jvx2ppf052	cmx2vo7zh000008jvfsudgtd5	cmx2tp8r9005s08jnxy9ab541	.	f	\N	\N	2026-11-30 06:26:41.832
cmx2vw6kv006108igevj7nvdf	cmx2vo7zh000008jvfsudgtd5	cmx2tp9se005t08jnnk51fta0	.	f	\N	\N	2026-11-30 06:26:42.031
cmx2vvqr3000y07jwcnudngtn	cmx2vs2u1001t08jvu97xdqdt	cmx2toa8a001708jnv648dmj1	cmx2toadv001808jnzkv8kkq2	\N	\N	\N	2026-11-30 06:25:08.655
cmx2vvfgs005a08ig8xxdfx2x	cmx2vs2u1001t08jvu97xdqdt	cmx2tovu7004708jn1xvo8380	cmx2tovzr004908jnz20ravyn	\N	\N	\N	2026-11-30 06:24:54.028
cmx2vvllt000h07jw8eoy4d9y	cmx2vs2u1001t08jvu97xdqdt	cmx2tombg002v08jnnq9zepeb	cmx2tomh0002w08jnwv54pjx5	\N	\N	\N	2026-11-30 06:25:03.464
cmx2vvv1o005z08ig7yzifhjt	cmx2vvenm005808igxm91hwb9	cmx2n0m8q00d307jwubyai6vi	cmx2n0mec00d407jwdajqn27t	\N	\N	\N	2026-11-30 06:25:14.22
cmx2vvyrp006008igs61wcyps	cmx2vsdpu001w08jvrs6wf8od	cmx2tombg002v08jnnq9zepeb	cmx2tomh0002w08jnwv54pjx5	\N	\N	\N	2026-11-30 06:25:19.045
cmx2vw72q006208igs99wci04	cmx2vvpiv005q08igm6ezld10	cmx2mddyt007q07jw9btf8fyu	cmx2mde4f007t07jwz4c5njz9	\N	\N	\N	2026-11-30 06:25:29.81
cmx2vwarf006408iga14uw3rv	cmx2vvenm005808igxm91hwb9	cmx2msqon004508le8agy8i9r	cmx2msqu5004708len2baz6ls	\N	\N	\N	2026-11-30 06:25:34.587
cmx2vwc7h006708ig07pj171l	cmx2vvpiv005q08igm6ezld10	cmx2md6uu006q07jw70t98y6w	cmx2md70g006t07jwoq9o9tjj	\N	\N	\N	2026-11-30 06:25:36.461
cmx2vwdjg006808igil6u87au	cmx2vvenm005808igxm91hwb9	cmx2n0uvm00e907jw163oozk2	cmx2n0v1800ea07jw3t62etfy	\N	\N	\N	2026-11-30 06:25:38.188
cmx2vyu12006808jvrgvw1598	cmx2vyfc3005z08jv35a3n20m	cmx2to7vc000v08jn74xpnoj6	cmx2to80w000y08jnl8uetvmo	\N	\N	\N	2026-11-30 06:27:33.829
cmx2vwkhc001p07jwtcx0ia1q	cmx2vvpiv005q08igm6ezld10	cmx2mdz8h00ak07jwcid0c7u2	cmx2mdze300am07jwioc2pdg3	\N	\N	\N	2026-11-30 06:25:48.348
cmx2vwpjo002007jwq4yh54k8	cmx2vvenm005808igxm91hwb9	cmx2n19fy00g307jw90w4vuyx	cmx2n19lk00g407jwycrmf6av	\N	\N	\N	2026-11-30 06:25:53.748
cmx2vwqrk002807jwvhsp8k3o	cmx2vvenm005808igxm91hwb9	cmx2n0omh00df07jwwz1bgvi7	cmx2n0os300di07jwzmroqozv	\N	\N	\N	2026-11-30 06:25:55.328
cmx2vwsrw004208jvm7sfn3n2	cmx2vvpiv005q08igm6ezld10	cmx2md4j7006e07jw7owv243g	cmx2md4ot006f07jwppbeo2pg	\N	\N	\N	2026-11-30 06:25:57.932
cmx2vwx6u004408jvyinxgnrj	cmx2vsdpu001w08jvrs6wf8od	cmx2to1z4000108jnzr6sm9xa	cmx2to24u000508jng78w6igq	\N	\N	\N	2026-11-30 06:26:03.654
cmx2vwxzc004508jv5sd2o5o2	cmx2vvpiv005q08igm6ezld10	cmx2mdwtn00a807jwknn3po7l	cmx2mdwz800ab07jwccno004k	\N	\N	\N	2026-11-30 06:26:04.68
cmx2vywl2003a07jwq8j4pksi	cmx2vyfc3005z08jv35a3n20m	cmx2to4ar000d08jn2mc62m8e	cmx2to4gb000f08jntky9cpdf	\N	\N	\N	2026-11-30 06:27:36.182
cmx2vyybp003b07jwfsk5wtrg	cmx2vyfc3005z08jv35a3n20m	cmx2toulx004108jnli62xmji	cmx2tourj004408jn7h15pvrl	\N	\N	\N	2026-11-30 06:27:38.437
cmx2w000x007108jv4tt55baz	cmx2vxxdh005g08jvooaieuzb	cmx2tods1001p08jn5uhytgss	cmx2todxl001q08jnxb7guf6u	t	\N	\N	2026-11-30 06:30:16.355
cmx2vz1kb003f07jwk9vrajn2	cmx2vydt7005x08jvkgfc0qjc	cmx2toulx004108jnli62xmji	cmx2tourj004408jn7h15pvrl	\N	\N	\N	2026-11-30 06:27:42.635
cmx2vyzlb003d07jwdb3qp8at	cmx2vvpiv005q08igm6ezld10	cmx2me58r00be07jw3m8flat7	cmx2me5ec00bh07jwxu6dyyul:true,cmx2me5ec00bg07jwmklc9850:false,cmx2me5ec00bf07jwo0xqweqo:true	\N	\N	\N	2026-11-30 06:27:44.821
cmx2vz61q006b08jvhvbmbci2	cmx2vymfn006208jv1k3ptlof	cmx2mdaer007807jwp5ikk01k	cmx2mdakd007a07jw9zur8ygk	\N	\N	\N	2026-11-30 06:27:48.446
cmx2vxyn8003607jw07v4hd7y	cmx2vxko3003107jwkj4cpi5j	cmx2tobf0001d08jnw39v7vvz	cmx2tobkl001g08jnxr8n78li	\N	\N	\N	2026-11-30 06:26:52.196
cmx2vzy9l007008jv19j6haoi	cmx2vymfn006208jv1k3ptlof	cmx2me58r00be07jw3m8flat7	cmx2me5ec00bh07jwxu6dyyul:false,cmx2me5ec00bg07jwmklc9850:false,cmx2me5ec00bf07jwo0xqweqo:true	\N	\N	\N	2026-11-30 06:28:32.839
cmx2w06l9003i07jwqfi20fbc	cmx2vydt7005x08jvkgfc0qjc	cmx2to4ar000d08jn2mc62m8e	cmx2to4gb000f08jntky9cpdf	\N	\N	\N	2026-11-30 06:28:35.805
cmx2vz8wh006f08jvkdfquwt1	cmx2vydt7005x08jvkgfc0qjc	cmx2tp1q5005108jnwsdayjmg	cmx2tp1vq005608jnp64z2lim,cmx2tp1vq005208jn35acafni,cmx2tp1vq005408jnuuhhmp2m	\N	\N	\N	2026-11-30 06:27:54.657
cmx2vxar0003c08l2fhiot6xo	cmx2vvpiv005q08igm6ezld10	cmx2mdhk1008807jwmqwpdffl	cmx2mdhpn008a07jwpawhnqf9	\N	\N	\N	2026-11-30 06:26:21.228
cmx2vz6q0006c08jvzptfbfd2	cmx2vyfc3005z08jv35a3n20m	cmx2tp43l005d08jnamptap9w	cmx2tp495005g08jnhy97tjb7,cmx2tp495005e08jn3ojuu650	\N	\N	\N	2026-11-30 06:28:18.252
cmx2vzugg006w08jv3aatik09	cmx2vydt7005x08jvkgfc0qjc	cmx2to7vc000v08jn74xpnoj6	cmx2to80w000y08jnl8uetvmo	\N	\N	\N	2026-11-30 06:28:20.08
cmx2vu9tl002908jvy836pw1w	cmx2vpkom000c08ig9cq8p03u	cmx2tp9se005t08jnnk51fta0	persatuan dan kesatuan sangat penting bagi bangsa indonesia 	\N	\N	\N	2026-11-30 06:26:22.019
cmx2vx8d1004o08jvqwqoiycq	cmx2vsdpu001w08jvrs6wf8od	cmx2tp6ji005n08jnfkwam0te	cmx2tp6p2005p08jn30hg2eq9:true,cmx2tp6p2005o08jncziwud70:true,cmx2tp6p2005q08jnrlqehxcr:false	\N	\N	\N	2026-11-30 06:26:22.785
cmx2vxf39004y08jvg7f951s0	cmx2vvpiv005q08igm6ezld10	cmx2mdcs9007k07jwt6moqe72	cmx2mdcxv007l07jwpzovtt7w	\N	\N	\N	2026-11-30 06:26:26.853
cmx2vwwic004308jv1jgsvbqc	cmx2vwhvr001j07jwubvgdfnr	cmx2md0vj005w07jwonx8e6v9	cmx2md115005y07jw2i4hanvj	f	\N	\N	2026-11-30 06:26:27.053
cmx2voqoo000408ighxxo5l0h	cmx2vo7zh000008jvfsudgtd5	cmx2to7vc000v08jn74xpnoj6	cmx2to80w000y08jnl8uetvmo	t	\N	\N	2026-11-30 06:26:34.656
cmx2vzw32006x08jvb4zxnnao	cmx2vvpiv005q08igm6ezld10	cmx2me3zp00b807jwr7qz1ngk	cmx2me45b00bb07jwiqz8qon2	\N	\N	\N	2026-11-30 06:28:22.19
cmx2vzw5g006y08jv17uwht6z	cmx2vydt7005x08jvkgfc0qjc	cmx2toiqs002d08jn2lu5w2b6	cmx2toiwc002f08jnm6r78dnw	\N	\N	\N	2026-11-30 06:28:22.276
cmx2vzwl2006z08jvg3akijtk	cmx2vyfc3005z08jv35a3n20m	cmx2tozfd004p08jnkac1vyso	cmx2tozkx004r08jnuginu1h7	\N	\N	\N	2026-11-30 06:28:22.838
cmx2vzndj006p08jv7aeyx1av	cmx2vydt7005x08jvkgfc0qjc	cmx2tp0kq004v08jnx3t4hopx	cmx2tp0qb004w08jnhgx3tx5i	\N	\N	\N	2026-11-30 06:28:10.903
cmx2w072s003j07jww0w0z9e2	cmx2vyfc3005z08jv35a3n20m	cmx2toy8x004j08jndo27h8mw	cmx2toyeh004k08jne1bljyy7	\N	\N	\N	2026-11-30 06:28:36.436
cmx2w08rt003k07jwk9cryhs5	cmx2vyfc3005z08jv35a3n20m	cmx2tohg1002708jncm16530j	cmx2tohll002a08jn5gti5pj3	\N	\N	\N	2026-11-30 06:28:38.633
cmx2w02h5007208jvpwsg7602	cmx2vydt7005x08jvkgfc0qjc	cmx2tos8z003p08jnysvlfw61	cmx2tosel003r08jn45azyzkt	\N	\N	\N	2026-11-30 06:28:30.473
cmx2vyw71003907jwrllawdno	cmx2vxxdh005g08jvooaieuzb	cmx2tox29004d08jnetzbgmio	cmx2tox7u004g08jnu32dx83j	t	\N	\N	2026-11-30 06:30:15.749
cmx2w03zr007408jvsncznvxv	cmx2vyfc3005z08jv35a3n20m	cmx2tp0kq004v08jnx3t4hopx	cmx2tp0qb005008jnrl32tj4l	\N	\N	\N	2026-11-30 06:28:32.439
cmx2w043b007508jvy7bzhfko	cmx2vydt7005x08jvkgfc0qjc	cmx2tor1s003j08jnu1twjxkm	cmx2tor7f003l08jnz5p1nhfj	\N	\N	\N	2026-11-30 06:28:32.567
cmx2vxr7w004z08jvfio803pl	cmx2vvpiv005q08igm6ezld10	cmx2me9nz00bo07jwsj5eeww1	Agar kehidupan bangsa jadi rukun dan tentram	\N	\N	\N	2026-11-30 06:26:58.746
cmx2vy45i003s08l2igo027dk	cmx2vxko3003107jwkj4cpi5j	cmx2to5hd000j08jnmd7bogba	cmx2to5my000k08jncqib3heo	\N	\N	\N	2026-11-30 06:26:59.334
cmx2vy8wh005t08jv5oq8fmfp	cmx2vxko3003107jwkj4cpi5j	cmx2tox29004d08jnetzbgmio	cmx2tox7u004g08jnu32dx83j	\N	\N	\N	2026-11-30 06:27:05.489
cmx2vydf8005v08jva4qkbfnb	cmx2vxko3003107jwkj4cpi5j	cmx2to4ar000d08jn2mc62m8e	cmx2to4gb000f08jntky9cpdf	\N	\N	\N	2026-11-30 06:27:11.348
cmx2vyisq006008jvo7srbskp	cmx2vvpiv005q08igm6ezld10	cmx2mdgaz008207jwo6slfue8	cmx2mdggk008607jwwadc5b8o	\N	\N	\N	2026-11-30 06:27:18.314
cmx2w0a3e003m07jwlmxvuacx	cmx2vyfc3005z08jv35a3n20m	cmx2to35b000708jn1pdbfpt8	cmx2to3av000808jn2qwjlhye	\N	\N	\N	2026-11-30 06:28:40.346
cmx2w0eek007908jvzuskad1x	cmx2vvpiv005q08igm6ezld10	cmx2md5os006k07jw9gwzn41i	cmx2md5ue006l07jwszhnt0n9	\N	\N	\N	2026-11-30 06:28:45.932
cmx2w0fph007b08jvddhptrfu	cmx2vyfc3005z08jv35a3n20m	cmx2toiqs002d08jn2lu5w2b6	cmx2toiwc002f08jnm6r78dnw	\N	\N	\N	2026-11-30 06:28:47.621
cmx2w0jih007e08jvp4hmc9pc	cmx2vydt7005x08jvkgfc0qjc	cmx2toa8a001708jnv648dmj1	cmx2toadv001b08jnb9icaacb	\N	\N	\N	2026-11-30 06:28:52.553
cmx2vyzb9003c07jw4nahm4zo	cmx2vxxdh005g08jvooaieuzb	cmx2to921001108jndb15i8cd	cmx2to97l001208jnfxotymr5	f	\N	\N	2026-11-30 06:30:15.951
cmx2vzgqn006i08jvvwjcu13b	cmx2vxxdh005g08jvooaieuzb	cmx2tp43l005d08jnamptap9w	cmx2tp495005g08jnhy97tjb7,cmx2tp495005e08jn3ojuu650	f	\N	\N	2026-11-30 06:30:16.153
cmx2vyacr005u08jvgj0w6uyr	cmx2vxxdh005g08jvooaieuzb	cmx2to4ar000d08jn2mc62m8e	cmx2to4gb000f08jntky9cpdf	t	\N	\N	2026-11-30 06:30:16.557
cmx2vydo4005w08jvfmfx9cjk	cmx2vxxdh005g08jvooaieuzb	cmx2tos8z003p08jnysvlfw61	cmx2tosel003r08jn45azyzkt	t	\N	\N	2026-11-30 06:30:16.759
cmx2vynk7006408jvbte7xyht	cmx2vxxdh005g08jvooaieuzb	cmx2toy8x004j08jndo27h8mw	cmx2toyeh004k08jne1bljyy7	t	\N	\N	2026-11-30 06:30:16.961
cmx2vyqqy006508jvzsc923h2	cmx2vxxdh005g08jvooaieuzb	cmx2to6oe000p08jnqb5zq94k	cmx2to6ty000q08jn1zk7hi9u	t	\N	\N	2026-11-30 06:30:17.163
cmx2w0j8n007d08jvohs7e555	cmx2vxxdh005g08jvooaieuzb	cmx2to7vc000v08jn74xpnoj6	cmx2to80w000y08jnl8uetvmo	t	\N	\N	2026-11-30 06:30:17.365
cmx2w1bgs005407jwxwencqfv	cmx2vxxdh005g08jvooaieuzb	cmx2tp9se005t08jnnk51fta0	persatuan dan kesatuan untuk menjaga indonesia budaya dan ras 	f	\N	\N	2026-11-30 06:30:17.971
cmx2w1sxz007q07jw4t16gc80	cmx2vxxdh005g08jvooaieuzb	cmx2topvb003d08jngwwfw8d3	cmx2toq0w003h08jnw6kuqkie	f	\N	\N	2026-11-30 06:30:18.173
cmx2w0mib007f08jvaczukpw9	cmx2vyfc3005z08jv35a3n20m	cmx2tpat3005u08jnqqwurc1e	hewan herbivora adalah hewan pemakan tumbuhan contohnya kelinci, karnivora hewan yang memakan daging contohnya harimau, omnivora pemakan segalanya contohnya ayam	\N	\N	\N	2026-11-30 06:29:41.734
cmx2w0oif003q07jwlyr0h3mm	cmx2vydt7005x08jvkgfc0qjc	cmx2tp2wk005708jnv1o4tm6y	cmx2tp324005908jnyrt6px23,cmx2tp324005b08jndyfqufoo,cmx2tp324005a08jnc4h5da6u,cmx2tp324005808jnfve91m45	\N	\N	\N	2026-11-30 06:29:09.721
cmx2w13dq004k07jwgsyene1c	cmx2w0gb3007c08jv2yxhz3ey	cmx2mdit6008e07jwn0mw9nto	cmx2mdiys008g07jwh6uzitjf	\N	\N	\N	2026-11-30 06:29:18.302
cmx2w1py5007o07jwymth1ymq	cmx2vvpiv005q08igm6ezld10	cmx2me1mh00aw07jw33qyezdr	cmx2me1s300b107jwilowcl24,cmx2me1s300az07jwzs25kw8g	\N	\N	\N	2026-11-30 06:29:49.056
cmx2w1z4n007s07jwys2sqosb	cmx2w1pfp007n07jw6zwa6k8p	cmx2to35b000708jn1pdbfpt8	cmx2to3av000808jn2qwjlhye	\N	\N	\N	2026-11-30 06:29:59.447
cmx2w23ps00b808jvcda12mrr	cmx2vydt7005x08jvkgfc0qjc	cmx2topvb003d08jngwwfw8d3	cmx2toq0w003h08jnw6kuqkie	\N	\N	\N	2026-11-30 06:30:05.392
cmx2w25os00b908jvdmp5ucgp	cmx2vvpiv005q08igm6ezld10	cmx2md25c006207jwra0wdnwo	cmx2md2ay006307jwx8baex4r	\N	\N	\N	2026-11-30 06:30:07.948
cmx2w0y62008v08jvpz6np5wu	cmx2vvpiv005q08igm6ezld10	cmx2mdit6008e07jwn0mw9nto	cmx2mdiys008g07jwh6uzitjf	\N	\N	\N	2026-11-30 06:30:07.952
cmx2w0n4r007k08jve9ii03h8	cmx2vxxdh005g08jvooaieuzb	cmx2tooop003708jnw25zfhf5	cmx2toou9003908jnf6vjdy91	f	\N	\N	2026-11-30 06:30:17.567
cmx2w0uhf008m08jvryomtjbx	cmx2vxxdh005g08jvooaieuzb	cmx2tobf0001d08jnw39v7vvz	cmx2tobkl001f08jna5myqedg	f	\N	\N	2026-11-30 06:30:17.769
\.


--
-- Data for Name: AuditLog; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."AuditLog" (id, "userId", aksi, detail, "createdAt") FROM stdin;
cmwqfbxqt001u08l72dnsrltv	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmwqf958x000108i45ez0rbrz	2026-11-21 13:08:36.629
cmx2kh79d000008jv5dvqmxfy	cmw767lzi0020msynp33oht7o	RILIS_TOKEN	Proktor merilis token untuk jadwal ID: cmx285fsx000608kz3sppjxy7	2026-11-30 01:05:54.433
cmx2khba9000008jm5tjss8u6	cmw767lzi0020msynp33oht7o	RILIS_TOKEN	Proktor merilis token untuk jadwal ID: cmx282lk4000308kzeejtgxsj	2026-11-30 01:05:59.649
cmx2khg82000108jvtj3xyr2l	cmw767lzi0020msynp33oht7o	RILIS_TOKEN	Proktor merilis token untuk jadwal ID: cmx284s2n000508kz2gcmjqhe	2026-11-30 01:06:06.05
cmx2khjck000208jvzfv6k5h3	cmw767lzi0020msynp33oht7o	RILIS_TOKEN	Proktor merilis token untuk jadwal ID: cmx283jbj000408kzxbj40232	2026-11-30 01:06:10.1
cmx2o4fmc005k07jwmpq46tgo	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2o0u9h001f07jw06bne1hn	2026-11-30 02:47:57.204
cmx2o4kj0005p07jwzd6kkhwn	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2o0u9h001f07jw06bne1hn	2026-11-30 02:48:03.564
cmx2o8rd9007408l5ii1q439v	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2o1zhm001x08l29h6zdtb7	2026-11-30 02:51:19.053
cmx2o8vpj007b08l51gml9vx7	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2nz6sk000008l5sbg07wex	2026-11-30 02:51:24.679
cmx2o98nl009o07jwuw0fkzs3	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2nz6sk000008l5sbg07wex	2026-11-30 02:51:41.457
cmx2o9drc00a207jwtfsa6439	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2nz6sk000008l5sbg07wex	2026-11-30 02:51:48.072
cmx2o9obv00al07jw2wiuflwk	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2nz6sk000008l5sbg07wex	2026-11-30 02:52:01.771
cmx2o9tjw00am07jwv7vxrlmf	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2nz6sk000008l5sbg07wex	2026-11-30 02:52:08.54
cmx2o9w7n00b007jw7hiq6vm1	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2o1zhm001x08l29h6zdtb7	2026-11-30 02:52:11.987
cmx2o9ztc009108l5v1scwbc5	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2o3ojv004r07jwygyc20wi	2026-11-30 02:52:16.656
cmx2oa4un009m08l56k4ljv1y	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2o0u9h001f07jw06bne1hn	2026-11-30 02:52:23.183
cmx2oa8k000c807jw7s1rtj7k	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2o1zhm001x08l29h6zdtb7	2026-11-30 02:52:27.984
cmx2ob74j00dn07jwtzwrer8c	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2o3ojv004r07jwygyc20wi	2026-11-30 02:53:12.787
cmx2ob9o000e107jw26ihyz75	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2nz6sk000008l5sbg07wex	2026-11-30 02:53:16.08
cmx2obr1s007908l2fyimriq7	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2o3ojv004r07jwygyc20wi	2026-11-30 02:53:38.608
cmx2obtpp00cw08l5zabtt2wb	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2nz6sk000008l5sbg07wex	2026-11-30 02:53:42.061
cmx2obwd500dq08l51uebqihj	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2o1zhm001x08l29h6zdtb7	2026-11-30 02:53:45.497
cmx2obzjy00em08l5dss4z5nd	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2o0u9h001f07jw06bne1hn	2026-11-30 02:53:49.63
cmx2ocg9d00g208l54p5tlnz6	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2o1zhm001x08l29h6zdtb7	2026-11-30 02:54:11.281
cmx2oco9b00jq07jw3jvs8c7n	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2nz6sk000008l5sbg07wex	2026-11-30 02:54:21.647
cmx2ocufk00kp07jwje3xyqw8	cmw767lzi0020msynp33oht7o	RESET_PESERTA	Proktor membuka kunci ujian untuk peserta ID: cmx2nz6sk000008l5sbg07wex	2026-11-30 02:54:29.648
\.


--
-- Data for Name: ExamParticipant; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."ExamParticipant" (id, "userId", "scheduleId", status, "waktuMulai", "waktuSelesai", skor, "seedAcak", "createdAt", "updatedAt") FROM stdin;
cmx2vq99y000408l2olathves	cmx1wef35000k08l5k9h43jiy	cmx2tetba000008jnh2kohb37	DIHENTIKAN	2026-11-30 06:20:52.317	2026-11-30 06:22:02.26	\N	cmx1wef35000k08l5k9h43jiy	2026-11-30 06:20:52.726	2026-11-30 06:22:02.262
cmx2vs69w002p08igm64btboq	cmx1wfyqw003g08l0o51ek72x	cmx2m5ade000708leasc34ub6	SEDANG_UJIAN	2026-11-30 06:22:21.744	\N	\N	cmx1wfyqw003g08l0o51ek72x	2026-11-30 06:22:22.148	2026-11-30 06:22:22.148
cmx2vsdpu001w08jvrs6wf8od	cmx1we8hy001908l0mvs05wkx	cmx2tetba000008jnh2kohb37	SEDANG_UJIAN	2026-11-30 06:22:31.39	\N	\N	cmx1we8hy001908l0mvs05wkx	2026-11-30 06:22:31.794	2026-11-30 06:22:31.794
cmx2vqk7y000b08l2ya84rt7h	cmx1welra001h08l0213xlaye	cmx2tetba000008jnh2kohb37	DIHENTIKAN	2026-11-30 06:21:06.505	2026-11-30 06:22:51.526	\N	cmx1welra001h08l0213xlaye	2026-11-30 06:21:06.91	2026-11-30 06:22:51.528
cmx2vt11b003608iglc6l1zck	cmx1weabt000c08l5vzlt7df6	cmx2tetba000008jnh2kohb37	SEDANG_UJIAN	2026-11-30 06:23:01.614	\N	\N	cmx1weabt000c08l5vzlt7df6	2026-11-30 06:23:02.015	2026-11-30 06:23:02.015
cmx2vt25c003a08igjpb1adnd	cmx1wdoso000p08l0nsi3247j	cmx2m3y69000508le0xhsox1d	SEDANG_UJIAN	2026-11-30 06:23:03.047	\N	\N	cmx1wdoso000p08l0nsi3247j	2026-11-30 06:23:03.456	2026-11-30 06:23:03.456
cmx2vt4qr003b08igdvzyq4k4	cmx1wfok1001g08l5ltyjo2en	cmx2m5ade000708leasc34ub6	SEDANG_UJIAN	2026-11-30 06:23:06.417	\N	\N	cmx1wfok1001g08l5ltyjo2en	2026-11-30 06:23:06.819	2026-11-30 06:23:06.819
cmx2v33rr000008ighsrn7klj	cmx1wfte9003508l06oa4y1l9	cmx2m5ade000708leasc34ub6	SELESAI	2026-11-30 06:02:52.086	2026-11-30 06:07:50.958	1	cmx1wfte9003508l06oa4y1l9	2026-11-30 06:02:52.503	2026-11-30 06:07:50.959
cmx2vnvyc000108igzz9edzup	cmx1wex99001w08l0w0b5gy89	cmx2tetba000008jnh2kohb37	SEDANG_UJIAN	2026-11-30 06:19:01.742	\N	\N	cmx1wex99001w08l0w0b5gy89	2026-11-30 06:19:02.148	2026-11-30 06:19:02.148
cmx2vpkom000c08ig9cq8p03u	cmx1wezjh001y08l0vkwjkuap	cmx2tetba000008jnh2kohb37	SEDANG_UJIAN	2026-11-30 06:20:20.451	\N	\N	cmx1wezjh001y08l0vkwjkuap	2026-11-30 06:20:20.854	2026-11-30 06:20:20.854
cmx2vpoqd000d08igzkil7k7r	cmx1weqes001p08l00xdkxxdd	cmx2tetba000008jnh2kohb37	SEDANG_UJIAN	2026-11-30 06:20:25.699	\N	\N	cmx1weqes001p08l00xdkxxdd	2026-11-30 06:20:26.101	2026-11-30 06:20:26.101
cmx2vtvd7003p08igempm92u6	cmx1wfdfz001808l5mbfi4ifo	cmx2m5ade000708leasc34ub6	SEDANG_UJIAN	2026-11-30 06:23:40.925	\N	\N	cmx1wfdfz001808l5mbfi4ifo	2026-11-30 06:23:41.323	2026-11-30 06:23:41.323
cmx2vtw59003q08igczt6wdz8	cmx1wf8v0001408l5osdnfq8v	cmx2m5ade000708leasc34ub6	SEDANG_UJIAN	2026-11-30 06:23:41.932	\N	\N	cmx1wf8v0001408l5osdnfq8v	2026-11-30 06:23:42.333	2026-11-30 06:23:42.333
cmx2voir9000208jvyuihyn98	cmx1wf0sx002008l0qescthqu	cmx2tetba000008jnh2kohb37	DIHENTIKAN	2026-11-30 06:19:31.297	2026-11-30 06:23:59.688	\N	cmx1wf0sx002008l0qescthqu	2026-11-30 06:19:31.701	2026-11-30 06:23:59.689
cmx2vudne002k08jv4phzh3rw	cmx1wfvrr003a08l07q4ekg7r	cmx2m5ade000708leasc34ub6	SEDANG_UJIAN	2026-11-30 06:24:04.614	\N	\N	cmx1wfvrr003a08l07q4ekg7r	2026-11-30 06:24:05.019	2026-11-30 06:24:05.019
cmx2vojfl000308jvw8k2zufj	cmx1weda8000h08l52l1xj2tl	cmx2tetba000008jnh2kohb37	DIHENTIKAN	2026-11-30 06:19:32.175	2026-11-30 06:24:27.477	\N	cmx1weda8000h08l52l1xj2tl	2026-11-30 06:19:32.577	2026-11-30 06:24:27.48
cmx2vvenm005808igxm91hwb9	cmx1wfp4y002w08l03ac9oegf	cmx2m5ade000708leasc34ub6	SEDANG_UJIAN	2026-11-30 06:24:52.572	\N	\N	cmx1wfp4y002w08l03ac9oegf	2026-11-30 06:24:52.978	2026-11-30 06:24:52.978
cmx2vvpiv005q08igm6ezld10	cmx1wdta3000w08l0dpyfgerb	cmx2m3y69000508le0xhsox1d	SEDANG_UJIAN	2026-11-30 06:25:06.666	\N	\N	cmx1wdta3000w08l0dpyfgerb	2026-11-30 06:25:07.063	2026-11-30 06:25:07.063
cmx2vtb7g001a08l2ffuryjlf	cmx1wdapd000208l0vy4gzgqq	cmx2m3y69000508le0xhsox1d	DIHENTIKAN	2026-11-30 06:23:14.798	2026-11-30 06:25:22.56	\N	cmx1wdapd000208l0vy4gzgqq	2026-11-30 06:23:15.196	2026-11-30 06:25:22.56
cmx2vs2u1001t08jvu97xdqdt	cmx1wepts001o08l0wfsvsxgc	cmx2tetba000008jnh2kohb37	DIHENTIKAN	2026-11-30 06:22:17.288	2026-11-30 06:25:41.968	\N	cmx1wepts001o08l0wfsvsxgc	2026-11-30 06:22:17.689	2026-11-30 06:25:41.968
cmx2vtod0003k08ig40ire9cz	cmx1wdypu001108l0h47cee1k	cmx2m3y69000508le0xhsox1d	DIHENTIKAN	2026-11-30 06:23:31.842	2026-11-30 06:26:08.44	\N	cmx1wdypu001108l0h47cee1k	2026-11-30 06:23:32.244	2026-11-30 06:26:08.441
cmx2vx6hh004e08jvls45zl78	cmx1we0jc001408l0736lf9vh	cmx2m3y69000508le0xhsox1d	SEDANG_UJIAN	2026-11-30 06:26:15.301	\N	\N	cmx1we0jc001408l0736lf9vh	2026-11-30 06:26:15.701	2026-11-30 06:26:15.701
cmx2vwhvr001j07jwubvgdfnr	cmx1wds05000u08l0vcf6x02p	cmx2m3y69000508le0xhsox1d	SELESAI	2026-11-30 06:25:43.403	2026-11-30 06:26:27.256	0	cmx1wds05000u08l0vcf6x02p	2026-11-30 06:25:43.815	2026-11-30 06:26:27.257
cmx2vxko3003107jwkj4cpi5j	cmx1wel6r001g08l0a37h0wch	cmx2tetba000008jnh2kohb37	SEDANG_UJIAN	2026-11-30 06:26:33.682	\N	\N	cmx1wel6r001g08l0a37h0wch	2026-11-30 06:26:34.083	2026-11-30 06:26:34.083
cmx2vtz98001t08l2fwjokx1i	cmx1wejz1001e08l0dgpisbwq	cmx2tetba000008jnh2kohb37	DIHENTIKAN	2026-11-30 06:23:45.959	2026-11-30 06:26:36.759	\N	cmx1wejz1001e08l0dgpisbwq	2026-11-30 06:23:46.364	2026-11-30 06:26:36.759
cmx2vo7zh000008jvfsudgtd5	cmx1wejex001d08l0s0z9gs7r	cmx2tetba000008jnh2kohb37	SELESAI	2026-11-30 06:19:17.322	2026-11-30 06:26:42.23	31	cmx1wejex001d08l0s0z9gs7r	2026-11-30 06:19:17.741	2026-11-30 06:26:42.231
cmx2vydt7005x08jvkgfc0qjc	cmx1weywh000w08l51cbtmt7p	cmx2tetba000008jnh2kohb37	SEDANG_UJIAN	2026-11-30 06:27:11.448	\N	\N	cmx1weywh000w08l51cbtmt7p	2026-11-30 06:27:11.851	2026-11-30 06:27:11.851
cmx2vyelm005y08jv5p7kxj26	cmx1wdd3x000608l02kdewthe	cmx2m3y69000508le0xhsox1d	SEDANG_UJIAN	2026-11-30 06:27:12.474	\N	\N	cmx1wdd3x000608l02kdewthe	2026-11-30 06:27:12.874	2026-11-30 06:27:12.874
cmx2vyfc3005z08jv35a3n20m	cmx1wefp7000l08l56ce4bjaw	cmx2tetba000008jnh2kohb37	SEDANG_UJIAN	2026-11-30 06:27:13.424	\N	\N	cmx1wefp7000l08l56ce4bjaw	2026-11-30 06:27:13.827	2026-11-30 06:27:13.827
cmx2vymfn006208jv1k3ptlof	cmx1wdg89000b08l0kvsyer2z	cmx2m3y69000508le0xhsox1d	SEDANG_UJIAN	2026-11-30 06:27:22.624	\N	\N	cmx1wdg89000b08l0kvsyer2z	2026-11-30 06:27:23.027	2026-11-30 06:27:23.027
cmx2vymyt006308jvlh9x7wtz	cmx1wdug5000y08l0ecvzyfvp	cmx2m3y69000508le0xhsox1d	SELESAI	2026-11-30 06:27:23.317	2026-11-30 06:27:44.814	0	cmx1wdug5000y08l0ecvzyfvp	2026-11-30 06:27:23.717	2026-11-30 06:27:44.815
cmx2vz70c006d08jvy1nm2qax	cmx1wdhfh000d08l0zx0eh87m	cmx2m3y69000508le0xhsox1d	SEDANG_UJIAN	2026-11-30 06:27:49.292	\N	\N	cmx1wdhfh000d08l0zx0eh87m	2026-11-30 06:27:49.692	2026-11-30 06:27:49.692
cmx2vws9l002907jwshol1r4l	cmx1wdl1n000j08l0gw68a5g6	cmx2m3y69000508le0xhsox1d	DIHENTIKAN	2026-11-30 06:25:56.868	2026-11-30 06:28:03.208	\N	cmx1wdl1n000j08l0gw68a5g6	2026-11-30 06:25:57.274	2026-11-30 06:28:03.208
cmx2w09is003l07jwocn27sl9	cmx1wdgut000c08l0b42s3nuv	cmx2m3y69000508le0xhsox1d	SEDANG_UJIAN	2026-11-30 06:28:39.208	\N	\N	cmx1wdgut000c08l0b42s3nuv	2026-11-30 06:28:39.604	2026-11-30 06:28:39.604
cmx2w0ek4007a08jvle1m08kq	cmx1we1pz001608l0d681drvb	cmx2m3y69000508le0xhsox1d	SEDANG_UJIAN	2026-11-30 06:28:45.728	\N	\N	cmx1we1pz001608l0d681drvb	2026-11-30 06:28:46.132	2026-11-30 06:28:46.132
cmx2w0gb3007c08jv2yxhz3ey	cmx1wdwwd000008l5hjjwrtc7	cmx2m3y69000508le0xhsox1d	SEDANG_UJIAN	2026-11-30 06:28:47.994	\N	\N	cmx1wdwwd000008l5hjjwrtc7	2026-11-30 06:28:48.399	2026-11-30 06:28:48.399
cmx2w1pfp007n07jw6zwa6k8p	cmx1wec3k000f08l5w7oxyp6f	cmx2tetba000008jnh2kohb37	SEDANG_UJIAN	2026-11-30 06:29:46.481	\N	\N	cmx1wec3k000f08l5w7oxyp6f	2026-11-30 06:29:46.885	2026-11-30 06:29:46.885
cmx2w28f5007v07jwkkpo7tz9	cmx1wes9m001s08l01wyy92iu	cmx2tetba000008jnh2kohb37	SEDANG_UJIAN	2026-11-30 06:30:11.087	\N	\N	cmx1wes9m001s08l01wyy92iu	2026-11-30 06:30:11.489	2026-11-30 06:30:11.489
cmx2vxxdh005g08jvooaieuzb	cmx1weqzw001q08l03zt8gqqo	cmx2tetba000008jnh2kohb37	SELESAI	2026-11-30 06:26:50.15	2026-11-30 06:30:18.375	7	cmx1weqzw001q08l03zt8gqqo	2026-11-30 06:26:50.549	2026-11-30 06:30:18.375
cmx2w750k00bb08jvnqxkn1xu	cmx1wegvx000n08l5yuw5j0yf	cmx2tetba000008jnh2kohb37	SEDANG_UJIAN	2026-11-30 06:33:59.955	\N	\N	cmx1wegvx000n08l5yuw5j0yf	2026-11-30 06:34:00.356	2026-11-30 06:34:00.356
\.


--
-- Data for Name: ExamSchedule; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."ExamSchedule" (id, "subjectId", "gradeLevel", "waktuMulai", "waktuSelesai", token, "tokenDirilis", status, "createdAt", "updatedAt") FROM stdin;
cmx2m3y69000508le0xhsox1d	cmx27wznt000007l2ashu4i4u	X	2026-11-30 01:51:00	2026-11-30 08:00:00	LMBP8D	f	AKTIF	2026-11-30 01:51:35.361	2026-11-30 06:00:23.194
cmx2m5ade000708leasc34ub6	cmx27wznt000007l2ashu4i4u	XII	2026-11-30 02:52:00	2026-11-30 08:00:00	LNGTSN	f	AKTIF	2026-11-30 01:52:37.826	2026-11-30 06:00:28.118
cmx2tetba000008jnh2kohb37	cmx27wznt000007l2ashu4i4u	XI	2026-11-30 05:15:00	2026-11-30 10:15:00	WNQVQJ	f	AKTIF	2026-11-30 05:15:59.59	2026-11-30 06:00:32.318
\.


--
-- Data for Name: GuruAssignment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."GuruAssignment" (id, "guruId", "subjectId", "gradeLevel") FROM stdin;
cmw75yszh0005msyn1cjqc1iy	cmw759x6b0000msyn7yvpd9da	cmw75cxco0002msyn587qayzo	X
cmw7dfn9v008smsyny2toptxt	cmw759x6b0000msyn7yvpd9da	cmw75cxco0002msyn587qayzo	XII
cmx1vod96000008l0pdip1n6n	cmw759x6b0000msyn7yvpd9da	cmx1vmhj9000007jq09ugnwez	X
cmx27xbpk000107l2ku1hljgf	cmw759x6b0000msyn7yvpd9da	cmx27wznt000007l2ashu4i4u	X
cmx280l3s000008kzi5sh0dka	cmx27z8wr000507l2b86nbavt	cmx27wznt000007l2ashu4i4u	X
cmx280uld000108kz87ovfrf5	cmx27z8wr000507l2b86nbavt	cmx27wznt000007l2ashu4i4u	XI
cmx2810h5000208kzk4vs633m	cmx27z8wr000507l2b86nbavt	cmx27wznt000007l2ashu4i4u	XII
\.


--
-- Data for Name: Question; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Question" (id, "scheduleId", tipe, teks, "gambarUrl", poin, urutan, "createdAt", "updatedAt", "kunciEssay", stimulus) FROM stdin;
cmx2md0vj005w07jwonx8e6v9	cmx2m3y69000508le0xhsox1d	PG	Hasil dari 23×2423×24 adalah...	\N	1	1	2026-11-30 01:58:38.767	2026-11-30 01:58:38.767	\N	\N
cmx2md25c006207jwra0wdnwo	cmx2m3y69000508le0xhsox1d	PG	Siapa proklamator kemerdekaan Indonesia?	\N	1	2	2026-11-30 01:58:40.416	2026-11-30 01:58:40.416	\N	\N
cmx2md3c0006807jwkoj0352e	cmx2m3y69000508le0xhsox1d	PG	Hewan yang bernapas dengan insang adalah...	\N	1	3	2026-11-30 01:58:41.952	2026-11-30 01:58:41.952	\N	\N
cmx2md4j7006e07jw7owv243g	cmx2m3y69000508le0xhsox1d	PG	Ibu kota negara Indonesia adalah...	\N	1	4	2026-11-30 01:58:43.507	2026-11-30 01:58:43.507	\N	\N
cmx2md5os006k07jw9gwzn41i	cmx2m3y69000508le0xhsox1d	PG	Alat musik tradisional dari Jawa Barat adalah...	\N	1	5	2026-11-30 01:58:45.004	2026-11-30 01:58:45.004	\N	\N
cmx2md6uu006q07jw70t98y6w	cmx2m3y69000508le0xhsox1d	PG	Planet terdekat dengan matahari adalah...	\N	1	6	2026-11-30 01:58:46.519	2026-11-30 01:58:46.519	\N	\N
cmx2md80j006w07jwzm3s7r26	cmx2m3y69000508le0xhsox1d	PG	Organ tubuh yang berfungsi memompa darah adalah...	\N	1	7	2026-11-30 01:58:48.019	2026-11-30 01:58:48.019	\N	\N
cmx2md98e007207jwz3p46atw	cmx2m3y69000508le0xhsox1d	PG	Bahasa pemrograman untuk web adalah...	\N	1	8	2026-11-30 01:58:49.598	2026-11-30 01:58:49.598	\N	\N
cmx2mdaer007807jwp5ikk01k	cmx2m3y69000508le0xhsox1d	PG	Gunung tertinggi di Indonesia adalah...	\N	1	9	2026-11-30 01:58:51.123	2026-11-30 01:58:51.123	\N	\N
cmx2mdblp007e07jwfiu9wfbg	cmx2m3y69000508le0xhsox1d	PG	Zat yang diperlukan tumbuhan untuk fotosintesis adalah...	\N	1	10	2026-11-30 01:58:52.669	2026-11-30 01:58:52.669	\N	\N
cmx2mdcs9007k07jwt6moqe72	cmx2m3y69000508le0xhsox1d	PG	Lagu kebangsaan Indonesia adalah...	\N	1	11	2026-11-30 01:58:54.201	2026-11-30 01:58:54.201	\N	\N
cmx2mddyt007q07jw9btf8fyu	cmx2m3y69000508le0xhsox1d	PG	Mata uang negara Jepang adalah...	\N	1	12	2026-11-30 01:58:55.733	2026-11-30 01:58:55.733	\N	\N
cmx2mdf5u007w07jw3krt5bm1	cmx2m3y69000508le0xhsox1d	PG	Alat untuk mengukur suhu adalah...	\N	1	13	2026-11-30 01:58:57.282	2026-11-30 01:58:57.282	\N	\N
cmx2mdgaz008207jwo6slfue8	cmx2m3y69000508le0xhsox1d	PG	Berapa jumlah pemain sepak bola dalam satu tim?	\N	1	14	2026-11-30 01:58:58.763	2026-11-30 01:58:58.763	\N	\N
cmx2mdhk1008807jwmqwpdffl	cmx2m3y69000508le0xhsox1d	PG	Ibu dari Nabi Isa AS adalah...	\N	1	15	2026-11-30 01:59:00.385	2026-11-30 01:59:00.385	\N	\N
cmx2mdit6008e07jwn0mw9nto	cmx2m3y69000508le0xhsox1d	PG	Bilangan prima terkecil adalah...	\N	1	16	2026-11-30 01:59:02.01	2026-11-30 01:59:02.01	\N	\N
cmx2mdkca008k07jws0ergttq	cmx2m3y69000508le0xhsox1d	PG	Benua terluas di dunia adalah...	\N	1	17	2026-11-30 01:59:03.994	2026-11-30 01:59:03.994	\N	\N
cmx2mdlk5008q07jwzbtv2uns	cmx2m3y69000508le0xhsox1d	PG	Siapa penemu bola lampu?	\N	1	18	2026-11-30 01:59:05.573	2026-11-30 01:59:05.573	\N	\N
cmx2mdmr4008w07jwy34sbdu6	cmx2m3y69000508le0xhsox1d	PG	Yang termasuk kebutuhan primer adalah...	\N	1	19	2026-11-30 01:59:07.12	2026-11-30 01:59:07.12	\N	\N
cmx2mdnx6009207jwl62oelgo	cmx2m3y69000508le0xhsox1d	PG	Zat yang memiliki pH netral adalah...	\N	1	20	2026-11-30 01:59:08.634	2026-11-30 01:59:08.634	\N	\N
cmx2mdp4q009807jwx1rthlyy	cmx2m3y69000508le0xhsox1d	PG	Peristiwa perubahan wujud dari gas ke cair disebut...	\N	1	21	2026-11-30 01:59:10.202	2026-11-30 01:59:10.202	\N	\N
cmx2mdqh0009e07jwieq4w133	cmx2m3y69000508le0xhsox1d	PG	Semboyan negara Indonesia adalah...	\N	1	22	2026-11-30 01:59:11.94	2026-11-30 01:59:11.94	\N	\N
cmx2mdrq7009k07jwqw6smqaj	cmx2m3y69000508le0xhsox1d	PG	Tokoh yang mengemukakan teori gravitasi adalah...	\N	1	23	2026-11-30 01:59:13.567	2026-11-30 01:59:13.567	\N	\N
cmx2mdt0r009q07jwccm0gm00	cmx2m3y69000508le0xhsox1d	PG	Hasil dari 15 + 27 adalah...	\N	1	24	2026-11-30 01:59:15.243	2026-11-30 01:59:15.243	\N	\N
cmx2mdu8z009w07jwe8p7459d	cmx2m3y69000508le0xhsox1d	PG	Bagian tumbuhan yang berfungsi menyerap air adalah...	\N	1	25	2026-11-30 01:59:16.835	2026-11-30 01:59:16.835	\N	\N
cmx2mdviw00a207jw6atymhha	cmx2m3y69000508le0xhsox1d	PG	Siapa presiden ke-3 Indonesia?	\N	1	26	2026-11-30 01:59:18.488	2026-11-30 01:59:18.488	\N	\N
cmx2mdwtn00a807jwknn3po7l	cmx2m3y69000508le0xhsox1d	PG	Alat musik yang dimainkan dengan cara dipukul adalah...	\N	1	27	2026-11-30 01:59:20.171	2026-11-30 01:59:20.171	\N	\N
cmx2mdy2d00ae07jwkgvipm8b	cmx2m3y69000508le0xhsox1d	PG	Ibu kota provinsi Jawa Timur adalah...	\N	1	28	2026-11-30 01:59:21.781	2026-11-30 01:59:21.781	\N	\N
cmx2mdz8h00ak07jwcid0c7u2	cmx2m3y69000508le0xhsox1d	PG	Bahan bakar utama kendaraan bermotor adalah...	\N	1	29	2026-11-30 01:59:23.297	2026-11-30 01:59:23.297	\N	\N
cmx2me0f900aq07jw99bx62ps	cmx2m3y69000508le0xhsox1d	PG	Yang termasuk contoh energi terbarukan adalah...	\N	1	30	2026-11-30 01:59:24.837	2026-11-30 01:59:24.837	\N	\N
cmx2me1mh00aw07jw33qyezdr	cmx2m3y69000508le0xhsox1d	PG_MULTI	Manakah yang termasuk hewan mamalia? (Pilih lebih dari satu)	\N	2	31	2026-11-30 01:59:26.393	2026-11-30 01:59:26.393	\N	\N
cmx2me2sf00b207jw4xx96cdc	cmx2m3y69000508le0xhsox1d	PG_MULTI	Manakah yang termasuk warna primer? (Pilih lebih dari satu)	\N	2	32	2026-11-30 01:59:27.903	2026-11-30 01:59:27.903	\N	\N
cmx2me3zp00b807jwr7qz1ngk	cmx2m3y69000508le0xhsox1d	PG_MULTI	Manakah yang termasuk perangkat output komputer? (Pilih lebih dari satu)	\N	2	33	2026-11-30 01:59:29.461	2026-11-30 01:59:29.461	\N	\N
cmx2me58r00be07jw3m8flat7	cmx2m3y69000508le0xhsox1d	BENAR_SALAH	Berdasarkan teks di atas, tentukan Benar atau Salah untuk setiap pernyataan berikut!	\N	3	34	2026-11-30 01:59:31.083	2026-11-30 01:59:31.083	\N	Pada tanggal 17 Agustus 1945, Indonesia memproklamasikan kemerdekaannya. Teks proklamasi dibacakan oleh Ir. Soekarno didampingi Drs. Mohammad Hatta.
cmx2me6ea00bi07jw575s0anl	cmx2m3y69000508le0xhsox1d	BENAR_SALAH	Berdasarkan teks di atas, tentukan Benar atau Salah untuk setiap pernyataan berikut!	\N	3	35	2026-11-30 01:59:32.578	2026-11-30 01:59:32.578	\N	Fotosintesis adalah proses tumbuhan hijau mengubah energi cahaya matahari menjadi energi kimia dengan bantuan klorofil. Proses ini menghasilkan oksigen dan glukosa.
cmx2me7jr00bm07jwo3wgqtyj	cmx2m3y69000508le0xhsox1d	ESSAY	Jelaskan secara singkat proses terjadinya fotosintesis pada tumbuhan!	\N	5	36	2026-11-30 01:59:34.071	2026-11-30 01:59:34.071	\N	\N
cmx2me8l200bn07jwd1ogtn1k	cmx2m3y69000508le0xhsox1d	ESSAY	Sebutkan dan jelaskan 3 faktor yang mempengaruhi pertumbuhan ekonomi suatu negara!	\N	5	37	2026-11-30 01:59:35.414	2026-11-30 01:59:35.414	\N	\N
cmx2me9nz00bo07jwsj5eeww1	cmx2m3y69000508le0xhsox1d	ESSAY	Mengapa persatuan dan kesatuan sangat penting bagi bangsa Indonesia? Jelaskan!	\N	5	38	2026-11-30 01:59:36.815	2026-11-30 01:59:36.815	\N	\N
cmx2meap200bp07jw2xv3xw3x	cmx2m3y69000508le0xhsox1d	ESSAY	Deskripsikan perbedaan antara hewan herbivora, karnivora, dan omnivora! Berikan masing-masing 1 contoh!	\N	5	39	2026-11-30 01:59:38.15	2026-11-30 01:59:38.15	\N	\N
cmx2mebq700bq07jworwwzctt	cmx2m3y69000508le0xhsox1d	ESSAY	Jelaskan apa yang dimaksud dengan "Revolusi Industri 4.0" dan berikan 2 contoh penerapannya di Indonesia!	\N	5	40	2026-11-30 01:59:39.487	2026-11-30 01:59:39.487	\N	\N
cmx2mrxt4000b08levxv20crl	cmx2m5ade000708leasc34ub6	PG	Hasil dari 23×2423×24 adalah...	\N	1	1	2026-11-30 02:10:14.632	2026-11-30 02:10:14.632	\N	\N
cmx2mrz1s000h08le2nq6k5p7	cmx2m5ade000708leasc34ub6	PG	Siapa proklamator kemerdekaan Indonesia?	\N	1	2	2026-11-30 02:10:16.241	2026-11-30 02:10:16.241	\N	\N
cmx2ms086000n08le7kea81rd	cmx2m5ade000708leasc34ub6	PG	Hewan yang bernapas dengan insang adalah...	\N	1	3	2026-11-30 02:10:17.767	2026-11-30 02:10:17.767	\N	\N
cmx2ms1el000t08lev4iy64yc	cmx2m5ade000708leasc34ub6	PG	Ibu kota negara Indonesia adalah...	\N	1	4	2026-11-30 02:10:19.293	2026-11-30 02:10:19.293	\N	\N
cmx2ms2jp000z08lez1ssdt2x	cmx2m5ade000708leasc34ub6	PG	Alat musik tradisional dari Jawa Barat adalah...	\N	1	5	2026-11-30 02:10:20.773	2026-11-30 02:10:20.773	\N	\N
cmx2ms3qa001508letrx7ghng	cmx2m5ade000708leasc34ub6	PG	Planet terdekat dengan matahari adalah...	\N	1	6	2026-11-30 02:10:22.306	2026-11-30 02:10:22.306	\N	\N
cmx2ms4vq001b08les9unnrn9	cmx2m5ade000708leasc34ub6	PG	Organ tubuh yang berfungsi memompa darah adalah...	\N	1	7	2026-11-30 02:10:23.798	2026-11-30 02:10:23.798	\N	\N
cmx2ms62k001h08leiglxk7ug	cmx2m5ade000708leasc34ub6	PG	Bahasa pemrograman untuk web adalah...	\N	1	8	2026-11-30 02:10:25.34	2026-11-30 02:10:25.34	\N	\N
cmx2ms7e6001n08lenla59hfr	cmx2m5ade000708leasc34ub6	PG	Gunung tertinggi di Indonesia adalah...	\N	1	9	2026-11-30 02:10:27.054	2026-11-30 02:10:27.054	\N	\N
cmx2ms8l2001t08leh2eaxo1d	cmx2m5ade000708leasc34ub6	PG	Zat yang diperlukan tumbuhan untuk fotosintesis adalah...	\N	1	10	2026-11-30 02:10:28.599	2026-11-30 02:10:28.599	\N	\N
cmx2ms9vw001z08le3nzl8gkw	cmx2m5ade000708leasc34ub6	PG	Lagu kebangsaan Indonesia adalah...	\N	1	11	2026-11-30 02:10:30.284	2026-11-30 02:10:30.284	\N	\N
cmx2msb28002508lehpy4j4qb	cmx2m5ade000708leasc34ub6	PG	Mata uang negara Jepang adalah...	\N	1	12	2026-11-30 02:10:31.808	2026-11-30 02:10:31.808	\N	\N
cmx2msca2002b08le17h246su	cmx2m5ade000708leasc34ub6	PG	Alat untuk mengukur suhu adalah...	\N	1	13	2026-11-30 02:10:33.386	2026-11-30 02:10:33.386	\N	\N
cmx2msdk8002h08lew8xw41ou	cmx2m5ade000708leasc34ub6	PG	Berapa jumlah pemain sepak bola dalam satu tim?	\N	1	14	2026-11-30 02:10:35.048	2026-11-30 02:10:35.048	\N	\N
cmx2msepx002n08leg7cvpfxf	cmx2m5ade000708leasc34ub6	PG	Ibu dari Nabi Isa AS adalah...	\N	1	15	2026-11-30 02:10:36.549	2026-11-30 02:10:36.549	\N	\N
cmx2msg5w002t08le0riakyiv	cmx2m5ade000708leasc34ub6	PG	Bilangan prima terkecil adalah...	\N	1	16	2026-11-30 02:10:38.42	2026-11-30 02:10:38.42	\N	\N
cmx2mshbx002z08leorbvm9ba	cmx2m5ade000708leasc34ub6	PG	Benua terluas di dunia adalah...	\N	1	17	2026-11-30 02:10:39.933	2026-11-30 02:10:39.933	\N	\N
cmx2msihm003508le02agxd4m	cmx2m5ade000708leasc34ub6	PG	Siapa penemu bola lampu?	\N	1	18	2026-11-30 02:10:41.434	2026-11-30 02:10:41.434	\N	\N
cmx2msjmw003b08lewqgypxx9	cmx2m5ade000708leasc34ub6	PG	Yang termasuk kebutuhan primer adalah...	\N	1	19	2026-11-30 02:10:42.921	2026-11-30 02:10:42.921	\N	\N
cmx2msksx003h08lew9rvziow	cmx2m5ade000708leasc34ub6	PG	Zat yang memiliki pH netral adalah...	\N	1	20	2026-11-30 02:10:44.433	2026-11-30 02:10:44.433	\N	\N
cmx2msm3b003n08lereafntjg	cmx2m5ade000708leasc34ub6	PG	Peristiwa perubahan wujud dari gas ke cair disebut...	\N	1	21	2026-11-30 02:10:46.103	2026-11-30 02:10:46.103	\N	\N
cmx2mso38003t08le2zdc0wa3	cmx2m5ade000708leasc34ub6	PG	Semboyan negara Indonesia adalah...	\N	1	22	2026-11-30 02:10:48.692	2026-11-30 02:10:48.692	\N	\N
cmx2mspih003z08le8rrf6ecv	cmx2m5ade000708leasc34ub6	PG	Tokoh yang mengemukakan teori gravitasi adalah...	\N	1	23	2026-11-30 02:10:50.537	2026-11-30 02:10:50.537	\N	\N
cmx2msqon004508le8agy8i9r	cmx2m5ade000708leasc34ub6	PG	Hasil dari 15 + 27 adalah...	\N	1	24	2026-11-30 02:10:52.055	2026-11-30 02:10:52.055	\N	\N
cmx2msrwl004b08lev0mlnukh	cmx2m5ade000708leasc34ub6	PG	Bagian tumbuhan yang berfungsi menyerap air adalah...	\N	1	25	2026-11-30 02:10:53.637	2026-11-30 02:10:53.637	\N	\N
cmx2mst2j004h08lejh71vfo1	cmx2m5ade000708leasc34ub6	PG	Siapa presiden ke-3 Indonesia?	\N	1	26	2026-11-30 02:10:55.147	2026-11-30 02:10:55.147	\N	\N
cmx2msua2004n08lesr4wuswr	cmx2m5ade000708leasc34ub6	PG	Alat musik yang dimainkan dengan cara dipukul adalah...	\N	1	27	2026-11-30 02:10:56.714	2026-11-30 02:10:56.714	\N	\N
cmx2msvrm004t08le5esf8hp7	cmx2m5ade000708leasc34ub6	PG	Ibu kota provinsi Jawa Timur adalah...	\N	1	28	2026-11-30 02:10:58.642	2026-11-30 02:10:58.642	\N	\N
cmx2msyxu004z08le73wsrt5b	cmx2m5ade000708leasc34ub6	PG	Bahan bakar utama kendaraan bermotor adalah...	\N	1	29	2026-11-30 02:11:02.754	2026-11-30 02:11:02.754	\N	\N
cmx2mt04o005508lenq8q0j50	cmx2m5ade000708leasc34ub6	PG	Yang termasuk contoh energi terbarukan adalah...	\N	1	30	2026-11-30 02:11:04.296	2026-11-30 02:11:04.296	\N	\N
cmx2mt1aa005b08lefnzo2qdo	cmx2m5ade000708leasc34ub6	PG_MULTI	Manakah yang termasuk hewan mamalia? (Pilih lebih dari satu)	\N	2	31	2026-11-30 02:11:05.794	2026-11-30 02:11:05.794	\N	\N
cmx2mt2h6005h08le9tp1bxzm	cmx2m5ade000708leasc34ub6	PG_MULTI	Manakah yang termasuk warna primer? (Pilih lebih dari satu)	\N	2	32	2026-11-30 02:11:07.339	2026-11-30 02:11:07.339	\N	\N
cmx2mt3m9005n08lesb55w3dr	cmx2m5ade000708leasc34ub6	PG_MULTI	Manakah yang termasuk perangkat output komputer? (Pilih lebih dari satu)	\N	2	33	2026-11-30 02:11:08.817	2026-11-30 02:11:08.817	\N	\N
cmx2mt529005t08lerm0yl75y	cmx2m5ade000708leasc34ub6	BENAR_SALAH	Berdasarkan teks di atas, tentukan Benar atau Salah untuk setiap pernyataan berikut!	\N	3	34	2026-11-30 02:11:10.689	2026-11-30 02:11:10.689	\N	Pada tanggal 17 Agustus 1945, Indonesia memproklamasikan kemerdekaannya. Teks proklamasi dibacakan oleh Ir. Soekarno didampingi Drs. Mohammad Hatta.
cmx2mt96x005x08leoot0sk8b	cmx2m5ade000708leasc34ub6	BENAR_SALAH	Berdasarkan teks di atas, tentukan Benar atau Salah untuk setiap pernyataan berikut!	\N	3	35	2026-11-30 02:11:16.042	2026-11-30 02:11:16.042	\N	Pada tanggal 17 Agustus 1945, Indonesia memproklamasikan kemerdekaannya. Teks proklamasi dibacakan oleh Ir. Soekarno didampingi Drs. Mohammad Hatta.
cmx2mtamo006108le4r9xjp09	cmx2m5ade000708leasc34ub6	BENAR_SALAH	Berdasarkan teks di atas, tentukan Benar atau Salah untuk setiap pernyataan berikut!	\N	3	36	2026-11-30 02:11:17.905	2026-11-30 02:11:17.905	\N	Fotosintesis adalah proses tumbuhan hijau mengubah energi cahaya matahari menjadi energi kimia dengan bantuan klorofil. Proses ini menghasilkan oksigen dan glukosa.
cmx2mtbs4006508ley69zg7tq	cmx2m5ade000708leasc34ub6	ESSAY	Jelaskan secara singkat proses terjadinya fotosintesis pada tumbuhan!	\N	5	37	2026-11-30 02:11:19.396	2026-11-30 02:11:19.396	\N	\N
cmx2mtcso006608lems6dgatp	cmx2m5ade000708leasc34ub6	ESSAY	Sebutkan dan jelaskan 3 faktor yang mempengaruhi pertumbuhan ekonomi suatu negara!	\N	5	38	2026-11-30 02:11:20.712	2026-11-30 02:11:20.712	\N	\N
cmx2mtdsh006708letyp3olmj	cmx2m5ade000708leasc34ub6	ESSAY	Mengapa persatuan dan kesatuan sangat penting bagi bangsa Indonesia? Jelaskan!	\N	5	39	2026-11-30 02:11:22.001	2026-11-30 02:11:22.001	\N	\N
cmx2mtert006808lem5b9a7ul	cmx2m5ade000708leasc34ub6	ESSAY	Deskripsikan perbedaan antara hewan herbivora, karnivora, dan omnivora! Berikan masing-masing 1 contoh!	\N	5	40	2026-11-30 02:11:23.273	2026-11-30 02:11:23.273	\N	\N
cmx2mtfrq006908lezx2ua849	cmx2m5ade000708leasc34ub6	ESSAY	Jelaskan apa yang dimaksud dengan "Revolusi Industri 4.0" dan berikan 2 contoh penerapannya di Indonesia!	\N	5	41	2026-11-30 02:11:24.566	2026-11-30 02:11:24.566	\N	\N
cmx2mtfsl006a08le9n5nyi41	cmx2m5ade000708leasc34ub6	PG	Hasil dari 23×2423×24 adalah...	\N	1	41	2026-11-30 02:11:24.597	2026-11-30 02:11:24.597	\N	\N
cmx2n0cu300br07jw5xld3k9g	cmx2m5ade000708leasc34ub6	PG	Siapa proklamator kemerdekaan Indonesia?	\N	1	43	2026-11-30 02:16:47.355	2026-11-30 02:16:47.355	\N	\N
cmx2n0e0200bx07jw55je3chl	cmx2m5ade000708leasc34ub6	PG	Hewan yang bernapas dengan insang adalah...	\N	1	44	2026-11-30 02:16:48.866	2026-11-30 02:16:48.866	\N	\N
cmx2n0f5m00c307jwt43u0ie1	cmx2m5ade000708leasc34ub6	PG	Ibu kota negara Indonesia adalah...	\N	1	45	2026-11-30 02:16:50.362	2026-11-30 02:16:50.362	\N	\N
cmx2n0gb400c907jwznmgxzbs	cmx2m5ade000708leasc34ub6	PG	Alat musik tradisional dari Jawa Barat adalah...	\N	1	46	2026-11-30 02:16:51.856	2026-11-30 02:16:51.856	\N	\N
cmx2n0hii00cf07jwejo5ex2o	cmx2m5ade000708leasc34ub6	PG	Planet terdekat dengan matahari adalah...	\N	1	47	2026-11-30 02:16:53.418	2026-11-30 02:16:53.418	\N	\N
cmx2n0ioq00cl07jwkjmqw9q8	cmx2m5ade000708leasc34ub6	PG	Organ tubuh yang berfungsi memompa darah adalah...	\N	1	48	2026-11-30 02:16:54.938	2026-11-30 02:16:54.938	\N	\N
cmx2n0jub00cr07jwjepi3l4e	cmx2m5ade000708leasc34ub6	PG	Bahasa pemrograman untuk web adalah...	\N	1	49	2026-11-30 02:16:56.435	2026-11-30 02:16:56.435	\N	\N
cmx2n0l2e00cx07jw23ug7p5w	cmx2m5ade000708leasc34ub6	PG	Gunung tertinggi di Indonesia adalah...	\N	1	50	2026-11-30 02:16:58.022	2026-11-30 02:16:58.022	\N	\N
cmx2n0m8q00d307jwubyai6vi	cmx2m5ade000708leasc34ub6	PG	Zat yang diperlukan tumbuhan untuk fotosintesis adalah...	\N	1	51	2026-11-30 02:16:59.546	2026-11-30 02:16:59.546	\N	\N
cmx2n0nfw00d907jwj4vmpuua	cmx2m5ade000708leasc34ub6	PG	Lagu kebangsaan Indonesia adalah...	\N	1	52	2026-11-30 02:17:01.1	2026-11-30 02:17:01.1	\N	\N
cmx2n0omh00df07jwwz1bgvi7	cmx2m5ade000708leasc34ub6	PG	Mata uang negara Jepang adalah...	\N	1	53	2026-11-30 02:17:02.633	2026-11-30 02:17:02.633	\N	\N
cmx2n0ptx00dl07jwuxwknenu	cmx2m5ade000708leasc34ub6	PG	Alat untuk mengukur suhu adalah...	\N	1	54	2026-11-30 02:17:04.197	2026-11-30 02:17:04.197	\N	\N
cmx2n0r1p00dr07jwfxv4xxlz	cmx2m5ade000708leasc34ub6	PG	Berapa jumlah pemain sepak bola dalam satu tim?	\N	1	55	2026-11-30 02:17:05.773	2026-11-30 02:17:05.773	\N	\N
cmx2n0s9f00dx07jwbt4c33n0	cmx2m5ade000708leasc34ub6	PG	Ibu dari Nabi Isa AS adalah...	\N	1	56	2026-11-30 02:17:07.347	2026-11-30 02:17:07.347	\N	\N
cmx2n0tha00e307jwtmboc8gd	cmx2m5ade000708leasc34ub6	PG	Bilangan prima terkecil adalah...	\N	1	57	2026-11-30 02:17:08.926	2026-11-30 02:17:08.926	\N	\N
cmx2n0uvm00e907jw163oozk2	cmx2m5ade000708leasc34ub6	PG	Benua terluas di dunia adalah...	\N	1	58	2026-11-30 02:17:10.738	2026-11-30 02:17:10.738	\N	\N
cmx2n0w3h00ef07jwwk584y87	cmx2m5ade000708leasc34ub6	PG	Siapa penemu bola lampu?	\N	1	59	2026-11-30 02:17:12.317	2026-11-30 02:17:12.317	\N	\N
cmx2n0xbp00el07jw74ww2dmw	cmx2m5ade000708leasc34ub6	PG	Yang termasuk kebutuhan primer adalah...	\N	1	60	2026-11-30 02:17:13.909	2026-11-30 02:17:13.909	\N	\N
cmx2n0yn600er07jw1bjvvegw	cmx2m5ade000708leasc34ub6	PG	Zat yang memiliki pH netral adalah...	\N	1	61	2026-11-30 02:17:15.618	2026-11-30 02:17:15.618	\N	\N
cmx2n0zum00ex07jwffqz6c49	cmx2m5ade000708leasc34ub6	PG	Peristiwa perubahan wujud dari gas ke cair disebut...	\N	1	62	2026-11-30 02:17:17.182	2026-11-30 02:17:17.182	\N	\N
cmx2n117000f307jwwvlqal0f	cmx2m5ade000708leasc34ub6	PG	Semboyan negara Indonesia adalah...	\N	1	63	2026-11-30 02:17:18.925	2026-11-30 02:17:18.925	\N	\N
cmx2n12fr00f907jwnmaausef	cmx2m5ade000708leasc34ub6	PG	Tokoh yang mengemukakan teori gravitasi adalah...	\N	1	64	2026-11-30 02:17:20.535	2026-11-30 02:17:20.535	\N	\N
cmx2n14l900ff07jwuv92mvgu	cmx2m5ade000708leasc34ub6	PG	Hasil dari 15 + 27 adalah...	\N	1	65	2026-11-30 02:17:23.325	2026-11-30 02:17:23.325	\N	\N
cmx2n15ul00fl07jwm91ccbbh	cmx2m5ade000708leasc34ub6	PG	Bagian tumbuhan yang berfungsi menyerap air adalah...	\N	1	66	2026-11-30 02:17:24.957	2026-11-30 02:17:24.957	\N	\N
cmx2n170j00fr07jw5y2qoghs	cmx2m5ade000708leasc34ub6	PG	Siapa presiden ke-3 Indonesia?	\N	1	67	2026-11-30 02:17:26.467	2026-11-30 02:17:26.467	\N	\N
cmx2n186h00fx07jw5cw8iywl	cmx2m5ade000708leasc34ub6	PG	Alat musik yang dimainkan dengan cara dipukul adalah...	\N	1	68	2026-11-30 02:17:27.977	2026-11-30 02:17:27.977	\N	\N
cmx2n19fy00g307jw90w4vuyx	cmx2m5ade000708leasc34ub6	PG	Ibu kota provinsi Jawa Timur adalah...	\N	1	69	2026-11-30 02:17:29.614	2026-11-30 02:17:29.614	\N	\N
cmx2n1ao100g907jwptjjz8hz	cmx2m5ade000708leasc34ub6	PG	Bahan bakar utama kendaraan bermotor adalah...	\N	1	70	2026-11-30 02:17:31.201	2026-11-30 02:17:31.201	\N	\N
cmx2n1bzl00gf07jwygafpvz4	cmx2m5ade000708leasc34ub6	PG	Yang termasuk contoh energi terbarukan adalah...	\N	1	71	2026-11-30 02:17:32.913	2026-11-30 02:17:32.913	\N	\N
cmx2n1dbq00gl07jwmq9nl0kt	cmx2m5ade000708leasc34ub6	PG_MULTI	Manakah yang termasuk hewan mamalia? (Pilih lebih dari satu)	\N	2	72	2026-11-30 02:17:34.646	2026-11-30 02:17:34.646	\N	\N
cmx2n1ejm00gr07jw2wcflroc	cmx2m5ade000708leasc34ub6	PG_MULTI	Manakah yang termasuk warna primer? (Pilih lebih dari satu)	\N	2	73	2026-11-30 02:17:36.226	2026-11-30 02:17:36.226	\N	\N
cmx2n1fql00gx07jws18vg4s8	cmx2m5ade000708leasc34ub6	PG_MULTI	Manakah yang termasuk perangkat output komputer? (Pilih lebih dari satu)	\N	2	74	2026-11-30 02:17:37.773	2026-11-30 02:17:37.773	\N	\N
cmx2n1h2c00h307jwojftiebz	cmx2m5ade000708leasc34ub6	BENAR_SALAH	Berdasarkan teks di atas, tentukan Benar atau Salah untuk setiap pernyataan berikut!	\N	3	75	2026-11-30 02:17:39.492	2026-11-30 02:17:39.492	\N	Pada tanggal 17 Agustus 1945, Indonesia memproklamasikan kemerdekaannya. Teks proklamasi dibacakan oleh Ir. Soekarno didampingi Drs. Mohammad Hatta.
cmx2n1ica00h707jwhrznq1bu	cmx2m5ade000708leasc34ub6	BENAR_SALAH	Berdasarkan teks di atas, tentukan Benar atau Salah untuk setiap pernyataan berikut!	\N	3	76	2026-11-30 02:17:41.146	2026-11-30 02:17:41.146	\N	Fotosintesis adalah proses tumbuhan hijau mengubah energi cahaya matahari menjadi energi kimia dengan bantuan klorofil. Proses ini menghasilkan oksigen dan glukosa.
cmx2n1jin00hb07jwha12ara0	cmx2m5ade000708leasc34ub6	ESSAY	Jelaskan secara singkat proses terjadinya fotosintesis pada tumbuhan!	\N	5	77	2026-11-30 02:17:42.671	2026-11-30 02:17:42.671	\N	\N
cmx2n1kjq00hc07jwzrgn7pkk	cmx2m5ade000708leasc34ub6	ESSAY	Sebutkan dan jelaskan 3 faktor yang mempengaruhi pertumbuhan ekonomi suatu negara!	\N	5	78	2026-11-30 02:17:44.006	2026-11-30 02:17:44.006	\N	\N
cmx2n1lo400hd07jw30buknkw	cmx2m5ade000708leasc34ub6	ESSAY	Mengapa persatuan dan kesatuan sangat penting bagi bangsa Indonesia? Jelaskan!	\N	5	79	2026-11-30 02:17:45.46	2026-11-30 02:17:45.46	\N	\N
cmx2n1mnt00he07jwi6l1n34m	cmx2m5ade000708leasc34ub6	ESSAY	Deskripsikan perbedaan antara hewan herbivora, karnivora, dan omnivora! Berikan masing-masing 1 contoh!	\N	5	80	2026-11-30 02:17:46.745	2026-11-30 02:17:46.745	\N	\N
cmx2to1z4000108jnzr6sm9xa	cmx2tetba000008jnh2kohb37	PG	Hasil dari 23×2423×24 adalah...	\N	1	1	2026-11-30 05:23:10.72	2026-11-30 05:23:10.72	\N	\N
cmx2to35b000708jn1pdbfpt8	cmx2tetba000008jnh2kohb37	PG	Siapa proklamator kemerdekaan Indonesia?	\N	1	2	2026-11-30 05:23:12.239	2026-11-30 05:23:12.239	\N	\N
cmx2to4ar000d08jn2mc62m8e	cmx2tetba000008jnh2kohb37	PG	Hewan yang bernapas dengan insang adalah...	\N	1	3	2026-11-30 05:23:13.731	2026-11-30 05:23:13.731	\N	\N
cmx2to5hd000j08jnmd7bogba	cmx2tetba000008jnh2kohb37	PG	Ibu kota negara Indonesia adalah...	\N	1	4	2026-11-30 05:23:15.266	2026-11-30 05:23:15.266	\N	\N
cmx2to6oe000p08jnqb5zq94k	cmx2tetba000008jnh2kohb37	PG	Alat musik tradisional dari Jawa Barat adalah...	\N	1	5	2026-11-30 05:23:16.814	2026-11-30 05:23:16.814	\N	\N
cmx2to7vc000v08jn74xpnoj6	cmx2tetba000008jnh2kohb37	PG	Planet terdekat dengan matahari adalah...	\N	1	6	2026-11-30 05:23:18.36	2026-11-30 05:23:18.36	\N	\N
cmx2to921001108jndb15i8cd	cmx2tetba000008jnh2kohb37	PG	Organ tubuh yang berfungsi memompa darah adalah...	\N	1	7	2026-11-30 05:23:19.897	2026-11-30 05:23:19.897	\N	\N
cmx2toa8a001708jnv648dmj1	cmx2tetba000008jnh2kohb37	PG	Bahasa pemrograman untuk web adalah...	\N	1	8	2026-11-30 05:23:21.418	2026-11-30 05:23:21.418	\N	\N
cmx2tobf0001d08jnw39v7vvz	cmx2tetba000008jnh2kohb37	PG	Gunung tertinggi di Indonesia adalah...	\N	1	9	2026-11-30 05:23:22.956	2026-11-30 05:23:22.956	\N	\N
cmx2tocko001j08jnc1fqn3wa	cmx2tetba000008jnh2kohb37	PG	Zat yang diperlukan tumbuhan untuk fotosintesis adalah...	\N	1	10	2026-11-30 05:23:24.456	2026-11-30 05:23:24.456	\N	\N
cmx2tods1001p08jn5uhytgss	cmx2tetba000008jnh2kohb37	PG	Lagu kebangsaan Indonesia adalah...	\N	1	11	2026-11-30 05:23:26.017	2026-11-30 05:23:26.017	\N	\N
cmx2toez5001v08jnt399465p	cmx2tetba000008jnh2kohb37	PG	Mata uang negara Jepang adalah...	\N	1	12	2026-11-30 05:23:27.569	2026-11-30 05:23:27.569	\N	\N
cmx2tog5f002108jnw4wp4rr9	cmx2tetba000008jnh2kohb37	PG	Alat untuk mengukur suhu adalah...	\N	1	13	2026-11-30 05:23:29.091	2026-11-30 05:23:29.091	\N	\N
cmx2tohg1002708jncm16530j	cmx2tetba000008jnh2kohb37	PG	Berapa jumlah pemain sepak bola dalam satu tim?	\N	1	14	2026-11-30 05:23:30.769	2026-11-30 05:23:30.769	\N	\N
cmx2toiqs002d08jn2lu5w2b6	cmx2tetba000008jnh2kohb37	PG	Ibu dari Nabi Isa AS adalah...	\N	1	15	2026-11-30 05:23:32.452	2026-11-30 05:23:32.452	\N	\N
cmx2tojy3002j08jnra7xz63w	cmx2tetba000008jnh2kohb37	PG	Bilangan prima terkecil adalah...	\N	1	16	2026-11-30 05:23:34.011	2026-11-30 05:23:34.011	\N	\N
cmx2tol3k002p08jnjnpfamr6	cmx2tetba000008jnh2kohb37	PG	Benua terluas di dunia adalah...	\N	1	17	2026-11-30 05:23:35.504	2026-11-30 05:23:35.504	\N	\N
cmx2tombg002v08jnnq9zepeb	cmx2tetba000008jnh2kohb37	PG	Siapa penemu bola lampu?	\N	1	18	2026-11-30 05:23:37.084	2026-11-30 05:23:37.084	\N	\N
cmx2tonij003108jnuvhoblt9	cmx2tetba000008jnh2kohb37	PG	Yang termasuk kebutuhan primer adalah...	\N	1	19	2026-11-30 05:23:38.635	2026-11-30 05:23:38.635	\N	\N
cmx2tooop003708jnw25zfhf5	cmx2tetba000008jnh2kohb37	PG	Zat yang memiliki pH netral adalah...	\N	1	20	2026-11-30 05:23:40.153	2026-11-30 05:23:40.153	\N	\N
cmx2topvb003d08jngwwfw8d3	cmx2tetba000008jnh2kohb37	PG	Peristiwa perubahan wujud dari gas ke cair disebut...	\N	1	21	2026-11-30 05:23:41.687	2026-11-30 05:23:41.687	\N	\N
cmx2tor1s003j08jnu1twjxkm	cmx2tetba000008jnh2kohb37	PG	Semboyan negara Indonesia adalah...	\N	1	22	2026-11-30 05:23:43.216	2026-11-30 05:23:43.216	\N	\N
cmx2tos8z003p08jnysvlfw61	cmx2tetba000008jnh2kohb37	PG	Tokoh yang mengemukakan teori gravitasi adalah...	\N	1	23	2026-11-30 05:23:44.771	2026-11-30 05:23:44.771	\N	\N
cmx2totfj003v08jnkoq0zzrj	cmx2tetba000008jnh2kohb37	PG	Hasil dari 15 + 27 adalah...	\N	1	24	2026-11-30 05:23:46.303	2026-11-30 05:23:46.303	\N	\N
cmx2toulx004108jnli62xmji	cmx2tetba000008jnh2kohb37	PG	Bagian tumbuhan yang berfungsi menyerap air adalah...	\N	1	25	2026-11-30 05:23:47.829	2026-11-30 05:23:47.829	\N	\N
cmx2tovu7004708jn1xvo8380	cmx2tetba000008jnh2kohb37	PG	Siapa presiden ke-3 Indonesia?	\N	1	26	2026-11-30 05:23:49.423	2026-11-30 05:23:49.423	\N	\N
cmx2tox29004d08jnetzbgmio	cmx2tetba000008jnh2kohb37	PG	Alat musik yang dimainkan dengan cara dipukul adalah...	\N	1	27	2026-11-30 05:23:51.009	2026-11-30 05:23:51.009	\N	\N
cmx2toy8x004j08jndo27h8mw	cmx2tetba000008jnh2kohb37	PG	Ibu kota provinsi Jawa Timur adalah...	\N	1	28	2026-11-30 05:23:52.545	2026-11-30 05:23:52.545	\N	\N
cmx2tozfd004p08jnkac1vyso	cmx2tetba000008jnh2kohb37	PG	Bahan bakar utama kendaraan bermotor adalah...	\N	1	29	2026-11-30 05:23:54.073	2026-11-30 05:23:54.073	\N	\N
cmx2tp0kq004v08jnx3t4hopx	cmx2tetba000008jnh2kohb37	PG	Yang termasuk contoh energi terbarukan adalah...	\N	1	30	2026-11-30 05:23:55.562	2026-11-30 05:23:55.562	\N	\N
cmx2tp1q5005108jnwsdayjmg	cmx2tetba000008jnh2kohb37	PG_MULTI	Manakah yang termasuk hewan mamalia? (Pilih lebih dari satu)	\N	2	31	2026-11-30 05:23:57.053	2026-11-30 05:23:57.053	\N	\N
cmx2tp2wk005708jnv1o4tm6y	cmx2tetba000008jnh2kohb37	PG_MULTI	Manakah yang termasuk warna primer? (Pilih lebih dari satu)	\N	2	32	2026-11-30 05:23:58.58	2026-11-30 05:23:58.58	\N	\N
cmx2tp43l005d08jnamptap9w	cmx2tetba000008jnh2kohb37	PG_MULTI	Manakah yang termasuk perangkat output komputer? (Pilih lebih dari satu)	\N	2	33	2026-11-30 05:24:00.129	2026-11-30 05:24:00.129	\N	\N
cmx2tp5cb005j08jnbv8ai222	cmx2tetba000008jnh2kohb37	BENAR_SALAH	Berdasarkan teks di atas, tentukan Benar atau Salah untuk setiap pernyataan berikut!	\N	3	34	2026-11-30 05:24:01.739	2026-11-30 05:24:01.739	\N	Pada tanggal 17 Agustus 1945, Indonesia memproklamasikan kemerdekaannya. Teks proklamasi dibacakan oleh Ir. Soekarno didampingi Drs. Mohammad Hatta.
cmx2tp6ji005n08jnfkwam0te	cmx2tetba000008jnh2kohb37	BENAR_SALAH	Berdasarkan teks di atas, tentukan Benar atau Salah untuk setiap pernyataan berikut!	\N	3	35	2026-11-30 05:24:03.294	2026-11-30 05:24:03.294	\N	Fotosintesis adalah proses tumbuhan hijau mengubah energi cahaya matahari menjadi energi kimia dengan bantuan klorofil. Proses ini menghasilkan oksigen dan glukosa.
cmx2tp7p2005r08jnlta8rxon	cmx2tetba000008jnh2kohb37	ESSAY	Jelaskan secara singkat proses terjadinya fotosintesis pada tumbuhan!	\N	5	36	2026-11-30 05:24:04.79	2026-11-30 05:24:04.79	\N	\N
cmx2tp8r9005s08jnxy9ab541	cmx2tetba000008jnh2kohb37	ESSAY	Sebutkan dan jelaskan 3 faktor yang mempengaruhi pertumbuhan ekonomi suatu negara!	\N	5	37	2026-11-30 05:24:06.165	2026-11-30 05:24:06.165	\N	\N
cmx2tp9se005t08jnnk51fta0	cmx2tetba000008jnh2kohb37	ESSAY	Mengapa persatuan dan kesatuan sangat penting bagi bangsa Indonesia? Jelaskan!	\N	5	38	2026-11-30 05:24:07.502	2026-11-30 05:24:07.502	\N	\N
cmx2tpat3005u08jnqqwurc1e	cmx2tetba000008jnh2kohb37	ESSAY	Deskripsikan perbedaan antara hewan herbivora, karnivora, dan omnivora! Berikan masing-masing 1 contoh!	\N	5	39	2026-11-30 05:24:08.823	2026-11-30 05:24:08.823	\N	\N
cmx2tpbuh005v08jn0ll4dcz8	cmx2tetba000008jnh2kohb37	ESSAY	Jelaskan apa yang dimaksud dengan "Revolusi Industri 4.0" dan berikan 2 contoh penerapannya di Indonesia!	\N	5	40	2026-11-30 05:24:10.169	2026-11-30 05:24:10.169	\N	\N
\.


--
-- Data for Name: QuestionOption; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."QuestionOption" (id, "questionId", teks, "isCorrect", urutan, "gambarUrl") FROM stdin;
cmx2to24u000208jnn4xwzuuc	cmx2to1z4000108jnzr6sm9xa	2727	t	0	\N
cmx2to24u000308jnnevdl4b4	cmx2to1z4000108jnzr6sm9xa	212212	f	0	\N
cmx2to24u000408jnlhlvwg4c	cmx2to1z4000108jnzr6sm9xa	4747	f	0	\N
cmx2to24u000508jng78w6igq	cmx2to1z4000108jnzr6sm9xa	412412	f	0	\N
cmx2to24u000608jnunz6qm4j	cmx2to1z4000108jnzr6sm9xa	8787	f	0	\N
cmx2to3av000808jn2qwjlhye	cmx2to35b000708jn1pdbfpt8	Soekarno-Hatta	t	0	\N
cmx2to3av000908jny4ogvk3m	cmx2to35b000708jn1pdbfpt8	Soeharto	f	0	\N
cmx2to3av000a08jnobtl0ibl	cmx2to35b000708jn1pdbfpt8	B.J. Habibie	f	0	\N
cmx2to3av000b08jnmsgnvaj3	cmx2to35b000708jn1pdbfpt8	Megawati	f	0	\N
cmx2to3av000c08jnwchmpwho	cmx2to35b000708jn1pdbfpt8	Gus Dur	f	0	\N
cmx2to4gb000e08jn6pe8udyt	cmx2to4ar000d08jn2mc62m8e	Kucing	f	0	\N
cmx2to4gb000f08jntky9cpdf	cmx2to4ar000d08jn2mc62m8e	Ikan	t	0	\N
cmx2to4gb000g08jns949rayr	cmx2to4ar000d08jn2mc62m8e	Ayam	f	0	\N
cmx2to4gb000h08jndllkus6n	cmx2to4ar000d08jn2mc62m8e	Sapi	f	0	\N
cmx2to4gb000i08jnvzdt7ssw	cmx2to4ar000d08jn2mc62m8e	Kambing	f	0	\N
cmx2to5my000k08jncqib3heo	cmx2to5hd000j08jnmd7bogba	Jakarta	t	0	\N
cmx2to5my000l08jnhwd3dobo	cmx2to5hd000j08jnmd7bogba	Bandung	f	0	\N
cmx2to5my000m08jn5dzsn2ol	cmx2to5hd000j08jnmd7bogba	Surabaya	f	0	\N
cmx2to5my000n08jn0yjqw0nc	cmx2to5hd000j08jnmd7bogba	Medan	f	0	\N
cmx2to5my000o08jnqli25u4d	cmx2to5hd000j08jnmd7bogba	Makassar	f	0	\N
cmx2to6ty000q08jn1zk7hi9u	cmx2to6oe000p08jnqb5zq94k	Angklung	t	0	\N
cmx2to6ty000r08jnh93muo7d	cmx2to6oe000p08jnqb5zq94k	Gamelan	f	0	\N
cmx2to6ty000s08jn5a0s7isc	cmx2to6oe000p08jnqb5zq94k	Sasando	f	0	\N
cmx2to6ty000t08jnaizsdn71	cmx2to6oe000p08jnqb5zq94k	Tifa	f	0	\N
cmx2to6ty000u08jnrlpt9sif	cmx2to6oe000p08jnqb5zq94k	Kolintang	f	0	\N
cmx2to80w000w08jnvo2lkpca	cmx2to7vc000v08jn74xpnoj6	Venus	f	0	\N
cmx2to80w000x08jnv3q631di	cmx2to7vc000v08jn74xpnoj6	Bumi	f	0	\N
cmx2to80w000y08jnl8uetvmo	cmx2to7vc000v08jn74xpnoj6	Merkurius	t	0	\N
cmx2to80w000z08jnsn3p4wxg	cmx2to7vc000v08jn74xpnoj6	Mars	f	0	\N
cmx2to80w001008jnjp6gxp14	cmx2to7vc000v08jn74xpnoj6	Jupiter	f	0	\N
cmx2to97l001208jnfxotymr5	cmx2to921001108jndb15i8cd	Paru-paru	f	0	\N
cmx2to97l001308jn9terpzj1	cmx2to921001108jndb15i8cd	Jantung	t	0	\N
cmx2to97l001408jny0rjzizb	cmx2to921001108jndb15i8cd	Hati	f	0	\N
cmx2to97l001508jnf9c5bjug	cmx2to921001108jndb15i8cd	Ginjal	f	0	\N
cmx2to97l001608jnrbuddyj0	cmx2to921001108jndb15i8cd	Lambung	f	0	\N
cmx2toadv001808jnzkv8kkq2	cmx2toa8a001708jnv648dmj1	Python	f	0	\N
cmx2toadv001908jnhvug8alf	cmx2toa8a001708jnv648dmj1	Java	f	0	\N
cmx2toadv001a08jnzcva5bnm	cmx2toa8a001708jnv648dmj1	JavaScript	t	0	\N
cmx2toadv001b08jnb9icaacb	cmx2toa8a001708jnv648dmj1	C++	f	0	\N
cmx2toadv001c08jnkrzzqavi	cmx2toa8a001708jnv648dmj1	PHP	f	0	\N
cmx2tobkl001e08jnokcjqbbt	cmx2tobf0001d08jnw39v7vvz	Semeru	f	0	\N
cmx2tobkl001f08jna5myqedg	cmx2tobf0001d08jnw39v7vvz	Rinjani	f	0	\N
cmx2tobkl001g08jnxr8n78li	cmx2tobf0001d08jnw39v7vvz	Jayawijaya	t	0	\N
cmx2tobkl001h08jn51t18aau	cmx2tobf0001d08jnw39v7vvz	Merapi	f	0	\N
cmx2tobkl001i08jnfpum382o	cmx2tobf0001d08jnw39v7vvz	Sinabung	f	0	\N
cmx2tocq8001k08jnh4326kd7	cmx2tocko001j08jnc1fqn3wa	Oksigen	f	0	\N
cmx2tocq8001l08jnnv8svphe	cmx2tocko001j08jnc1fqn3wa	Karbon Dioksida	t	0	\N
cmx2tocq8001m08jnunfbr9n3	cmx2tocko001j08jnc1fqn3wa	Nitrogen	f	0	\N
cmx2tocq8001n08jn2brpuxjq	cmx2tocko001j08jnc1fqn3wa	Hidrogen	f	0	\N
cmx2tocq8001o08jnwg97hrig	cmx2tocko001j08jnc1fqn3wa	Helium	f	0	\N
cmx2todxl001q08jnxb7guf6u	cmx2tods1001p08jn5uhytgss	Indonesia Raya	t	0	\N
cmx2todxl001r08jnzg23rq9r	cmx2tods1001p08jn5uhytgss	Garuda Pancasila	f	0	\N
cmx2todxl001s08jnlxyrc7gy	cmx2tods1001p08jn5uhytgss	Bagimu Negeri	f	0	\N
cmx2todxl001t08jnenehtds3	cmx2tods1001p08jn5uhytgss	Tanah Airku	f	0	\N
cmx2todxl001u08jnijtpr7hr	cmx2tods1001p08jn5uhytgss	Rayuan Pulau Kelapa	f	0	\N
cmx2tof4q001w08jn9hut56hk	cmx2toez5001v08jnt399465p	Won	f	0	\N
cmx2tof4q001x08jndhcvlh8p	cmx2toez5001v08jnt399465p	Yuan	f	0	\N
cmx2tof4q001y08jnrrt0p1tp	cmx2toez5001v08jnt399465p	Yen	t	0	\N
cmx2tof4q001z08jn54av14sx	cmx2toez5001v08jnt399465p	Ringgit	f	0	\N
cmx2tof4q002008jne5jb5pji	cmx2toez5001v08jnt399465p	Baht	f	0	\N
cmx2togb0002208jn9d5lx6pn	cmx2tog5f002108jnw4wp4rr9	Barometer	f	0	\N
cmx2togb0002308jn83ua40cw	cmx2tog5f002108jnw4wp4rr9	Termometer	t	0	\N
cmx2togb0002408jn15vmx03r	cmx2tog5f002108jnw4wp4rr9	Higrometer	f	0	\N
cmx2togb0002508jnmwjgwuvu	cmx2tog5f002108jnw4wp4rr9	Anemometer	f	0	\N
cmx2togb0002608jn15tdqgpu	cmx2tog5f002108jnw4wp4rr9	Voltmeter	f	0	\N
cmx2tohll002808jn15hktgs6	cmx2tohg1002708jncm16530j	9	f	0	\N
cmx2tohll002908jnxm8a8qc2	cmx2tohg1002708jncm16530j	10	f	0	\N
cmx2tohll002a08jn5gti5pj3	cmx2tohg1002708jncm16530j	11	t	0	\N
cmx2tohll002b08jnrggxspkp	cmx2tohg1002708jncm16530j	12	f	0	\N
cmx2tohll002c08jnp63mx73n	cmx2tohg1002708jncm16530j	13	f	0	\N
cmx2toiwc002e08jnp4mnp0lm	cmx2toiqs002d08jn2lu5w2b6	Siti Hajar	f	0	\N
cmx2toiwc002f08jnm6r78dnw	cmx2toiqs002d08jn2lu5w2b6	Siti Maryam	t	0	\N
cmx2toiwc002g08jnfew696z9	cmx2toiqs002d08jn2lu5w2b6	Siti Aisyah	f	0	\N
cmx2toiwc002h08jnjt4j5mk3	cmx2toiqs002d08jn2lu5w2b6	Siti Khadijah	f	0	\N
cmx2toiwc002i08jn8lsv2ol3	cmx2toiqs002d08jn2lu5w2b6	Siti Aminah	f	0	\N
cmx2tok3n002k08jny9025qv4	cmx2tojy3002j08jnra7xz63w	1	f	0	\N
cmx2tok3n002l08jnrnn7mn4p	cmx2tojy3002j08jnra7xz63w	2	t	0	\N
cmx2tok3n002m08jnd9vr2pa1	cmx2tojy3002j08jnra7xz63w	3	f	0	\N
cmx2tok3n002n08jnup3aqsvl	cmx2tojy3002j08jnra7xz63w	5	f	0	\N
cmx2tok3n002o08jnx49tqc9s	cmx2tojy3002j08jnra7xz63w	7	f	0	\N
cmx2tol94002q08jnxzxdeqbj	cmx2tol3k002p08jnjnpfamr6	Asia	t	0	\N
cmx2tol94002r08jn23esj69e	cmx2tol3k002p08jnjnpfamr6	Afrika	f	0	\N
cmx2tol94002s08jnbyctt1b0	cmx2tol3k002p08jnjnpfamr6	Eropa	f	0	\N
cmx2tol94002t08jng2vjxzco	cmx2tol3k002p08jnjnpfamr6	Amerika	f	0	\N
cmx2tol95002u08jndhl83l7x	cmx2tol3k002p08jnjnpfamr6	Australia	f	0	\N
cmx2tomh0002w08jnwv54pjx5	cmx2tombg002v08jnnq9zepeb	Thomas Edison	t	0	\N
cmx2tomh0002x08jnkbxbomhc	cmx2tombg002v08jnnq9zepeb	Albert Einstein	f	0	\N
cmx2tomh0002y08jnwp6yj4ek	cmx2tombg002v08jnnq9zepeb	Isaac Newton	f	0	\N
cmx2tomh0002z08jnp7l5tadm	cmx2tombg002v08jnnq9zepeb	Nikola Tesla	f	0	\N
cmx2tomh0003008jn8sb08cxj	cmx2tombg002v08jnnq9zepeb	Alexander Graham Bell	f	0	\N
cmx2tonof003208jnzhc52493	cmx2tonij003108jnuvhoblt9	Makanan	t	0	\N
cmx2tonof003308jn1tn3h7gf	cmx2tonij003108jnuvhoblt9	Mobil	f	0	\N
cmx2tonof003408jnb57l6wii	cmx2tonij003108jnuvhoblt9	Perhiasan	f	0	\N
cmx2tonof003508jnkze0cwby	cmx2tonij003108jnuvhoblt9	Liburan	f	0	\N
cmx2tonof003608jnqn7976bj	cmx2tonij003108jnuvhoblt9	Smartphone	f	0	\N
cmx2toou9003808jni1ozs12r	cmx2tooop003708jnw25zfhf5	Air murni	t	0	\N
cmx2toou9003908jnf6vjdy91	cmx2tooop003708jnw25zfhf5	Asam cuka	f	0	\N
cmx2toou9003a08jni2nv6uq0	cmx2tooop003708jnw25zfhf5	Air jeruk	f	0	\N
cmx2tooua003b08jnx22qid1o	cmx2tooop003708jnw25zfhf5	Sabun	f	0	\N
cmx2tooua003c08jn9z8duon0	cmx2tooop003708jnw25zfhf5	Air kapur	f	0	\N
cmx2toq0w003e08jnw0wr7o5x	cmx2topvb003d08jngwwfw8d3	Menguap	f	0	\N
cmx2toq0w003f08jn54ade1qd	cmx2topvb003d08jngwwfw8d3	Mengembun	t	0	\N
cmx2toq0w003g08jnpva989o3	cmx2topvb003d08jngwwfw8d3	Membeku	f	0	\N
cmx2toq0w003h08jnw6kuqkie	cmx2topvb003d08jngwwfw8d3	Menyublim	f	0	\N
cmx2toq0w003i08jnce7uk2co	cmx2topvb003d08jngwwfw8d3	Mencair	f	0	\N
cmx2tor7f003k08jn6dt0z5al	cmx2tor1s003j08jnu1twjxkm	Tut Wuri Handayani	f	0	\N
cmx2tor7f003l08jnz5p1nhfj	cmx2tor1s003j08jnu1twjxkm	Bhinneka Tunggal Ika	t	0	\N
cmx2tor7f003m08jnyyc8g4lc	cmx2tor1s003j08jnu1twjxkm	Garuda Pancasila	f	0	\N
cmx2tor7f003n08jnrjzauwzf	cmx2tor1s003j08jnu1twjxkm	Merdeka	f	0	\N
cmx2tor7f003o08jnmb7xegtt	cmx2tor1s003j08jnu1twjxkm	Pancasila	f	0	\N
cmx2tosel003q08jnwhigxbad	cmx2tos8z003p08jnysvlfw61	Galileo	f	0	\N
cmx2tosel003r08jn45azyzkt	cmx2tos8z003p08jnysvlfw61	Newton	t	0	\N
cmx2tosel003s08jnz5bw413o	cmx2tos8z003p08jnysvlfw61	Einstein	f	0	\N
cmx2tosel003t08jns3z1ze0y	cmx2tos8z003p08jnysvlfw61	Archimedes	f	0	\N
cmx2tosel003u08jncj6es6wv	cmx2tos8z003p08jnysvlfw61	Copernicus	f	0	\N
cmx2totlc003w08jn8zsmrws2	cmx2totfj003v08jnkoq0zzrj	32	f	0	\N
cmx2totlc003x08jnnqg63rq0	cmx2totfj003v08jnkoq0zzrj	42	t	0	\N
cmx2totlc003y08jnkvvoqpyo	cmx2totfj003v08jnkoq0zzrj	52	f	0	\N
cmx2totlc003z08jnbp5giul5	cmx2totfj003v08jnkoq0zzrj	62	f	0	\N
cmx2totlc004008jn8zwvw2bg	cmx2totfj003v08jnkoq0zzrj	72	f	0	\N
cmx2tourj004208jnn0ucatu6	cmx2toulx004108jnli62xmji	Daun	f	0	\N
cmx2tourj004308jn1yafkutt	cmx2toulx004108jnli62xmji	Batang	f	0	\N
cmx2tourj004408jn7h15pvrl	cmx2toulx004108jnli62xmji	Akar	t	0	\N
cmx2tourj004508jn1gmb6rdi	cmx2toulx004108jnli62xmji	Bunga	f	0	\N
cmx2tourj004608jn30sxhlue	cmx2toulx004108jnli62xmji	Buah	f	0	\N
cmx2tovzr004808jn2d3ie46v	cmx2tovu7004708jn1xvo8380	Soeharto	f	0	\N
cmx2tovzr004908jnz20ravyn	cmx2tovu7004708jn1xvo8380	B.J. Habibie	t	0	\N
cmx2tovzr004a08jn2thsd2w4	cmx2tovu7004708jn1xvo8380	Abdurrahman Wahid	f	0	\N
cmx2tovzr004b08jnsbjtsw8g	cmx2tovu7004708jn1xvo8380	Megawati	f	0	\N
cmx2tovzr004c08jnr9zxk0w4	cmx2tovu7004708jn1xvo8380	Susilo Bambang Yudhoyono	f	0	\N
cmx2mdiys008h07jwo1nvziy1	cmx2mdit6008e07jwn0mw9nto	3	f	0	\N
cmx2tox7u004e08jngljrcwk7	cmx2tox29004d08jnetzbgmio	Gitar	f	0	\N
cmx2tox7u004f08jnch3k6x5j	cmx2tox29004d08jnetzbgmio	Piano	f	0	\N
cmx2tox7u004g08jnu32dx83j	cmx2tox29004d08jnetzbgmio	Gendang	t	0	\N
cmx2tox7u004h08jn4pvpbwhi	cmx2tox29004d08jnetzbgmio	Biola	f	0	\N
cmx2tox7u004i08jnz51cg7u3	cmx2tox29004d08jnetzbgmio	Seruling	f	0	\N
cmx2md115005x07jwxa5u52z5	cmx2md0vj005w07jwonx8e6v9	2727	t	0	\N
cmx2md115005y07jw2i4hanvj	cmx2md0vj005w07jwonx8e6v9	212212	f	0	\N
cmx2md115005z07jwb7wd5xex	cmx2md0vj005w07jwonx8e6v9	4747	f	0	\N
cmx2md115006007jwcws1oi97	cmx2md0vj005w07jwonx8e6v9	412412	f	0	\N
cmx2md115006107jwu0eln83t	cmx2md0vj005w07jwonx8e6v9	8787	f	0	\N
cmx2md2ay006307jwx8baex4r	cmx2md25c006207jwra0wdnwo	Soekarno-Hatta	t	0	\N
cmx2md2ay006407jwgqj3xl77	cmx2md25c006207jwra0wdnwo	Soeharto	f	0	\N
cmx2md2ay006507jwecvqhizp	cmx2md25c006207jwra0wdnwo	B.J. Habibie	f	0	\N
cmx2md2ay006607jwn6fwe9p9	cmx2md25c006207jwra0wdnwo	Megawati	f	0	\N
cmx2md2ay006707jw8oscwu36	cmx2md25c006207jwra0wdnwo	Gus Dur	f	0	\N
cmx2md3hm006907jwejugxdf0	cmx2md3c0006807jwkoj0352e	Kucing	f	0	\N
cmx2md3hm006a07jwovp856vm	cmx2md3c0006807jwkoj0352e	Ikan	t	0	\N
cmx2md3hm006b07jw65vado8h	cmx2md3c0006807jwkoj0352e	Ayam	f	0	\N
cmx2md3hn006c07jwcr50nw30	cmx2md3c0006807jwkoj0352e	Sapi	f	0	\N
cmx2md3hn006d07jwuphh44qr	cmx2md3c0006807jwkoj0352e	Kambing	f	0	\N
cmx2md4ot006f07jwppbeo2pg	cmx2md4j7006e07jw7owv243g	Jakarta	t	0	\N
cmx2md4ot006g07jwsvd4rgv5	cmx2md4j7006e07jw7owv243g	Bandung	f	0	\N
cmx2md4ot006h07jw03wofnc9	cmx2md4j7006e07jw7owv243g	Surabaya	f	0	\N
cmx2md4ot006i07jwhw4pbmkt	cmx2md4j7006e07jw7owv243g	Medan	f	0	\N
cmx2md4ot006j07jw6tzk7n2o	cmx2md4j7006e07jw7owv243g	Makassar	f	0	\N
cmx2md5ue006l07jwszhnt0n9	cmx2md5os006k07jw9gwzn41i	Angklung	t	0	\N
cmx2md5ue006m07jwipguke2p	cmx2md5os006k07jw9gwzn41i	Gamelan	f	0	\N
cmx2md5ue006n07jwvdas7iry	cmx2md5os006k07jw9gwzn41i	Sasando	f	0	\N
cmx2md5ue006o07jw9fqpa0dz	cmx2md5os006k07jw9gwzn41i	Tifa	f	0	\N
cmx2md5ue006p07jw4h1vo8k2	cmx2md5os006k07jw9gwzn41i	Kolintang	f	0	\N
cmx2md70g006r07jwtl2lccd6	cmx2md6uu006q07jw70t98y6w	Venus	f	0	\N
cmx2md70g006s07jwnlu85w0a	cmx2md6uu006q07jw70t98y6w	Bumi	f	0	\N
cmx2md70g006t07jwoq9o9tjj	cmx2md6uu006q07jw70t98y6w	Merkurius	t	0	\N
cmx2md70g006u07jwtc78n64o	cmx2md6uu006q07jw70t98y6w	Mars	f	0	\N
cmx2md70g006v07jw9s8pmhgt	cmx2md6uu006q07jw70t98y6w	Jupiter	f	0	\N
cmx2md865006x07jwx7qqrdeg	cmx2md80j006w07jwzm3s7r26	Paru-paru	f	0	\N
cmx2md865006y07jwp0tudlap	cmx2md80j006w07jwzm3s7r26	Jantung	t	0	\N
cmx2md865006z07jwvx2kn5d0	cmx2md80j006w07jwzm3s7r26	Hati	f	0	\N
cmx2md865007007jwrae712te	cmx2md80j006w07jwzm3s7r26	Ginjal	f	0	\N
cmx2md865007107jw9kskwhz5	cmx2md80j006w07jwzm3s7r26	Lambung	f	0	\N
cmx2md9dz007307jwt9t06cuy	cmx2md98e007207jwz3p46atw	Python	f	0	\N
cmx2md9e0007407jw680l8a5b	cmx2md98e007207jwz3p46atw	Java	f	0	\N
cmx2md9e0007507jworw9p5oj	cmx2md98e007207jwz3p46atw	JavaScript	t	0	\N
cmx2md9e0007607jwswjbmsx0	cmx2md98e007207jwz3p46atw	C++	f	0	\N
cmx2md9e0007707jwtl1w40c4	cmx2md98e007207jwz3p46atw	PHP	f	0	\N
cmx2mdakd007907jwornr4zf3	cmx2mdaer007807jwp5ikk01k	Semeru	f	0	\N
cmx2mdakd007a07jw9zur8ygk	cmx2mdaer007807jwp5ikk01k	Rinjani	f	0	\N
cmx2mdakd007b07jw1rzu7bqj	cmx2mdaer007807jwp5ikk01k	Jayawijaya	t	0	\N
cmx2mdakd007c07jwpf0bwplb	cmx2mdaer007807jwp5ikk01k	Merapi	f	0	\N
cmx2mdakd007d07jwsvvpijaf	cmx2mdaer007807jwp5ikk01k	Sinabung	f	0	\N
cmx2mdbra007f07jwykt66fkp	cmx2mdblp007e07jwfiu9wfbg	Oksigen	f	0	\N
cmx2mdbra007g07jwauda0nlq	cmx2mdblp007e07jwfiu9wfbg	Karbon Dioksida	t	0	\N
cmx2mdbra007h07jwbpwv2mht	cmx2mdblp007e07jwfiu9wfbg	Nitrogen	f	0	\N
cmx2mdbra007i07jwxiwf204v	cmx2mdblp007e07jwfiu9wfbg	Hidrogen	f	0	\N
cmx2mdbra007j07jwl23hg3jj	cmx2mdblp007e07jwfiu9wfbg	Helium	f	0	\N
cmx2mdcxv007l07jwpzovtt7w	cmx2mdcs9007k07jwt6moqe72	Indonesia Raya	t	0	\N
cmx2mdcxv007m07jw4uaid5li	cmx2mdcs9007k07jwt6moqe72	Garuda Pancasila	f	0	\N
cmx2mdcxv007n07jwlxwl1o53	cmx2mdcs9007k07jwt6moqe72	Bagimu Negeri	f	0	\N
cmx2mdcxv007o07jwxc82zfxb	cmx2mdcs9007k07jwt6moqe72	Tanah Airku	f	0	\N
cmx2mdcxv007p07jw1hzdhadw	cmx2mdcs9007k07jwt6moqe72	Rayuan Pulau Kelapa	f	0	\N
cmx2mde4f007r07jwj9rtimmk	cmx2mddyt007q07jw9btf8fyu	Won	f	0	\N
cmx2mde4f007s07jwiq1sfoqq	cmx2mddyt007q07jw9btf8fyu	Yuan	f	0	\N
cmx2mde4f007t07jwz4c5njz9	cmx2mddyt007q07jw9btf8fyu	Yen	t	0	\N
cmx2mde4f007u07jwkifescw9	cmx2mddyt007q07jw9btf8fyu	Ringgit	f	0	\N
cmx2mde4f007v07jw66eo8sko	cmx2mddyt007q07jw9btf8fyu	Baht	f	0	\N
cmx2mdfbg007x07jwe3w1wjpf	cmx2mdf5u007w07jw3krt5bm1	Barometer	f	0	\N
cmx2mdfbg007y07jwfgh5k9jk	cmx2mdf5u007w07jw3krt5bm1	Termometer	t	0	\N
cmx2mdfbg007z07jwivk6lm4q	cmx2mdf5u007w07jw3krt5bm1	Higrometer	f	0	\N
cmx2mdfbg008007jwt7icgo2j	cmx2mdf5u007w07jw3krt5bm1	Anemometer	f	0	\N
cmx2mdfbg008107jwctdhigcq	cmx2mdf5u007w07jw3krt5bm1	Voltmeter	f	0	\N
cmx2mdggk008307jw4ysoo56t	cmx2mdgaz008207jwo6slfue8	9	f	0	\N
cmx2mdggk008407jwgi663yih	cmx2mdgaz008207jwo6slfue8	10	f	0	\N
cmx2mdggk008507jwx3fx7jqx	cmx2mdgaz008207jwo6slfue8	11	t	0	\N
cmx2mdggk008607jwwadc5b8o	cmx2mdgaz008207jwo6slfue8	12	f	0	\N
cmx2mdggk008707jwgod74rku	cmx2mdgaz008207jwo6slfue8	13	f	0	\N
cmx2mdhpn008907jw8qbbrsgz	cmx2mdhk1008807jwmqwpdffl	Siti Hajar	f	0	\N
cmx2mdhpn008a07jwpawhnqf9	cmx2mdhk1008807jwmqwpdffl	Siti Maryam	t	0	\N
cmx2mdhpn008b07jwajkftwv0	cmx2mdhk1008807jwmqwpdffl	Siti Aisyah	f	0	\N
cmx2mdhpn008c07jwf6y9pw0w	cmx2mdhk1008807jwmqwpdffl	Siti Khadijah	f	0	\N
cmx2mdhpn008d07jwkrmkwaui	cmx2mdhk1008807jwmqwpdffl	Siti Aminah	f	0	\N
cmx2mdiys008f07jwlw1oz94r	cmx2mdit6008e07jwn0mw9nto	1	f	0	\N
cmx2mdiys008g07jwh6uzitjf	cmx2mdit6008e07jwn0mw9nto	2	t	0	\N
cmx2toyeh004k08jne1bljyy7	cmx2toy8x004j08jndo27h8mw	Surabaya	t	0	\N
cmx2toyeh004l08jnhizrszqn	cmx2toy8x004j08jndo27h8mw	Malang	f	0	\N
cmx2mdiys008i07jw6ne6mklq	cmx2mdit6008e07jwn0mw9nto	5	f	0	\N
cmx2mdiys008j07jwb7t77s2x	cmx2mdit6008e07jwn0mw9nto	7	f	0	\N
cmx2mdkhw008l07jwnx77ibge	cmx2mdkca008k07jws0ergttq	Asia	t	0	\N
cmx2mdkhw008m07jwejp0pbvm	cmx2mdkca008k07jws0ergttq	Afrika	f	0	\N
cmx2mdkhw008n07jwmxdsibt8	cmx2mdkca008k07jws0ergttq	Eropa	f	0	\N
cmx2mdkhw008o07jw4zvjf6ep	cmx2mdkca008k07jws0ergttq	Amerika	f	0	\N
cmx2mdkhw008p07jw9iath9mu	cmx2mdkca008k07jws0ergttq	Australia	f	0	\N
cmx2mdlpr008r07jwe87a4tbr	cmx2mdlk5008q07jwzbtv2uns	Thomas Edison	t	0	\N
cmx2mdlpr008s07jw9647j5wp	cmx2mdlk5008q07jwzbtv2uns	Albert Einstein	f	0	\N
cmx2mdlpr008t07jw2rhwpj13	cmx2mdlk5008q07jwzbtv2uns	Isaac Newton	f	0	\N
cmx2mdlpr008u07jwhjmz3tow	cmx2mdlk5008q07jwzbtv2uns	Nikola Tesla	f	0	\N
cmx2mdlpr008v07jw0zp9wu51	cmx2mdlk5008q07jwzbtv2uns	Alexander Graham Bell	f	0	\N
cmx2mdmwq008x07jwrxjexm7p	cmx2mdmr4008w07jwy34sbdu6	Makanan	t	0	\N
cmx2mdmwq008y07jwcywfnm1t	cmx2mdmr4008w07jwy34sbdu6	Mobil	f	0	\N
cmx2mdmwq008z07jw0fxx9ze3	cmx2mdmr4008w07jwy34sbdu6	Perhiasan	f	0	\N
cmx2mdmwq009007jwymct55ce	cmx2mdmr4008w07jwy34sbdu6	Liburan	f	0	\N
cmx2mdmwq009107jwa7dpaga6	cmx2mdmr4008w07jwy34sbdu6	Smartphone	f	0	\N
cmx2mdo2s009307jw43yxj6kl	cmx2mdnx6009207jwl62oelgo	Air murni	t	0	\N
cmx2mdo2s009407jw42meluhd	cmx2mdnx6009207jwl62oelgo	Asam cuka	f	0	\N
cmx2mdo2s009507jwiw90ilon	cmx2mdnx6009207jwl62oelgo	Air jeruk	f	0	\N
cmx2mdo2s009607jwbownv14h	cmx2mdnx6009207jwl62oelgo	Sabun	f	0	\N
cmx2mdo2s009707jwbbvqpeae	cmx2mdnx6009207jwl62oelgo	Air kapur	f	0	\N
cmx2mdpac009907jw514oae4n	cmx2mdp4q009807jwx1rthlyy	Menguap	f	0	\N
cmx2mdpac009a07jw9iuwsi91	cmx2mdp4q009807jwx1rthlyy	Mengembun	t	0	\N
cmx2mdpac009b07jw6dej6gjy	cmx2mdp4q009807jwx1rthlyy	Membeku	f	0	\N
cmx2mdpac009c07jwpxyrhkco	cmx2mdp4q009807jwx1rthlyy	Menyublim	f	0	\N
cmx2mdpac009d07jwcydcr4fp	cmx2mdp4q009807jwx1rthlyy	Mencair	f	0	\N
cmx2mdqmm009f07jw8g4t3p56	cmx2mdqh0009e07jwieq4w133	Tut Wuri Handayani	f	0	\N
cmx2mdqmm009g07jwp4hf0dll	cmx2mdqh0009e07jwieq4w133	Bhinneka Tunggal Ika	t	0	\N
cmx2mdqmm009h07jw4afveqn7	cmx2mdqh0009e07jwieq4w133	Garuda Pancasila	f	0	\N
cmx2mdqmm009i07jw1e7m9buh	cmx2mdqh0009e07jwieq4w133	Merdeka	f	0	\N
cmx2mdqmm009j07jwlb4tmrkt	cmx2mdqh0009e07jwieq4w133	Pancasila	f	0	\N
cmx2mdrvs009l07jwzyhbzvtx	cmx2mdrq7009k07jwqw6smqaj	Galileo	f	0	\N
cmx2mdrvs009m07jwuhzadxda	cmx2mdrq7009k07jwqw6smqaj	Newton	t	0	\N
cmx2mdrvs009n07jwdvsqmncb	cmx2mdrq7009k07jwqw6smqaj	Einstein	f	0	\N
cmx2mdrvs009o07jw2in0czgh	cmx2mdrq7009k07jwqw6smqaj	Archimedes	f	0	\N
cmx2mdrvs009p07jwip8s9lw1	cmx2mdrq7009k07jwqw6smqaj	Copernicus	f	0	\N
cmx2mdt6d009r07jwv4nok1t4	cmx2mdt0r009q07jwccm0gm00	32	f	0	\N
cmx2mdt6d009s07jwjc347ujd	cmx2mdt0r009q07jwccm0gm00	42	t	0	\N
cmx2mdt6d009t07jwugag6rjo	cmx2mdt0r009q07jwccm0gm00	52	f	0	\N
cmx2mdt6d009u07jwk9aph9zy	cmx2mdt0r009q07jwccm0gm00	62	f	0	\N
cmx2mdt6d009v07jwfziea7wp	cmx2mdt0r009q07jwccm0gm00	72	f	0	\N
cmx2mduel009x07jwm4tqzh1s	cmx2mdu8z009w07jwe8p7459d	Daun	f	0	\N
cmx2mduem009y07jwnkpxa702	cmx2mdu8z009w07jwe8p7459d	Batang	f	0	\N
cmx2mduem009z07jw3vfnr9la	cmx2mdu8z009w07jwe8p7459d	Akar	t	0	\N
cmx2mduem00a007jw3mci4lv9	cmx2mdu8z009w07jwe8p7459d	Bunga	f	0	\N
cmx2mduem00a107jwme432lx2	cmx2mdu8z009w07jwe8p7459d	Buah	f	0	\N
cmx2mdvoi00a307jw1ybf1vsv	cmx2mdviw00a207jw6atymhha	Soeharto	f	0	\N
cmx2mdvoi00a407jwn0uyywlz	cmx2mdviw00a207jw6atymhha	B.J. Habibie	t	0	\N
cmx2mdvoi00a507jw2gidgo48	cmx2mdviw00a207jw6atymhha	Abdurrahman Wahid	f	0	\N
cmx2mdvoi00a607jwencihpk6	cmx2mdviw00a207jw6atymhha	Megawati	f	0	\N
cmx2mdvoi00a707jwqt3w7lv4	cmx2mdviw00a207jw6atymhha	Susilo Bambang Yudhoyono	f	0	\N
cmx2mdwz800a907jwqtlddbnv	cmx2mdwtn00a807jwknn3po7l	Gitar	f	0	\N
cmx2mdwz800aa07jwu11m939h	cmx2mdwtn00a807jwknn3po7l	Piano	f	0	\N
cmx2mdwz800ab07jwccno004k	cmx2mdwtn00a807jwknn3po7l	Gendang	t	0	\N
cmx2mdwz800ac07jwta16ih37	cmx2mdwtn00a807jwknn3po7l	Biola	f	0	\N
cmx2mdwz800ad07jwnc3g07k1	cmx2mdwtn00a807jwknn3po7l	Seruling	f	0	\N
cmx2mdy7z00af07jw4dkcah20	cmx2mdy2d00ae07jwkgvipm8b	Surabaya	t	0	\N
cmx2mdy7z00ag07jwi285iann	cmx2mdy2d00ae07jwkgvipm8b	Malang	f	0	\N
cmx2mdy7z00ah07jwcf8wa6oe	cmx2mdy2d00ae07jwkgvipm8b	Sidoarjo	f	0	\N
cmx2mdy7z00ai07jw7mjkkg5a	cmx2mdy2d00ae07jwkgvipm8b	Jember	f	0	\N
cmx2mdy7z00aj07jwzebrm9v8	cmx2mdy2d00ae07jwkgvipm8b	Banyuwangi	f	0	\N
cmx2mdze200al07jwgallbb8k	cmx2mdz8h00ak07jwcid0c7u2	Solar	f	0	\N
cmx2mdze300am07jwioc2pdg3	cmx2mdz8h00ak07jwcid0c7u2	Bensin	t	0	\N
cmx2mdze300an07jw1pe9lf0i	cmx2mdz8h00ak07jwcid0c7u2	Minyak Tanah	f	0	\N
cmx2mdze300ao07jwkcu9aoeo	cmx2mdz8h00ak07jwcid0c7u2	Gas	f	0	\N
cmx2mdze300ap07jw1twl6rd8	cmx2mdz8h00ak07jwcid0c7u2	Listrik	f	0	\N
cmx2me0kv00ar07jw4mo42moz	cmx2me0f900aq07jw99bx62ps	Batu bara	f	0	\N
cmx2me0kv00as07jwnw1xn7e4	cmx2me0f900aq07jw99bx62ps	Minyak bumi	f	0	\N
cmx2me0kv00at07jwkzk4bvxa	cmx2me0f900aq07jw99bx62ps	Sinar matahari	t	0	\N
cmx2me0kv00au07jw88xxz3ik	cmx2me0f900aq07jw99bx62ps	Gas alam	f	0	\N
cmx2me0kv00av07jwhz7rvlo1	cmx2me0f900aq07jw99bx62ps	Nuklir	f	0	\N
cmx2me1s300ax07jw797im8z7	cmx2me1mh00aw07jw33qyezdr	Kucing	t	0	\N
cmx2me1s300ay07jwrd5hr6qx	cmx2me1mh00aw07jw33qyezdr	Ayam	f	0	\N
cmx2me1s300az07jwzs25kw8g	cmx2me1mh00aw07jw33qyezdr	Anjing	t	0	\N
cmx2me1s300b007jw6idbk8n9	cmx2me1mh00aw07jw33qyezdr	Ikan	f	0	\N
cmx2me1s300b107jwilowcl24	cmx2me1mh00aw07jw33qyezdr	Kambing	t	0	\N
cmx2me2y000b307jwlcm5d0cw	cmx2me2sf00b207jw4xx96cdc	Merah	t	0	\N
cmx2me2y000b407jwpa82e2vt	cmx2me2sf00b207jw4xx96cdc	Hijau	f	0	\N
cmx2me2y000b507jwfxojyad9	cmx2me2sf00b207jw4xx96cdc	Biru	t	0	\N
cmx2me2y000b607jwoik0d6c7	cmx2me2sf00b207jw4xx96cdc	Kuning	t	0	\N
cmx2me2y000b707jw3rhxw6gv	cmx2me2sf00b207jw4xx96cdc	Ungu	f	0	\N
cmx2me45b00b907jw6r5tf6u7	cmx2me3zp00b807jwr7qz1ngk	Monitor	t	0	\N
cmx2me45b00ba07jwdnemtcko	cmx2me3zp00b807jwr7qz1ngk	Keyboard	f	0	\N
cmx2me45b00bb07jwiqz8qon2	cmx2me3zp00b807jwr7qz1ngk	Printer	t	0	\N
cmx2me45b00bc07jwgvp4h7b7	cmx2me3zp00b807jwr7qz1ngk	Mouse	f	0	\N
cmx2me45b00bd07jwkqjrwklh	cmx2me3zp00b807jwr7qz1ngk	Speaker	t	0	\N
cmx2me5ec00bf07jwo0xqweqo	cmx2me58r00be07jw3m8flat7	Proklamasi dibacakan oleh Ir. Soekarno.	t	0	\N
cmx2me5ec00bg07jwmklc9850	cmx2me58r00be07jw3m8flat7	Mohammad Hatta tidak hadir saat proklamasi.	f	0	\N
cmx2me5ec00bh07jwxu6dyyul	cmx2me58r00be07jw3m8flat7	Kemerdekaan diproklamasikan pada 17 Agustus 1945.	t	0	\N
cmx2me6jw00bj07jw5lwfuuam	cmx2me6ea00bi07jw575s0anl	Fotosintesis membutuhkan cahaya matahari.	t	0	\N
cmx2me6jw00bk07jw0arkh6aq	cmx2me6ea00bi07jw575s0anl	Fotosintesis menghasilkan karbon dioksida.	f	0	\N
cmx2me6jw00bl07jwqbzkltpp	cmx2me6ea00bi07jw575s0anl	Klorofil diperlukan dalam fotosintesis.	t	0	\N
cmx2mrxyv000c08le4ngbdjts	cmx2mrxt4000b08levxv20crl	2727	t	0	\N
cmx2mrxyv000d08lexj1te5n1	cmx2mrxt4000b08levxv20crl	212212	f	0	\N
cmx2mrxyv000e08le7pcx71mj	cmx2mrxt4000b08levxv20crl	4747	f	0	\N
cmx2mrxyv000f08lepphua09h	cmx2mrxt4000b08levxv20crl	412412	f	0	\N
cmx2mrxyv000g08lehc32za4z	cmx2mrxt4000b08levxv20crl	8787	f	0	\N
cmx2mrz7b000i08le8dtny3jg	cmx2mrz1s000h08le2nq6k5p7	Soekarno-Hatta	t	0	\N
cmx2mrz7b000j08le7nayggby	cmx2mrz1s000h08le2nq6k5p7	Soeharto	f	0	\N
cmx2mrz7b000k08leccrzyhk0	cmx2mrz1s000h08le2nq6k5p7	B.J. Habibie	f	0	\N
cmx2mrz7b000l08le7tk2lro1	cmx2mrz1s000h08le2nq6k5p7	Megawati	f	0	\N
cmx2mrz7b000m08lemqyklf44	cmx2mrz1s000h08le2nq6k5p7	Gus Dur	f	0	\N
cmx2ms0dp000o08leq3q7hbfc	cmx2ms086000n08le7kea81rd	Kucing	f	0	\N
cmx2ms0dp000p08lemer9l909	cmx2ms086000n08le7kea81rd	Ikan	t	0	\N
cmx2ms0dp000q08le2vjy390t	cmx2ms086000n08le7kea81rd	Ayam	f	0	\N
cmx2ms0dp000r08lelcslav7w	cmx2ms086000n08le7kea81rd	Sapi	f	0	\N
cmx2ms0dp000s08le8oglce7t	cmx2ms086000n08le7kea81rd	Kambing	f	0	\N
cmx2ms1k4000u08leum3fdfv5	cmx2ms1el000t08lev4iy64yc	Jakarta	t	0	\N
cmx2ms1k4000v08le1rr8kcki	cmx2ms1el000t08lev4iy64yc	Bandung	f	0	\N
cmx2ms1k4000w08ledtuirxxd	cmx2ms1el000t08lev4iy64yc	Surabaya	f	0	\N
cmx2ms1k4000x08lenim9su39	cmx2ms1el000t08lev4iy64yc	Medan	f	0	\N
cmx2ms1k4000y08levlh0owc9	cmx2ms1el000t08lev4iy64yc	Makassar	f	0	\N
cmx2ms2p7001008lepjjuk94l	cmx2ms2jp000z08lez1ssdt2x	Angklung	t	0	\N
cmx2ms2p7001108lez8ze8740	cmx2ms2jp000z08lez1ssdt2x	Gamelan	f	0	\N
cmx2ms2p7001208lel9ok0hbm	cmx2ms2jp000z08lez1ssdt2x	Sasando	f	0	\N
cmx2ms2p7001308le7kug96i4	cmx2ms2jp000z08lez1ssdt2x	Tifa	f	0	\N
cmx2ms2p7001408le9z5fo0ms	cmx2ms2jp000z08lez1ssdt2x	Kolintang	f	0	\N
cmx2ms3vt001608les3gkcmox	cmx2ms3qa001508letrx7ghng	Venus	f	0	\N
cmx2ms3vt001708le85bu7612	cmx2ms3qa001508letrx7ghng	Bumi	f	0	\N
cmx2ms3vt001808lehc11yw7y	cmx2ms3qa001508letrx7ghng	Merkurius	t	0	\N
cmx2ms3vt001908le2hjg1wiw	cmx2ms3qa001508letrx7ghng	Mars	f	0	\N
cmx2ms3vt001a08leglnw9i8t	cmx2ms3qa001508letrx7ghng	Jupiter	f	0	\N
cmx2ms518001c08le3aujjlk8	cmx2ms4vq001b08les9unnrn9	Paru-paru	f	0	\N
cmx2ms518001d08le904y6l5v	cmx2ms4vq001b08les9unnrn9	Jantung	t	0	\N
cmx2ms518001e08le23go3d65	cmx2ms4vq001b08les9unnrn9	Hati	f	0	\N
cmx2ms518001f08leu6vxtnbp	cmx2ms4vq001b08les9unnrn9	Ginjal	f	0	\N
cmx2ms518001g08ley3nttszy	cmx2ms4vq001b08les9unnrn9	Lambung	f	0	\N
cmx2ms682001i08le37p6cxi9	cmx2ms62k001h08leiglxk7ug	Python	f	0	\N
cmx2ms682001j08leul6pwr67	cmx2ms62k001h08leiglxk7ug	Java	f	0	\N
cmx2ms682001k08le89zgp0x2	cmx2ms62k001h08leiglxk7ug	JavaScript	t	0	\N
cmx2ms682001l08lerjr4iwrr	cmx2ms62k001h08leiglxk7ug	C++	f	0	\N
cmx2ms682001m08lecmsadla6	cmx2ms62k001h08leiglxk7ug	PHP	f	0	\N
cmx2ms7jo001o08lemmtdqnw8	cmx2ms7e6001n08lenla59hfr	Semeru	f	0	\N
cmx2ms7jo001p08le0x0jpxqo	cmx2ms7e6001n08lenla59hfr	Rinjani	f	0	\N
cmx2ms7jo001q08le4rxm948m	cmx2ms7e6001n08lenla59hfr	Jayawijaya	t	0	\N
cmx2ms7jo001r08lescx6rvrc	cmx2ms7e6001n08lenla59hfr	Merapi	f	0	\N
cmx2ms7jo001s08leipfai6ud	cmx2ms7e6001n08lenla59hfr	Sinabung	f	0	\N
cmx2ms8ql001u08le48vkq5cs	cmx2ms8l2001t08leh2eaxo1d	Oksigen	f	0	\N
cmx2ms8ql001v08leasjyyaqo	cmx2ms8l2001t08leh2eaxo1d	Karbon Dioksida	t	0	\N
cmx2ms8ql001w08leqd3jp9in	cmx2ms8l2001t08leh2eaxo1d	Nitrogen	f	0	\N
cmx2ms8ql001x08lesskrpez9	cmx2ms8l2001t08leh2eaxo1d	Hidrogen	f	0	\N
cmx2ms8ql001y08lelc0z0ovb	cmx2ms8l2001t08leh2eaxo1d	Helium	f	0	\N
cmx2msa1f002008lekzfkrr9g	cmx2ms9vw001z08le3nzl8gkw	Indonesia Raya	t	0	\N
cmx2msa1f002108le056k0or5	cmx2ms9vw001z08le3nzl8gkw	Garuda Pancasila	f	0	\N
cmx2msa1f002208lem6hfl0cv	cmx2ms9vw001z08le3nzl8gkw	Bagimu Negeri	f	0	\N
cmx2msa1f002308le23jwc4di	cmx2ms9vw001z08le3nzl8gkw	Tanah Airku	f	0	\N
cmx2msa1f002408le3hi77fp0	cmx2ms9vw001z08le3nzl8gkw	Rayuan Pulau Kelapa	f	0	\N
cmx2msb7q002608lekuw7b0oq	cmx2msb28002508lehpy4j4qb	Won	f	0	\N
cmx2msb7q002708le2nw120cl	cmx2msb28002508lehpy4j4qb	Yuan	f	0	\N
cmx2msb7q002808le8tv8m0h1	cmx2msb28002508lehpy4j4qb	Yen	t	0	\N
cmx2msb7q002908le8m7upy91	cmx2msb28002508lehpy4j4qb	Ringgit	f	0	\N
cmx2msb7q002a08lenfk08yel	cmx2msb28002508lehpy4j4qb	Baht	f	0	\N
cmx2mscfk002c08lej4sl7cld	cmx2msca2002b08le17h246su	Barometer	f	0	\N
cmx2mscfl002d08lecrnyhmnj	cmx2msca2002b08le17h246su	Termometer	t	0	\N
cmx2mscfl002e08leijfy8u82	cmx2msca2002b08le17h246su	Higrometer	f	0	\N
cmx2mscfl002f08leamz7oflq	cmx2msca2002b08le17h246su	Anemometer	f	0	\N
cmx2mscfl002g08leeqwykssv	cmx2msca2002b08le17h246su	Voltmeter	f	0	\N
cmx2msdpp002i08le9pzjkyfr	cmx2msdk8002h08lew8xw41ou	9	f	0	\N
cmx2msdpp002j08lexcckr0d8	cmx2msdk8002h08lew8xw41ou	10	f	0	\N
cmx2msdpp002k08lemyv2k0rv	cmx2msdk8002h08lew8xw41ou	11	t	0	\N
cmx2msdpp002l08le6n8rqeto	cmx2msdk8002h08lew8xw41ou	12	f	0	\N
cmx2msdpp002m08lehcureds7	cmx2msdk8002h08lew8xw41ou	13	f	0	\N
cmx2msevf002o08lewdgcqw4x	cmx2msepx002n08leg7cvpfxf	Siti Hajar	f	0	\N
cmx2msevf002p08lezy1rnaoh	cmx2msepx002n08leg7cvpfxf	Siti Maryam	t	0	\N
cmx2msevf002q08lev5tui69f	cmx2msepx002n08leg7cvpfxf	Siti Aisyah	f	0	\N
cmx2msevf002r08leznp5rgaq	cmx2msepx002n08leg7cvpfxf	Siti Khadijah	f	0	\N
cmx2msevf002s08le1yhb0dqv	cmx2msepx002n08leg7cvpfxf	Siti Aminah	f	0	\N
cmx2msgbe002u08ler5hboast	cmx2msg5w002t08le0riakyiv	1	f	0	\N
cmx2msgbe002v08lec8llxe71	cmx2msg5w002t08le0riakyiv	2	t	0	\N
cmx2msgbe002w08leezbe1dce	cmx2msg5w002t08le0riakyiv	3	f	0	\N
cmx2msgbe002x08lecbi0swck	cmx2msg5w002t08le0riakyiv	5	f	0	\N
cmx2msgbe002y08leh1bhfd4d	cmx2msg5w002t08le0riakyiv	7	f	0	\N
cmx2mshhf003008lebno4fqfj	cmx2mshbx002z08leorbvm9ba	Asia	t	0	\N
cmx2mshhf003108le9y3o8y3j	cmx2mshbx002z08leorbvm9ba	Afrika	f	0	\N
cmx2mshhf003208leavmhxr6d	cmx2mshbx002z08leorbvm9ba	Eropa	f	0	\N
cmx2mshhf003308le6wol3b0a	cmx2mshbx002z08leorbvm9ba	Amerika	f	0	\N
cmx2mshhf003408legjpewalc	cmx2mshbx002z08leorbvm9ba	Australia	f	0	\N
cmx2msin4003608lepgi4ip1k	cmx2msihm003508le02agxd4m	Thomas Edison	t	0	\N
cmx2msin4003708leqjgvybkv	cmx2msihm003508le02agxd4m	Albert Einstein	f	0	\N
cmx2msin4003808len3qavmen	cmx2msihm003508le02agxd4m	Isaac Newton	f	0	\N
cmx2msin4003908leyk84bljf	cmx2msihm003508le02agxd4m	Nikola Tesla	f	0	\N
cmx2msin4003a08lev0rp7fxe	cmx2msihm003508le02agxd4m	Alexander Graham Bell	f	0	\N
cmx2msjsf003c08leg21rtkwq	cmx2msjmw003b08lewqgypxx9	Makanan	t	0	\N
cmx2msjsf003d08le11fo9959	cmx2msjmw003b08lewqgypxx9	Mobil	f	0	\N
cmx2msjsf003e08lepet2xenj	cmx2msjmw003b08lewqgypxx9	Perhiasan	f	0	\N
cmx2msjsf003f08le079h87y8	cmx2msjmw003b08lewqgypxx9	Liburan	f	0	\N
cmx2msjsf003g08le0wh0i483	cmx2msjmw003b08lewqgypxx9	Smartphone	f	0	\N
cmx2mskyf003i08lepsrr6bw4	cmx2msksx003h08lew9rvziow	Air murni	t	0	\N
cmx2mskyf003j08leqwz264na	cmx2msksx003h08lew9rvziow	Asam cuka	f	0	\N
cmx2mskyf003k08le0gdbna5v	cmx2msksx003h08lew9rvziow	Air jeruk	f	0	\N
cmx2mskyf003l08leq6o90x0p	cmx2msksx003h08lew9rvziow	Sabun	f	0	\N
cmx2mskyf003m08le6yvcx9n6	cmx2msksx003h08lew9rvziow	Air kapur	f	0	\N
cmx2msm8t003o08lem7ln9u24	cmx2msm3b003n08lereafntjg	Menguap	f	0	\N
cmx2msm8t003p08le5nyzqyvq	cmx2msm3b003n08lereafntjg	Mengembun	t	0	\N
cmx2msm8t003q08lepzrr53ug	cmx2msm3b003n08lereafntjg	Membeku	f	0	\N
cmx2msm8t003r08lep9mbrcvb	cmx2msm3b003n08lereafntjg	Menyublim	f	0	\N
cmx2msm8t003s08let9m36rnw	cmx2msm3b003n08lereafntjg	Mencair	f	0	\N
cmx2mso8q003u08leuteyideu	cmx2mso38003t08le2zdc0wa3	Tut Wuri Handayani	f	0	\N
cmx2mso8q003v08lefr222u7g	cmx2mso38003t08le2zdc0wa3	Bhinneka Tunggal Ika	t	0	\N
cmx2mso8q003w08le20boyfq3	cmx2mso38003t08le2zdc0wa3	Garuda Pancasila	f	0	\N
cmx2mso8q003x08ledzvym86v	cmx2mso38003t08le2zdc0wa3	Merdeka	f	0	\N
cmx2mso8q003y08leww5j6vhf	cmx2mso38003t08le2zdc0wa3	Pancasila	f	0	\N
cmx2mspnz004008ledcsyvb5s	cmx2mspih003z08le8rrf6ecv	Galileo	f	0	\N
cmx2mspnz004108lektxevvqk	cmx2mspih003z08le8rrf6ecv	Newton	t	0	\N
cmx2mspnz004208lemyc8tck6	cmx2mspih003z08le8rrf6ecv	Einstein	f	0	\N
cmx2mspnz004308leb0x0cwn0	cmx2mspih003z08le8rrf6ecv	Archimedes	f	0	\N
cmx2mspnz004408le01i6ev9h	cmx2mspih003z08le8rrf6ecv	Copernicus	f	0	\N
cmx2msqu5004608le0aeysdmu	cmx2msqon004508le8agy8i9r	32	f	0	\N
cmx2msqu5004708len2baz6ls	cmx2msqon004508le8agy8i9r	42	t	0	\N
cmx2msqu5004808lecanjjdcq	cmx2msqon004508le8agy8i9r	52	f	0	\N
cmx2msqu5004908legj8vemoc	cmx2msqon004508le8agy8i9r	62	f	0	\N
cmx2msqu5004a08lewsd98w5f	cmx2msqon004508le8agy8i9r	72	f	0	\N
cmx2mss23004c08leuo4bqqv6	cmx2msrwl004b08lev0mlnukh	Daun	f	0	\N
cmx2mss23004d08lelvy0mqyk	cmx2msrwl004b08lev0mlnukh	Batang	f	0	\N
cmx2mss23004e08lemm9u6h3f	cmx2msrwl004b08lev0mlnukh	Akar	t	0	\N
cmx2mss23004f08le3aqa0non	cmx2msrwl004b08lev0mlnukh	Bunga	f	0	\N
cmx2mss23004g08le6thcljnk	cmx2msrwl004b08lev0mlnukh	Buah	f	0	\N
cmx2mst81004i08lel1xym7hn	cmx2mst2j004h08lejh71vfo1	Soeharto	f	0	\N
cmx2mst81004j08leiifbi807	cmx2mst2j004h08lejh71vfo1	B.J. Habibie	t	0	\N
cmx2mst81004k08le475utcfg	cmx2mst2j004h08lejh71vfo1	Abdurrahman Wahid	f	0	\N
cmx2mst81004l08leujmr85if	cmx2mst2j004h08lejh71vfo1	Megawati	f	0	\N
cmx2mst81004m08lel1vwhogy	cmx2mst2j004h08lejh71vfo1	Susilo Bambang Yudhoyono	f	0	\N
cmx2msufk004o08lekf6zlc6i	cmx2msua2004n08lesr4wuswr	Gitar	f	0	\N
cmx2msufk004p08lert997x06	cmx2msua2004n08lesr4wuswr	Piano	f	0	\N
cmx2msufk004q08le1g65zsey	cmx2msua2004n08lesr4wuswr	Gendang	t	0	\N
cmx2msufk004r08leuu8mcxdz	cmx2msua2004n08lesr4wuswr	Biola	f	0	\N
cmx2msufk004s08lea9xd23xq	cmx2msua2004n08lesr4wuswr	Seruling	f	0	\N
cmx2msvx4004u08le3l6a5m0a	cmx2msvrm004t08le5esf8hp7	Surabaya	t	0	\N
cmx2msvx4004v08le89okw5k5	cmx2msvrm004t08le5esf8hp7	Malang	f	0	\N
cmx2msvx4004w08leo7dqmccf	cmx2msvrm004t08le5esf8hp7	Sidoarjo	f	0	\N
cmx2msvx4004x08le8dolx3wq	cmx2msvrm004t08le5esf8hp7	Jember	f	0	\N
cmx2msvx4004y08le7uuj9aep	cmx2msvrm004t08le5esf8hp7	Banyuwangi	f	0	\N
cmx2msz3c005008le6tf8oe3z	cmx2msyxu004z08le73wsrt5b	Solar	f	0	\N
cmx2msz3c005108les8d4rzmi	cmx2msyxu004z08le73wsrt5b	Bensin	t	0	\N
cmx2msz3c005208let81w90x3	cmx2msyxu004z08le73wsrt5b	Minyak Tanah	f	0	\N
cmx2msz3c005308lex3zvcpks	cmx2msyxu004z08le73wsrt5b	Gas	f	0	\N
cmx2msz3c005408le7v19a2lw	cmx2msyxu004z08le73wsrt5b	Listrik	f	0	\N
cmx2mt0a6005608lezeftyvao	cmx2mt04o005508lenq8q0j50	Batu bara	f	0	\N
cmx2mt0a6005708ley0dhgju3	cmx2mt04o005508lenq8q0j50	Minyak bumi	f	0	\N
cmx2mt0a6005808lecr5fqgs5	cmx2mt04o005508lenq8q0j50	Sinar matahari	t	0	\N
cmx2mt0a6005908le1ti1e5om	cmx2mt04o005508lenq8q0j50	Gas alam	f	0	\N
cmx2mt0a6005a08leaje8b8iv	cmx2mt04o005508lenq8q0j50	Nuklir	f	0	\N
cmx2mt1fs005c08lefiy1k1gt	cmx2mt1aa005b08lefnzo2qdo	Kucing	t	0	\N
cmx2mt1fs005d08le80s1w6lb	cmx2mt1aa005b08lefnzo2qdo	Ayam	f	0	\N
cmx2mt1fs005e08lev6fds1ww	cmx2mt1aa005b08lefnzo2qdo	Anjing	t	0	\N
cmx2mt1fs005f08lej81woum4	cmx2mt1aa005b08lefnzo2qdo	Ikan	f	0	\N
cmx2mt1fs005g08leknk754to	cmx2mt1aa005b08lefnzo2qdo	Kambing	t	0	\N
cmx2mt2mo005i08lebd60h6ey	cmx2mt2h6005h08le9tp1bxzm	Merah	t	0	\N
cmx2mt2mp005j08leru31x36x	cmx2mt2h6005h08le9tp1bxzm	Hijau	f	0	\N
cmx2mt2mp005k08lehb3n3afs	cmx2mt2h6005h08le9tp1bxzm	Biru	t	0	\N
cmx2mt2mp005l08lexpxj9juq	cmx2mt2h6005h08le9tp1bxzm	Kuning	t	0	\N
cmx2mt2mp005m08leiwhc4w1w	cmx2mt2h6005h08le9tp1bxzm	Ungu	f	0	\N
cmx2mt3rr005o08len1w5n8qv	cmx2mt3m9005n08lesb55w3dr	Monitor	t	0	\N
cmx2mt3rr005p08leze2n17ag	cmx2mt3m9005n08lesb55w3dr	Keyboard	f	0	\N
cmx2mt3rr005q08lexwwj0pwm	cmx2mt3m9005n08lesb55w3dr	Printer	t	0	\N
cmx2mt3rr005r08leun70620t	cmx2mt3m9005n08lesb55w3dr	Mouse	f	0	\N
cmx2mt3rr005s08leufotj4al	cmx2mt3m9005n08lesb55w3dr	Speaker	t	0	\N
cmx2mt57r005u08ledytqgztr	cmx2mt529005t08lerm0yl75y	Proklamasi dibacakan oleh Ir. Soekarno.	t	0	\N
cmx2mt57r005v08leq8zfhhwl	cmx2mt529005t08lerm0yl75y	Mohammad Hatta tidak hadir saat proklamasi.	f	0	\N
cmx2mt57r005w08le7v1jioog	cmx2mt529005t08lerm0yl75y	Kemerdekaan diproklamasikan pada 17 Agustus 1945.	t	0	\N
cmx2mt9cg005y08leo4dnfh73	cmx2mt96x005x08leoot0sk8b	Proklamasi dibacakan oleh Ir. Soekarno.	t	0	\N
cmx2mt9cg005z08lee4tg5jhz	cmx2mt96x005x08leoot0sk8b	Mohammad Hatta tidak hadir saat proklamasi.	f	0	\N
cmx2mt9cg006008lenrf5lbho	cmx2mt96x005x08leoot0sk8b	Kemerdekaan diproklamasikan pada 17 Agustus 1945.	t	0	\N
cmx2mtas7006208lem9r5jypl	cmx2mtamo006108le4r9xjp09	Fotosintesis membutuhkan cahaya matahari.	t	0	\N
cmx2mtas7006308lew9vsl4od	cmx2mtamo006108le4r9xjp09	Fotosintesis menghasilkan karbon dioksida.	f	0	\N
cmx2mtas7006408leo0oqqf0c	cmx2mtamo006108le4r9xjp09	Klorofil diperlukan dalam fotosintesis.	t	0	\N
cmx2mtfy7006b08leumkjq1o2	cmx2mtfsl006a08le9n5nyi41	2727	t	0	\N
cmx2mtfy7006c08lea9qnyq5y	cmx2mtfsl006a08le9n5nyi41	212212	f	0	\N
cmx2mtfy7006d08le92ui5tdp	cmx2mtfsl006a08le9n5nyi41	4747	f	0	\N
cmx2mtfy7006e08lejheg2fex	cmx2mtfsl006a08le9n5nyi41	412412	f	0	\N
cmx2mtfy7006f08le7uk4z049	cmx2mtfsl006a08le9n5nyi41	8787	f	0	\N
cmx2n0czt00bs07jwf0e814b7	cmx2n0cu300br07jw5xld3k9g	Soekarno-Hatta	t	0	\N
cmx2n0czt00bt07jw1yole4a9	cmx2n0cu300br07jw5xld3k9g	Soeharto	f	0	\N
cmx2n0czt00bu07jw4ry07ihr	cmx2n0cu300br07jw5xld3k9g	B.J. Habibie	f	0	\N
cmx2n0czt00bv07jw9pjhjq7v	cmx2n0cu300br07jw5xld3k9g	Megawati	f	0	\N
cmx2n0czt00bw07jwveyolqu8	cmx2n0cu300br07jw5xld3k9g	Gus Dur	f	0	\N
cmx2n0e5o00by07jw3v2xm0uo	cmx2n0e0200bx07jw55je3chl	Kucing	f	0	\N
cmx2n0e5o00bz07jwekt1uubv	cmx2n0e0200bx07jw55je3chl	Ikan	t	0	\N
cmx2n0e5o00c007jwmwzvetd4	cmx2n0e0200bx07jw55je3chl	Ayam	f	0	\N
cmx2n0e5o00c107jwisdmggma	cmx2n0e0200bx07jw55je3chl	Sapi	f	0	\N
cmx2n0e5o00c207jwzfv154g4	cmx2n0e0200bx07jw55je3chl	Kambing	f	0	\N
cmx2n0fb900c407jwfj4miss5	cmx2n0f5m00c307jwt43u0ie1	Jakarta	t	0	\N
cmx2n0fb900c507jwjqdnwz4k	cmx2n0f5m00c307jwt43u0ie1	Bandung	f	0	\N
cmx2n0fb900c607jw6r8qaitc	cmx2n0f5m00c307jwt43u0ie1	Surabaya	f	0	\N
cmx2n0fb900c707jwm3vdzi7l	cmx2n0f5m00c307jwt43u0ie1	Medan	f	0	\N
cmx2n0fb900c807jw7o7pzzbl	cmx2n0f5m00c307jwt43u0ie1	Makassar	f	0	\N
cmx2n0ggq00ca07jwp2bp9gwg	cmx2n0gb400c907jwznmgxzbs	Angklung	t	0	\N
cmx2n0ggq00cb07jw04engxvm	cmx2n0gb400c907jwznmgxzbs	Gamelan	f	0	\N
cmx2n0ggq00cc07jwz9605jgs	cmx2n0gb400c907jwznmgxzbs	Sasando	f	0	\N
cmx2n0ggq00cd07jwp8sje0l3	cmx2n0gb400c907jwznmgxzbs	Tifa	f	0	\N
cmx2n0ggq00ce07jw57fzk51k	cmx2n0gb400c907jwznmgxzbs	Kolintang	f	0	\N
cmx2n0ho400cg07jwdkwioit5	cmx2n0hii00cf07jwejo5ex2o	Venus	f	0	\N
cmx2n0ho400ch07jw684h37tp	cmx2n0hii00cf07jwejo5ex2o	Bumi	f	0	\N
cmx2n0ho400ci07jwo07gz56u	cmx2n0hii00cf07jwejo5ex2o	Merkurius	t	0	\N
cmx2n0ho400cj07jwzl44xe82	cmx2n0hii00cf07jwejo5ex2o	Mars	f	0	\N
cmx2n0ho400ck07jwx1xjo759	cmx2n0hii00cf07jwejo5ex2o	Jupiter	f	0	\N
cmx2n0iuc00cm07jwi5nfpiga	cmx2n0ioq00cl07jwkjmqw9q8	Paru-paru	f	0	\N
cmx2n0iuc00cn07jwjte51cuj	cmx2n0ioq00cl07jwkjmqw9q8	Jantung	t	0	\N
cmx2n0iuc00co07jw62c67ndz	cmx2n0ioq00cl07jwkjmqw9q8	Hati	f	0	\N
cmx2n0iuc00cp07jwrtgej5ln	cmx2n0ioq00cl07jwkjmqw9q8	Ginjal	f	0	\N
cmx2n0iuc00cq07jw61bzltes	cmx2n0ioq00cl07jwkjmqw9q8	Lambung	f	0	\N
cmx2n0jzx00cs07jwy5d5qnp8	cmx2n0jub00cr07jwjepi3l4e	Python	f	0	\N
cmx2n0jzx00ct07jwbbafoqmr	cmx2n0jub00cr07jwjepi3l4e	Java	f	0	\N
cmx2n0jzx00cu07jwm6sfhghu	cmx2n0jub00cr07jwjepi3l4e	JavaScript	t	0	\N
cmx2n0jzx00cv07jw93wtkqsx	cmx2n0jub00cr07jwjepi3l4e	C++	f	0	\N
cmx2n0jzx00cw07jw52c9tuco	cmx2n0jub00cr07jwjepi3l4e	PHP	f	0	\N
cmx2n0l8000cy07jw8d08jay5	cmx2n0l2e00cx07jw23ug7p5w	Semeru	f	0	\N
cmx2n0l8000cz07jwhdmd51p0	cmx2n0l2e00cx07jw23ug7p5w	Rinjani	f	0	\N
cmx2n0l8000d007jwi1miyidw	cmx2n0l2e00cx07jw23ug7p5w	Jayawijaya	t	0	\N
cmx2n0l8000d107jws6ngibzx	cmx2n0l2e00cx07jw23ug7p5w	Merapi	f	0	\N
cmx2n0l8000d207jwdydf835e	cmx2n0l2e00cx07jw23ug7p5w	Sinabung	f	0	\N
cmx2n0mec00d407jwdajqn27t	cmx2n0m8q00d307jwubyai6vi	Oksigen	f	0	\N
cmx2n0mec00d507jwvb7x2158	cmx2n0m8q00d307jwubyai6vi	Karbon Dioksida	t	0	\N
cmx2n0mec00d607jw79glhn3d	cmx2n0m8q00d307jwubyai6vi	Nitrogen	f	0	\N
cmx2n0mec00d707jwa7nr7enu	cmx2n0m8q00d307jwubyai6vi	Hidrogen	f	0	\N
cmx2n0mec00d807jw08zla1fw	cmx2n0m8q00d307jwubyai6vi	Helium	f	0	\N
cmx2n0nli00da07jwuczaf4gz	cmx2n0nfw00d907jwj4vmpuua	Indonesia Raya	t	0	\N
cmx2n0nli00db07jwnjv8h3dk	cmx2n0nfw00d907jwj4vmpuua	Garuda Pancasila	f	0	\N
cmx2n0nli00dc07jwpe6tjkuw	cmx2n0nfw00d907jwj4vmpuua	Bagimu Negeri	f	0	\N
cmx2n0nli00dd07jw6nd6el94	cmx2n0nfw00d907jwj4vmpuua	Tanah Airku	f	0	\N
cmx2n0nli00de07jwaxjft1ru	cmx2n0nfw00d907jwj4vmpuua	Rayuan Pulau Kelapa	f	0	\N
cmx2n0os300dg07jwk6kogasy	cmx2n0omh00df07jwwz1bgvi7	Won	f	0	\N
cmx2n0os300dh07jw2vc1nzrh	cmx2n0omh00df07jwwz1bgvi7	Yuan	f	0	\N
cmx2n0os300di07jwzmroqozv	cmx2n0omh00df07jwwz1bgvi7	Yen	t	0	\N
cmx2n0os300dj07jw5neq9tw9	cmx2n0omh00df07jwwz1bgvi7	Ringgit	f	0	\N
cmx2n0os300dk07jwvuozyqxf	cmx2n0omh00df07jwwz1bgvi7	Baht	f	0	\N
cmx2n0pzj00dm07jwybpiwvev	cmx2n0ptx00dl07jwuxwknenu	Barometer	f	0	\N
cmx2n0pzj00dn07jwdarygr5f	cmx2n0ptx00dl07jwuxwknenu	Termometer	t	0	\N
cmx2n0pzj00do07jwyx867bt0	cmx2n0ptx00dl07jwuxwknenu	Higrometer	f	0	\N
cmx2n0pzj00dp07jw4kv3egla	cmx2n0ptx00dl07jwuxwknenu	Anemometer	f	0	\N
cmx2n0pzj00dq07jwcbtaee6d	cmx2n0ptx00dl07jwuxwknenu	Voltmeter	f	0	\N
cmx2n0r7b00ds07jwk7t6tq4h	cmx2n0r1p00dr07jwfxv4xxlz	9	f	0	\N
cmx2n0r7b00dt07jwkykdxbe5	cmx2n0r1p00dr07jwfxv4xxlz	10	f	0	\N
cmx2n0r7b00du07jwavsemfes	cmx2n0r1p00dr07jwfxv4xxlz	11	t	0	\N
cmx2n0r7b00dv07jwrjnk8ynv	cmx2n0r1p00dr07jwfxv4xxlz	12	f	0	\N
cmx2n0r7b00dw07jw5s1g6to4	cmx2n0r1p00dr07jwfxv4xxlz	13	f	0	\N
cmx2n0sf100dy07jwmra9plpy	cmx2n0s9f00dx07jwbt4c33n0	Siti Hajar	f	0	\N
cmx2n0sf100dz07jw8099b7f0	cmx2n0s9f00dx07jwbt4c33n0	Siti Maryam	t	0	\N
cmx2n0sf100e007jw5sfov55v	cmx2n0s9f00dx07jwbt4c33n0	Siti Aisyah	f	0	\N
cmx2n0sf100e107jw4f0o7yo2	cmx2n0s9f00dx07jwbt4c33n0	Siti Khadijah	f	0	\N
cmx2n0sf100e207jw7h26q8tp	cmx2n0s9f00dx07jwbt4c33n0	Siti Aminah	f	0	\N
cmx2n0tmw00e407jwptftbvyw	cmx2n0tha00e307jwtmboc8gd	1	f	0	\N
cmx2n0tmw00e507jwdjoqcrsa	cmx2n0tha00e307jwtmboc8gd	2	t	0	\N
cmx2n0tmx00e607jwza552bf0	cmx2n0tha00e307jwtmboc8gd	3	f	0	\N
cmx2n0tmx00e707jw8egukwhy	cmx2n0tha00e307jwtmboc8gd	5	f	0	\N
cmx2n0tmx00e807jwrq8nho95	cmx2n0tha00e307jwtmboc8gd	7	f	0	\N
cmx2n0v1800ea07jw3t62etfy	cmx2n0uvm00e907jw163oozk2	Asia	t	0	\N
cmx2n0v1800eb07jwtbxunkue	cmx2n0uvm00e907jw163oozk2	Afrika	f	0	\N
cmx2n0v1800ec07jw0nkrh72w	cmx2n0uvm00e907jw163oozk2	Eropa	f	0	\N
cmx2n0v1800ed07jw207cwirk	cmx2n0uvm00e907jw163oozk2	Amerika	f	0	\N
cmx2n0v1800ee07jw0va8yhbr	cmx2n0uvm00e907jw163oozk2	Australia	f	0	\N
cmx2n0w9300eg07jwp844jvwg	cmx2n0w3h00ef07jwwk584y87	Thomas Edison	t	0	\N
cmx2n0w9300eh07jwf866xsyp	cmx2n0w3h00ef07jwwk584y87	Albert Einstein	f	0	\N
cmx2n0w9300ei07jw9aeppwn7	cmx2n0w3h00ef07jwwk584y87	Isaac Newton	f	0	\N
cmx2n0w9300ej07jwsbc3pl4g	cmx2n0w3h00ef07jwwk584y87	Nikola Tesla	f	0	\N
cmx2n0w9300ek07jwdwo6404n	cmx2n0w3h00ef07jwwk584y87	Alexander Graham Bell	f	0	\N
cmx2n0xhb00em07jwgze503rn	cmx2n0xbp00el07jw74ww2dmw	Makanan	t	0	\N
cmx2n0xhb00en07jwrfnwn4qi	cmx2n0xbp00el07jw74ww2dmw	Mobil	f	0	\N
cmx2n0xhb00eo07jwsoe2kn1p	cmx2n0xbp00el07jw74ww2dmw	Perhiasan	f	0	\N
cmx2n0xhb00ep07jwysm8lusp	cmx2n0xbp00el07jw74ww2dmw	Liburan	f	0	\N
cmx2n0xhb00eq07jwoaqbi4kt	cmx2n0xbp00el07jw74ww2dmw	Smartphone	f	0	\N
cmx2n0yss00es07jwf2r6fdnf	cmx2n0yn600er07jw1bjvvegw	Air murni	t	0	\N
cmx2n0yss00et07jwziszoca4	cmx2n0yn600er07jw1bjvvegw	Asam cuka	f	0	\N
cmx2n0yss00eu07jw4g6t9rdi	cmx2n0yn600er07jw1bjvvegw	Air jeruk	f	0	\N
cmx2n0yss00ev07jwa605bhg9	cmx2n0yn600er07jw1bjvvegw	Sabun	f	0	\N
cmx2n0yss00ew07jwkig5cylj	cmx2n0yn600er07jw1bjvvegw	Air kapur	f	0	\N
cmx2n100800ey07jwq0vgqst5	cmx2n0zum00ex07jwffqz6c49	Menguap	f	0	\N
cmx2n100800ez07jwkikg7nsx	cmx2n0zum00ex07jwffqz6c49	Mengembun	t	0	\N
cmx2n100800f007jwxawaban5	cmx2n0zum00ex07jwffqz6c49	Membeku	f	0	\N
cmx2n100800f107jwo2llbd6j	cmx2n0zum00ex07jwffqz6c49	Menyublim	f	0	\N
cmx2n100800f207jwm57owtwo	cmx2n0zum00ex07jwffqz6c49	Mencair	f	0	\N
cmx2n11cn00f407jwvht2nbxo	cmx2n117000f307jwwvlqal0f	Tut Wuri Handayani	f	0	\N
cmx2n11cn00f507jw9lsucvtn	cmx2n117000f307jwwvlqal0f	Bhinneka Tunggal Ika	t	0	\N
cmx2n11cn00f607jwz6amnpn8	cmx2n117000f307jwwvlqal0f	Garuda Pancasila	f	0	\N
cmx2n11cn00f707jwuvp4103f	cmx2n117000f307jwwvlqal0f	Merdeka	f	0	\N
cmx2n11cn00f807jwzn6bu5z0	cmx2n117000f307jwwvlqal0f	Pancasila	f	0	\N
cmx2n12ld00fa07jwgm8bzfl7	cmx2n12fr00f907jwnmaausef	Galileo	f	0	\N
cmx2n12ld00fb07jwknkpq2el	cmx2n12fr00f907jwnmaausef	Newton	t	0	\N
cmx2n12ld00fc07jw1x3qbhfk	cmx2n12fr00f907jwnmaausef	Einstein	f	0	\N
cmx2n12ld00fd07jw9a6mo5mj	cmx2n12fr00f907jwnmaausef	Archimedes	f	0	\N
cmx2n12ld00fe07jwzwlp5i6g	cmx2n12fr00f907jwnmaausef	Copernicus	f	0	\N
cmx2n14qv00fg07jwns2jggwb	cmx2n14l900ff07jwuv92mvgu	32	f	0	\N
cmx2n14qv00fh07jwloxcy499	cmx2n14l900ff07jwuv92mvgu	42	t	0	\N
cmx2n14qv00fi07jwzw21cdcy	cmx2n14l900ff07jwuv92mvgu	52	f	0	\N
cmx2n14qv00fj07jwahydf5ch	cmx2n14l900ff07jwuv92mvgu	62	f	0	\N
cmx2n14qv00fk07jwmh5j0fcq	cmx2n14l900ff07jwuv92mvgu	72	f	0	\N
cmx2n160700fm07jwucipp3ak	cmx2n15ul00fl07jwm91ccbbh	Daun	f	0	\N
cmx2n160700fn07jwwutzgr7e	cmx2n15ul00fl07jwm91ccbbh	Batang	f	0	\N
cmx2n160700fo07jw9bv1d2rp	cmx2n15ul00fl07jwm91ccbbh	Akar	t	0	\N
cmx2n160700fp07jwk1spy41g	cmx2n15ul00fl07jwm91ccbbh	Bunga	f	0	\N
cmx2n160700fq07jwbnw045pn	cmx2n15ul00fl07jwm91ccbbh	Buah	f	0	\N
cmx2n176500fs07jwzvlpqk67	cmx2n170j00fr07jw5y2qoghs	Soeharto	f	0	\N
cmx2n176500ft07jwgbhzoyh4	cmx2n170j00fr07jw5y2qoghs	B.J. Habibie	t	0	\N
cmx2n176500fu07jwsqsbbv4n	cmx2n170j00fr07jw5y2qoghs	Abdurrahman Wahid	f	0	\N
cmx2n176500fv07jw4ybc8jfx	cmx2n170j00fr07jw5y2qoghs	Megawati	f	0	\N
cmx2n176500fw07jwrwmctq45	cmx2n170j00fr07jw5y2qoghs	Susilo Bambang Yudhoyono	f	0	\N
cmx2n18c300fy07jwbyoz5hjy	cmx2n186h00fx07jw5cw8iywl	Gitar	f	0	\N
cmx2n18c300fz07jw299xt3k1	cmx2n186h00fx07jw5cw8iywl	Piano	f	0	\N
cmx2n18c300g007jwl8yg3err	cmx2n186h00fx07jw5cw8iywl	Gendang	t	0	\N
cmx2n18c300g107jwtd5cnjgs	cmx2n186h00fx07jw5cw8iywl	Biola	f	0	\N
cmx2n18c300g207jw9helpw1z	cmx2n186h00fx07jw5cw8iywl	Seruling	f	0	\N
cmx2n19lk00g407jwycrmf6av	cmx2n19fy00g307jw90w4vuyx	Surabaya	t	0	\N
cmx2n19ll00g507jw78yp1wry	cmx2n19fy00g307jw90w4vuyx	Malang	f	0	\N
cmx2n19ll00g607jwa5wd4bds	cmx2n19fy00g307jw90w4vuyx	Sidoarjo	f	0	\N
cmx2n19ll00g707jw073yc7lf	cmx2n19fy00g307jw90w4vuyx	Jember	f	0	\N
cmx2n19ll00g807jw1egrijwb	cmx2n19fy00g307jw90w4vuyx	Banyuwangi	f	0	\N
cmx2n1atn00ga07jwet68e64f	cmx2n1ao100g907jwptjjz8hz	Solar	f	0	\N
cmx2n1atn00gb07jwgrqvwdxi	cmx2n1ao100g907jwptjjz8hz	Bensin	t	0	\N
cmx2n1atn00gc07jw2o382rth	cmx2n1ao100g907jwptjjz8hz	Minyak Tanah	f	0	\N
cmx2n1atn00gd07jwnt0k72mo	cmx2n1ao100g907jwptjjz8hz	Gas	f	0	\N
cmx2n1atn00ge07jwwi5b7vr5	cmx2n1ao100g907jwptjjz8hz	Listrik	f	0	\N
cmx2n1c5700gg07jwvdc8rrko	cmx2n1bzl00gf07jwygafpvz4	Batu bara	f	0	\N
cmx2n1c5700gh07jwduu2ckq7	cmx2n1bzl00gf07jwygafpvz4	Minyak bumi	f	0	\N
cmx2n1c5700gi07jwn5wx750y	cmx2n1bzl00gf07jwygafpvz4	Sinar matahari	t	0	\N
cmx2n1c5700gj07jwt4gzk8gu	cmx2n1bzl00gf07jwygafpvz4	Gas alam	f	0	\N
cmx2n1c5700gk07jwk8964jfb	cmx2n1bzl00gf07jwygafpvz4	Nuklir	f	0	\N
cmx2n1dhc00gm07jwdpp6scuk	cmx2n1dbq00gl07jwmq9nl0kt	Kucing	t	0	\N
cmx2n1dhc00gn07jw5gyi9475	cmx2n1dbq00gl07jwmq9nl0kt	Ayam	f	0	\N
cmx2n1dhc00go07jw2pf3ump7	cmx2n1dbq00gl07jwmq9nl0kt	Anjing	t	0	\N
cmx2n1dhc00gp07jw6k4wvxhg	cmx2n1dbq00gl07jwmq9nl0kt	Ikan	f	0	\N
cmx2n1dhc00gq07jw9j1zy3ci	cmx2n1dbq00gl07jwmq9nl0kt	Kambing	t	0	\N
cmx2n1ep900gs07jw9c1os8oa	cmx2n1ejm00gr07jw2wcflroc	Merah	t	0	\N
cmx2n1ep900gt07jwb7sckirk	cmx2n1ejm00gr07jw2wcflroc	Hijau	f	0	\N
cmx2n1ep900gu07jwyakifcle	cmx2n1ejm00gr07jw2wcflroc	Biru	t	0	\N
cmx2n1ep900gv07jws1vqq4r0	cmx2n1ejm00gr07jw2wcflroc	Kuning	t	0	\N
cmx2n1ep900gw07jw0aid80v3	cmx2n1ejm00gr07jw2wcflroc	Ungu	f	0	\N
cmx2n1fw700gy07jw17fktroy	cmx2n1fql00gx07jws18vg4s8	Monitor	t	0	\N
cmx2n1fw700gz07jwwfn1cati	cmx2n1fql00gx07jws18vg4s8	Keyboard	f	0	\N
cmx2n1fw700h007jwd99mzqed	cmx2n1fql00gx07jws18vg4s8	Printer	t	0	\N
cmx2n1fw700h107jwho37axkw	cmx2n1fql00gx07jws18vg4s8	Mouse	f	0	\N
cmx2n1fw700h207jw0fb75rg1	cmx2n1fql00gx07jws18vg4s8	Speaker	t	0	\N
cmx2n1h7y00h407jwgdsfki0h	cmx2n1h2c00h307jwojftiebz	Proklamasi dibacakan oleh Ir. Soekarno.	t	0	\N
cmx2n1h7y00h507jw8dwvs93a	cmx2n1h2c00h307jwojftiebz	Mohammad Hatta tidak hadir saat proklamasi.	f	0	\N
cmx2n1h7y00h607jwlpxtovqi	cmx2n1h2c00h307jwojftiebz	Kemerdekaan diproklamasikan pada 17 Agustus 1945.	t	0	\N
cmx2n1ihw00h807jwxpvj1l6q	cmx2n1ica00h707jwhrznq1bu	Fotosintesis membutuhkan cahaya matahari.	t	0	\N
cmx2n1ihw00h907jwt6wmzr6j	cmx2n1ica00h707jwhrznq1bu	Fotosintesis menghasilkan karbon dioksida.	f	0	\N
cmx2n1ihw00ha07jwl5a9h38y	cmx2n1ica00h707jwhrznq1bu	Klorofil diperlukan dalam fotosintesis.	t	0	\N
cmx2toyeh004m08jnoudsjlu3	cmx2toy8x004j08jndo27h8mw	Sidoarjo	f	0	\N
cmx2toyeh004n08jnoe4s5m9x	cmx2toy8x004j08jndo27h8mw	Jember	f	0	\N
cmx2toyeh004o08jnm1b0w8xg	cmx2toy8x004j08jndo27h8mw	Banyuwangi	f	0	\N
cmx2tozkx004q08jn80sglcee	cmx2tozfd004p08jnkac1vyso	Solar	f	0	\N
cmx2tozkx004r08jnuginu1h7	cmx2tozfd004p08jnkac1vyso	Bensin	t	0	\N
cmx2tozkx004s08jn2y8exvdm	cmx2tozfd004p08jnkac1vyso	Minyak Tanah	f	0	\N
cmx2tozkx004t08jngye4k5ef	cmx2tozfd004p08jnkac1vyso	Gas	f	0	\N
cmx2tozkx004u08jn1n7j4118	cmx2tozfd004p08jnkac1vyso	Listrik	f	0	\N
cmx2tp0qb004w08jnhgx3tx5i	cmx2tp0kq004v08jnx3t4hopx	Batu bara	f	0	\N
cmx2tp0qb004x08jnvkm06c2m	cmx2tp0kq004v08jnx3t4hopx	Minyak bumi	f	0	\N
cmx2tp0qb004y08jnbi4u9buc	cmx2tp0kq004v08jnx3t4hopx	Sinar matahari	t	0	\N
cmx2tp0qb004z08jnnsdv8bar	cmx2tp0kq004v08jnx3t4hopx	Gas alam	f	0	\N
cmx2tp0qb005008jnrl32tj4l	cmx2tp0kq004v08jnx3t4hopx	Nuklir	f	0	\N
cmx2tp1vq005208jn35acafni	cmx2tp1q5005108jnwsdayjmg	Kucing	t	0	\N
cmx2tp1vq005308jnsqq39wkg	cmx2tp1q5005108jnwsdayjmg	Ayam	f	0	\N
cmx2tp1vq005408jnuuhhmp2m	cmx2tp1q5005108jnwsdayjmg	Anjing	t	0	\N
cmx2tp1vq005508jnc0x9mh8m	cmx2tp1q5005108jnwsdayjmg	Ikan	f	0	\N
cmx2tp1vq005608jnp64z2lim	cmx2tp1q5005108jnwsdayjmg	Kambing	t	0	\N
cmx2tp324005808jnfve91m45	cmx2tp2wk005708jnv1o4tm6y	Merah	t	0	\N
cmx2tp324005908jnyrt6px23	cmx2tp2wk005708jnv1o4tm6y	Hijau	f	0	\N
cmx2tp324005a08jnc4h5da6u	cmx2tp2wk005708jnv1o4tm6y	Biru	t	0	\N
cmx2tp324005b08jndyfqufoo	cmx2tp2wk005708jnv1o4tm6y	Kuning	t	0	\N
cmx2tp324005c08jnz0nmrazb	cmx2tp2wk005708jnv1o4tm6y	Ungu	f	0	\N
cmx2tp495005e08jn3ojuu650	cmx2tp43l005d08jnamptap9w	Monitor	t	0	\N
cmx2tp495005f08jn2sqh9wvq	cmx2tp43l005d08jnamptap9w	Keyboard	f	0	\N
cmx2tp495005g08jnhy97tjb7	cmx2tp43l005d08jnamptap9w	Printer	t	0	\N
cmx2tp495005h08jnyp7zon7w	cmx2tp43l005d08jnamptap9w	Mouse	f	0	\N
cmx2tp495005i08jnnpvcu1ey	cmx2tp43l005d08jnamptap9w	Speaker	t	0	\N
cmx2tp5hv005k08jn6b6ic10l	cmx2tp5cb005j08jnbv8ai222	Proklamasi dibacakan oleh Ir. Soekarno.	t	0	\N
cmx2tp5hv005l08jnzodyavbq	cmx2tp5cb005j08jnbv8ai222	Mohammad Hatta tidak hadir saat proklamasi.	f	0	\N
cmx2tp5hv005m08jnc7b09j9c	cmx2tp5cb005j08jnbv8ai222	Kemerdekaan diproklamasikan pada 17 Agustus 1945.	t	0	\N
cmx2tp6p2005o08jncziwud70	cmx2tp6ji005n08jnfkwam0te	Fotosintesis membutuhkan cahaya matahari.	t	0	\N
cmx2tp6p2005p08jn30hg2eq9	cmx2tp6ji005n08jnfkwam0te	Fotosintesis menghasilkan karbon dioksida.	f	0	\N
cmx2tp6p2005q08jnrlqehxcr	cmx2tp6ji005n08jnfkwam0te	Klorofil diperlukan dalam fotosintesis.	t	0	\N
\.


--
-- Data for Name: ResetLogin; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."ResetLogin" (id, "userId", "scheduleId", "resetById", alasan, "createdAt") FROM stdin;
\.


--
-- Data for Name: Setting; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Setting" (id, "maxPelanggaran", "updatedAt") FROM stdin;
global	2	2026-11-10 15:59:51.777
\.


--
-- Data for Name: Subject; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Subject" (id, nama, "createdAt") FROM stdin;
cmw75cxco0002msyn587qayzo	Bahasa Indonesia	2026-11-08 01:21:49.272
cmx1vmhj9000007jq09ugnwez	MATEMATIKA KELAS X	2026-11-29 13:30:10.629
cmx27wznt000007l2ashu4i4u	GLADI BERSIH	2026-11-29 19:14:16.073
cmx27xpu0000207l241kdh8un	GLADI BERSIH XI	2026-11-29 19:14:49.992
cmx27y0xt000307l2eteedttk	GLADI BERSIH XII	2026-11-29 19:15:04.385
cmx2l5wy3000108jmbd5fvjix	TEST	2026-11-30 01:25:07.467
\.


--
-- Data for Name: User; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."User" (id, username, "passwordHash", role, nama, "tanggalLahir", "gradeLevel", "createdAt", "updatedAt", "passwordPlain") FROM stdin;
cmvv31rts0000doyn9tcar1ot	admin	$2b$10$y9JTkCCwmRY1E4J6M9Cip.6XMyZjLIrTgvSMmxrPUTuJcUkeBevMu	ADMIN	Administrator Utama	\N	\N	2026-10-30 14:43:55.552	2026-10-30 14:43:55.552	\N
cmw759x6b0000msyn7yvpd9da	guru1	$2b$10$n/ilZ282U.zLuNyrsPDxmugwhLFj560dw47ChyWaxEC9moO3G3hOG	GURU	guru	\N	\N	2026-11-08 01:19:29.075	2026-11-08 01:19:29.075	\N
cmw767lzi0020msynp33oht7o	azra123	$2b$10$RTnb.LAPAX8q.9A8t2Mg5OnGzxmX69gfXUizRvp57vc6meR0w5gBW	PROKTOR	azra	\N	\N	2026-11-08 01:45:40.878	2026-11-08 01:45:40.878	\N
cmw7xpb7l00b0msynj1dfkikt	a1	$2b$10$Rw86p6Jt6mBe8hD3scOQH.GRUdxuvM5kcySDDn4jkY0jbyRvCnTjO	PESERTA	a1	2015-01-01 00:00:00	X	2026-11-08 14:35:16.353	2026-11-08 14:36:21.532	\N
cmw8nfwt7002bskynexedh6pg	a2	$2b$10$wKKhsVxD0NBYqiKhZYbwvuprDIJq7h82Qnq5FIMeA38Lv1Cot47iy	PESERTA	a2	2026-11-09 00:00:00	X	2026-11-09 02:35:47.803	2026-11-09 02:35:47.803	123
cmx1wda2m000108l0nf5dqx1i	User10101	$2b$10$N0kwWzSQMV0qChTxrUL.LuNa6yJg93GV2vWWz.IgkO3D.qvZ/4OT.	PESERTA	Abdul Ghofur	1970-01-01 00:00:40.179	X	2026-11-29 13:51:00.67	2026-11-29 13:51:00.67	UserPeserta
cmx1wdapd000208l0vy4gzgqq	User10102	$2b$10$deAbgWW2k2tGDE1NTbogvumSb8JBav9cHU5Sky9HG6GkYWWP584Ki	PESERTA	Adinda Almaritza Khairana	1970-01-01 00:00:40.84	X	2026-11-29 13:51:01.489	2026-11-29 13:51:01.489	UserPeserta
cmx1wdbag000308l0bn2oj9su	User10103	$2b$10$JGfEvUqtkpQls2WiFtV8ReFAopkqBsfMv9nrW90/IAiEbfVk0O7pC	PESERTA	Ahmad Ishaq Bukhori	1970-01-01 00:00:40.823	X	2026-11-29 13:51:02.248	2026-11-29 13:51:02.248	UserPeserta
cmx1wdbvw000408l0kcz4v41v	User10104	$2b$10$gHiwnHx7eMDrrB6Fzs0mn.bmzBo1VM2R/3kN4SWglQzU9wz6NTVLu	PESERTA	Anggun Dwi Cahyani	1970-01-01 00:00:40.455	X	2026-11-29 13:51:03.02	2026-11-29 13:51:03.02	UserPeserta
cmx1wdcj9000508l0lwtnt0pw	User10105	$2b$10$9BV9Jqsu/kiTwSGNmtojiOnWSfPrpK3TWl3xnv5YKoTt1PQc6VS4K	PESERTA	Aryananda Teguh Pambudi	1970-01-01 00:00:40.387	X	2026-11-29 13:51:03.862	2026-11-29 13:51:03.862	UserPeserta
cmx1wdd3x000608l02kdewthe	User10106	$2b$10$tDFGHvUGRLFjWIB7kFeuNOkFR1PndYgNBEvELxx35.nvg2/mDeez2	PESERTA	Azika Aulia Shafira	1970-01-01 00:00:40.671	X	2026-11-29 13:51:04.605	2026-11-29 13:51:04.605	UserPeserta
cmx1wddpj000708l04sj2ljlx	User10107	$2b$10$DhFfAkMvJhtjlSD9OEUg..b582BEO.acRGP9YJiQ7oRobx4UmOV6S	PESERTA	Devittra Ameliati	1970-01-01 00:00:40.179	X	2026-11-29 13:51:05.384	2026-11-29 13:51:05.384	UserPeserta
cmx1wdeby000808l03z9129ps	User10108	$2b$10$3mPeNF4yKpwP8cSdf8QgsOCcoxCrHuiTos8eaitR7HheqAIl0.Wg2	PESERTA	Dira Virgiana Pitri	1970-01-01 00:00:40.378	X	2026-11-29 13:51:06.19	2026-11-29 13:51:06.19	UserPeserta
cmx1wdeyu000908l0olx7m5qs	User10109	$2b$10$x0QFIoP7Bb2e6QbdUP1nXuu9b8EeZAE6eBFCpwl.hTHIk38HzSmf.	PESERTA	Dzulqornain Akhmad Noor	1970-01-01 00:00:40.179	X	2026-11-29 13:51:07.014	2026-11-29 13:51:07.014	UserPeserta
cmx1wdfli000a08l0tqfosyxl	User10110	$2b$10$lHmInI2IbkjH4tof96UEdO20qD..M.kEoEPcUu.JNf1lo.Oyo8bSO	PESERTA	Geo Alais Bima Ariansyah	1970-01-01 00:00:40.526	X	2026-11-29 13:51:07.83	2026-11-29 13:51:07.83	UserPeserta
cmx1wdg89000b08l0kvsyer2z	User10111	$2b$10$MgyQBvpvx1p5TkxUoHtHCuYD2OReCrTP8FtiS6AjA.xwi.Kw5W64G	PESERTA	Ghazia Naura Maritza	1970-01-01 00:00:40.803	X	2026-11-29 13:51:08.649	2026-11-29 13:51:08.649	UserPeserta
cmx1wdgut000c08l0b42s3nuv	User10112	$2b$10$99igN/bqd/df37uK7XAyTuQq3qOD8qg/9gvtsAZTxFYHpUy.YoSXK	PESERTA	Kayla Putri Ramadhani	1970-01-01 00:00:40.416	X	2026-11-29 13:51:09.461	2026-11-29 13:51:09.461	UserPeserta
cmx1wdhfh000d08l0zx0eh87m	User10113	$2b$10$ZeGGXMK1cPlrZHHzgFck/evhnjgnChy4NNjKxjwlq4xXUeaV4iW5e	PESERTA	Letisya Dwi Nabila	1970-01-01 00:00:40.623	X	2026-11-29 13:51:10.205	2026-11-29 13:51:10.205	UserPeserta
cmx1wdi1j000e08l0vnfcytak	User10114	$2b$10$QYK/SgX/IuamUTCpBemdrO8xg0BXMOd4as5HSmT2cTP2vUPDZmpEG	PESERTA	Listia Desi Trihapsari	1970-01-01 00:00:40.233	X	2026-11-29 13:51:10.999	2026-11-29 13:51:10.999	UserPeserta
cmx1wdinf000f08l0386zgmao	User10115	$2b$10$8AZtD3SBL1Q/JwfyWh1EIO2tzxUJme8M8cSikEogS2HBPu0Ku2Q62	PESERTA	M. Faiq Abdillah An Nizar	1970-01-01 00:00:40.691	X	2026-11-29 13:51:11.787	2026-11-29 13:51:11.787	UserPeserta
cmx1wdj9u000g08l0zz0nezid	User10116	$2b$10$XzjomrHEeKPlaCbTJXckVefRNjiSF.XWUgSGJsqhi2MdY2ePlM0LS	PESERTA	Moh. Dzaki Javas Nararya	1970-01-01 00:00:40.535	X	2026-11-29 13:51:12.594	2026-11-29 13:51:12.594	UserPeserta
cmx1wdjum000h08l0tmx5mut0	User10117	$2b$10$Fe8IyASiYGgLIqJVAUcFS.Byayx5Ncv6gBxXHGf6k2k2ZXHlSPcM6	PESERTA	Muhammad Aryan Rofiul Ikrom	1970-01-01 00:00:40.753	X	2026-11-29 13:51:13.342	2026-11-29 13:51:13.342	UserPeserta
cmx1wdkf7000i08l0i83krot8	User10118	$2b$10$GfEtYeTitI72/MeK4NC5R.7jRvAr7Fn8RCqnBSxdPt6DPsjQnXbay	PESERTA	Nayla Rifdha Wildania	1970-01-01 00:00:40.609	X	2026-11-29 13:51:14.083	2026-11-29 13:51:14.083	UserPeserta
cmx1wdl1n000j08l0gw68a5g6	User10119	$2b$10$/sICo8BKkVTUqfj7rs79ce9E7qI/yNjecGxuDNErA5.Tna.oU7NQW	PESERTA	Nur Fauzia	1970-01-01 00:00:40.179	X	2026-11-29 13:51:14.891	2026-11-29 13:51:14.891	UserPeserta
cmx1wdloj000k08l0irfhaqn5	User10120	$2b$10$caeV4twOgaKMlJDJhbegOul5cD7D9OQpT8b8M4QPTVuSg9iUVBn.K	PESERTA	Rakmatul Azzahra	1970-01-01 00:00:40.539	X	2026-11-29 13:51:15.715	2026-11-29 13:51:15.715	UserPeserta
cmx1wdmbc000l08l07mveyq3t	User10121	$2b$10$w/ojC7E0d7.BvJ42ATXF9egDFBoGICJhB66aBDwLBO5jDwDjQ8bQi	PESERTA	Thalita Shafa Kamila	1970-01-01 00:00:40.697	X	2026-11-29 13:51:16.536	2026-11-29 13:51:16.536	UserPeserta
cmx1wdmxr000m08l0olh31bw0	User10122	$2b$10$49cI83HQmy4FfpRLMUEid.Db7Mc5I418kO9FwOHDSuPbCMlURVqye	PESERTA	Adilia Keyzha Adira	1970-01-01 00:00:40.179	X	2026-11-29 13:51:17.343	2026-11-29 13:51:17.343	UserPeserta
cmx1wdnkw000n08l0z2xbkx0l	User10123	$2b$10$ds0rRpTQVxIL5DgsEc.HHOOA993EcpY3mZAepJtl86IPAKqHAHunO	PESERTA	Muhammad Hifdhi Al Shirazy	1970-01-01 00:00:40.179	X	2026-11-29 13:51:18.176	2026-11-29 13:51:18.176	UserPeserta
cmx1wdo7n000o08l06upnscdt	User10201	$2b$10$uyxD8vAhmSK6y4nit6wOG.K.c8ZKvcDp6cxFoQFi6nynHfK.0uMhS	PESERTA	Alfino Ahmad Faridho	1970-01-01 00:00:40.437	X	2026-11-29 13:51:18.995	2026-11-29 13:51:18.995	UserPeserta
cmx1wdoso000p08l0nsi3247j	User10202	$2b$10$AegWkgqVsSj41W.YDc7Rlu0Klkg3.A9O/3vcSs.Y8/Ux8wYVlu96O	PESERTA	Amiratul Mutiah Sakinatun Najwa	1970-01-01 00:00:40.633	X	2026-11-29 13:51:19.752	2026-11-29 13:51:19.752	UserPeserta
cmx1wdpe3000q08l0iehy6ts6	User10203	$2b$10$3TWfD3lCdD/PWobAVn7Mmun/3umtdNnKdqlVRZCJ5bod2Una3cZK.	PESERTA	Fairah Ramadhani Nur Qomariyah	1970-01-01 00:00:40.763	X	2026-11-29 13:51:20.524	2026-11-29 13:51:20.524	UserPeserta
cmx1wdq2y000r08l024y9ziq3	User10204	$2b$10$GpUTFqmmD8qvjNq4/pYRrOBIq.y/wBNS5nyIv4X0HP.k0BJalwDqO	PESERTA	Farahdina Julia Bunga Zainal	1970-01-01 00:00:40.731	X	2026-11-29 13:51:21.418	2026-11-29 13:51:21.418	UserPeserta
cmx1wdqqj000s08l0wybjhdwe	User10205	$2b$10$5Vk0g5f1zVG34/rEHUGVv.T3wOznEFLzsZpaGsR4SNYX23mMLIUru	PESERTA	Alif Akmal Hadzik	1970-01-01 00:00:40.505	X	2026-11-29 13:51:22.267	2026-11-29 13:51:22.267	UserPeserta
cmx1wdrd9000t08l0ao880pev	User10206	$2b$10$tL7kpzxFxgwkbHijnWtX5uQXWjXFvaNzCjY2Lou0/kFFar3OngQVS	PESERTA	Haney Trirahayu	1970-01-01 00:00:40.347	X	2026-11-29 13:51:23.085	2026-11-29 13:51:23.085	UserPeserta
cmx1wds05000u08l0vcf6x02p	User10207	$2b$10$PspBA1JfFkal3adwiuDhyOLqhbxxZvFazJ8Qpj.hoTf5f3jzU/mZa	PESERTA	Ika Diya Wildana	1970-01-01 00:00:40.571	X	2026-11-29 13:51:23.909	2026-11-29 13:51:23.909	UserPeserta
cmx1wdsmn000v08l0l52g3p2m	User10208	$2b$10$h.lkQRANK2lk99EBf3zbQuyT/2Qdr4VtNM.VZRP6iyG63d9wygxN2	PESERTA	Irfan Sanjaya	1970-01-01 00:00:40.609	X	2026-11-29 13:51:24.719	2026-11-29 13:51:24.719	UserPeserta
cmx1wdta3000w08l0dpyfgerb	User10209	$2b$10$O67xCBtKWg9l64bO5yfyzeYZN3CVh4G.FfGy4sIpYf44MiAY.h7Ki	PESERTA	Ishrovi Maulana Santoso	1970-01-01 00:00:40.368	X	2026-11-29 13:51:25.563	2026-11-29 13:51:25.563	UserPeserta
cmx1wdtus000x08l0e4au0ckj	User10210	$2b$10$1pKr5FlWZPsQJ7lXL9eBhe73vAE8bnMLE9l4TBja2yLrZwB5Yn2T2	PESERTA	Iswatun Hasanah	1970-01-01 00:00:40.598	X	2026-11-29 13:51:26.308	2026-11-29 13:51:26.308	UserPeserta
cmx1wdug5000y08l0ecvzyfvp	User10211	$2b$10$En14qgbdk12yABo7z4yigepvQEEXOtUFs9nd5LxSAGQsvsVjKpgVu	PESERTA	Lilis Suryaningsih	1970-01-01 00:00:40.179	X	2026-11-29 13:51:27.077	2026-11-29 13:51:27.077	UserPeserta
cmx1wdv1k000z08l0gcaf5548	User10212	$2b$10$shy0eLUv5/K8qG1/a7x4KuXgo9/N8EVDXWLIcyKEH6jDTQ2s3eVwu	PESERTA	M. Faiz Atu Salim	1970-01-01 00:00:40.179	X	2026-11-29 13:51:27.848	2026-11-29 13:51:27.848	UserPeserta
cmx1wdvn8001008l04e57b1ph	User10213	$2b$10$TRx1Oeg1l9aA1RLcqNNQvOdrDsZYoFP7Lzt9molyfNpL82rvrzISq	PESERTA	Muhammad Irsyad Ahsanu Rayyan	1970-01-01 00:00:40.44	X	2026-11-29 13:51:28.628	2026-11-29 13:51:28.628	UserPeserta
cmx1wdwwd000008l5hjjwrtc7	User10214	$2b$10$n3IJCBAP8CoczUU/ciFlpunYCGBpjaVrzMo7dfM1mQjEPnndI8Uke	PESERTA	Muhammad Khoirun Najwa	1970-01-01 00:00:40.59	X	2026-11-29 13:51:30.253	2026-11-29 13:51:30.253	UserPeserta
cmx1wdxhn000108l5owk0bw1s	User10215	$2b$10$iBWudbTlihObwWpnwjCwF.v/SAtvth7HJoMARjNdurCP6PrU/xQYO	PESERTA	Muhammad Nur Haidar Ali Arafat	1970-01-01 00:00:40.563	X	2026-11-29 13:51:31.019	2026-11-29 13:51:31.019	UserPeserta
cmx1wdy2v000208l5sbh4nfu2	User10216	$2b$10$MH6zTIAcwPq4Zm4jmA0xoO0YNUeBxN1E01ZBsEZ7IoApJCko4OxR2	PESERTA	Naila Alya Zhafirah	1970-01-01 00:00:40.668	X	2026-11-29 13:51:31.783	2026-11-29 13:51:31.783	UserPeserta
cmx1wdypu001108l0h47cee1k	User10217	$2b$10$bUf.J7tyS.mxgQwKDmEXW.PrRBm5/Q2V5O5BUbYQtzDenMI0IQ/Lq	PESERTA	Riska Qurrota Ayunina	1970-01-01 00:00:40.539	X	2026-11-29 13:51:32.61	2026-11-29 13:51:32.61	UserPeserta
cmx1wdzde001208l02hdovkvx	User10218	$2b$10$R50SMi0E2b7UsJojHr/KROhLLQjd5sh7f/1m4TlnIRQ/AqHI7Gx0S	PESERTA	Safa atus sholika	1970-01-01 00:00:40.566	X	2026-11-29 13:51:33.458	2026-11-29 13:51:33.458	UserPeserta
cmx1wdzxr001308l0zddb5y2g	User10219	$2b$10$.relwXv7CB1Wn4GeyT.eYezL3Cm513UjeS7/JLTWyj5r4m1xOByIm	PESERTA	Shofatul Mazaya	1970-01-01 00:00:40.278	X	2026-11-29 13:51:34.191	2026-11-29 13:51:34.191	UserPeserta
cmx1we0jc001408l0736lf9vh	User10220	$2b$10$4uH2e8d844ZwFpE84QCb2.YX5xpC8c29pl.y6BKgqR8.jHccxDIbO	PESERTA	Tifani Gadisa May Zuhri	1970-01-01 00:00:40.669	X	2026-11-29 13:51:34.968	2026-11-29 13:51:34.968	UserPeserta
cmx1we13p001508l0kdj1iab6	User10221	$2b$10$qbnPgDY.DnY9MZ9b0kAVwO5tE8uKYvajjKmyfVUr.M0gWY3MyMU.S	PESERTA	Tsalisa Afiyatus Sholihah	1970-01-01 00:00:40.688	X	2026-11-29 13:51:35.701	2026-11-29 13:51:35.701	UserPeserta
cmx1we1pz001608l0d681drvb	User10222	$2b$10$p4w.pb/NTP9.CfrpDl4nEuOuqRvJZUJaoKIMg3NNU.Qj/aP3Czy/O	PESERTA	Azka Kamila Dwi Putri	1970-01-01 00:00:40.179	X	2026-11-29 13:51:36.503	2026-11-29 13:51:36.503	UserPeserta
cmx1we2cu000308l5gezj4nv6	User10301	$2b$10$QrZsy03AGxTq7S2PjWRDJuHupeUHEn0IkHi6Ahj.7DDrPu5b.bvqG	PESERTA	Adilla Seila Rahmatika	1970-01-01 00:00:40.179	X	2026-11-29 13:51:37.326	2026-11-29 13:51:37.326	UserPeserta
cmx1we2zw000408l55qsmhy9f	User10302	$2b$10$dcrrSXJnf2LxNKtvPKWHkepEsLKmd63DfQJFAk9tCh9/aHCorm7Tq	PESERTA	Azzira Silva Mus Della	1970-01-01 00:00:40.179	X	2026-11-29 13:51:38.157	2026-11-29 13:51:38.157	UserPeserta
cmx1we3kr000508l5snbf6n4v	User10303	$2b$10$ayPfifjFPI5RxObJgpvkp.dYwSfNW902UZw8gknxgEMOcRbcyzbR6	PESERTA	Ayunda Citra Datinia	1970-01-01 00:00:40.179	X	2026-11-29 13:51:38.907	2026-11-29 13:51:38.907	UserPeserta
cmx1we468000608l5ue5h9o3p	User10304	$2b$10$wrBndpDv7M26LJCwQ7xWDOL8gMjFd/l8Zrj5mBtGrlPTnqkeGz1B.	PESERTA	Farocha Ayunabilah	1970-01-01 00:00:40.179	X	2026-11-29 13:51:39.68	2026-11-29 13:51:39.68	UserPeserta
cmx1we4r0000708l5wc4qhya9	User10305	$2b$10$ak0/CYnEdyNZW.RJhPt2SOISILSnwsIljtndXxrRZPQw.ptUxXRyi	PESERTA	Irdina Qurrota 'aini	1970-01-01 00:00:40.179	X	2026-11-29 13:51:40.428	2026-11-29 13:51:40.428	UserPeserta
cmx1we5cp000808l5plti7ggk	User10306	$2b$10$/T3fFnNpYVZLhVlS9p3TyeLtttEmYjcuI.f0J9EpnQSNw.Rb3hebC	PESERTA	Muhammad Aqil Fahreza	1970-01-01 00:00:40.179	X	2026-11-29 13:51:41.209	2026-11-29 13:51:41.209	UserPeserta
cmx1we5zq000908l5zo87zbll	User10307	$2b$10$yMlg7PaXtcp0KH1FzloTIutNglpvQYbg9EF4.ceqQCRYcOK/mjx4O	PESERTA	Salsabilah Kayla Putri	1970-01-01 00:00:40.179	X	2026-11-29 13:51:42.038	2026-11-29 13:51:42.038	UserPeserta
cmx1we6n2000a08l5qt4zyb7x	User10308	$2b$10$KR0jAu3RXtJlM2YKiFIZhuXEx6YoppmoLvvPrrIJdnSjYYvfVVOp.	PESERTA	Alfatih Atho’ Firidhoillah	1970-01-01 00:00:40.179	X	2026-11-29 13:51:42.878	2026-11-29 13:51:42.878	UserPeserta
cmx1we792001708l06r01twu5	User11101	$2b$10$VfnOsxrvR3zVYo9uuzE9I.Y0yDCtLS4wRK/96oWULLPFno.gdj/Aq	PESERTA	Ahmad Farhan Setyawan	1970-01-01 00:00:40.217	XI	2026-11-29 13:51:43.67	2026-11-29 13:51:43.67	UserPeserta
cmx1we7vk001808l0irzd2ajt	User11102	$2b$10$9ib4eFjQQ5GPwri7qDPCF.OnIaOcwDVBhFnrx3k3uvjc5ECFUaai.	PESERTA	Ahmad Fawas Ali Mu'Amar	1970-01-01 00:00:39.883	XI	2026-11-29 13:51:44.48	2026-11-29 13:51:44.48	UserPeserta
cmx1we8hy001908l0mvs05wkx	User11103	$2b$10$3C8q9kCUz3y.hO23JcYv9ujOywYUAzzXO.lPZi6bbgaofAS.r.1fq	PESERTA	Aisyafa Bunga Wardani	1970-01-01 00:00:40.201	XI	2026-11-29 13:51:45.286	2026-11-29 13:51:45.286	UserPeserta
cmx1we953001a08l0gcnjg3e2	User11104	$2b$10$sj.L7DTUnVtsQXhcddhy4eE/RIUM1Uenp7A6lGkNRULHkpYdONbK2	PESERTA	Damar Ezra Ramadhan	1970-01-01 00:00:40.075	XI	2026-11-29 13:51:46.119	2026-11-29 13:51:46.119	UserPeserta
cmx1we9pv000b08l5msn8w4k4	User11105	$2b$10$rPluZvPGggnFBQ1R06QoW.Lefpp3P8FVrEYru8DezxYKlDrOk8/zS	PESERTA	Dimas Prasetya Octaviano	1970-01-01 00:00:40.104	XI	2026-11-29 13:51:46.867	2026-11-29 13:51:46.867	UserPeserta
cmx1weabt000c08l5vzlt7df6	User11106	$2b$10$16J85B8F2ZJZO6KwyfFFse2XqbbwmxBcA6idT.OwddP7TWpz.Owiu	PESERTA	Diva Rahayuning Tiyas	1970-01-01 00:00:40.217	XI	2026-11-29 13:51:47.657	2026-11-29 13:51:47.657	UserPeserta
cmx1weawb000d08l5kzdof5va	User11107	$2b$10$ewwyAcaGJrrTBv2zAxXnfuhKgTsmVhlJy5i.WR89fnWQuheUDjnVa	PESERTA	Dzakiyah Shafaa Naailah	1970-01-01 00:00:40.06	XI	2026-11-29 13:51:48.395	2026-11-29 13:51:48.395	UserPeserta
cmx1webj4000e08l5r1kpgpar	User11108	$2b$10$yHGfmNvRhKkvo/XnKkVztO7r/ss5xW28gWlBXuCf1GKK1eMS/QMjy	PESERTA	Haidar El Saadi	1970-01-01 00:00:40.301	XI	2026-11-29 13:51:49.216	2026-11-29 13:51:49.216	UserPeserta
cmx1wec3k000f08l5w7oxyp6f	User11109	$2b$10$EPYZezcQ/PvGAP1PZw5qEOU6kXZkdCtmKy6Cy5zU6C.9o4hDqAShe	PESERTA	Kirania Dwi Nurvita	1970-01-01 00:00:40.138	XI	2026-11-29 13:51:49.952	2026-11-29 13:51:49.952	UserPeserta
cmx1wecpg000g08l5r9pe87yb	User11110	$2b$10$D078Svu7QLoRnmV25QHtGeDOSQ1nRSTnQE7Y3BEYziPSszR0CrSv2	PESERTA	M. Hafids Setiawan	1970-01-01 00:00:40.129	XI	2026-11-29 13:51:50.74	2026-11-29 13:51:50.74	UserPeserta
cmx1weda8000h08l52l1xj2tl	User11111	$2b$10$QS2/CP8DXORkX0lh/VZ3C.E/HQVlsaL6Zczf8MfvwIRAiHsvptTzm	PESERTA	Mohammad Baimatul Ihsan	1970-01-01 00:00:40.168	XI	2026-11-29 13:51:51.488	2026-11-29 13:51:51.488	UserPeserta
cmx1wedvy000i08l5ykibk77t	User11112	$2b$10$mjJBP90f/fDwbjuG2evgAe2NHN79UVn48v2G31FnLXNEX5//DQJOO	PESERTA	Muhammad Aditya Nugroho	1970-01-01 00:00:40.154	XI	2026-11-29 13:51:52.27	2026-11-29 13:51:52.27	UserPeserta
cmx1weeid000j08l57e0j8qix	User11113	$2b$10$uS5sXHY71LnH2FTaUhgKG.kwOQ3yXDI1aZQpC6dwK2H6EFaskspX2	PESERTA	Muhammad Rizky Andriansyah	1970-01-01 00:00:40.303	XI	2026-11-29 13:51:53.077	2026-11-29 13:51:53.077	UserPeserta
cmx1wef35000k08l5k9h43jiy	User11114	$2b$10$SicQzN4MD.mPW/OWZjJbxeIqscZ598vpZ7VpWHCUb1IAV//ximYly	PESERTA	Nasya Za'Imatusshofa	1970-01-01 00:00:40.288	XI	2026-11-29 13:51:53.825	2026-11-29 13:51:53.825	UserPeserta
cmx1wefp7000l08l56ce4bjaw	User11115	$2b$10$ecQB3lFfX.6vJ96gZ3/FgukpFJPegARWT5LhmVvopyqFVQUj6/NI.	PESERTA	Nasywa Natasya Salsabila	1970-01-01 00:00:40.139	XI	2026-11-29 13:51:54.619	2026-11-29 13:51:54.619	UserPeserta
cmx1wega1000m08l51kof909q	User11116	$2b$10$6Nx5XrP72/HZb6R1Bp1w6eMt50BBaQni4Z15jGBf0pHsOgX.dxuK2	PESERTA	Nava Maslahatun Ammah	1970-01-01 00:00:40.159	XI	2026-11-29 13:51:55.369	2026-11-29 13:51:55.369	UserPeserta
cmx1wegvx000n08l5yuw5j0yf	User11117	$2b$10$gBhupLgpD2aG8wkfM5B2AewDXvHUs8fYYl2b4Wlxa4AjcQr25hFqe	PESERTA	Naysa Dini Zunia	1970-01-01 00:00:39.91	XI	2026-11-29 13:51:56.157	2026-11-29 13:51:56.157	UserPeserta
cmx1wehix001b08l0rrcqibu5	User11118	$2b$10$lWBEkSJv8W0f5P7c4RO7r.kMJWDDKeI7VtS.xqwsUUzd8qOy8cxpi	PESERTA	Rafiqah Salsabila	1970-01-01 00:00:40.179	XI	2026-11-29 13:51:56.985	2026-11-29 13:51:56.985	UserPeserta
cmx1wei5f001c08l0vv0y8b1o	User11119	$2b$10$LD0A23tPrwTvIsJXnqnzYuBuCsK/7tbLQGo3JFt4Kc/2gdu8gqK6q	PESERTA	Ratu Ayu Sekartaji	1970-01-01 00:00:40.21	XI	2026-11-29 13:51:57.795	2026-11-29 13:51:57.795	UserPeserta
cmx1wejex001d08l0s0z9gs7r	User11120	$2b$10$PDiXccI4RX/o1/.gSoa49.CGhlwmppgZ1jU8osknPqj78aDpjv67C	PESERTA	Vellysia Fahrani	1970-01-01 00:00:40.33	XI	2026-11-29 13:51:59.433	2026-11-29 13:51:59.433	UserPeserta
cmx1wejz1001e08l0dgpisbwq	User11121	$2b$10$4h2YHGZTsF67T5CPYK0rWeRgQtO1Sx3mL7dH1R1U8QocnM.XHoG/y	PESERTA	Wafida Nasyabillah	1970-01-01 00:00:40.031	XI	2026-11-29 13:52:00.157	2026-11-29 13:52:00.157	UserPeserta
cmx1wekm8001f08l0ij9k6zwd	User11122	$2b$10$WQfeEgoGk5zexnwtE0DpUOgDYvSEevQx..uuhk8RNkVMyNmpQbcvC	PESERTA	Windha Dhewi Astikha	1970-01-01 00:00:40.106	XI	2026-11-29 13:52:00.992	2026-11-29 13:52:00.992	UserPeserta
cmx1wel6r001g08l0a37h0wch	User11123	$2b$10$HV2L5ESms2cEwaRUYXffROxg9ozKeeHNB.Flhrl.STdg5zd9XfsrW	PESERTA	Zhifana Restu Afrizkia	1970-01-01 00:00:40.351	XI	2026-11-29 13:52:01.731	2026-11-29 13:52:01.731	UserPeserta
cmx1welra001h08l0213xlaye	User11124	$2b$10$YTJrM6nqyUq2k7qKLKKyjucnbRfbWPDPBWl0tQbEGN2ggMQQ2xpxO	PESERTA	Risma Sholihah Setyaningrum	1970-01-01 00:00:40.179	XI	2026-11-29 13:52:02.47	2026-11-29 13:52:02.47	UserPeserta
cmx1wembl001i08l03gjjz16f	User11125	$2b$10$iLyjqR9bRUMB2Uo7iDUHaeL/EFLh0H9P3RyKmV0zcBLWdxtBypsZK	PESERTA	Izzati Nafilah Ramadhani	1970-01-01 00:00:40.423	XI	2026-11-29 13:52:03.201	2026-11-29 13:52:03.201	UserPeserta
cmx1wemw8001j08l0odjgmdey	User11201	$2b$10$Bp9xVDPqj7h2.iCzMpe0/euctigLEVHhqjeI3Dkt3iXMW8tKVHGQm	PESERTA	Abdulloh Faqih 'Azza	1970-01-01 00:00:40.395	XI	2026-11-29 13:52:03.944	2026-11-29 13:52:03.944	UserPeserta
cmx1wengl001k08l0r4q9mzi5	User11202	$2b$10$2CYpP7aHTxCMKcLFf5w82.v6P1C7B3K9d2fgPogjdSAIeUPD/mO8O	PESERTA	Aisyah Khoirotun Nisa	1970-01-01 00:00:40.268	XI	2026-11-29 13:52:04.677	2026-11-29 13:52:04.677	UserPeserta
cmx1weo10001l08l09nzwmugh	User11203	$2b$10$mLiczIQLBTbg7X4/HlvHleZ7NXNGulx5BhImc90ONyDjV7mJ2aR7u	PESERTA	Allicia Luna Paramudhita	1970-01-01 00:00:39.997	XI	2026-11-29 13:52:05.412	2026-11-29 13:52:05.412	UserPeserta
cmx1weoll001m08l05iqhuf7j	User11204	$2b$10$lG/OYDm8KA53bu5MqJKd/.lqle6R0WCR7HqKZNthJcYE2ktIlpDfu	PESERTA	Aqilah Assalitsah	1970-01-01 00:00:39.9	XI	2026-11-29 13:52:06.153	2026-11-29 13:52:06.153	UserPeserta
cmx1wep6r001n08l0u9ealv92	User11205	$2b$10$ISZ1Tuv16ztn7bMP.0ml.eppyP/aPGp71Cqyjo2uCaXcBFs7sFJ5u	PESERTA	Ayudiah Set Yaningrum	1970-01-01 00:00:40.384	XI	2026-11-29 13:52:06.915	2026-11-29 13:52:06.915	UserPeserta
cmx1wepts001o08l0wfsvsxgc	User11206	$2b$10$6.f5Safhb7F7DRshK6UAYuBIYcRNy2el0sRvTNRRBFnRKWqomIxwi	PESERTA	Azkiyah Rizqi Tsaniya Cakra Sazni	1970-01-01 00:00:40.39	XI	2026-11-29 13:52:07.744	2026-11-29 13:52:07.744	UserPeserta
cmx1weqes001p08l00xdkxxdd	User11207	$2b$10$BPNIdsJFp7HbWAg/tmCQtODPm.Fl2142Yt7pIyiE8FzKpXir9fW6q	PESERTA	Faishal Akmal Bastomi	1970-01-01 00:00:40.189	XI	2026-11-29 13:52:08.5	2026-11-29 13:52:08.5	UserPeserta
cmx1weqzw001q08l03zt8gqqo	User11208	$2b$10$dyM4O4H6VcX.qBnoDsZChu1I4hZ9decv5GVYPenu6j6Ekt233zBDO	PESERTA	Farikhatus Shofia	1970-01-01 00:00:40.483	XI	2026-11-29 13:52:09.26	2026-11-29 13:52:09.26	UserPeserta
cmx1wern0001r08l0i0978l6q	User11209	$2b$10$kf/rq8YXyzKjV7auVmRXT.M/yibpslZzpeGLLSiANikvHBSC.WMBS	PESERTA	Haikal Idris Maula Hillah	1970-01-01 00:00:40.083	XI	2026-11-29 13:52:10.093	2026-11-29 13:52:10.093	UserPeserta
cmx1wes9m001s08l01wyy92iu	User11210	$2b$10$yuvPUbL/rcvVavCwrJSH8OX6W4WEUaiLMwvxtgsEsCsmq9jzQ2Hdi	PESERTA	Khumaidhatus Salafiah	1970-01-01 00:00:40.14	XI	2026-11-29 13:52:10.906	2026-11-29 13:52:10.906	UserPeserta
cmx1wet9j000p08l54bhwg9ok	User11211	$2b$10$rBGNr5s/WN3VxkEdpRoInOyHFdNGzUhdVIgVIdPurAWMsiHzK.agK	PESERTA	Layli Nur Rohmah	1970-01-01 00:00:40.404	XI	2026-11-29 13:52:12.199	2026-11-29 13:52:12.199	UserPeserta
cmx1wetvh000q08l586xoxin5	User11212	$2b$10$7j.XDg32ksVBqrszlSZAB.af8B7WHRHBQtVcxT173PzszJHHNHcR2	PESERTA	Lubaba Wavirotun Ni'Mah	1970-01-01 00:00:40.037	XI	2026-11-29 13:52:12.989	2026-11-29 13:52:12.989	UserPeserta
cmx1weuhf000s08l5l3yl1eqz	User11213	$2b$10$LEg13.pnCGWmxQkc6.DnYu84dNo4iDtV5bqAVn1wzqanZzkVFlaV6	PESERTA	M. Raihan Shofa Ramadhan	1970-01-01 00:00:40.061	XI	2026-11-29 13:52:13.779	2026-11-29 13:52:13.779	UserPeserta
cmx1wev2a000t08l55umi85b7	User11214	$2b$10$/GD3AfeXC4KsQg3KU1jY..VRAo2U0Pwrf/sR4tEbn8xiCBNOtkawq	PESERTA	Majida Qonitah Khoirunnisa'	1970-01-01 00:00:40.084	XI	2026-11-29 13:52:14.53	2026-11-29 13:52:14.53	UserPeserta
cmx1wevo9000u08l5kl7fhoko	User11215	$2b$10$EF59TopSG30qyJE9uzDcK.qUdLwQpaDvTjwHN.o23K2AgV6WzbUGS	PESERTA	Muhammad Arrafi Naufal	1970-01-01 00:00:40.221	XI	2026-11-29 13:52:15.321	2026-11-29 13:52:15.321	UserPeserta
cmx1wewol001v08l0ej4p4gzm	User11216	$2b$10$Zc374lwyhxO6qj9ESNva5O90g.m1oZlB3rBm.gVXu4PpthjxeF6hm	PESERTA	Muhammad Nafi' Khoiruddin	1970-01-01 00:00:40.362	XI	2026-11-29 13:52:16.629	2026-11-29 13:52:16.629	UserPeserta
cmx1wex99001w08l0w0b5gy89	User11217	$2b$10$bseRS6BTN6Ot3TNrIAmHC.1pXnzicovQIm1s6SHOWlNzmX96OKtGi	PESERTA	Muhammad Wifaqun Ni'am Jamma	1970-01-01 00:00:40.222	XI	2026-11-29 13:52:17.373	2026-11-29 13:52:17.373	UserPeserta
cmx1wexw0001x08l0r9tr4f9t	User11218	$2b$10$Qr5pNMvEySeiE6JEKg/WCufiCn10c3TdQFF5QBKHfeTaiYIMTmKvu	PESERTA	Najwa Azzahro	1970-01-01 00:00:40.031	XI	2026-11-29 13:52:18.192	2026-11-29 13:52:18.192	UserPeserta
cmx1weywh000w08l51cbtmt7p	User11219	$2b$10$gAPY2jVayPbgb8yrYmxHj.5KNWU9kPnfNoCgVqVdNG7dvZnHBMAYe	PESERTA	Nurul Aini	1970-01-01 00:00:40	XI	2026-11-29 13:52:19.505	2026-11-29 13:52:19.505	UserPeserta
cmx1wezjh001y08l0vkwjkuap	User11220	$2b$10$PnHUPFjFRnNYabhkgWMEiugALDbdIa8kNvvxaCm8MsOR6UhihOrRO	PESERTA	Shafira Nur Anggraini Oktavia	1970-01-01 00:00:40.468	XI	2026-11-29 13:52:20.333	2026-11-29 13:52:20.333	UserPeserta
cmx1wf06e000y08l5inqz6mib	User11221	$2b$10$sBUDQib6TlJ3XofOAuvdtep2n.04dGX/9xunWJCnkK22qTRese.Hq	PESERTA	Sri Bintang Alam Haidzar Ali Al Maliki	1970-01-01 00:00:40.089	XI	2026-11-29 13:52:21.158	2026-11-29 13:52:21.158	UserPeserta
cmx1wf0sx002008l0qescthqu	User11222	$2b$10$mYfQbt896Zy8o9ovq0jNa.lERBwxZwkJlofTl5sCepEZiJtJC7Xdm	PESERTA	Syafa' Aturrohmah	1970-01-01 00:00:40.168	XI	2026-11-29 13:52:21.969	2026-11-29 13:52:21.969	UserPeserta
cmx1wf1gd002108l0ngq2fcx7	User11223	$2b$10$uqt8o9CKrgAAZOnydbVKgemDPbxYRVIJkxgbl69knXE6B6UcaRAaC	PESERTA	Tegar Fakhru Pangestuh	1970-01-01 00:00:39.972	XI	2026-11-29 13:52:22.813	2026-11-29 13:52:22.813	UserPeserta
cmx1wf2gh001008l5drv0o75s	User11301	$2b$10$hMejVF28P.f5nqRmVA97z.Ria9TRzB9xfU8oQedZbqP/MQkZbboYS	PESERTA	Arfi Ainur Rofiqoh	1970-01-01 00:00:40.357	XI	2026-11-29 13:52:24.113	2026-11-29 13:52:24.113	UserPeserta
cmx1wf33c001108l53ckduw3d	User11302	$2b$10$PC7JHJSYb7fBDfs.aVtVKuJIg.L/66gIzfgashPqLF6FGT5Y3ZalW	PESERTA	Daffa Nur Rosyid Al-Kamil	1970-01-01 00:00:40.38	XI	2026-11-29 13:52:24.936	2026-11-29 13:52:24.936	UserPeserta
cmx1wf3qk001208l59j6dggvq	User11303	$2b$10$Z9GCLU4VeT3HaLYgr.ib3eW.XlMoOphln0XTDZm0FzULw4i.etScy	PESERTA	Dafi Andin Muhammad Hasbar	1970-01-01 00:00:40.101	XI	2026-11-29 13:52:25.772	2026-11-29 13:52:25.772	UserPeserta
cmx1wf4pa002308l01moncs5e	User11304	$2b$10$G81wXlj8i2F5UEuyHAVPM.pF3C.PCiIcHkS2szUSN321Qf2OTzBwa	PESERTA	Ibnu Zaki Al Ghifari	1970-01-01 00:00:40.193	XI	2026-11-29 13:52:27.022	2026-11-29 13:52:27.022	UserPeserta
cmx1wf5ab002408l0w9oygyb5	User11305	$2b$10$qa/Gal5qdb8TrDPeYfI7A.yc5uW8xiop7pYqmJvCewaqmWNBL4iWC	PESERTA	Muhammad Faeruz Sholich	1970-01-01 00:00:40.379	XI	2026-11-29 13:52:27.779	2026-11-29 13:52:27.779	UserPeserta
cmx1wf5uz002608l0veerdt73	User11306	$2b$10$Vsh0mS8xrMwMCd9L6U4q6eaKP0FOF9mQ6nK6fIeOB3Q6j8gm8dvTq	PESERTA	Najwa Salsabila Alifianti	1970-01-01 00:00:40.133	XI	2026-11-29 13:52:28.523	2026-11-29 13:52:28.523	UserPeserta
cmx1wf6fi002708l0qfhfqob4	User11307	$2b$10$RDlT5PMKIU.fnN.Zybrot.Z2HmWbRv2YJ6qD6FdfTwVBydTPBdcVS	PESERTA	Refi Febiana Lestari	1970-01-01 00:00:39.864	XI	2026-11-29 13:52:29.262	2026-11-29 13:52:29.262	UserPeserta
cmx1wf717002808l0152vpder	User12101	$2b$10$2Ssnd2bnZsMzwqWbyMiB2.KbWxyRCZqlsj7pEiHmG/30dL6th.4jO	PESERTA	Ahmad Ismail Marzuqi	1970-01-01 00:00:40.026	XII	2026-11-29 13:52:30.043	2026-11-29 13:52:30.043	UserPeserta
cmx1wf7ml002908l0pba8m09o	User12102	$2b$10$17H/4Fz2Pc6pveLab8qGiO.gluTOtFWWcOlFD34zx5e3nAJTqfj/.	PESERTA	Achmad Masruchin Syaif Bustommy	1970-01-01 00:00:40.008	XII	2026-11-29 13:52:30.813	2026-11-29 13:52:30.813	UserPeserta
cmx1wf88a002b08l0v24sqjmi	User12103	$2b$10$MCmHz2NMtDyVAUXpKoVehu8ro.SzfzUrY8vE/Fi8p6ettfQbuOdy2	PESERTA	Ahmad Khoirul Huda	1970-01-01 00:00:39.958	XII	2026-11-29 13:52:31.594	2026-11-29 13:52:31.594	UserPeserta
cmx1wf8v0001408l5osdnfq8v	User12104	$2b$10$CKy5LYFVUuescUIZ9vXRB.E6MpFYkuiXN7AFcwD9EbIrsCByHLQUi	PESERTA	Almadinah Nur Febryan	1970-01-01 00:00:39.85	XII	2026-11-29 13:52:32.412	2026-11-29 13:52:32.412	UserPeserta
cmx1wf9gq001508l5s88g1pip	User12105	$2b$10$YAcA.FTAI4cpb0rmqK6TVuVe7FrdqrXsRYOJtuL6j5fj0UffH2YRG	PESERTA	Annisa Maulida Ramadhani	1970-01-01 00:00:40.063	XII	2026-11-29 13:52:33.195	2026-11-29 13:52:33.195	UserPeserta
cmx1wfaio002d08l0xlszfgkc	User12106	$2b$10$zrrwa4kEWULNTMRsqj9YSufyRz6JFz93jO9.vtLsMa2erU7gQMDVu	PESERTA	Arifansyah Ikhbar Fathoni	1970-01-01 00:00:39.932	XII	2026-11-29 13:52:34.56	2026-11-29 13:52:34.56	UserPeserta
cmx1wfbs9002f08l0js0f2fi8	User12108	$2b$10$xLQr8nflkjI.6zTKheQJTe9MCIAIrNdoBX8PHgJT3JiOynyrtwXBS	PESERTA	Azka Cakra Sazni	1970-01-01 00:00:39.851	XII	2026-11-29 13:52:36.201	2026-11-29 13:52:36.201	UserPeserta
cmx1wfcf8002g08l0oogk6e7p	User12109	$2b$10$z17yusSmEEC7UPSU6D6vEuVZTLSQHZZ3UvcyjwXeTkfsY.SM0ubeW	PESERTA	Billqeys Aurasyifa Ramadhani	1970-01-01 00:00:40.059	XII	2026-11-29 13:52:37.028	2026-11-29 13:52:37.028	UserPeserta
cmx1wfdfz001808l5mbfi4ifo	User12110	$2b$10$bDHOtBGYf807zJ/BNNA08O3uHawrJm3YmHs4mEzjOHFXuh/hhOohO	PESERTA	Cahaya Khoirunnisa	1970-01-01 00:00:39.941	XII	2026-11-29 13:52:38.351	2026-11-29 13:52:38.351	UserPeserta
cmx1wfe2t001908l59knjoske	User12111	$2b$10$6A3j6aNC8.DP1qRj5lNfW.1ZASw6qtjMBQZE/JxWH0yTHCx/oaX3y	PESERTA	Dzakiyyah Rifqah Hibatullah	1970-01-01 00:00:39.678	XII	2026-11-29 13:52:39.174	2026-11-29 13:52:39.174	UserPeserta
cmx1wfepl001a08l5o71vrr1k	User12112	$2b$10$y6rFhD0NC91VlwG9Mo7Q/eWFw2CVK5IIvdMm0n02.xMjjsiO01nMO	PESERTA	Emanisaul Maghfiroh	1970-01-01 00:00:39.875	XII	2026-11-29 13:52:39.993	2026-11-29 13:52:39.993	UserPeserta
cmx1wffpz002i08l0q3lucew2	User12113	$2b$10$8u1GkEypzbPTA2HUJ6k54.Yl2fBrg19Gt3Vum21nB2BNdWQa1HaLG	PESERTA	Febby Dwi Nurrohmah	1970-01-01 00:00:39.861	XII	2026-11-29 13:52:41.303	2026-11-29 13:52:41.303	UserPeserta
cmx1wfgbg002j08l05qucij8p	User12114	$2b$10$E8WQgq5CbU6.6FYe.5VjseJJOjFQDGlz1iIbiGPfZsgBYyl5SxgEu	PESERTA	Felisha Hidayat	1970-01-01 00:00:39.465	XII	2026-11-29 13:52:42.076	2026-11-29 13:52:42.076	UserPeserta
cmx1wfgwo002l08l0t2yih8p1	User12115	$2b$10$RWACKfBNy1x3JF8rl.W.9O3PfUMhjQzJQgoy3uQA0Hjw.Ytz9FLtW	PESERTA	Imelda Putri Febriani	1970-01-01 00:00:39.863	XII	2026-11-29 13:52:42.84	2026-11-29 13:52:42.84	UserPeserta
cmx1wfhhp001c08l521x5c0jp	User12116	$2b$10$.GgY2f6e0iXkr0rZpeeaUeSsHDsvP7sQqms2dCAkhyZL7QDqdjBEe	PESERTA	Maulina Puspitasari	1970-01-01 00:00:39.526	XII	2026-11-29 13:52:43.597	2026-11-29 13:52:43.597	UserPeserta
cmx1wfp4y002w08l03ac9oegf	User12128	$2b$10$P7AvKEm6ivnJFkYTcUD0hOfA95V8S4HppYlYilhl4KkVWpR6H5lR6	PESERTA	Rachel Clairine Romadhoni	1970-01-01 00:00:40.066	XII	2026-11-29 13:52:53.506	2026-11-29 13:52:53.506	UserPeserta
cmx1wfprs002x08l05m3d42xu	User12129	$2b$10$xl.L5vcM5zQU/sxfh5J2XOsbwdwVwyzXEUZZx8wc3Z25xokSrcMxC	PESERTA	Raissa Aydina Rahmah	1970-01-01 00:00:40.024	XII	2026-11-29 13:52:54.328	2026-11-29 13:52:54.328	UserPeserta
cmx1wfqen002z08l0lfwd88l2	User12130	$2b$10$b1HTm2CDck64s4Yen7nuTOQZ1ZNM7ubnfEuWDOYLzzX7.seysVIH.	PESERTA	Raissa Izza Sabrina	1970-01-01 00:00:40.029	XII	2026-11-29 13:52:55.151	2026-11-29 13:52:55.151	UserPeserta
cmx1wfb5i001608l5uxv2chjs	User12107	$2b$10$RtMnFk76W4griqeS9ntvWufiuQSSeluoJT2RVoWo82nTEWryg2WcC	PESERTA	Ashfiya Syarifal Anam	1970-01-01 00:00:39.743	XII	2026-11-29 13:52:35.382	2026-11-29 13:52:35.382	UserPeserta
cmx1wfi25001d08l5jjwqzqo5	User12117	$2b$10$iQ5/kGL1UmfjDXigWlge4u7JMa/6Tf..L3yOtbw1mSuQnygLkf3pO	PESERTA	Moch. Rayendra Racka Pratama	1970-01-01 00:00:39.54	XII	2026-11-29 13:52:44.333	2026-11-29 13:52:44.333	UserPeserta
cmx1wfj4e002n08l0ti5fu469	User12118	$2b$10$clBOQ5fgDLFWYTiQkeu1Lun8XLH/0Po0RQs2dV4U6Knpxx0o8r33.	PESERTA	Mohammad Naufal Izzudin	1970-01-01 00:00:39.834	XII	2026-11-29 13:52:45.71	2026-11-29 13:52:45.71	UserPeserta
cmx1wfjro002p08l0iadncir8	User12119	$2b$10$cUxoI.rDsVrUiYuBB9UN4OAEyoxjOn1esZDv.lOVnie0TDlgjnYNe	PESERTA	Muhammad Farid Hidayatullah	1970-01-01 00:00:39.661	XII	2026-11-29 13:52:46.548	2026-11-29 13:52:46.548	UserPeserta
cmx1wfkc1002q08l0abb5zbws	User12120	$2b$10$te15XTfsmpgpU4HRF.RrxeaGyrMR6JpfbScB1VhPK2OaWRqyzIK2q	PESERTA	Muhammad Firza Maulana	1970-01-01 00:00:39.66	XII	2026-11-29 13:52:47.281	2026-11-29 13:52:47.281	UserPeserta
cmx1wfkwl002r08l0ohta0j8q	User12121	$2b$10$0i2vF6eh0Br8B4cJkxPudec.s9cuIdEM9zD2xhs4KafOKbDyIss8m	PESERTA	Muhammad Jauhary	1970-01-01 00:00:39.829	XII	2026-11-29 13:52:48.021	2026-11-29 13:52:48.021	UserPeserta
cmx1wfljd002s08l00qhlgjuj	User12122	$2b$10$5FrWhoM0e5fSJ3sLylhL5OAwqsCuZxgssZbHanvIL2E6hw.llhlsG	PESERTA	Muhammad Maulana Atfa Alfaruq	1970-01-01 00:00:39.872	XII	2026-11-29 13:52:48.842	2026-11-29 13:52:48.842	UserPeserta
cmx1wfm4w002u08l0rxu97mbt	User12123	$2b$10$qI6qMIg/Ww2dix3fbCWDJ.qF1BghJn0Pi.mgxtiQbk0zH7PUkPkIa	PESERTA	Muhammad Rizky Ramadhan	1970-01-01 00:00:39.712	XII	2026-11-29 13:52:49.616	2026-11-29 13:52:49.616	UserPeserta
cmx1wfmrf002v08l0kl0ae1f1	User12124	$2b$10$nDpv1gDsnqdzb5WyZLl7vuHU5z/878AbgXolxybK4rJ78HHlywiJO	PESERTA	Muhammad Yovi Saputra	1970-01-01 00:00:39.475	XII	2026-11-29 13:52:50.427	2026-11-29 13:52:50.427	UserPeserta
cmx1wfnch001e08l5w64y9kos	User12125	$2b$10$fWC.hUauZmz.E9tgMLB1ruvgSPr6DWDKL9bxrls9aUxTQLp.NeS72	PESERTA	Muzayyinul Kamil	1970-01-01 00:00:39.605	XII	2026-11-29 13:52:51.185	2026-11-29 13:52:51.185	UserPeserta
cmx1wfnyi001f08l5laautkq9	User12126	$2b$10$wwjGjNOdbwCg0twBoKnU2eIg8sKAgcPw9ta5ModQ6kPwIj8dEqWAq	PESERTA	Nayla Jaza'Ul Husna	1970-01-01 00:00:39.866	XII	2026-11-29 13:52:51.978	2026-11-29 13:52:51.978	UserPeserta
cmx1wfok1001g08l5ltyjo2en	User12127	$2b$10$Tw9NgBezS4JVVAnJ2DSkM.bbFmYKkiRHA1a3km.UXNV2q1qXz..F6	PESERTA	Nazilatul Hikmah	1970-01-01 00:00:39.953	XII	2026-11-29 13:52:52.753	2026-11-29 13:52:52.753	UserPeserta
cmx1wfr0s003008l0arxmg5dv	User12131	$2b$10$rpsIePQxOiRCgSaMmQk14.R0eyOlNQT0sqrpm.dmgzOeVOkQ4I/s6	PESERTA	Sayyidati Atmamillati	1970-01-01 00:00:39.548	XII	2026-11-29 13:52:55.948	2026-11-29 13:52:55.948	UserPeserta
cmx1wfrl6003108l0hj0ocf16	User12132	$2b$10$h.6s6akAIltnv3zioMd3vOlaZEXK5AAM9Ttf3uvGODI3rYF4sgzJC	PESERTA	Shafa Putri Aulya	1970-01-01 00:00:40.085	XII	2026-11-29 13:52:56.682	2026-11-29 13:52:56.682	UserPeserta
cmx1wfs61003208l0z7v8yzlq	User12133	$2b$10$u.cizOnpnZgs9y7XvjjmluVT9ht0nloS0BGi7F1DcxGkXeUShNpb.	PESERTA	Wulan Triana Sari	1970-01-01 00:00:39.791	XII	2026-11-29 13:52:57.433	2026-11-29 13:52:57.433	UserPeserta
cmx1wfsru003408l07c6j8q71	User12134	$2b$10$6PlS3p4/OvpDwM5Qp9u0CugD5/05XmdQQuk4nfZAk2/n9rH9/TlFW	PESERTA	Zaidatul Musyarrofah	1970-01-01 00:00:39.862	XII	2026-11-29 13:52:58.218	2026-11-29 13:52:58.218	UserPeserta
cmx1wfte9003508l06oa4y1l9	User12201	$2b$10$bHx3BU4KmoWjeRdzRCGWoul2ygZTIqtu6IWNgrlg5tPrd/C6GwoYi	PESERTA	Abdullah Al Ghifari	1970-01-01 00:00:39.71	XII	2026-11-29 13:52:59.025	2026-11-29 13:52:59.025	UserPeserta
cmx1wftyv003608l0j204z5yn	User12202	$2b$10$ScWVZ1UjKWotOftSVvX0CeA/R/DcnGhJxtUcr94aO2Sts4bFcZKWe	PESERTA	Ahmad Robith Dzurrohmi	1970-01-01 00:00:39.241	XII	2026-11-29 13:52:59.767	2026-11-29 13:52:59.767	UserPeserta
cmx1wfuly003708l0rby0j2kn	User12203	$2b$10$LcGxV3jmLx8w8x/sWhpujuQmBgBVy8Bq8GWFJkinycQ3GwiQ1PYQK	PESERTA	Ahmad Zainal Abiddin	1970-01-01 00:00:39.899	XII	2026-11-29 13:53:00.598	2026-11-29 13:53:00.598	UserPeserta
cmx1wfv6c003908l0s1z8etrr	User12204	$2b$10$Hn4WeMj3xPdAMCsyBXDUVugBtbIC7hT2IbcNoCGuMVinHnsgzbOJu	PESERTA	Alysa Hanif Winata	1970-01-01 00:00:40.028	XII	2026-11-29 13:53:01.332	2026-11-29 13:53:01.332	UserPeserta
cmx1wfvrr003a08l07q4ekg7r	User12205	$2b$10$aLuRyUjD4mLfq5.YDmbAFele1fKvVlLHkwGnRfCmVpq7CnJH5eDs6	PESERTA	Anike Lailatun Ni'Mah	1970-01-01 00:00:39.846	XII	2026-11-29 13:53:02.103	2026-11-29 13:53:02.103	UserPeserta
cmx1wfwc2003b08l0mm7divet	User12206	$2b$10$19ss4AXEEWWgPqGPrrrxeu.sItsJZ6SbfohqKeSx3VN9s8onedfhK	PESERTA	Annisa Haibatul Lutfiyah	1970-01-01 00:00:39.855	XII	2026-11-29 13:53:02.834	2026-11-29 13:53:02.834	UserPeserta
cmx1wfwx1003c08l0sdpjleva	User12207	$2b$10$Hlciy91P5zDfqVXbSnfheegJFMqJsRn.cnGoLXydEq1zXR.VhTk82	PESERTA	Annisa Maudiya Firdausi	1970-01-01 00:00:39.897	XII	2026-11-29 13:53:03.589	2026-11-29 13:53:03.589	UserPeserta
cmx1wfxie003e08l0xma2atj3	User12208	$2b$10$l0YLzZq/ZI6.kY9McCI7b.nwygSNCkQ.Lgk6e3LCF34cPRMoa3bDe	PESERTA	Dimas Putra Ardiansyah	1970-01-01 00:00:39.947	XII	2026-11-29 13:53:04.358	2026-11-29 13:53:04.358	UserPeserta
cmx1wfy5w003f08l09t0410fg	User12209	$2b$10$S0ARnt7kcHOCZM.hBKcdD.9Hy5m/qcXRm9ggWJcNOjtGeyn9EApcO	PESERTA	Dinar Sesilia Febrianti	1970-01-01 00:00:39.86	XII	2026-11-29 13:53:05.204	2026-11-29 13:53:05.204	UserPeserta
cmx1wfyqw003g08l0o51ek72x	User12210	$2b$10$DOfMlUv8CctPhXjbWR6JGOWDQxwtwsCDVZiOhP.Ev.M1bU/gKWYNG	PESERTA	Eka Fadhil Ibrahim	1970-01-01 00:00:39.796	XII	2026-11-29 13:53:05.96	2026-11-29 13:53:05.96	UserPeserta
cmx1wfzeq003h08l0equ9rweo	User12211	$2b$10$Yal/8ltiKQjxSI6NSXKAJ.HIUAmPdoiHNr1Na7wzajjvznnQG7WYy	PESERTA	Farah Hafidhatun Nisa	1970-01-01 00:00:39.974	XII	2026-11-29 13:53:06.818	2026-11-29 13:53:06.818	UserPeserta
cmx1wg0ic001h08l5otax8g1y	User12212	$2b$10$5SPXxo8IdLlvy06.USEK7OhylMCkkWTRYsbJL14aJsBVMvglBrfZ6	PESERTA	Ferdinand Naufal Syakhi	1970-01-01 00:00:39.592	XII	2026-11-29 13:53:08.244	2026-11-29 13:53:08.244	UserPeserta
cmx1wg15r001j08l53o0hdck8	User12213	$2b$10$eU5Au999tlwcEIPB2iPazug5vJ/fgMss5FEushYpe/3djcpPtTHtu	PESERTA	Fina Surya Anggraini	1970-01-01 00:00:39.846	XII	2026-11-29 13:53:09.087	2026-11-29 13:53:09.087	UserPeserta
cmx1wg1s0001k08l5k9uhjbnk	User12214	$2b$10$hBGxi6iD9fiYylGwPG4oAeES/7Mt0nqgfFvvXab2pJZVYoUHsgRC6	PESERTA	Fitriyatul Nizarotin Khikmah	1970-01-01 00:00:40.062	XII	2026-11-29 13:53:09.888	2026-11-29 13:53:09.888	UserPeserta
cmx1wg2ca001l08l5h9h5zr1s	User12215	$2b$10$jyCBPk4u8UNELZkO585pquKaUXYGYZFPiJsU0rhdjB9xBJKZVbt8O	PESERTA	Giofano Rizky Agustian	1970-01-01 00:00:39.675	XII	2026-11-29 13:53:10.618	2026-11-29 13:53:10.618	UserPeserta
cmx1wg2z9001m08l54fsw5vvp	User12216	$2b$10$2zNcP/Y9VPedCIPj80a1M.Xh/sMclwuhZOwQ8nRSBsc4KKq5G990.	PESERTA	Hafiz Abdillah	1970-01-01 00:00:39.27	XII	2026-11-29 13:53:11.445	2026-11-29 13:53:11.445	UserPeserta
cmx1wg3l3001o08l5y5zm63it	User12217	$2b$10$bh/r3Kpgnh1OOaEwCcJmLeO9FD3EuUOCooRXhWZMVAnmYWj0vTBFq	PESERTA	Hanum Citra Auliya	1970-01-01 00:00:39.939	XII	2026-11-29 13:53:12.231	2026-11-29 13:53:12.231	UserPeserta
cmx1wg48d003j08l011wvx98o	User12218	$2b$10$aSWAmT/b2RDnUdr2NjVm/O1TbXCWsx76ZzuNFOKqwra.ENsMofO5u	PESERTA	Kharismaya Siwi Sabiqul Khairot	1970-01-01 00:00:40.008	XII	2026-11-29 13:53:13.069	2026-11-29 13:53:13.069	UserPeserta
cmx1wg4v8003k08l0yre3hl5x	User12219	$2b$10$Dc3fS436mkyNC2HQ6JeqhuS7RLTzCDYdG0NWcN5lY1YqZm/AinQGy	PESERTA	M. Raffa Rifli Maulana	1970-01-01 00:00:39.962	XII	2026-11-29 13:53:13.892	2026-11-29 13:53:13.892	UserPeserta
cmx1wg5vo001q08l5l65vng0s	User12220	$2b$10$J077BuB5fsr4Xg25oa2r6eNK0yOcIKqFxVEgiXwmwI8vPstPA/1.q	PESERTA	Mohammad Rizqon Mubarok	1970-01-01 00:00:39.89	XII	2026-11-29 13:53:15.204	2026-11-29 13:53:15.204	UserPeserta
cmx1wg6io003l08l09i0od4up	User12221	$2b$10$juVJ/3RgRV6fhqCDNvNJ7OPRg4kyQ1SvwtwXmGxUK1R05vieJAUEW	PESERTA	Muhammad Asyam Al Fawwazi	1970-01-01 00:00:40.042	XII	2026-11-29 13:53:16.032	2026-11-29 13:53:16.032	UserPeserta
cmx1wg75h001s08l50pqalifi	User12222	$2b$10$ZgA1R6UqPvJfzh6JtUmVsu9DQo.XaymdBuOo5.A.ka24f2lVtkrKu	PESERTA	Muhammad Ghofir	1970-01-01 00:00:39.731	XII	2026-11-29 13:53:16.853	2026-11-29 13:53:16.853	UserPeserta
cmx1wg7sd001t08l5th15a4u9	User12223	$2b$10$nxVEo/nGhgBn4WQlSVc3I.4zEhszQ7lZsG10bsEeSQ49eDcAxZpF2	PESERTA	Muhammad Raihan Al-Fayadi	1970-01-01 00:00:39.925	XII	2026-11-29 13:53:17.677	2026-11-29 13:53:17.677	UserPeserta
cmx1wg8tg003n08l0791k8tq1	User12224	$2b$10$KG5qTVK/h93E/2rJvTK9COkcddVUNdgA8cQYp0pDMVEubHTP1uTnW	PESERTA	Nabilah Bilqis Rafidah	1970-01-01 00:00:39.877	XII	2026-11-29 13:53:19.012	2026-11-29 13:53:19.012	UserPeserta
cmx1wg9g7003p08l0k0361zz8	User12225	$2b$10$tnPiIlxAsKXtCTftQcQe0uOpyAJDCYkTqQ9ZRacVSeNonTr/Je2pO	PESERTA	Nanda Iftah Afriza Alfasari	1970-01-01 00:00:39.874	XII	2026-11-29 13:53:19.831	2026-11-29 13:53:19.831	UserPeserta
cmx1wga2l003q08l0oc3m34dm	User12226	$2b$10$KFtzNLHGxHEXPJDAdjvJeuogKm7tIaNnQm5vdA9uvWgyn8uwkxFda	PESERTA	Nida Aulia Yusdianti	1970-01-01 00:00:39.893	XII	2026-11-29 13:53:20.637	2026-11-29 13:53:20.637	UserPeserta
cmx1wganl001u08l5ayscxaiq	User12227	$2b$10$dGBAKWTLp/84E6HU/zmw1eJ2tKmCVn3FArZMMBcE9FnqnmzNWsE4G	PESERTA	Nike Marlina	1970-01-01 00:00:40.066	XII	2026-11-29 13:53:21.393	2026-11-29 13:53:21.393	UserPeserta
cmx1wgb9x001v08l5ysboag45	User12228	$2b$10$t3dDSFvs2rkCnob5wDZYPOTdRY1.MyRK3KnSDg/.F0nsTRNclYXz2	PESERTA	Niken Ayu Rakhmah Dani	1970-01-01 00:00:39.702	XII	2026-11-29 13:53:22.197	2026-11-29 13:53:22.197	UserPeserta
cmx1wgbw2001w08l5zfp4uljs	User12229	$2b$10$kkRqE9MLwI/o7zYAk3FYyO5perNPdsr0AUxdRRWDgJvK9//HMxLGm	PESERTA	Raisah Jauhara Karimah Dity	1970-01-01 00:00:39.668	XII	2026-11-29 13:53:22.994	2026-11-29 13:53:22.994	UserPeserta
cmx1wgcgn001x08l5jzdp9zci	User12230	$2b$10$7s42loC96bddRPJ.TxnIneNcWYHNg0/Gni2wJYOLbHS18rDZBQGae	PESERTA	Rita Adi Natasha	1970-01-01 00:00:39.939	XII	2026-11-29 13:53:23.735	2026-11-29 13:53:23.735	UserPeserta
cmx1wgd2y001y08l5lu3wuavd	User12231	$2b$10$SG8Sau7gKYMXpfCUN5c3FeswznX97nXMu4TZEeq4/oyZhOO2CMOLW	PESERTA	Salma Ghaitsa Agustina	1970-01-01 00:00:39.69	XII	2026-11-29 13:53:24.538	2026-11-29 13:53:24.538	UserPeserta
cmx1wgdpt002008l5wvyoxelc	User12232	$2b$10$uCjAWyFXuonf//KPEBf9NOCCMiYIC0L4zfIg29fx7xGao4OV30ymO	PESERTA	Saskia Renita Sari	1970-01-01 00:00:40.044	XII	2026-11-29 13:53:25.361	2026-11-29 13:53:25.361	UserPeserta
cmx1wgecb002108l5hhb61z6m	User12233	$2b$10$JfcLxqGbMEqBab5yH9OeZugMqdlEEDveirtI8y5MbNF2GNm80LYQi	PESERTA	Tri Aulad Anugrah Hadi	1970-01-01 00:00:39.737	XII	2026-11-29 13:53:26.171	2026-11-29 13:53:26.171	UserPeserta
cmx1wgeyz002208l58mjm6pi7	User12234	$2b$10$cHHZ7cpM6PtEGev.yMnE7O74RGSP0Mt.Teb7q9klJkNOOE75AGdYu	PESERTA	Vicky Octa Prasetyo	1970-01-01 00:00:39.745	XII	2026-11-29 13:53:26.987	2026-11-29 13:53:26.987	UserPeserta
cmx27z8wr000507l2b86nbavt	gurux	$2b$10$kpHdzf5HTPKYzHFu6NGUBOxnnPgYG.ZAAGHmfR.WM9JSOym89mHY6	GURU	GURU X	\N	\N	2026-11-29 19:16:01.371	2026-11-29 19:16:01.371	123
\.


--
-- Data for Name: Violation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Violation" (id, "participantId", "scheduleId", tipe, level, detail, "createdAt") FROM stdin;
cmx2vq6ka000e08jvzndg11ha	cmx2vpoqd000d08igzkil7k7r	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:20:49.21
cmx2vq91k000j08jvficccx3a	cmx2voir9000208jvyuihyn98	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:20:52.424
cmx2vqs9y000d08l2xgtrqm2t	cmx2voir9000208jvyuihyn98	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:21:17.35
cmx2vqu34000g08l2isfgv3oj	cmx2vq99y000408l2olathves	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:21:19.696
cmx2vr32h000m08igsixo3k2x	cmx2vqk7y000b08l2ya84rt7h	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:21:31.337
cmx2vr793000w08ig17w09xzl	cmx2vq99y000408l2olathves	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:21:36.759
cmx2vrahu000y08jval90k520	cmx2vqk7y000b08l2ya84rt7h	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:21:40.962
cmx2vrneu001f08jveoa4cmsx	cmx2vq99y000408l2olathves	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:21:57.702
cmx2vrqgp001g08jvv3p9hhq4	cmx2vq99y000408l2olathves	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:22:01.657
cmx2vrwlc002k08iggrdv9qgv	cmx2vqk7y000b08l2ya84rt7h	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:22:09.6
cmx2vspga000v08l2eyfc3drk	cmx2vojfl000308jvw8k2zufj	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:22:47.002
cmx2vssgz000y08l2zcvs4bg6	cmx2vqk7y000b08l2ya84rt7h	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:22:50.915
cmx2vt5q3003c08ignvnakjr3	cmx2vojfl000308jvw8k2zufj	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:23:08.091
cmx2vto8n003j08igpovql8u6	cmx2vtb7g001a08l2ffuryjlf	cmx2m3y69000508le0xhsox1d	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:23:32.087
cmx2vtp7n003m08igrr28qrsc	cmx2vojfl000308jvw8k2zufj	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:23:33.347
cmx2vu2k8001x08l2ym8xmku2	cmx2vt25c003a08igjpb1adnd	cmx2m3y69000508le0xhsox1d	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:23:50.648
cmx2vu3me001z08l2artmqpeb	cmx2vt25c003a08igjpb1adnd	cmx2m3y69000508le0xhsox1d	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:23:52.022
cmx2vu8a2002608jv2e8h5yut	cmx2voir9000208jvyuihyn98	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:23:58.058
cmx2vu926002808jv4ptle2bq	cmx2voir9000208jvyuihyn98	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:23:59.07
cmx2vuh40002d08l2lyejqagr	cmx2vtod0003k08ig40ire9cz	cmx2m3y69000508le0xhsox1d	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:24:09.504
cmx2vuh6i002e08l240ov1gj9	cmx2vtod0003k08ig40ire9cz	cmx2m3y69000508le0xhsox1d	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:24:09.594
cmx2vuuik000407jwbfhjqd29	cmx2vojfl000308jvw8k2zufj	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:24:26.877
cmx2vv43r003608jvpk3vjp3s	cmx2vtb7g001a08l2ffuryjlf	cmx2m3y69000508le0xhsox1d	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:24:39.303
cmx2vv5ah004q08ig6mfgc8mi	cmx2vtvd7003p08igempm92u6	cmx2m5ade000708leasc34ub6	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:24:40.841
cmx2vv6kr004w08ig9idddiul	cmx2vpkom000c08ig9cq8p03u	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:24:42.507
cmx2vv87j000d07jwq9m04ggg	cmx2vpkom000c08ig9cq8p03u	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:24:44.623
cmx2vvbjo000e07jwmks93ant	cmx2vs69w002p08igm64btboq	cmx2m5ade000708leasc34ub6	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:24:48.948
cmx2vvh4e000f07jw5abqchmf	cmx2vtb7g001a08l2ffuryjlf	cmx2m3y69000508le0xhsox1d	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:24:56.174
cmx2vvm6v000j07jwnmszf8za	cmx2vtw59003q08igczt6wdz8	cmx2m5ade000708leasc34ub6	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:25:02.743
cmx2vw10r003b08jv0y6vi9hw	cmx2vtb7g001a08l2ffuryjlf	cmx2m3y69000508le0xhsox1d	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:25:21.963
cmx2vw75s006308igkskprjcn	cmx2vtz98001t08l2fwjokx1i	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:25:29.92
cmx2vw762003d08jvuuvv8pqi	cmx2vtz98001t08l2fwjokx1i	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:25:29.93
cmx2vwb8x006508igup55axrb	cmx2vs2u1001t08jvu97xdqdt	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:25:35.217
cmx2vwb9w006608igex61sxy3	cmx2vs2u1001t08jvu97xdqdt	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:25:35.252
cmx2vwehn003e08jvr3tkpu5y	cmx2vs2u1001t08jvu97xdqdt	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:25:39.419
cmx2vwfzo001i07jwk8f9l0c5	cmx2vs2u1001t08jvu97xdqdt	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:25:41.364
cmx2vwmih003l08jvpxe1jnjq	cmx2vudne002k08jv4phzh3rw	cmx2m5ade000708leasc34ub6	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:25:49.817
cmx2vwn2a003n08jvzz1l30vq	cmx2vwhvr001j07jwubvgdfnr	cmx2m3y69000508le0xhsox1d	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:25:50.53
cmx2vwsym002a07jwj4oqq2zx	cmx2vwhvr001j07jwubvgdfnr	cmx2m3y69000508le0xhsox1d	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:25:58.174
cmx2vx0ev002b07jw6k31i9wx	cmx2vtod0003k08ig40ire9cz	cmx2m3y69000508le0xhsox1d	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:26:07.831
cmx2vxhvk002z07jwxysfkdru	cmx2vsdpu001w08jvrs6wf8od	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:26:30.464
cmx2vxhx7003007jwfkagnewp	cmx2vpkom000c08ig9cq8p03u	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:26:30.523
cmx2vxm9r003207jwtg0v6zvl	cmx2vtz98001t08l2fwjokx1i	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:26:36.159
cmx2vxma8003307jwjvr7mnmu	cmx2vtz98001t08l2fwjokx1i	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:26:36.176
cmx2vxpjx003407jw2pjavz4s	cmx2vtw59003q08igczt6wdz8	cmx2m5ade000708leasc34ub6	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:26:40.413
cmx2vyko4006108jv5fygh9v4	cmx2vxko3003107jwkj4cpi5j	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:27:20.74
cmx2vyrro006608jvezedxmgj	cmx2vws9l002907jwshol1r4l	cmx2m3y69000508le0xhsox1d	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:27:29.94
cmx2vyrt8006708jvwu502wpg	cmx2vxko3003107jwkj4cpi5j	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:27:29.996
cmx2vyvq7003807jw1x2m938f	cmx2vws9l002907jwshol1r4l	cmx2m3y69000508le0xhsox1d	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:27:35.071
cmx2vzcnv003g07jwzafpuwhq	cmx2vws9l002907jwshol1r4l	cmx2m3y69000508le0xhsox1d	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:27:57.019
cmx2vzgz4006j08jvto7wkr0f	cmx2vws9l002907jwshol1r4l	cmx2m3y69000508le0xhsox1d	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:28:02.608
cmx2w0b8k007608jv98m6906t	cmx2vt11b003608iglc6l1zck	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:28:41.828
cmx2w0cr6007708jv20squdmu	cmx2vxxdh005g08jvooaieuzb	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:28:43.794
cmx2w0dmd007808jv642wnzy6	cmx2vxxdh005g08jvooaieuzb	cmx2tetba000008jnh2kohb37	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:28:44.917
cmx2w13bv004j07jwrlzrwqn5	cmx2vz70c006d08jvy1nm2qax	cmx2m3y69000508le0xhsox1d	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:29:18.235
cmx2w16n7009m08jvnkby3toc	cmx2w0gb3007c08jv2yxhz3ey	cmx2m3y69000508le0xhsox1d	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:29:22.531
cmx2w1g0m005u07jwclpfcevj	cmx2w0ek4007a08jvle1m08kq	cmx2m3y69000508le0xhsox1d	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:29:34.678
cmx2w1kb200ao08jvgyjoyl49	cmx2vyelm005y08jv5p7kxj26	cmx2m3y69000508le0xhsox1d	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:29:40.238
cmx2w2i4j007w07jwo991xhw0	cmx2vvpiv005q08igm6ezld10	cmx2m3y69000508le0xhsox1d	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:30:24.067
cmx2w2lcr007x07jwm1jma7lr	cmx2vydt7005x08jvkgfc0qjc	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:30:28.251
cmx2w46jl00ba08jvfmasp68g	cmx2w28f5007v07jwkkpo7tz9	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:31:42.369
cmx2w7k4t006908igg9cvhhi5	cmx2w750k00bb08jvnqxkn1xu	cmx2tetba000008jnh2kohb37	PINDAH_TAB	PERINGATAN	\N	2026-11-30 06:34:19.949
cmx2whb9b006a08igh2i9a9bz	cmx2w0ek4007a08jvle1m08kq	cmx2m3y69000508le0xhsox1d	KEMBALI_KE_TAB	PELANGGARAN	\N	2026-11-30 06:41:55.007
\.


--
-- PostgreSQL database dump complete
--

\unrestrict G2i54ndZxJ1gGYJDfWX81OjwvHcXmfnQKQJpJvpAZb6zghqmhsIrE4rfhAZldCa

