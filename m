Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798113533;
	b=hWnk3DmUcwF0nkXntkFH8oLkIS3YgihXLWqsPKmQucZQ4XxezxdkVZd42idiHbypzO2B
	 vEbVZ04QBHFhLSljuE1n7i9igVy+QBYnnNlDUw2SnytnTtcuSHVGfTwT+Kcln4pAzp9p6
	 D6jVgLN1h4I+kO9T3tr9vb2EXjKXDOFD8bWW5sblOKxkTFy2VW2R6JCPdL/l6AvtuzQ+4
	 anZKCNLk/5F4rneEDjyFBwG8kcKwxPRZX7/eCc0aK/QKPRMcvk+MLW5qKCq9Pj0znZ9Px
	 +VhIMw/PNMDhxLWyHxT1DnQnE2TN68L5Xsyn5WHZNeTcXBai1hXEm8IDZhg6wG/j2Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113533;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t6Kd7HaJEuT2u73yp1RyISu43x61J0rvzmwuPPb30u0=;
	b=m4LQ5fqByiQpObbTKno+hgJraBtBv/Mh4s/KT+Sh761C7m/EscZndFxnShK83YMmshYX
	 4hVkdaADuWHy2iHZl7YKj6xvqbunQAJtYTA5OHuwMiIUJZyTpX/iOG+UBlRCFEF0RD5rA
	 1qyPfgAl/XsiE+MS/bHZZG1FxEXYzPZduIcWsKrB4dX77CWLeCQQ35r222238V8t0BEZ5
	 E2Kl//ADBicGVVilTBcKo+YTqHAu6cPfHex5T3CVsyJZ0hwrXhMfO8H5LC1uN9WNFvBIt
	 Ktywl1M0t2prLtS/kjdotjBqqFjBqk/BqE/NrIxI0o1XdmmlyqKorx2a0/ukwzQwSKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=En+sowMI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DDE606A337;
	Thu, 24 Dec 2026 11:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=En+sowMI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798113533;
	b=bfzLVzZEJl9Wea8idGKesWa/nvVesYqfvafJxJB2GYxqvEwUW+wVE7yafGOcPt8alvl5
	 ohsxTg8stFaZ6R7GVTPQmwMuq7NUzvccMU+8gIsTmSZZhV8UrGwsb5Xfs7qAuwr0Epw3P
	 iAVyGKstcN53oB8+jqC+kS/SdWT6Onh8g3wnL2ZrilljVC6KZxjOJEvBm1fD1RzAT3QjV
	 YK3/FNELQ6p/XWxaNX7k3aJxbS0TkKi33FByD01o+FzzSB7nWrUNddGP5xWtWVh/ci+Ax
	 9ehvBVOnDPIlVnY0ZEHa01OyvyriOgG4sCoBoZ+Fyr5ogSrZ2V5KECsHIoKU+0t/DQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798113533;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t6Kd7HaJEuT2u73yp1RyISu43x61J0rvzmwuPPb30u0=;
	b=dlTMYsYrWes1HTFj+nLGSPV/ykoWF8JZ3h4UQRYmja2d0CjbH/FjGdeX3pkK9+QH0tHz
	 dz1uXX8bt6JqH7CT8cacZvli/vIIRRZIf36GG5fbqGwhC3FN3Ud/v1gdZSgpq5xhwKZkz
	 Yu4y/PqudKdNo1KF7LWBlToD4gSE0g45sw/3zJqbz0J+MAM1sSV2jUFJ8GNEdE9cRPrV+
	 s8Cz6Z1xvTTvAkRCbXzcL5v8wDATjocGglMPgskvK4sLmAK+MnPzLNh6mHeLT5zu2Lcm8
	 14z3l431RVzA8RbSpZaV3RogYu/3JZv+78HMXd7OY5BG0EnM9cTwOpMi8hXYnxhrp/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9D1161F000DB;
	Thu, 24 Dec 2026 11:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798113533;
	bh=t6Kd7HaJEuT2u73yp1RyISu43x61J0rvzmwuPPb30u0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=En+sowMI2+XgnoHaIz11IqqcRLRSd7YZwt8qoiVNGeSkuzU+2bhmlzpDoyTfyDVOz
	 R68B/Li/8PCErQUSz2vNqOvCMaQBu/jIRt00vlo4qssSBEDcUoSaeOkHoAjhTet8uC
	 vl/9FHsbo1kz0YDGfs5U+hrGaByUPcQ4X+J+kFC6Lxe/WCeuQodulN3cCUF6MakIrD
	 tQPptHYJ1rtWMWjK1wBXqzivTDmzy/ElEMACL8IFkvOyUzWagbbVNss1m6uVEjIjte
	 HrTCzdmn6QsCmkDMmy5wHOcqeyALbFZuUQizbvFO1gl00fIbywetFyBtVTiq2tkxxg
	 V827DKrsznD/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2760857517;
	Thu, 24 Dec 2026 11:58:52 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 20:58:51 +0900
Subject: [PATCH 3/3] ext4: test the buddy cache of a group with a faulty
 bitmap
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
Message-Id: <20261224-mb-faulty-bitmap-v1-3-ef15dd836a4d@samsung.com>
References: <20261224-mb-faulty-bitmap-v1-0-ef15dd836a4d@samsung.com>
In-Reply-To: <20261224-mb-faulty-bitmap-v1-0-ef15dd836a4d@samsung.com>
To: Theodore Ts'o <tytso@mit.edu>, 
 Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Lukas Czerner <lukas@czerner.cz>, 
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, pdaejun@gmail.com, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798113528; l=7498;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=wHFeU+3THuFbzFxexgJdkFyXldZwpFXI9FAW9FMt5+8=;
 b=2vraWl7SyJFtzyBM6FmMn2tHF4kiLcpSl8+jQyAEKsKjvzJMHtd/iuMM9TSVY1VQzEFVTf1nq
 7xnjAPOIoWdAZovCxQUJBQspAD1wYyoUPB0HIGkpWDUf1b1+Medv0Fe
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Test a group whose block bitmap fails while it is read, and one whose
faulty bitmap is already in the buffer cache.

No query may find a free block in the group, and the third query must
succeed. If the group was never initialized, its first load must fail.
Loading it again must not change a valid group in the same folio.

With a cached faulty bitmap next to a valid group, an allocation must
still find the space in a preallocation.

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
On s390x, test_mb_faulty_bitmap_enospc fails like older ext4 tests,
because ext4_mark_group_bitmap_corrupted() does not set the bit that
EXT4_MB_GRP_BBITMAP_CORRUPT() tests on big-endian. With
test_and_set_bit() there, all ext4 KUnit suites pass.
---
 fs/ext4/mballoc-test.c | 161 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 161 insertions(+)

diff --git a/fs/ext4/mballoc-test.c b/fs/ext4/mballoc-test.c
index bd5dabf74b..f9e90c34bc 100644
--- a/fs/ext4/mballoc-test.c
+++ b/fs/ext4/mballoc-test.c
@@ -2834,6 +2834,164 @@ static void test_ext4_mballoc_query_range(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, q.free_calls, 1);
 }
 
+static struct buffer_head *
+ext4_read_block_bitmap_nowait_fail_stub(struct super_block *sb,
+					ext4_group_t block_group,
+					bool ignore_locked)
+{
+	if (block_group != TEST_GOAL_GROUP)
+		return ext4_read_block_bitmap_nowait_stub(sb, block_group,
+							  ignore_locked);
+
+	/* The prefetch has read the bitmap, but does not verify it */
+	if (ignore_locked)
+		return NULL;
+
+	ext4_mark_group_bitmap_corrupted(sb, block_group,
+					 EXT4_GROUP_INFO_BBITMAP_CORRUPT);
+	return ERR_PTR(-EFSCORRUPTED);
+}
+
+static int ext4_wait_block_bitmap_fail_stub(struct super_block *sb,
+					    ext4_group_t block_group,
+					    struct buffer_head *bh)
+{
+	if (block_group != TEST_GOAL_GROUP)
+		return ext4_wait_block_bitmap_stub(sb, block_group, bh);
+
+	clear_buffer_verified(bh);
+	ext4_mark_group_bitmap_corrupted(sb, block_group,
+					 EXT4_GROUP_INFO_BBITMAP_CORRUPT);
+	return -EIO;
+}
+
+/* Make the buddy cache of a group look like new folios with stale data */
+static void mbt_make_buddy_stale(struct kunit *test, struct super_block *sb,
+				 ext4_group_t group)
+{
+	struct ext4_buddy e4b;
+
+	KUNIT_ASSERT_EQ(test, ext4_mb_load_buddy_test(sb, group, &e4b), 0);
+	memset(e4b.bd_bitmap, 0, sb->s_blocksize);
+	folio_clear_uptodate(e4b.bd_bitmap_folio);
+	folio_clear_uptodate(e4b.bd_buddy_folio);
+	ext4_mb_unload_buddy_test(&e4b);
+}
+
+/* The bitmap of TEST_GOAL_GROUP is faulty, all others can be read */
+static void mbt_check_faulty_group(struct kunit *test, struct super_block *sb)
+{
+	struct mbt_query_ctx q = {};
+	struct ext4_buddy e4b;
+	int i, ret;
+
+	/* Group 0 can share the folio */
+	ret = ext4_mb_load_buddy_test(sb, 0, &e4b);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ext4_mb_unload_buddy_test(&e4b);
+
+	/*
+	 * A load that fails can still mark the bitmap folio or the buddy folio
+	 * uptodate, so the third load has to succeed.
+	 */
+	for (i = 0; i < 3; i++)
+		ret = ext4_mballoc_query_range(sb, TEST_GOAL_GROUP, 0,
+					       EXT4_CLUSTERS_PER_GROUP(sb) - 1,
+					       NULL, mbt_query_free_cb, &q);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+
+	/* Now the group was never initialized, and it is loaded first */
+	mbt_make_buddy_stale(test, sb, TEST_GOAL_GROUP);
+	set_bit(EXT4_GROUP_INFO_NEED_INIT_BIT,
+		&ext4_get_group_info(sb, TEST_GOAL_GROUP)->bb_state);
+	ret = ext4_mb_load_buddy_test(sb, TEST_GOAL_GROUP, &e4b);
+	KUNIT_ASSERT_NE(test, ret, 0);
+
+	/* The next load must not touch group 0, which is in use now */
+	ret = ext4_mb_load_buddy_test(sb, 0, &e4b);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	__set_bit_le(1, e4b.bd_bitmap);
+	ext4_mballoc_query_range(sb, TEST_GOAL_GROUP, 0,
+				 EXT4_CLUSTERS_PER_GROUP(sb) - 1,
+				 NULL, mbt_query_free_cb, &q);
+	KUNIT_EXPECT_TRUE(test, mb_test_bit_test(1, e4b.bd_bitmap));
+	KUNIT_EXPECT_FALSE(test, mb_test_bit_test(2, e4b.bd_bitmap));
+	ext4_mb_unload_buddy_test(&e4b);
+
+	/* None of the queries may have found a free block */
+	KUNIT_EXPECT_EQ(test, q.free_calls, 0);
+}
+
+static void test_mb_faulty_bitmap_read(struct kunit *test)
+{
+	struct super_block *sb = (struct super_block *)test->priv;
+
+	if (sb->s_blocksize > PAGE_SIZE)
+		kunit_skip(test, "blocksize exceeds pagesize");
+
+	mbt_make_buddy_stale(test, sb, TEST_GOAL_GROUP);
+	kunit_activate_static_stub(test, ext4_wait_block_bitmap,
+				   ext4_wait_block_bitmap_fail_stub);
+	mbt_check_faulty_group(test, sb);
+}
+
+static void test_mb_faulty_bitmap_cached(struct kunit *test)
+{
+	struct super_block *sb = (struct super_block *)test->priv;
+
+	if (sb->s_blocksize > PAGE_SIZE)
+		kunit_skip(test, "blocksize exceeds pagesize");
+
+	mbt_make_buddy_stale(test, sb, TEST_GOAL_GROUP);
+	kunit_activate_static_stub(test, ext4_read_block_bitmap_nowait,
+				   ext4_read_block_bitmap_nowait_fail_stub);
+	mbt_check_faulty_group(test, sb);
+}
+
+static void test_mb_faulty_bitmap_enospc(struct kunit *test)
+{
+	struct super_block *sb = (struct super_block *)test->priv;
+	struct ext4_sb_info *sbi = EXT4_SB(sb);
+	struct ext4_allocation_request ar = {};
+	ext4_grpblk_t max = EXT4_CLUSTERS_PER_GROUP(sb);
+	ext4_fsblk_t blk;
+	int i, err = 0;
+
+	if (sb->s_blocksize * 2 >= PAGE_SIZE)
+		kunit_skip(test, "the faulty group is alone in its folio");
+
+	/* Only the faulty group and group 2 have free clusters */
+	for (i = 0; i < 4; i++) {
+		int nr = i == TEST_GOAL_GROUP ? 1000 : i == 2 ? 16 : 0;
+
+		mbt_ctx_mark_used(sb, i, nr, max - nr);
+		ext4_free_group_clusters_set(sb, &MBT_GRP_CTX(sb, i)->desc, nr);
+		ext4_get_group_info(sb, i)->bb_free = nr;
+	}
+	percpu_counter_set(&sbi->s_freeclusters_counter, 1016);
+	kunit_activate_static_stub(test, ext4_read_block_bitmap_nowait,
+				   ext4_read_block_bitmap_nowait_fail_stub);
+
+	/* One cluster is allocated, the others of group 2 are preallocated */
+	sbi->s_mb_group_prealloc = 16;
+	ar.inode = mbt_alloc_test_inode(test, sb, S_IFREG);
+	ar.len = 1;
+	ar.goal = ext4_group_first_block_no(sb, 2);
+	ar.flags = EXT4_MB_HINT_DATA | EXT4_MB_HINT_TRY_GOAL;
+	ext4_mb_new_blocks(NULL, &ar, &err);
+	KUNIT_ASSERT_EQ(test, err, 0);
+	KUNIT_ASSERT_EQ(test, ext4_get_group_info(sb, 2)->bb_free, 0);
+
+	/* This has to discard the preallocation and try again */
+	ar.inode = mbt_alloc_test_inode(test, sb, S_IFREG);
+	ar.len = 4;
+	ar.flags = 0;
+	blk = ext4_mb_new_blocks(NULL, &ar, &err);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	KUNIT_EXPECT_EQ(test, ar.len, 4);
+	KUNIT_EXPECT_EQ(test, ext4_get_group_number(sb, blk), 2);
+}
+
 static const struct mbt_ext4_block_layout mbt_test_layouts[] = {
 	{
 		.blocksize_bits = 10,
@@ -2901,6 +3059,9 @@ static struct kunit_case mbt_test_cases[] = {
 	KUNIT_CASE_PARAM(test_ext4_group_add_blocks, mbt_layouts_gen_params),
 	KUNIT_CASE_PARAM(test_ext4_trim_fs, mbt_layouts_gen_params),
 	KUNIT_CASE_PARAM(test_ext4_mballoc_query_range, mbt_layouts_gen_params),
+	KUNIT_CASE_PARAM(test_mb_faulty_bitmap_read, mbt_layouts_gen_params),
+	KUNIT_CASE_PARAM(test_mb_faulty_bitmap_cached, mbt_layouts_gen_params),
+	KUNIT_CASE_PARAM(test_mb_faulty_bitmap_enospc, mbt_layouts_gen_params),
 	KUNIT_CASE_PARAM_ATTR(test_mb_mark_used_cost, mbt_layouts_gen_params,
 			      { .speed = KUNIT_SPEED_SLOW }),
 	{}

-- 
2.43.0


