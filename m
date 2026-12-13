Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139581;
	b=3k67U7rZu4a+QNPDdyakW0D8PY5ZYZgQhMPBUZCwQOwPGzdyZ2KMDmWlWUskkrlyfgVy
	 IfJPPTZiCAOAe1uHFgSEszxDYmvr0XS0DTbEtJjR89MqeOZOl603e8/umYmqVNVTWklb5
	 ZFUyLCV55Qe/Ajg6FmhLjbs+X2TDGB77QvkY2kNCAn3RTDk1uK6AQHKd3QUyeDZUXpsCr
	 1wwQD0axGVNs8CDbR2tZH4sEjRJUKwyeFromrx9DVB6bA3P13+8qdJ/gW4StP3S6dIY7m
	 lmm2eahrtRRCgwqV1Tel6K8n5OMkdpZbDvNkywri0JMPyUw5TUwICQUm7dI4nGspyzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bvxDk1bsCkyyPpHDY/ZXV8D0O+xbTt7gEdhMYpc7jO8=;
	b=DRWoPluU/WbjGPGXhPR1L9WA/ozX7AuwSJop5qq4U7YINhOtoyxq4Jwte3r0aPVvH/bm
	 fv5siGbjuLesxmDsAZrI0f0S2P5MwKIuFeMJyjV3NB/6+KgWbMvoPz/Qqh4b9HtwVx/f2
	 tBJKRXGAWFpjtGIr8AX/1G2D1jt7cIigZ7ytc1llpCTjfgLWQWWE0Mn04EkvYONzBl11X
	 JSuXHYFy5HGukv6r6hXBXaq3sJhPcN75HdOSh83xtL1pTJwlbRh+vlkbTV01PbyOVE3Ox
	 WlKlP3+a8a7DHGIDFK4TXJUQPRPjTswHJr368Gouy56MLT014n+J82qaDLbS9IMUccg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b="FEZvW/Cs";
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61BE606A685
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C61BE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=FEZvW/Cs
Received: from trampoline.thunk.org (pool-173-48-102-67.bstnma.fios.verizon.net [173.48.102.67])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BD5Q5hB032345
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 00:26:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797139567; bh=bvxDk1bsCkyyPpHDY/ZXV8D0O+xbTt7gEdhMYpc7jO8=;
	h=From:Subject:Date:Message-ID:MIME-Version;
	b=FEZvW/CswBqblSC1IdLzXNDflT38lW3IJ/91NhEokAp7IGsin7uBlO7qHmYvjGhdd
	 aTDS+S/b6i7DtFRPb+J7ScLFuIM7ggONPW1LiM6Lr6W0EiPxpJvm6EhpndRzU3BMcZ
	 A9DhmJwVwOQ2fOz29O3Cn7Hw6imFc93sBuDRFlWZC9zfBHesCL3ch92XsK7s75FSPG
	 Tq75KXoIMM3IpUKzuvHMnUSFAOtj7STt/TtkAKLdVlBAB9wKtc+Y4vCmep3pClJNp7
	 /VOM5sJtizLbcKDhc5rZc/TAbfdQB9stl/HRIDiIb8cxvRe2q7XjiMjjaUWcDr+ZmA
	 /q4ZbrFISpEEA==
Received: by trampoline.thunk.org (Postfix, from userid 15806)
	id 73F8B2E0133; Sun, 13 Dec 2026 00:26:05 -0500 (EST)
From: "Theodore Ts'o" <tytso@mit.edu>
To: Ext4 Developers List <linux-ext4@vger.kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>, stable@kernel.org
Subject: [PATCH 03/15] ext4: finalize fast commit replay immediately after last tag
Date: Sun, 13 Dec 2026 00:25:49 -0500
Message-ID: <20261213052604.3026989-4-tytso@mit.edu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213052604.3026989-1-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Move the check whether there are more fast commit tags to the end of
the tag dispatch loop. instead of checking at the top of the loop.
This is cleaner since it assures that the bitmaps and counters don't
get skipped when the fast commit journal is completely full, and it
avoids an extra block read on a normal replay.

Cc: stable@kernel.org
Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
---
 fs/ext4/fast_commit-test.c | 40 +++++++++++++++++++++++++-------------
 fs/ext4/fast_commit.c      |  9 ++++-----
 2 files changed, 31 insertions(+), 18 deletions(-)

diff --git a/fs/ext4/fast_commit-test.c b/fs/ext4/fast_commit-test.c
index 07cb9c043cd2..5755a8ce5190 100644
--- a/fs/ext4/fast_commit-test.c
+++ b/fs/ext4/fast_commit-test.c
@@ -2332,19 +2332,19 @@ static void test_fc_replay_inode_and_dentries(struct kunit *test)
 			-EIO);
 	ctx->fail_sync_dirty_buffer = false;
 
-	/* Successful full replay of block 0 */
+	/* Successful full replay of block 0 finalizes bitmaps and stops */
 	sbi->s_fc_replay_state.fc_replay_num_tags = 8;
 	KUNIT_EXPECT_EQ(test,
 			ext4_fc_replay_test(&ctx->journal, &ctx->fc_bhs[0],
 					    PASS_REPLAY, 0, 10),
-			JBD2_FC_REPLAY_CONTINUE);
+			JBD2_FC_REPLAY_STOP);
 	KUNIT_EXPECT_EQ(test, sbi->s_fc_replay_state.fc_replay_num_tags, 0);
 
-	/* Calling PASS_REPLAY once fc_replay_num_tags == 0 runs bitmaps & stops */
+	/* Calling PASS_REPLAY when fc_replay_num_tags is already 0 stops cleanly */
 	KUNIT_EXPECT_EQ(test,
 			ext4_fc_replay_test(&ctx->journal, &ctx->fc_bhs[0],
 					    PASS_REPLAY, 1, 10),
-			0);
+			JBD2_FC_REPLAY_STOP);
 
 	/* Verify replayed state: file1 generation restored, file1 unlinked, file1_ln & subdir present */
 	KUNIT_EXPECT_EQ(test, file1->i_generation, 0x4242U);
@@ -2424,7 +2424,7 @@ static void test_fc_replay_inode_and_dentries(struct kunit *test)
 		KUNIT_EXPECT_EQ(test,
 				ext4_fc_replay_test(&ctx->journal, &ctx->fc_bhs[0],
 						    PASS_REPLAY, 0, 10),
-				JBD2_FC_REPLAY_CONTINUE);
+				JBD2_FC_REPLAY_STOP);
 		KUNIT_EXPECT_EQ(test,
 				memcmp(raw_f2->i_block, "inline-test-payload", 20),
 				0);
@@ -2440,7 +2440,7 @@ static void test_fc_replay_inode_and_dentries(struct kunit *test)
 		KUNIT_EXPECT_EQ(test,
 				ext4_fc_replay_test(&ctx->journal, &ctx->fc_bhs[0],
 						    PASS_REPLAY, 0, 10),
-				JBD2_FC_REPLAY_CONTINUE);
+				JBD2_FC_REPLAY_STOP);
 
 		/* Verify "file1" still points to file2 after UNLINK(file1, ino=file1) */
 		bh = ext4_find_entry_test(dir, &q_f1, &de, NULL);
@@ -2567,14 +2567,11 @@ static void test_fc_replay_ranges_and_end_to_end(struct kunit *test)
 	KUNIT_EXPECT_TRUE(test, ext4_fc_replay_check_excluded(sb, 300));
 	KUNIT_EXPECT_TRUE(test, ext4_fc_replay_check_excluded(sb, 312));
 
-	KUNIT_ASSERT_EQ(test,
+	KUNIT_EXPECT_EQ(test,
 			ext4_fc_replay_test(&ctx->journal, &ctx->fc_bhs[0],
 					    PASS_REPLAY, 0, 10),
-			JBD2_FC_REPLAY_CONTINUE);
-	KUNIT_ASSERT_EQ(test,
-			ext4_fc_replay_test(&ctx->journal, &ctx->fc_bhs[0],
-					    PASS_REPLAY, 1, 10),
-			0);
+			JBD2_FC_REPLAY_STOP);
+	KUNIT_EXPECT_EQ(test, sbi->s_fc_replay_state.fc_replay_num_tags, 0);
 
 	/* 1) Verify directory entry "e2e_file" was created in dir */
 	bh = ext4_find_entry_test(dir, &q_f1, &de, NULL);
@@ -2601,8 +2598,25 @@ static void test_fc_replay_ranges_and_end_to_end(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, map.m_pblk, 310ULL);
 	KUNIT_EXPECT_TRUE(test, (map.m_flags & EXT4_MAP_UNWRITTEN) != 0);
 
-	/* 5) Verify ext4_mb_mark_bb was invoked to free old blocks & mark new ones */
+	/* 5) Verify ext4_mb_mark_bb marked final blocks immediately without an extra block */
 	KUNIT_EXPECT_GT(test, ctx->nr_bb_marks, 0U);
+	{
+		unsigned int i;
+		bool marked_300 = false, marked_310 = false;
+
+		for (i = 0; i < ctx->nr_bb_marks && i < TEST_MAX_BB_MARKS; i++) {
+			if (ctx->bb_marks[i].block == 300 &&
+			    ctx->bb_marks[i].len == 4 &&
+			    ctx->bb_marks[i].state)
+				marked_300 = true;
+			if (ctx->bb_marks[i].block == 310 &&
+			    ctx->bb_marks[i].len == 4 &&
+			    ctx->bb_marks[i].state)
+				marked_310 = true;
+		}
+		KUNIT_EXPECT_TRUE(test, marked_300);
+		KUNIT_EXPECT_TRUE(test, marked_310);
+	}
 
 	/*
 	 * 6) Error handling in ADD_RANGE and DEL_RANGE replay:
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 9beb423b208f..261f958a53f4 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2649,11 +2649,6 @@ static int ext4_fc_replay(journal_t *journal, struct buffer_head *bh,
 		ext4_fc_get_tl(&tl, cur);
 		val = cur + EXT4_FC_TAG_BASE_LEN;
 
-		if (state->fc_replay_num_tags == 0) {
-			ret = ext4_fc_set_bitmaps_and_counters(sb);
-			break;
-		}
-
 		ext4_debug("Replay phase, tag:%s\n", tag2str(tl.fc_tag));
 		state->fc_replay_num_tags--;
 		switch (tl.fc_tag) {
@@ -2694,6 +2689,10 @@ static int ext4_fc_replay(journal_t *journal, struct buffer_head *bh,
 		}
 		if (ret < 0)
 			break;
+		if (state->fc_replay_num_tags == 0) {
+			ret = ext4_fc_set_bitmaps_and_counters(sb);
+			break;
+		}
 		ret = JBD2_FC_REPLAY_CONTINUE;
 	}
 	return ret;
-- 
2.53.0

