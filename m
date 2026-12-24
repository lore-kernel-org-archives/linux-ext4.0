Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798074234;
	b=QzOFEIAFPKM3WKbLKZ5RrV4/N4YfSS5Ih6Spej+3l7dVdPOtxDOtCQ2US/Lxwc0qbCoI
	 FmtbS27VAy0YwyqlgnDcESiXJU9KI++oHD9V6kitnQGnSPf6ddJKsY7a+0UCPNKOj7ksf
	 2GtsD4lPb4JwyEyhHFfXipiNIXV1bCLMsaH/TUJgiIbOtIjV773A58WCQa4tdv+UkwfC8
	 qaj/o1eTWC7srBU65ISaeDoogSqP6kfV5WF8hFkOGCa1Vh9ZWAWLd+ayWgunucaD1eEqg
	 9OURxZGxaObjp5vI12qKTOABsH+YnqzZBAAEHyB706/e/ifc/WFHlPE7Ohm/la2hGVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074234;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=byrChVSNS9fEZcMjHiky13DAaY9Q9Wh7ppE+bk7I02s=;
	b=W/31XRZw12UKhmn2viqLgppFFACgZ/noi1gEUQtAI5x7eE+xZ2uw5o0BGXaDffkWzyDv
	 CA9keQfxo+AT1SYJ4QwI/ZiLXMsAT9E+ex63fOk5HL9l3Pm3VKkgrsxsnFMK7FPlAiMLP
	 nfBANXf73BJgaAcew1oEnBFcWP297XPZ62EkyZgrwneDyBnLjIF7iB49C6ImDEe7LdkYn
	 u8qzvVtSSxTc9mDdA8vBoZNpE8v0fVT8XcRa1HIJI30Adf911x6+Y2N2OxBNtjZvTmvX8
	 YwoTWJGhVZL1NU4d/p03UMUWVLXNL98aRJPPYFKhYRQ59U2LzOfUgJyJGbGb6EashKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUkKbEpG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7B8606A336;
	Thu, 24 Dec 2026 01:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUkKbEpG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798074234;
	b=H7waq2TEopaUqdgUimFvNazVz8BPtYnt498pu0KweEAbWBY8MnuPzmwL0KKyfIJi1r8Q
	 VScxULJcpSLgbwE1TvetHhkB1owQEZLk6FSLuWckZjB/4NmjG/NR8XW3BNQ86jvzoEdq+
	 TmpzEEUnv8zc6RDDDKrsXXI4rwn0Wkv9m782s06nFileLni5UpVkvdLZIB8PPvOWvle0z
	 o3XwszO4AK1+Ye4WG0+y9unqaFk6vlfB170ebi1e4USw2ZMPTNCZCjQThcUZ3abqPl3tI
	 RU/s0u+geIhTyjCBsHgP0ukw07OcqhNKepb0Y/6iC5a9qpyZgSBHRyUZ3/OPVCyeL/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798074234;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=byrChVSNS9fEZcMjHiky13DAaY9Q9Wh7ppE+bk7I02s=;
	b=fODYl8hm2Azid6TKWXLZILHlNVW0THhLg7H7uDxAwY4WLl8e5sK3LAQlTrRdS6QgabpC
	 PsyalVXWIzDvCq15cJe9y8TWJIMZlmo2F2vxGIXFIbMNry5dr54yL2xWWqU6fr9Kk4f+W
	 iJ44q6IuJ/umRGtnO/ImYqxLp5BjgPSWfSdkv8QotNyiFu2e4n9z66EztxgrvQ62gmOFD
	 BRsXH62Ivtj3XKq8qKVaLtcULnbtN2WC3tv0I0yexFKJAECKJnusiyGhCBP34C5olKlXw
	 0AkGPP44UPv2wxMziTUIoAJgF8J2hzdCeObw2b4hht9J10IdvIRN51EIu0wD9MwDr2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F200F1F000DA;
	Thu, 24 Dec 2026 01:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074234;
	bh=byrChVSNS9fEZcMjHiky13DAaY9Q9Wh7ppE+bk7I02s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mUkKbEpGmbwjcX2Uaivwl6P0/OgXIyc5ZUEU6DnHbIiAIA/iesMD9s1oK5uCZEfrj
	 m20rdilP1XRYBEPOcsKEaAll9NgYQt452PJwA0JF3s0sHvXQFIukdOs6NsgZEt/upC
	 bJjhY/yzmIwtXql/VkKBjNFquoiICMWPrQWZugb+BUgOoU0SbjcfsqXXlrJPfnBtMh
	 bU90hBBTHr7T0m08jvqDzGJ1bkpr/e4+S5wU45PJHjdEWAwGb2hsWEI0SDxF3CLd9I
	 inZXLBsxxzADTZo/UGsqnBp3lbV91VcX7/Yf3s92uPaH4kKIYAb6vEZr2lob4YaFR0
	 KXKGHJ7J9PrtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 830765723B;
	Thu, 24 Dec 2026 01:03:53 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 10:03:52 +0900
Subject: [PATCH 1/7] ext4: respect cluster and group boundaries when
 freeing in replay
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-ext4-fc-replay-blocks-v1-1-d7d9c0b6c54f@samsung.com>
References: <20261224-ext4-fc-replay-blocks-v1-0-d7d9c0b6c54f@samsung.com>
In-Reply-To: <20261224-ext4-fc-replay-blocks-v1-0-d7d9c0b6c54f@samsung.com>
To: Theodore Ts'o <tytso@mit.edu>, linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, 
 Harshad Shirwadkar <harshadshirwadkar@gmail.com>, 
 Daejun Park <pdaejun@gmail.com>, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798074231; l=6126;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=KvQA1Kf/y394JptP4Y817ua7EH/JvtzyAoiGj3hUUlc=;
 b=mUgkOSIcsYtyKhInM8hgteX4pS7iaI1UQD6iLwvji4bnunMo76nbOtVUbpGIV+IeZ9NZ8skD/
 hqTircYYmLNAHPYl4+quzS8lFS4rvKyjVJ5y9AWX+a6WXNSQTiDggcE
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

During fast commit replay, ext4_free_blocks() returns early through
ext4_free_blocks_simple(). That function ignores the flags that keep a
partial cluster, so with bigalloc it can free a cluster that the file
still uses. It also handles the range as one block group. If an extent
continues in the next group, it clears bits past the end of the bitmap
buffer.

Return after the cluster handling instead, and use ext4_mb_mark_bb(),
which splits the range at group boundaries. This also drops the buffer
head reference that the early return leaked.

The test of ext4_free_blocks_simple() now calls ext4_free_blocks().

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/ext4/mballoc-test.c | 18 ++++++++++--------
 fs/ext4/mballoc.c      | 31 +++++--------------------------
 fs/ext4/mballoc.h      |  2 --
 3 files changed, 15 insertions(+), 36 deletions(-)

diff --git a/fs/ext4/mballoc-test.c b/fs/ext4/mballoc-test.c
index bd5dabf74b..ecdbc692d8 100644
--- a/fs/ext4/mballoc-test.c
+++ b/fs/ext4/mballoc-test.c
@@ -575,7 +575,7 @@ mbt_generate_test_ranges(struct super_block *sb, struct test_range *ranges,
 }
 
 static void
-validate_free_blocks_simple(struct kunit *test, struct super_block *sb,
+validate_free_blocks_replay(struct kunit *test, struct super_block *sb,
 			    ext4_group_t goal_group, ext4_grpblk_t start,
 			    ext4_grpblk_t len)
 {
@@ -602,7 +602,7 @@ validate_free_blocks_simple(struct kunit *test, struct super_block *sb,
 }
 
 static void
-test_free_blocks_simple_range(struct kunit *test, ext4_group_t goal_group,
+test_free_blocks_replay_range(struct kunit *test, ext4_group_t goal_group,
 			      ext4_grpblk_t start, ext4_grpblk_t len)
 {
 	struct super_block *sb = (struct super_block *)test->priv;
@@ -617,12 +617,14 @@ test_free_blocks_simple_range(struct kunit *test, ext4_group_t goal_group,
 
 	block = ext4_group_first_block_no(sb, goal_group) +
 		EXT4_C2B(sbi, start);
-	ext4_free_blocks_simple_test(inode, block, len);
-	validate_free_blocks_simple(test, sb, goal_group, start, len);
+	sbi->s_mount_state |= EXT4_FC_REPLAY;
+	ext4_free_blocks(NULL, inode, NULL, block, EXT4_C2B(sbi, len), 0);
+	sbi->s_mount_state &= ~EXT4_FC_REPLAY;
+	validate_free_blocks_replay(test, sb, goal_group, start, len);
 	mbt_ctx_mark_used(sb, goal_group, 0, EXT4_CLUSTERS_PER_GROUP(sb));
 }
 
-static void test_free_blocks_simple(struct kunit *test)
+static void test_free_blocks_replay(struct kunit *test)
 {
 	struct super_block *sb = (struct super_block *)test->priv;
 	ext4_grpblk_t max = EXT4_CLUSTERS_PER_GROUP(sb);
@@ -634,8 +636,8 @@ static void test_free_blocks_simple(struct kunit *test)
 
 	mbt_generate_test_ranges(sb, ranges, TEST_RANGE_COUNT);
 	for (i = 0; i < TEST_RANGE_COUNT; i++)
-		test_free_blocks_simple_range(test, TEST_GOAL_GROUP,
-			ranges[i].start, ranges[i].len);
+		test_free_blocks_replay_range(test, TEST_GOAL_GROUP,
+					      ranges[i].start, ranges[i].len);
 }
 
 static void
@@ -2871,7 +2873,7 @@ KUNIT_ARRAY_PARAM(mbt_layouts, mbt_test_layouts, mbt_show_layout);
 
 static struct kunit_case mbt_test_cases[] = {
 	KUNIT_CASE_PARAM(test_new_blocks_simple, mbt_layouts_gen_params),
-	KUNIT_CASE_PARAM(test_free_blocks_simple, mbt_layouts_gen_params),
+	KUNIT_CASE_PARAM(test_free_blocks_replay, mbt_layouts_gen_params),
 	KUNIT_CASE_PARAM(test_mb_generate_buddy, mbt_layouts_gen_params),
 	KUNIT_CASE_PARAM(test_mb_mark_used, mbt_layouts_gen_params),
 	KUNIT_CASE_PARAM(test_mb_free_blocks, mbt_layouts_gen_params),
diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
index 81a4f45906..322b4d42f1 100644
--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -6512,20 +6512,6 @@ ext4_mb_free_metadata(handle_t *handle, struct ext4_buddy *e4b,
 	spin_unlock(&sbi->s_md_lock);
 }
 
-static void ext4_free_blocks_simple(struct inode *inode, ext4_fsblk_t block,
-					unsigned long count)
-{
-	struct super_block *sb = inode->i_sb;
-	ext4_group_t group;
-	ext4_grpblk_t blkoff;
-
-	ext4_get_group_no_and_offset(sb, block, &group, &blkoff);
-	ext4_mb_mark_context(NULL, sb, false, group, blkoff, count,
-			     EXT4_MB_BITMAP_MARKED_CHECK |
-			     EXT4_MB_SYNC_UPDATE,
-			     NULL);
-}
-
 /**
  * ext4_mb_clear_bb() -- helper function for freeing blocks.
  *			Used by ext4_free_blocks()
@@ -6716,11 +6702,6 @@ void ext4_free_blocks(handle_t *handle, struct inode *inode,
 			block = bh->b_blocknr;
 	}
 
-	if (sbi->s_mount_state & EXT4_FC_REPLAY) {
-		ext4_free_blocks_simple(inode, block, EXT4_NUM_B2C(sbi, count));
-		return;
-	}
-
 	might_sleep();
 
 	if (!(flags & EXT4_FREE_BLOCKS_VALIDATED) &&
@@ -6777,6 +6758,11 @@ void ext4_free_blocks(handle_t *handle, struct inode *inode,
 		flags &= ~EXT4_FREE_BLOCKS_VALIDATED;
 	}
 
+	if (sbi->s_mount_state & EXT4_FC_REPLAY) {
+		ext4_mb_mark_bb(sb, block, count, false);
+		return;
+	}
+
 	if (!bh && (flags & EXT4_FREE_BLOCKS_FORGET)) {
 		int i;
 		int is_metadata = flags & EXT4_FREE_BLOCKS_METADATA;
@@ -7276,13 +7262,6 @@ void mb_free_blocks_test(struct inode *inode, struct ext4_buddy *e4b,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(mb_free_blocks_test);
 
-void ext4_free_blocks_simple_test(struct inode *inode, ext4_fsblk_t block,
-				  unsigned long count)
-{
-	return ext4_free_blocks_simple(inode, block, count);
-}
-EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_free_blocks_simple_test);
-
 void mb_set_bit_test(int bit, void *addr)
 {
 	mb_set_bit(bit, addr);
diff --git a/fs/ext4/mballoc.h b/fs/ext4/mballoc.h
index f332a23d66..345fbd045c 100644
--- a/fs/ext4/mballoc.h
+++ b/fs/ext4/mballoc.h
@@ -337,7 +337,5 @@ extern int ext4_mb_load_buddy_test(struct super_block *sb,
 extern void ext4_mb_unload_buddy_test(struct ext4_buddy *e4b);
 extern void mb_free_blocks_test(struct inode *inode,
 		struct ext4_buddy *e4b, int first, int count);
-extern void ext4_free_blocks_simple_test(struct inode *inode,
-		ext4_fsblk_t block, unsigned long count);
 #endif
 #endif

-- 
2.43.0


