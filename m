Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139578;
	b=Uo6tT2LAmDnHIFKzPJekzJWLQCmKzyGnVTqc1TNhmvoSaDoAJPjVH2oLXu3007oaSGCZ
	 8NsPMnQLrHFvRqVfoIJCFT1UyAG/tRYSMH0ZylEdaQJR6aTu3PQI3W71SUxi8fCEtoqzC
	 kT913CpaNxI2i3Q9DK86CuK5ni2MyiRMqGrEk+6Y9zMr4C0fEW4APox6++aPxMGnogLv6
	 9haPOE9vl+AeaeVkOOepJoUEdl8MPc6OdA8ftECVBtn9E+yZhSIxA8wdrZKJ/tSyc63WA
	 ea83hMeY7+lrXV83rO2ZBLOc40b2C87FwdJRaFHH8dFyuD9BWiHI4jmJ3Bw2AL180WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C0LS9F22/lO7ab6E2rn6Tg9Z31vKcH3fkb5zFbB6O+I=;
	b=qzD7FJnyTTXEfa3TnZIyi9twRv6FD28nDgUNKenT0utqaSukR5ai5pSB48LUt9ojUAEJ
	 uivvvvbWkRVAF2VGqS/53ecA4ZWv/DBncmpzabUmY+viXMsRjR9Yo8i5Dcuy6KhGt+bLv
	 BwcNq8U5rnavTU4Cqy5oywhFF4Jt1lI/2WXxSZE6qkyn1vhzuQu95QDOA7QFlaWV3N6ED
	 1iVNA+nsTkPIWSNxhuvrlbt+kiy+nICV41x7N2fYaS1BKkAe9W62wwNvafJolrzz38tDx
	 fTozhsdvVpTnAByJK6liL5eLrnzWsTzuRJzj3Ng1ykINKeCtUkSfHD0ktcsyf4PIzkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=owAbYu0o;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDC6606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EDC6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=owAbYu0o
Received: from trampoline.thunk.org (pool-173-48-102-67.bstnma.fios.verizon.net [173.48.102.67])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BD5Q7VO032403
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 00:26:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797139568; bh=C0LS9F22/lO7ab6E2rn6Tg9Z31vKcH3fkb5zFbB6O+I=;
	h=From:Subject:Date:Message-ID:MIME-Version;
	b=owAbYu0oAGLeqogXmsA3vybAVn3WPS0ZJqBDvSZs4HfCF2Au4ymCnQcx7jqgeO9f3
	 i9f8jWegBmK8V3kX8yLTNluDnthTmZ+aM7WIwpbx7pJvZPCQEWN/SlbVNtZ/wyOJK7
	 YMirUggzIUzgSdH0mEGq7Qmzq+fGCdJGhz7vnrvyypCEyCUnh5lNirfE6vIs4AmZwc
	 5juOsztVZhtbi5jRZemQsEVdfhrbiqaZZ55bwdgraJq1X5MqzulVLV6+wIkHOLzctO
	 h9urPMG3LN0vX8ZM6EjdRqaIiIuHVeVlrorl1rASB4L5PhD1bn4Km0GzkpwgHQ57pu
	 JFd2mzjMmNNng==
Received: by trampoline.thunk.org (Postfix, from userid 15806)
	id 822FF2E0137; Sun, 13 Dec 2026 00:26:05 -0500 (EST)
From: "Theodore Ts'o" <tytso@mit.edu>
To: Ext4 Developers List <linux-ext4@vger.kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>
Subject: [PATCH 07/15] jbd2: add KUnit tests for fs/jbd2/journal.c core and jbd2.h helpers
Date: Sun, 13 Dec 2026 00:25:53 -0500
Message-ID: <20261213052604.3026989-8-tytso@mit.edu>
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

Expand fs/jbd2/journal-test.c to cover inline helpers in
include/linux/jbd2.h and the core superblock, geometry, limits, and
feature paths in fs/jbd2/journal.c.

Signed-off-by: Theodore Ts'o <tytso@mit.edu>
---
 fs/jbd2/journal-test.c | 1351 ++++++++++++++++++++++++++++++++++++++++
 fs/jbd2/journal.c      |    6 +
 2 files changed, 1357 insertions(+)

diff --git a/fs/jbd2/journal-test.c b/fs/jbd2/journal-test.c
index 326a87db86d1..e6f17608b1c2 100644
--- a/fs/jbd2/journal-test.c
+++ b/fs/jbd2/journal-test.c
@@ -662,6 +662,1317 @@ static void test_fc_enable_after_cycle_record_sb_err(struct kunit *test)
 	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
 }
 
+/* =========================================================================
+ * Phase 1: Inline header helpers, superblock validation, geometry, limits,
+ * and feature check/set/clear.
+ * =========================================================================
+ */
+
+struct tid_case {
+	const char *name;
+	tid_t a;
+	tid_t b;
+	int expect_gt;
+	int expect_geq;
+};
+
+static const struct tid_case tid_cases[] = {
+	{ "gt_normal", 5, 3, 1, 1 },
+	{ "lt_normal", 3, 5, 0, 0 },
+	{ "eq_nonzero", 7, 7, 0, 1 },
+	{ "eq_zero", 0, 0, 0, 1 },
+	{ "wrap_gt", 1, 0xfffffffeU, 1, 1 },
+	{ "wrap_lt", 0xfffffffeU, 1, 0, 0 },
+	{ "wrap_zero_gt_max", 0, 0xffffffffU, 1, 1 },
+	{ "wrap_max_lt_zero", 0xffffffffU, 0, 0, 0 },
+	{ "half_pos", 0x7fffffffU, 0, 1, 1 },
+	{ "half_neg", 0x80000000U, 0, 0, 0 },
+	{ "half_boundary", 0x80000000U, 0x7fffffffU, 1, 1 },
+};
+
+static void tid_case_desc(const struct tid_case *c, char *desc)
+{
+	strscpy(desc, c->name, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(jbd2_tid, tid_cases, tid_case_desc);
+
+static void test_tid_ordering_and_wrap(struct kunit *test)
+{
+	const struct tid_case *c = test->param_value;
+
+	KUNIT_EXPECT_EQ(test, tid_gt(c->a, c->b), c->expect_gt);
+	KUNIT_EXPECT_EQ(test, tid_geq(c->a, c->b), c->expect_geq);
+}
+
+static void test_time_diff_forward(struct kunit *test)
+{
+	KUNIT_EXPECT_EQ(test, jbd2_time_diff(100UL, 100UL), 0UL);
+	KUNIT_EXPECT_EQ(test, jbd2_time_diff(100UL, 250UL), 150UL);
+	KUNIT_EXPECT_EQ(test, jbd2_time_diff(0UL, 1000UL), 1000UL);
+}
+
+static void test_time_diff_wrap(struct kunit *test)
+{
+	jbd2_test_known_bug(test,
+			    "jbd2_time_diff() adds MAX_JIFFY_OFFSET across jiffies wrap");
+	KUNIT_EXPECT_EQ(test, jbd2_time_diff(~0UL - 9UL, 5UL), 15UL);
+}
+
+static void test_num_fc_blks_helper(struct kunit *test)
+{
+	journal_superblock_t *sb;
+
+	sb = kunit_kzalloc(test, sizeof(*sb), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, sb);
+
+	sb->s_num_fc_blks = cpu_to_be32(0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_num_fc_blks(sb), 256);
+
+	sb->s_num_fc_blks = cpu_to_be32(16);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_num_fc_blks(sb), 16);
+
+	sb->s_num_fc_blks = cpu_to_be32(512);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_num_fc_blks(sb), 512);
+}
+
+static void test_log_space_left_helper(struct kunit *test)
+{
+	journal_t *j;
+	transaction_t *tx;
+
+	j = kunit_kzalloc(test, sizeof(*j), GFP_KERNEL);
+	tx = kunit_kzalloc(test, sizeof(*tx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, j);
+	KUNIT_ASSERT_NOT_NULL(test, tx);
+
+	j->j_free = 20;
+	KUNIT_EXPECT_EQ(test, jbd2_log_space_left(j), 0UL);
+
+	j->j_free = 32;
+	KUNIT_EXPECT_EQ(test, jbd2_log_space_left(j), 0UL);
+
+	j->j_free = 33;
+	KUNIT_EXPECT_EQ(test, jbd2_log_space_left(j), 1UL);
+
+	j->j_free = 100;
+	KUNIT_EXPECT_EQ(test, jbd2_log_space_left(j), 68UL);
+
+	j->j_committing_transaction = tx;
+	atomic_set(&tx->t_outstanding_credits, 30);
+	KUNIT_EXPECT_EQ(test, jbd2_log_space_left(j), 38UL);
+
+	atomic_set(&tx->t_outstanding_credits, 68);
+	KUNIT_EXPECT_EQ(test, jbd2_log_space_left(j), 0UL);
+
+	atomic_set(&tx->t_outstanding_credits, 120);
+	KUNIT_EXPECT_EQ(test, jbd2_log_space_left(j), 0UL);
+}
+
+static void test_handle_buffer_credits_helper(struct kunit *test)
+{
+	journal_t *j;
+	transaction_t *tx;
+	handle_t *h;
+
+	j = kunit_kzalloc(test, sizeof(*j), GFP_KERNEL);
+	tx = kunit_kzalloc(test, sizeof(*tx), GFP_KERNEL);
+	h = kunit_kzalloc(test, sizeof(*h), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, j);
+	KUNIT_ASSERT_NOT_NULL(test, tx);
+	KUNIT_ASSERT_NOT_NULL(test, h);
+
+	j->j_revoke_records_per_block = 251;
+	tx->t_journal = j;
+
+	/* Normal handle (h_reserved == 0) reads journal via h_transaction. */
+	h->h_reserved = 0;
+	h->h_transaction = tx;
+	h->h_total_credits = 10;
+
+	h->h_revoke_credits_requested = 0;
+	KUNIT_EXPECT_EQ(test, jbd2_handle_buffer_credits(h), 10);
+	h->h_revoke_credits_requested = 1;
+	KUNIT_EXPECT_EQ(test, jbd2_handle_buffer_credits(h), 9);
+	h->h_revoke_credits_requested = 251;
+	KUNIT_EXPECT_EQ(test, jbd2_handle_buffer_credits(h), 9);
+	h->h_revoke_credits_requested = 252;
+	KUNIT_EXPECT_EQ(test, jbd2_handle_buffer_credits(h), 8);
+
+	/* Reserved handle (h_reserved == 1) reads journal via h_journal. */
+	h->h_reserved = 1;
+	h->h_transaction = NULL;
+	h->h_journal = j;
+	h->h_total_credits = 12;
+	h->h_revoke_credits_requested = 502;
+	KUNIT_EXPECT_EQ(test, jbd2_handle_buffer_credits(h), 10);
+	h->h_revoke_credits_requested = 503;
+	KUNIT_EXPECT_EQ(test, jbd2_handle_buffer_credits(h), 9);
+}
+
+static void test_has_feature_predicates_v1_vs_v2(struct kunit *test)
+{
+	journal_t *j;
+	journal_superblock_t *sb;
+
+	j = kunit_kzalloc(test, sizeof(*j), GFP_KERNEL);
+	sb = kunit_kzalloc(test, sizeof(*sb), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, j);
+	KUNIT_ASSERT_NOT_NULL(test, sb);
+	j->j_superblock = sb;
+
+	/* V1 ignores all feature bits even when populated. */
+	sb->s_header.h_blocktype = cpu_to_be32(JBD2_SUPERBLOCK_V1);
+	sb->s_feature_compat = cpu_to_be32(JBD2_FEATURE_COMPAT_CHECKSUM);
+	sb->s_feature_incompat = cpu_to_be32(JBD2_FEATURE_INCOMPAT_REVOKE |
+					     JBD2_FEATURE_INCOMPAT_64BIT |
+					     JBD2_FEATURE_INCOMPAT_ASYNC_COMMIT |
+					     JBD2_FEATURE_INCOMPAT_CSUM_V2 |
+					     JBD2_FEATURE_INCOMPAT_CSUM_V3 |
+					     JBD2_FEATURE_INCOMPAT_FAST_COMMIT);
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_checksum(j));
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_revoke(j));
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_64bit(j));
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_async_commit(j));
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_csum2(j));
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_csum3(j));
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_fast_commit(j));
+	KUNIT_EXPECT_FALSE(test, jbd2_journal_has_csum_v2or3(j));
+
+	/* V2 reflects each bit accurately. */
+	sb->s_header.h_blocktype = cpu_to_be32(JBD2_SUPERBLOCK_V2);
+	KUNIT_EXPECT_TRUE(test, jbd2_has_feature_checksum(j));
+	KUNIT_EXPECT_TRUE(test, jbd2_has_feature_revoke(j));
+	KUNIT_EXPECT_TRUE(test, jbd2_has_feature_64bit(j));
+	KUNIT_EXPECT_TRUE(test, jbd2_has_feature_async_commit(j));
+	KUNIT_EXPECT_TRUE(test, jbd2_has_feature_csum2(j));
+	KUNIT_EXPECT_TRUE(test, jbd2_has_feature_csum3(j));
+	KUNIT_EXPECT_TRUE(test, jbd2_has_feature_fast_commit(j));
+	KUNIT_EXPECT_TRUE(test, jbd2_journal_has_csum_v2or3(j));
+
+	sb->s_feature_incompat = cpu_to_be32(JBD2_FEATURE_INCOMPAT_CSUM_V2);
+	KUNIT_EXPECT_TRUE(test, jbd2_journal_has_csum_v2or3(j));
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_csum3(j));
+
+	sb->s_feature_incompat = cpu_to_be32(JBD2_FEATURE_INCOMPAT_CSUM_V3);
+	KUNIT_EXPECT_TRUE(test, jbd2_journal_has_csum_v2or3(j));
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_csum2(j));
+
+	sb->s_feature_incompat = 0;
+	sb->s_feature_compat = 0;
+	KUNIT_EXPECT_FALSE(test, jbd2_journal_has_csum_v2or3(j));
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_checksum(j));
+}
+
+static void test_blocks_per_folio(struct kunit *test)
+{
+	struct super_block *sb;
+	struct inode *inode;
+	struct address_space *mapping;
+	static const u32 blksizes[] = { 1024, 2048, 4096 };
+	static const unsigned int orders[] = { 0, 2, 4 };
+	int i, j;
+
+	sb = kunit_kzalloc(test, sizeof(*sb), GFP_KERNEL);
+	inode = kunit_kzalloc(test, sizeof(*inode), GFP_KERNEL);
+	mapping = kunit_kzalloc(test, sizeof(*mapping), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, sb);
+	KUNIT_ASSERT_NOT_NULL(test, inode);
+	KUNIT_ASSERT_NOT_NULL(test, mapping);
+
+	inode->i_sb = sb;
+	inode->i_mapping = mapping;
+
+	for (i = 0; i < ARRAY_SIZE(blksizes); i++) {
+		sb->s_blocksize = blksizes[i];
+		sb->s_blocksize_bits = ilog2(blksizes[i]);
+
+		for (j = 0; j < ARRAY_SIZE(orders); j++) {
+			unsigned int eff_order = 0;
+			int expected;
+
+			mapping->flags = 0;
+			mapping_set_folio_order_range(mapping, 0, orders[j]);
+			if (IS_ENABLED(CONFIG_TRANSPARENT_HUGEPAGE))
+				eff_order = min_t(unsigned int, orders[j],
+						  MAX_PAGECACHE_ORDER);
+			expected = (PAGE_SIZE << eff_order) / blksizes[i];
+			KUNIT_EXPECT_EQ(test,
+					jbd2_journal_blocks_per_folio(inode),
+					expected);
+		}
+	}
+}
+
+/* Helper to attempt jbd2_journal_init_dev() and immediately destroy on success. */
+static int try_init_dev(struct jbd2_test_disk *disk, u64 sb_blk, u64 len)
+{
+	journal_t *j;
+
+	invalidate_bdev(disk->bdev);
+	j = jbd2_journal_init_dev(disk->bdev, disk->bdev, sb_blk, len,
+				  disk->blocksize);
+	if (IS_ERR(j))
+		return PTR_ERR(j);
+	jbd2_journal_destroy(j);
+	return 0;
+}
+
+static void test_sb_reject_bad_magic(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_sb_params p;
+	journal_superblock_t *sb;
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(disk, &p);
+
+	sb = (journal_superblock_t *)jbd2_test_block(disk, p.sb_blk);
+	sb->s_header.h_magic = cpu_to_be32(0xdeadbeefU);
+	sb->s_checksum = jbd2_test_sb_csum(sb);
+
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+}
+
+static void test_sb_reject_blocksize_mismatch(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_sb_params p;
+	journal_superblock_t *sb;
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(disk, &p);
+
+	sb = (journal_superblock_t *)jbd2_test_block(disk, p.sb_blk);
+	sb->s_blocksize = cpu_to_be32(4096);
+	sb->s_checksum = jbd2_test_sb_csum(sb);
+
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+}
+
+static void test_sb_reject_bad_blocktype(struct kunit *test)
+{
+	static const u32 bad_types[] = { 0, 1, 2, 5 };
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_sb_params p;
+	journal_superblock_t *sb;
+	int i;
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+	for (i = 0; i < ARRAY_SIZE(bad_types); i++) {
+		jbd2_test_sb_params_default(&p, 1024, false);
+		jbd2_test_format(disk, &p);
+		sb = (journal_superblock_t *)jbd2_test_block(disk, p.sb_blk);
+		sb->s_header.h_blocktype = cpu_to_be32(bad_types[i]);
+		sb->s_checksum = jbd2_test_sb_csum(sb);
+
+		KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048),
+				-EINVAL);
+	}
+}
+
+static void test_sb_maxlen_boundaries(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_sb_params p;
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+
+	/* s_maxlen > len rejected */
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_maxlen = 2049;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+
+	/* s_maxlen == len accepted */
+	p.s_maxlen = 2048;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), 0);
+}
+
+static void test_sb_reject_bad_s_first(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_sb_params p;
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_first = 0;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+
+	p.s_first = 2048;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+
+	p.s_first = 2500;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+}
+
+static void test_sb_reject_s_first_ge_s_maxlen(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_sb_params p;
+
+	jbd2_test_known_bug(test,
+			    "journal_check_superblock() checks s_first against j_total_len instead of s_maxlen and skips min-size on V1");
+
+	disk = jbd2_test_disk_create(test, 1024, 4096, 0);
+
+	/* s_first == s_maxlen when s_maxlen < len */
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_maxlen = 2048;
+	p.s_first = 2048;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 4096), -EINVAL);
+
+	/* s_first > s_maxlen when s_maxlen < len */
+	p.s_first = 2500;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 4096), -EINVAL);
+
+	/* One-block log: s_first == len - 1 */
+	p.s_maxlen = 4096;
+	p.s_first = 4095;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 4096), -EINVAL);
+
+	/* V1 superblock below minimum journal size */
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.h_blocktype = JBD2_SUPERBLOCK_V1;
+	p.s_feature_incompat = 0;
+	p.s_maxlen = 512;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 4096), -EINVAL);
+}
+
+static void test_sb_v1_accepts_unknown_features(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_sb_params p;
+	journal_superblock_t *sb;
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.h_blocktype = JBD2_SUPERBLOCK_V1;
+	jbd2_test_format(disk, &p);
+
+	/*
+	 * jbd2_test_format() only writes s_feature_* for V2 superblocks, so
+	 * inject unknown feature masks directly into the on-disk V1 block.
+	 */
+	sb = (journal_superblock_t *)jbd2_test_block(disk, p.sb_blk);
+	sb->s_feature_compat = cpu_to_be32(0x80000000U);
+	sb->s_feature_ro_compat = cpu_to_be32(0x80000000U);
+	sb->s_feature_incompat = cpu_to_be32(0x80000000U);
+
+	KUNIT_ASSERT_EQ(test, be32_to_cpu(sb->s_feature_compat), 0x80000000U);
+	KUNIT_ASSERT_EQ(test, be32_to_cpu(sb->s_feature_ro_compat),
+			0x80000000U);
+	KUNIT_ASSERT_EQ(test, be32_to_cpu(sb->s_feature_incompat), 0x80000000U);
+
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), 0);
+}
+
+static void test_sb_v2_feature_masks(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_sb_params p;
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+
+	/* Any ro_compat bit rejected */
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_feature_ro_compat = 0x1;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+
+	/* Unknown incompat bit rejected */
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_feature_incompat |= BIT(31);
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+
+	/* Unknown compat bit accepted */
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_feature_compat = BIT(31);
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), 0);
+}
+
+static void test_sb_min_length_and_fc_boundaries(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_sb_params p;
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+
+	/* Without FAST_COMMIT: 1023 rejected, 1024 accepted. */
+	jbd2_test_sb_params_default(&p, 1024, true);
+	p.s_maxlen = 1023;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+
+	p.s_maxlen = 1024;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), 0);
+
+	/* FAST_COMMIT with default 256 blocks: 1279 rejected, 1280 accepted. */
+	p.s_feature_incompat |= JBD2_FEATURE_INCOMPAT_FAST_COMMIT;
+	p.s_num_fc_blks = 0;
+	p.s_maxlen = 1279;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+
+	p.s_maxlen = 1280;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), 0);
+
+	/* Explicit s_num_fc_blks = 64: 1087 rejected, 1088 accepted. */
+	p.s_num_fc_blks = 64;
+	p.s_maxlen = 1087;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+
+	p.s_maxlen = 1088;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), 0);
+}
+
+static void test_sb_reject_fc_ignores_s_first(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_sb_params p;
+
+	jbd2_test_known_bug(test,
+			    "journal_check_superblock() FC minimum-size check ignores s_first");
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+	jbd2_test_sb_params_default(&p, 1024, true);
+	p.s_first = 1025;
+	p.s_maxlen = 2048;
+	p.s_num_fc_blks = 1024;
+	p.s_feature_incompat = JBD2_FEATURE_INCOMPAT_CSUM_V3 |
+			       JBD2_FEATURE_INCOMPAT_FAST_COMMIT;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+}
+
+static void test_sb_reject_mutually_exclusive_csums(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_sb_params p;
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+
+	/* CSUM_V2 | CSUM_V3 */
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_feature_incompat = JBD2_FEATURE_INCOMPAT_CSUM_V2 |
+			       JBD2_FEATURE_INCOMPAT_CSUM_V3;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+
+	/* CSUM_V2 | COMPAT_CHECKSUM */
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_feature_compat = JBD2_FEATURE_COMPAT_CHECKSUM;
+	p.s_feature_incompat = JBD2_FEATURE_INCOMPAT_CSUM_V2;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+
+	/* CSUM_V3 | COMPAT_CHECKSUM */
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_feature_compat = JBD2_FEATURE_COMPAT_CHECKSUM;
+	p.s_feature_incompat = JBD2_FEATURE_INCOMPAT_CSUM_V3;
+	jbd2_test_format(disk, &p);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+}
+
+static void test_sb_reject_bad_csum_type(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_sb_params p;
+	journal_superblock_t *sb;
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+
+	/* CSUM_V3 with s_checksum_type = 0 */
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(disk, &p);
+	sb = (journal_superblock_t *)jbd2_test_block(disk, p.sb_blk);
+	sb->s_checksum_type = 0;
+	sb->s_checksum = jbd2_test_sb_csum(sb);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+
+	/* CSUM_V2 with s_checksum_type = 1 */
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_feature_incompat = JBD2_FEATURE_INCOMPAT_CSUM_V2;
+	jbd2_test_format(disk, &p);
+	sb = (journal_superblock_t *)jbd2_test_block(disk, p.sb_blk);
+	sb->s_checksum_type = 1;
+	sb->s_checksum = jbd2_test_sb_csum(sb);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EINVAL);
+}
+
+static void test_sb_reject_bad_checksum(struct kunit *test)
+{
+	static const u32 csum_feats[] = {
+		JBD2_FEATURE_INCOMPAT_CSUM_V2,
+		JBD2_FEATURE_INCOMPAT_CSUM_V3,
+	};
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_sb_params p;
+	journal_superblock_t *sb;
+	int i;
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+
+	for (i = 0; i < ARRAY_SIZE(csum_feats); i++) {
+		/* Bad s_checksum directly */
+		jbd2_test_sb_params_default(&p, 1024, false);
+		p.s_feature_incompat = csum_feats[i];
+		p.corrupt_csum = true;
+		jbd2_test_format(disk, &p);
+		KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048),
+				-EFSBADCRC);
+
+		/* Flip byte in s_uuid */
+		p.corrupt_csum = false;
+		jbd2_test_format(disk, &p);
+		sb = (journal_superblock_t *)jbd2_test_block(disk, p.sb_blk);
+		sb->s_uuid[7] ^= 0x40;
+		KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048),
+				-EFSBADCRC);
+
+		/* Flip byte in s_nr_users */
+		jbd2_test_format(disk, &p);
+		sb = (journal_superblock_t *)jbd2_test_block(disk, p.sb_blk);
+		sb->s_nr_users = cpu_to_be32(be32_to_cpu(sb->s_nr_users) ^ 1U);
+		KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048),
+				-EFSBADCRC);
+
+		/* Flip byte in unused padding before s_checksum */
+		jbd2_test_format(disk, &p);
+		jbd2_test_block(disk, p.sb_blk)[0x300] ^= 0x01;
+		KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048),
+				-EFSBADCRC);
+	}
+}
+
+static void test_sb_read_io_error(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_sb_params p;
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(disk, &p);
+
+	KUNIT_ASSERT_GE(test,
+			jbd2_test_fault_add_read(disk, p.sb_blk, p.sb_blk,
+						 BLK_STS_IOERR),
+			0);
+	KUNIT_EXPECT_EQ(test, try_init_dev(disk, p.sb_blk, 2048), -EIO);
+}
+
+static void test_init_dev_geometry_fields(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	/* V2 with s_maxlen < len and FAST_COMMIT on disk. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_first = 65;
+	p.s_maxlen = 1600;
+	p.s_sequence = 42;
+	p.s_start = 70;
+	p.s_errno = (u32)-EIO;
+	p.s_num_fc_blks = 32;
+	p.s_feature_incompat = JBD2_FEATURE_INCOMPAT_CSUM_V3 |
+			       JBD2_FEATURE_INCOMPAT_FAST_COMMIT;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_first, 65UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_total_len, 1600UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_fc_last, 1600UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_last, 1568UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_fc_first, 1569UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 70UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail_sequence, 42U);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_errno, -EIO);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_csum_seed,
+			jbd2_test_csum_seed(p.uuid));
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_LOADED, 0UL);
+	/* Journal was never loaded, so JBD2_ABORT is set and destroy returns -EIO. */
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), -EIO);
+
+	/* V1 superblock. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.h_blocktype = JBD2_SUPERBLOCK_V1;
+	p.s_feature_incompat = 0;
+	p.s_sequence = 9;
+	p.s_maxlen = 1500;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_first, 65UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_last, 1500UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_total_len, 1500UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail_sequence, 9U);
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
+}
+
+static void test_load_clean_and_dirty_reset(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	/* Clean journal (s_start == 0): sets JBD2_FLUSHED, zero writes. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 19;
+	p.s_start = 0;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	jbd2_test_io_log_reset(fx->j_disk);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	KUNIT_EXPECT_NE(test, fx->journal->j_flags & JBD2_LOADED, 0UL);
+	KUNIT_EXPECT_FALSE(test, is_journal_aborted(fx->journal));
+	KUNIT_EXPECT_NE(test, fx->journal->j_flags & JBD2_FLUSHED, 0UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_transaction_sequence, 20U);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 65UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 65UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 1983UL);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_WRITE, true),
+			0U);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/* Dirty s_start != 0 with empty log: journal_reset writes SB with FUA. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 30;
+	p.s_start = 65;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	jbd2_test_io_log_reset(fx->j_disk);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FLUSHED, 0UL);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_io_log_has(fx->j_disk, JBD2_IO_WRITE, true,
+					       64, REQ_FUA, true));
+}
+
+static void restore_abort_action(void *arg)
+{
+	journal_t *j = arg;
+
+	if (j && !j->j_sb_buffer)
+		j->j_flags |= JBD2_ABORT;
+}
+
+static void test_load_rejects_short_reset_range(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	int err;
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk, 0, 2048);
+
+	jbd2_test_sb_params_default(&p, 1024, true);
+	p.s_first = 100;
+	p.s_maxlen = 1024;
+	p.s_start = 0;
+	jbd2_test_format(disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	/* Ensure safe teardown even if journal_reset clears j_sb_buffer. */
+	KUNIT_ASSERT_EQ(test,
+			kunit_add_action_or_reset(test, restore_abort_action,
+						  fx->journal),
+			0);
+	err = jbd2_test_load(fx);
+	KUNIT_EXPECT_EQ(test, err, -EINVAL);
+	fx->journal->j_flags |= JBD2_ABORT;
+}
+
+static void test_destroy_after_short_reset_with_fs_err(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	int err;
+
+	jbd2_test_known_bug(test,
+			    "jbd2_journal_load() clears JBD2_ABORT before journal_reset() fails and frees j_sb_buffer, causing NULL deref in jbd2_journal_destroy()");
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk, 0, 2048);
+
+	jbd2_test_sb_params_default(&p, 1024, true);
+	p.s_first = 100;
+	p.s_maxlen = 1024;
+	p.s_start = 0;
+	jbd2_test_format(disk, &p);
+
+	err = jbd2_test_open(fx);
+	if (err == -EINVAL)
+		return;
+	KUNIT_ASSERT_EQ(test, err, 0);
+	KUNIT_ASSERT_EQ(test,
+			kunit_add_action_or_reset(test, restore_abort_action,
+						  fx->journal),
+			0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_test_load(fx), -EINVAL);
+	/*
+	 * Assert the precondition before calling destroy so running with
+	 * run_known_bugs=1 fails cleanly rather than panicking the kernel.
+	 */
+	KUNIT_ASSERT_TRUE(test,
+			  fx->journal->j_sb_buffer != NULL ||
+			  is_journal_aborted(fx->journal));
+	mapping_set_error(disk->bdev->bd_mapping, -EIO);
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), 0);
+}
+
+static void test_load_cycle_record_head(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	/* Valid s_head in [first, last) preserved when JBD2_CYCLE_RECORD set. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_head = 500;
+	jbd2_test_format(fx->j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_CYCLE_RECORD;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 500UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 500UL);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/* s_head < first falls back to j_first. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	p.s_head = 10;
+	jbd2_test_format(fx->j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_CYCLE_RECORD;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 65UL);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/* s_head >= last falls back to j_first. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	p.s_head = 2048;
+	jbd2_test_format(fx->j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_CYCLE_RECORD;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 65UL);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/* Without JBD2_CYCLE_RECORD, valid s_head is ignored -> j_first. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	p.s_head = 500;
+	jbd2_test_format(fx->j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 65UL);
+}
+
+static void test_load_failed_commit_returns_efscorrupted(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_img_tag tag;
+	u8 *payload;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 42;
+	p.s_start = 65;
+	jbd2_test_format(fx->j_disk, &p);
+
+	payload = kunit_kzalloc(test, 1024, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, payload);
+	memset(payload, 0x44, 1024);
+
+	tag.blocknr = 10;
+	tag.flags = 0;
+	tag.data = payload;
+	jbd2_img_write_descriptor(fx->j_disk, 65, 42, p.s_feature_incompat,
+				  p.uuid, &tag, 1, false);
+	jbd2_img_write_data(fx->j_disk, 66, payload, 1024);
+	jbd2_img_write_commit(fx->j_disk, 67, 42, 0, p.s_feature_incompat,
+			      p.uuid, 100, 0, 0, false, true);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_test_load(fx), -EFSCORRUPTED);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_failed_commit, 42U);
+}
+
+static void test_load_failed_commit_tid_zero(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_img_tag tag;
+	u8 *payload;
+
+	jbd2_test_known_bug(test,
+			    "TID 0 is conflated with unset in j_failed_commit, ignoring corrupt TID 0 commit");
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 0;
+	p.s_start = 65;
+	jbd2_test_format(fx->j_disk, &p);
+
+	payload = kunit_kzalloc(test, 1024, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, payload);
+	memset(payload, 0x55, 1024);
+
+	tag.blocknr = 10;
+	tag.flags = 0;
+	tag.data = payload;
+	jbd2_img_write_descriptor(fx->j_disk, 65, 0, p.s_feature_incompat,
+				  p.uuid, &tag, 1, false);
+	jbd2_img_write_data(fx->j_disk, 66, payload, 1024);
+	jbd2_img_write_commit(fx->j_disk, 67, 0, 0, p.s_feature_incompat,
+			      p.uuid, 100, 0, 0, false, true);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_test_load(fx), -EFSCORRUPTED);
+}
+
+static void test_fc_enable_after_load_bounds(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	/* Exact 1024 remaining blocks (1040 - 16 == 1024) succeeds. */
+	disk = jbd2_test_disk_create(test, 1024, 1040, 0);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk, 0, 1040);
+	jbd2_test_sb_params_default(&p, 1024, true);
+	p.s_maxlen = 1040;
+	p.s_num_fc_blks = 16;
+	jbd2_test_format(disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_last, 1024UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_fc_first, 1025UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_fc_last, 1040UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 1023UL);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/* 1023 remaining blocks (1039 - 16 == 1023 < 1024) fails (-ENOSPC). */
+	disk = jbd2_test_disk_create(test, 1024, 1039, 0);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk, 0, 1039);
+	p.s_maxlen = 1039;
+	p.s_num_fc_blks = 16;
+	jbd2_test_format(disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			0);
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_fast_commit(fx->journal));
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/* num_fc_blks > j_last fails (-EFSCORRUPTED). */
+	disk = jbd2_test_disk_create(test, 1024, 1040, 0);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk, 0, 1040);
+	p.s_maxlen = 1040;
+	p.s_num_fc_blks = 2000;
+	jbd2_test_format(disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			0);
+}
+
+static void test_fc_enable_after_load_ignores_s_first(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	jbd2_test_known_bug(test,
+			    "jbd2_journal_initialize_fast_commit() ignores j_first, allowing j_last < j_first and j_free underflow");
+
+	disk = jbd2_test_disk_create(test, 1024, 2048, 0);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk, 0, 2048);
+	jbd2_test_sb_params_default(&p, 1024, true);
+	p.s_first = 1025;
+	p.s_maxlen = 2048;
+	p.s_num_fc_blks = 1024;
+	jbd2_test_format(disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			0);
+}
+
+struct tag_bytes_case {
+	const char *name;
+	u32 incompat;
+	size_t expected;
+};
+
+static const struct tag_bytes_case tag_bytes_cases[] = {
+	{ "32bit_none", 0, 8 },
+	{ "64bit_none", JBD2_FEATURE_INCOMPAT_64BIT, 12 },
+	{ "32bit_csum2", JBD2_FEATURE_INCOMPAT_CSUM_V2, 10 },
+	{ "64bit_csum2",
+	  JBD2_FEATURE_INCOMPAT_64BIT | JBD2_FEATURE_INCOMPAT_CSUM_V2, 14 },
+	{ "32bit_csum3", JBD2_FEATURE_INCOMPAT_CSUM_V3, 16 },
+	{ "64bit_csum3",
+	  JBD2_FEATURE_INCOMPAT_64BIT | JBD2_FEATURE_INCOMPAT_CSUM_V3, 16 },
+};
+
+static void tag_bytes_case_desc(const struct tag_bytes_case *c, char *desc)
+{
+	strscpy(desc, c->name, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(jbd2_tag_bytes, tag_bytes_cases, tag_bytes_case_desc);
+
+static void test_journal_tag_bytes_all_formats(struct kunit *test)
+{
+	const struct tag_bytes_case *c = test->param_value;
+	journal_t *j;
+	journal_superblock_t *sb;
+
+	j = kunit_kzalloc(test, sizeof(*j), GFP_KERNEL);
+	sb = kunit_kzalloc(test, sizeof(*sb), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, j);
+	KUNIT_ASSERT_NOT_NULL(test, sb);
+
+	sb->s_header.h_blocktype = cpu_to_be32(JBD2_SUPERBLOCK_V2);
+	sb->s_feature_incompat = cpu_to_be32(c->incompat);
+	j->j_superblock = sb;
+
+	KUNIT_EXPECT_EQ(test, journal_tag_bytes(j), c->expected);
+}
+
+static void test_transaction_limits_literals(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	/* 1024B journal, j_total_len = 2048. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_num_fc_blks = 16;
+	p.s_feature_incompat = 0;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* 32-bit, no csum: revoke=252, max=682, tags/blk=122, overhead=7. */
+	KUNIT_EXPECT_EQ(test, fx->journal->j_revoke_records_per_block, 252);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_max_transaction_buffers, 682);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_transaction_overhead_buffers, 7);
+
+	/* Enable CSUM_V3 (32-bit): revoke=251, max=682, tags/blk=61, overhead=13. */
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_CSUM_V3),
+			1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_revoke_records_per_block, 251);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_max_transaction_buffers, 682);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_transaction_overhead_buffers, 13);
+
+	/* Enable 64BIT + CSUM_V3: revoke=125. */
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_64BIT),
+			1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_revoke_records_per_block, 125);
+
+	/* Clear CSUM_V3 (64-bit, no csum): revoke=126. */
+	jbd2_journal_clear_features(fx->journal, 0, 0,
+				    JBD2_FEATURE_INCOMPAT_CSUM_V3);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_revoke_records_per_block, 126);
+
+	/* Enable FAST_COMMIT (16 blks): max = (2048 - 16) / 3 = 677. */
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_max_transaction_buffers, 677);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/* 4096B journal: verify revoke record capacities (1020, 1019, 510, 509). */
+	fx = jbd2_test_fx_create(test, 4096, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 4096, false);
+	p.s_feature_incompat = 0;
+	jbd2_test_format(fx->j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	KUNIT_EXPECT_EQ(test, fx->journal->j_revoke_records_per_block, 1020);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_CSUM_V3),
+			1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_revoke_records_per_block, 1019);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_64BIT),
+			1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_revoke_records_per_block, 509);
+	jbd2_journal_clear_features(fx->journal, 0, 0,
+				    JBD2_FEATURE_INCOMPAT_CSUM_V3);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_revoke_records_per_block, 510);
+}
+
+static void test_max_txn_bufs_ignores_s_first(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	handle_t *h;
+
+	jbd2_test_known_bug(test,
+			    "jbd2_journal_get_max_txn_bufs() ignores j_first, exceeding usable log space and aborting first transaction");
+
+	disk = jbd2_test_disk_create(test, 1024, 10000, 0);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk, 0, 10000);
+	jbd2_test_sb_params_default(&p, 1024, true);
+	p.s_first = 8000;
+	p.s_maxlen = 10000;
+	jbd2_test_format(disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_LE(test, (unsigned long)fx->journal->j_max_transaction_buffers,
+			fx->journal->j_free);
+
+	h = jbd2_journal_start(fx->journal, 1);
+	KUNIT_EXPECT_FALSE(test, IS_ERR(h));
+	if (!IS_ERR(h))
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(h), 0);
+}
+
+static void test_feature_check_used_and_available(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	/* V1: (0,0,0) -> 1; any non-zero -> 0. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.h_blocktype = JBD2_SUPERBLOCK_V1;
+	p.s_feature_incompat = 0;
+	jbd2_test_format(fx->j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_check_used_features(fx->journal, 0, 0, 0), 1);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_check_available_features(fx->journal, 0, 0, 0), 1);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_check_used_features(fx->journal, 0, 0,
+							 JBD2_FEATURE_INCOMPAT_REVOKE),
+			0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_check_available_features(fx->journal, 0, 0,
+							      JBD2_FEATURE_INCOMPAT_REVOKE),
+			0);
+	/* Journal was never loaded, so JBD2_ABORT is set and destroy returns -EIO. */
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), -EIO);
+
+	/* V2: known vs unknown vs ro_compat. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_feature_incompat = JBD2_FEATURE_INCOMPAT_CSUM_V3;
+	jbd2_test_format(fx->j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_check_used_features(fx->journal, 0, 0, 0), 1);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_check_used_features(fx->journal, 0, 0,
+							 JBD2_FEATURE_INCOMPAT_CSUM_V3),
+			1);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_check_used_features(fx->journal, 0, 0,
+							 JBD2_FEATURE_INCOMPAT_64BIT),
+			0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_check_available_features(fx->journal, 0, 0,
+							      JBD2_FEATURE_INCOMPAT_64BIT),
+			1);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_check_available_features(fx->journal, 0, 1, 0),
+			0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_check_available_features(fx->journal, 0, 0, BIT(31)),
+			0);
+}
+
+static void test_feature_set_and_clear(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	journal_superblock_t *sb;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_feature_incompat = 0;
+	p.s_num_fc_blks = 16;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	sb = fx->journal->j_superblock;
+
+	/* Unavailable feature rejected with no change. */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_set_features(fx->journal, 0, 1, 0), 0);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(sb->s_feature_ro_compat), 0U);
+
+	/* Asking for CSUM_V2 upgrades to CSUM_V3 and updates seed + checksum. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_CSUM_V2),
+			1);
+	KUNIT_EXPECT_TRUE(test, jbd2_has_feature_csum3(fx->journal));
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_csum2(fx->journal));
+	KUNIT_EXPECT_EQ(test, sb->s_checksum_type, (u8)JBD2_CRC32C_CHKSUM);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_csum_seed,
+			jbd2_test_csum_seed(p.uuid));
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(sb->s_checksum),
+			be32_to_cpu(jbd2_test_sb_csum(sb)));
+
+	/* Setting already-set feature returns 1 without changing anything. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_CSUM_V3),
+			1);
+
+	/* Enabling COMPAT_CHECKSUM downgrades and clears CSUM_V3. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_set_features(fx->journal,
+						  JBD2_FEATURE_COMPAT_CHECKSUM,
+						  0, 0),
+			1);
+	KUNIT_EXPECT_TRUE(test, jbd2_has_feature_checksum(fx->journal));
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_csum3(fx->journal));
+
+	/* Asking for both CSUM_V3 and COMPAT_CHECKSUM gives only CSUM_V3. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_set_features(fx->journal,
+						  JBD2_FEATURE_COMPAT_CHECKSUM,
+						  0,
+						  JBD2_FEATURE_INCOMPAT_CSUM_V3),
+			1);
+	KUNIT_EXPECT_TRUE(test, jbd2_has_feature_csum3(fx->journal));
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_checksum(fx->journal));
+
+	/* Enabling FAST_COMMIT, then setting FAST_COMMIT|64BIT must not re-init FC. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_last, 2032UL);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT |
+						  JBD2_FEATURE_INCOMPAT_64BIT),
+			1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_last, 2032UL);
+	KUNIT_EXPECT_TRUE(test, jbd2_has_feature_64bit(fx->journal));
+
+	/* Clearing 64BIT refreshes s_checksum and recomputes limits. */
+	jbd2_journal_clear_features(fx->journal, 0, 0,
+				    JBD2_FEATURE_INCOMPAT_64BIT);
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_64bit(fx->journal));
+	KUNIT_EXPECT_EQ(test, fx->journal->j_revoke_records_per_block, 251);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(sb->s_checksum),
+			be32_to_cpu(jbd2_test_sb_csum(sb)));
+}
+
+static void test_feature_set_csum_v3_on_v2_clears_v2(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	jbd2_test_known_bug(test,
+			    "jbd2_journal_set_features(CSUM_V3) on a CSUM_V2 journal leaves both CSUM_V2 and CSUM_V3 set");
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_feature_incompat = JBD2_FEATURE_INCOMPAT_CSUM_V2;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_CSUM_V3),
+			1);
+	KUNIT_EXPECT_TRUE(test, jbd2_has_feature_csum3(fx->journal));
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_csum2(fx->journal));
+}
+
+static void test_feature_clear_and_reenable_fc(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	jbd2_test_known_bug(test,
+			    "jbd2_journal_clear_features(FAST_COMMIT) does not tear down j_fc_wbuf or restore j_last");
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_num_fc_blks = 16;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_last, 2032UL);
+
+	jbd2_journal_clear_features(fx->journal, 0, 0,
+				    JBD2_FEATURE_INCOMPAT_FAST_COMMIT);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_last, 2048UL);
+	KUNIT_EXPECT_NULL(test, fx->journal->j_fc_wbuf);
+
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_last, 2032UL);
+}
+
 static struct kunit_case jbd2_journal_test_cases[] = {
 	KUNIT_CASE_PARAM(test_smoke_load_commit_destroy,
 			 jbd2_blksize_gen_params),
@@ -678,6 +1989,46 @@ static struct kunit_case jbd2_journal_test_cases[] = {
 	KUNIT_CASE(test_fc_enable_after_cycle_record_clean),
 	KUNIT_CASE(test_fc_enable_after_cycle_record_post_recovery),
 	KUNIT_CASE(test_fc_enable_after_cycle_record_sb_err),
+	/* Phase 1: inline helpers, SB validation, geometry, limits, features. */
+	KUNIT_CASE_PARAM(test_tid_ordering_and_wrap, jbd2_tid_gen_params),
+	KUNIT_CASE(test_time_diff_forward),
+	KUNIT_CASE(test_time_diff_wrap),
+	KUNIT_CASE(test_num_fc_blks_helper),
+	KUNIT_CASE(test_log_space_left_helper),
+	KUNIT_CASE(test_handle_buffer_credits_helper),
+	KUNIT_CASE(test_has_feature_predicates_v1_vs_v2),
+	KUNIT_CASE(test_blocks_per_folio),
+	KUNIT_CASE(test_sb_reject_bad_magic),
+	KUNIT_CASE(test_sb_reject_blocksize_mismatch),
+	KUNIT_CASE(test_sb_reject_bad_blocktype),
+	KUNIT_CASE(test_sb_maxlen_boundaries),
+	KUNIT_CASE(test_sb_reject_bad_s_first),
+	KUNIT_CASE(test_sb_reject_s_first_ge_s_maxlen),
+	KUNIT_CASE(test_sb_v1_accepts_unknown_features),
+	KUNIT_CASE(test_sb_v2_feature_masks),
+	KUNIT_CASE(test_sb_min_length_and_fc_boundaries),
+	KUNIT_CASE(test_sb_reject_fc_ignores_s_first),
+	KUNIT_CASE(test_sb_reject_mutually_exclusive_csums),
+	KUNIT_CASE(test_sb_reject_bad_csum_type),
+	KUNIT_CASE(test_sb_reject_bad_checksum),
+	KUNIT_CASE(test_sb_read_io_error),
+	KUNIT_CASE(test_init_dev_geometry_fields),
+	KUNIT_CASE(test_load_clean_and_dirty_reset),
+	KUNIT_CASE(test_load_rejects_short_reset_range),
+	KUNIT_CASE(test_destroy_after_short_reset_with_fs_err),
+	KUNIT_CASE(test_load_cycle_record_head),
+	KUNIT_CASE(test_load_failed_commit_returns_efscorrupted),
+	KUNIT_CASE(test_load_failed_commit_tid_zero),
+	KUNIT_CASE(test_fc_enable_after_load_bounds),
+	KUNIT_CASE(test_fc_enable_after_load_ignores_s_first),
+	KUNIT_CASE_PARAM(test_journal_tag_bytes_all_formats,
+			 jbd2_tag_bytes_gen_params),
+	KUNIT_CASE(test_transaction_limits_literals),
+	KUNIT_CASE(test_max_txn_bufs_ignores_s_first),
+	KUNIT_CASE(test_feature_check_used_and_available),
+	KUNIT_CASE(test_feature_set_and_clear),
+	KUNIT_CASE(test_feature_set_csum_v3_on_v2_clears_v2),
+	KUNIT_CASE(test_feature_clear_and_reenable_fc),
 	{}
 };
 
diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index 686b3bb03472..b5dfed7f4994 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -48,6 +48,8 @@
 #include <linux/uaccess.h>
 #include <asm/page.h>
 
+#include "jbd2-test.h"
+
 #ifdef CONFIG_JBD2_DEBUG
 static ushort jbd2_journal_enable_debug __read_mostly;
 
@@ -3135,3 +3137,7 @@ MODULE_DESCRIPTION("Generic filesystem journal-writing module");
 MODULE_LICENSE("GPL");
 module_init(journal_init);
 module_exit(journal_exit);
+
+#if IS_ENABLED(CONFIG_JBD2_KUNIT_TESTS)
+EXPORT_SYMBOL_FOR_JBD2_TEST(journal_tag_bytes);
+#endif
-- 
2.53.0

