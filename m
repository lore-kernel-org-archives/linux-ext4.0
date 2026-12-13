Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139580;
	b=nQ2hmhNXEcU8SxqJdLomQYMHILJtKbEVIXNYxw/s7faoU8pzLIE3TVOxEyN1HhVKhHTm
	 h6hkm4eEzrUQfoOp2qgYom7IkYbzk0hNc0jjs005z2lpVLDqvlgULeah2C+JRIzg2ghTk
	 06Zku9wBCbKDM91P2yXMgQMIjWdzJb7sqIIBMwtTc/jiZemJxb8UF+ApjZ0tEfhkIi9+v
	 Z/7QRB8v/41ptffvFLA1rG2PHOxirde1ajYNt3S0ZwJ2H6G6PaOcVD0a5vAFro92bKahg
	 T+jpuseEMnwf/VBFMYzjeoxApqAzFWiqcBFVC2DXuF7RTmUVOPGfvagZx3C6ZQK1zvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eO49mdgo8aLCdei/f8RwsLOUhHqOY3dPGOywc06iqDI=;
	b=M+6Tn2iQ2ByXjM1/2Xr9kt2X1F6doEHZffVuQa2taQwknSKo7aZGBjmlBCzzY0hnZ5N9
	 pwyr9/MwtEjZIGFxcXTKu+XlstKX2oX75r3ZVrmni3o3hFWbwY7N1Qwp3oAvMJROJBBLr
	 zyXRvpnJL2AroIePprPswN3eAJlKmYxqSVZquCqkBdNcwR+j6GzQW/+w3XdQWp4A7yAU3
	 bEkihsZQi9ycncFa53qGjJoHBBd/ZjZM0HuVFQtw4q35wu0dB13A9iDpvzHkrkLeWMgKb
	 lknmDsdylvaSUQycLOgOwwmGhqxfWno653LeCfgz5NU27KjL1iRjX9T+ngpJdHsdsOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=CgX3+ABV;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CFD606A334
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94CFD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=CgX3+ABV
Received: from trampoline.thunk.org (pool-173-48-102-67.bstnma.fios.verizon.net [173.48.102.67])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BD5Q7kW032428
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 00:26:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797139568; bh=eO49mdgo8aLCdei/f8RwsLOUhHqOY3dPGOywc06iqDI=;
	h=From:Subject:Date:Message-ID:MIME-Version;
	b=CgX3+ABVswGMhzsfOAnBO/wz5Y4sAUpUjuVYJ7EbRipKpBFe2AhX5bJ4EkUpNYQwD
	 tzfqUf1hkdXRGl4l4f0WNv/EAgX6CXV0MOmKDb6rmJecve1iC7fZlFZ5A0rnGwY8WO
	 PK5RMAzRyglVi+soWjna42voTyMfNa+aTEkFS0wIfvAELK7ipomYTG8DTsyDEVtCr5
	 5yXnhqEI1g9UXYE674dxq28inm5Pfj9swzzzFJNTG9BWBvAfov/N9/zyqN/qhFFVHi
	 QVyCufC+k0foWpZYJJiNQHbc8O9ApEHnhpuorgmNaZlcAWeA49MMikcTu9nAKraXLM
	 j7jgHbBse1jow==
Received: by trampoline.thunk.org (Postfix, from userid 15806)
	id 9BD762E013E; Sun, 13 Dec 2026 00:26:05 -0500 (EST)
From: "Theodore Ts'o" <tytso@mit.edu>
To: Ext4 Developers List <linux-ext4@vger.kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>
Subject: [PATCH 13/15] jbd2: add remaining single-thread KUnit tests for fs/jbd2/journal.c
Date: Sun, 13 Dec 2026 00:25:59 -0500
Message-ID: <20261213052604.3026989-14-tytso@mit.edu>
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

Expand fs/jbd2/journal-test.c (suite jbd2_journal_test) to cover the
remaining single-thread paths in fs/jbd2/journal.c and export the
required internal symbols for jbd2-test via EXPORT_SYMBOL_FOR_JBD2_TEST().

Signed-off-by: Theodore Ts'o <tytso@mit.edu>
---
 fs/jbd2/journal-test.c | 2940 ++++++++++++++++++++++++++++++++++++++++
 fs/jbd2/journal.c      |   10 +
 2 files changed, 2950 insertions(+)

diff --git a/fs/jbd2/journal-test.c b/fs/jbd2/journal-test.c
index e6f17608b1c2..2eee2e514917 100644
--- a/fs/jbd2/journal-test.c
+++ b/fs/jbd2/journal-test.c
@@ -10,7 +10,12 @@
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/pagemap.h>
+#include <linux/percpu_counter.h>
+#include <linux/sched.h>
+#include <linux/shrinker.h>
+#include <linux/slab.h>
 #include <linux/string.h>
+#include <linux/wait.h>
 
 #include "jbd2-test-lib.h"
 
@@ -1973,6 +1978,2897 @@ static void test_feature_clear_and_reenable_fc(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, fx->journal->j_last, 2032UL);
 }
 
+/* =========================================================================
+ * Phase 7: Log block allocation, tail, commit requests, abort/errno,
+ * superblock writes, flush/erase/wipe/destroy, fast-commit APIs,
+ * metadata shadowing, journal_head, jbd2_inode, shrinker, and procfs.
+ * =========================================================================
+ */
+
+/* Wait for kjournald2 to finish commit teardown and publish j_stats.ts_tid. */
+static bool wait_for_stats_tid(journal_t *j, unsigned long expected)
+{
+	unsigned long deadline = jiffies + 2 * HZ;
+	unsigned long cur;
+
+	if (!jbd2_test_wait_commit_idle(j, 2 * HZ))
+		return false;
+
+	while (time_before(jiffies, deadline)) {
+		spin_lock(&j->j_history_lock);
+		cur = j->j_stats.ts_tid;
+		spin_unlock(&j->j_history_lock);
+		if (cur >= expected)
+			return true;
+		cond_resched();
+		schedule_timeout_uninterruptible(1);
+	}
+	spin_lock(&j->j_history_lock);
+	cur = j->j_stats.ts_tid;
+	spin_unlock(&j->j_history_lock);
+	return cur >= expected;
+}
+
+static int bmap_offset_100_cb(journal_t *journal, sector_t *block)
+{
+	*block += 100;
+	return 0;
+}
+
+static int bmap_fail_eio_cb(journal_t *journal, sector_t *block)
+{
+	return -EIO;
+}
+
+static int bmap_fail_enoent_cb(journal_t *journal, sector_t *block)
+{
+	return -ENOENT;
+}
+
+static int bmap_fail_at_100_cb(journal_t *journal, sector_t *block)
+{
+	if (*block == 100)
+		return -EIO;
+	return 0;
+}
+
+/*
+ * Map logical log blocks [1, 1024) onto three non-contiguous physical extents
+ * with gaps between them (including a single-block final extent at 1023):
+ *   logical [1, 500]    -> physical [100, 599]   (500 blocks)
+ *   logical [501, 1022] -> physical [700, 1221]  (522 blocks)
+ *   logical 1023        -> physical 1300         (1 block)
+ */
+static int bmap_three_extents_cb(journal_t *journal, sector_t *block)
+{
+	u64 lblk = *block;
+
+	if (lblk >= 1 && lblk <= 500)
+		*block = 100 + (lblk - 1);
+	else if (lblk >= 501 && lblk <= 1022)
+		*block = 700 + (lblk - 501);
+	else if (lblk == 1023)
+		*block = 1300;
+	else
+		return -EINVAL;
+	return 0;
+}
+
+/*
+ * Item 6: Log block allocation, mapping & descriptors.
+ */
+
+static void test_next_log_block_advance_wrap_and_full_lap(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	unsigned long long blk;
+	unsigned int i;
+
+	/* 1. Mid-log advance and direct wrap at j_last -> j_first. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_head = 2046;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_CYCLE_RECORD | JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 2046UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 1983UL);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_next_log_block(fx->journal, &blk), 0);
+	KUNIT_EXPECT_EQ(test, blk, 2046ULL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 2047UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 1982UL);
+
+	/* Allocating j_last - 1 wraps j_head to j_first (65). */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_next_log_block(fx->journal, &blk), 0);
+	KUNIT_EXPECT_EQ(test, blk, 2047ULL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 65UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 1981UL);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_next_log_block(fx->journal, &blk), 0);
+	KUNIT_EXPECT_EQ(test, blk, 65ULL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 66UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 1980UL);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/*
+	 * 2. Full lap around a 1023-block log ring [1, 1024), reclaiming tail
+	 * halfway through so j_free stays above J_ASSERT(j_free > 1).
+	 */
+	disk = jbd2_test_disk_create(test, 1024, 1024, 0);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk, 0, 1024);
+	jbd2_test_sb_params_default(&p, 1024, true);
+	p.s_maxlen = 1024;
+	jbd2_test_format(disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	for (i = 0; i < 500; i++) {
+		KUNIT_ASSERT_EQ(test,
+				jbd2_journal_next_log_block(fx->journal, &blk),
+				0);
+		KUNIT_EXPECT_EQ(test, blk, (unsigned long long)(1 + i));
+	}
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 501UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 523UL);
+
+	jbd2_update_log_tail(fx->journal, fx->journal->j_tail_sequence + 1, 501);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 1023UL);
+
+	for (i = 0; i < 523; i++) {
+		KUNIT_ASSERT_EQ(test,
+				jbd2_journal_next_log_block(fx->journal, &blk),
+				0);
+		KUNIT_EXPECT_EQ(test, blk, (unsigned long long)(501 + i));
+	}
+	/* Wrapped cleanly back to j_first (1) after full 1023-block lap. */
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 1UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 500UL);
+
+	KUNIT_ASSERT_EQ(test, jbd2_journal_next_log_block(fx->journal, &blk), 0);
+	KUNIT_EXPECT_EQ(test, blk, 1ULL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 2UL);
+}
+
+static void test_journal_bmap_identity_and_custom_cb(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	unsigned long long pblk;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* Identity map when j_inode == NULL && j_bmap == NULL. */
+	pblk = 0;
+	KUNIT_EXPECT_EQ(test, jbd2_journal_bmap(fx->journal, 65, &pblk), 0);
+	KUNIT_EXPECT_EQ(test, pblk, 65ULL);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_bmap(fx->journal, 2047, &pblk), 0);
+	KUNIT_EXPECT_EQ(test, pblk, 2047ULL);
+
+	/* Custom j_bmap callback success. */
+	fx->journal->j_bmap = bmap_offset_100_cb;
+	pblk = 0;
+	KUNIT_EXPECT_EQ(test, jbd2_journal_bmap(fx->journal, 65, &pblk), 0);
+	KUNIT_EXPECT_EQ(test, pblk, 165ULL);
+	KUNIT_EXPECT_FALSE(test, is_journal_aborted(fx->journal));
+
+	/* Custom j_bmap error propagates without modifying *retp or aborting. */
+	fx->journal->j_bmap = bmap_fail_enoent_cb;
+	pblk = 0xfeedfaceULL;
+	KUNIT_EXPECT_EQ(test, jbd2_journal_bmap(fx->journal, 65, &pblk),
+			-ENOENT);
+	KUNIT_EXPECT_EQ(test, pblk, 0xfeedfaceULL);
+	KUNIT_EXPECT_FALSE(test, is_journal_aborted(fx->journal));
+
+	fx->journal->j_bmap = NULL;
+}
+
+static void test_get_descriptor_buffer_and_bmap_failure(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct buffer_head *pre_bh, *bh1, *bh2, *bh_fail;
+	journal_header_t *hdr;
+	transaction_t *txn;
+	handle_t *handle;
+	int credits_before;
+	unsigned long expected_blk;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 14;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* Pre-populate target block in cache to prove it gets zeroed. */
+	expected_blk = fx->journal->j_head;
+	pre_bh = __getblk(fx->j_disk->bdev, expected_blk, 1024);
+	KUNIT_ASSERT_NOT_NULL(test, pre_bh);
+	memset(pre_bh->b_data, 0xaa, 1024);
+	brelse(pre_bh);
+
+	handle = jbd2_journal_start(fx->journal, 4);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+	txn = handle->h_transaction;
+
+	credits_before = atomic_read(&txn->t_outstanding_credits);
+	bh1 = jbd2_journal_get_descriptor_buffer(txn, JBD2_DESCRIPTOR_BLOCK);
+	KUNIT_EXPECT_NOT_NULL(test, bh1);
+	if (bh1) {
+		hdr = (journal_header_t *)bh1->b_data;
+		KUNIT_EXPECT_EQ(test, (u64)bh1->b_blocknr, (u64)expected_blk);
+		KUNIT_EXPECT_PTR_EQ(test, bh1->b_bdev, fx->j_disk->bdev);
+		KUNIT_EXPECT_TRUE(test, buffer_uptodate(bh1));
+		KUNIT_EXPECT_FALSE(test, buffer_locked(bh1));
+		KUNIT_EXPECT_EQ(test, atomic_read(&txn->t_outstanding_credits),
+				credits_before - 1);
+		KUNIT_EXPECT_EQ(test, be32_to_cpu(hdr->h_magic),
+				(u32)JBD2_MAGIC_NUMBER);
+		KUNIT_EXPECT_EQ(test, be32_to_cpu(hdr->h_blocktype),
+				(u32)JBD2_DESCRIPTOR_BLOCK);
+		KUNIT_EXPECT_EQ(test, be32_to_cpu(hdr->h_sequence), 15U);
+		KUNIT_EXPECT_NULL(test,
+				  memchr_inv(bh1->b_data + sizeof(*hdr), 0,
+					     1024 - sizeof(*hdr)));
+		brelse(bh1);
+		atomic_inc(&txn->t_outstanding_credits);
+	}
+
+	/* Verify a second block type (revoke descriptor) as well. */
+	credits_before = atomic_read(&txn->t_outstanding_credits);
+	bh2 = jbd2_journal_get_descriptor_buffer(txn, JBD2_REVOKE_BLOCK);
+	KUNIT_EXPECT_NOT_NULL(test, bh2);
+	if (bh2) {
+		hdr = (journal_header_t *)bh2->b_data;
+		KUNIT_EXPECT_EQ(test, (u64)bh2->b_blocknr,
+				(u64)(expected_blk + 1));
+		KUNIT_EXPECT_EQ(test, atomic_read(&txn->t_outstanding_credits),
+				credits_before - 1);
+		KUNIT_EXPECT_EQ(test, be32_to_cpu(hdr->h_blocktype),
+				(u32)JBD2_REVOKE_BLOCK);
+		KUNIT_EXPECT_EQ(test, be32_to_cpu(hdr->h_sequence), 15U);
+		brelse(bh2);
+		atomic_inc(&txn->t_outstanding_credits);
+	}
+
+	/* Failing j_bmap returns NULL without decrementing credits or abort. */
+	fx->journal->j_bmap = bmap_fail_eio_cb;
+	credits_before = atomic_read(&txn->t_outstanding_credits);
+	bh_fail = jbd2_journal_get_descriptor_buffer(txn,
+						     JBD2_DESCRIPTOR_BLOCK);
+	fx->journal->j_bmap = NULL;
+	KUNIT_EXPECT_NULL(test, bh_fail);
+	KUNIT_EXPECT_EQ(test, atomic_read(&txn->t_outstanding_credits),
+			credits_before);
+	KUNIT_EXPECT_FALSE(test, is_journal_aborted(fx->journal));
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+}
+
+static void test_descriptor_block_csum_set(struct kunit *test)
+{
+	static const u32 incompat_modes[] = {
+		0,
+		JBD2_FEATURE_INCOMPAT_CSUM_V2,
+		JBD2_FEATURE_INCOMPAT_CSUM_V3,
+	};
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct buffer_head *bh;
+	struct jbd2_journal_block_tail *tail;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(incompat_modes); i++) {
+		fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+		jbd2_test_sb_params_default(&p, 1024, false);
+		p.s_feature_incompat = incompat_modes[i];
+		if (!incompat_modes[i])
+			p.s_feature_compat = JBD2_FEATURE_COMPAT_CHECKSUM;
+		jbd2_test_format(fx->j_disk, &p);
+
+		KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+		KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+		bh = __getblk(fx->j_disk->bdev, JBD2_TEST_SINGLE_JFIRST, 1024);
+		KUNIT_ASSERT_NOT_NULL(test, bh);
+		memset(bh->b_data, 0x3c, 1024);
+		tail = (struct jbd2_journal_block_tail *)(bh->b_data + 1024 -
+							  sizeof(*tail));
+		tail->t_checksum = cpu_to_be32(0x12345678U);
+
+		jbd2_descriptor_block_csum_set(fx->journal, bh);
+
+		if (!incompat_modes[i]) {
+			KUNIT_EXPECT_EQ(test, be32_to_cpu(tail->t_checksum),
+					0x12345678U);
+		} else {
+			__be32 want = jbd2_test_block_tail_csum(p.uuid,
+								bh->b_data,
+								1024);
+
+			KUNIT_EXPECT_NE(test, be32_to_cpu(tail->t_checksum),
+					0x12345678U);
+			KUNIT_EXPECT_EQ(test, be32_to_cpu(tail->t_checksum),
+					be32_to_cpu(want));
+		}
+
+		brelse(bh);
+		KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+	}
+}
+
+/*
+ * Item 7: Log tail.
+ */
+
+static void sync_fs_block(struct kunit *test, struct jbd2_test_disk *d, u64 blk)
+{
+	struct buffer_head *bh;
+
+	bh = __getblk(d->bdev, blk, d->blocksize);
+	KUNIT_ASSERT_NOT_NULL(test, bh);
+	KUNIT_EXPECT_EQ(test, sync_dirty_buffer(bh), 0);
+	brelse(bh);
+}
+
+static void test_get_log_tail_priority_and_wrap(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct shrink_control sc = { .gfp_mask = GFP_KERNEL, .nr_to_scan = 1 };
+	handle_t *handle;
+	tid_t tid;
+	unsigned long blk;
+
+	/* 1. Priority: checkpoint > running > idle j_transaction_sequence. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 10;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* Idle fresh load: tail == j_transaction_sequence (11) -> 0. */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_log_tail(fx->journal, &tid, &blk),
+			0);
+	KUNIT_EXPECT_EQ(test, tid, 11U);
+	KUNIT_EXPECT_EQ(test, blk, 65UL);
+
+	/* Commit Tx 11 (log blocks 65..67) and Tx 12 (log blocks 68..70). */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x11), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_ASSERT_TRUE(test, wait_for_stats_tid(fx->journal, 1));
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 11, 0x22), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_ASSERT_TRUE(test, wait_for_stats_tid(fx->journal, 2));
+
+	/* Start running Tx 13 (leave uncommitted after stopping handle). */
+	handle = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+
+	/* Oldest checkpoint Tx 11 wins over Tx 12 and running Tx 13. */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_log_tail(fx->journal, &tid, &blk),
+			0);
+	KUNIT_EXPECT_EQ(test, tid, 11U);
+	KUNIT_EXPECT_EQ(test, blk, 65UL);
+
+	/* Drop checkpoint Tx 11 -> checkpoint Tx 12 wins over running Tx 13. */
+	sync_fs_block(test, fx->fs_disk, 10);
+	cond_resched();
+	sc.nr_to_scan = 1;
+	KUNIT_EXPECT_EQ(test,
+			fx->journal->j_shrinker->scan_objects(fx->journal->j_shrinker,
+							      &sc),
+			1UL);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_log_tail(fx->journal, &tid, &blk),
+			1);
+	KUNIT_EXPECT_EQ(test, tid, 12U);
+	KUNIT_EXPECT_EQ(test, blk, 68UL);
+
+	/* Drop checkpoint Tx 12 -> running Tx 13 wins over j_transaction_sequence (14). */
+	sync_fs_block(test, fx->fs_disk, 11);
+	cond_resched();
+	sc.nr_to_scan = 1;
+	KUNIT_EXPECT_EQ(test,
+			fx->journal->j_shrinker->scan_objects(fx->journal->j_shrinker,
+							      &sc),
+			1UL);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_log_tail(fx->journal, &tid, &blk),
+			1);
+	KUNIT_EXPECT_EQ(test, tid, 13U);
+	KUNIT_EXPECT_EQ(test, blk, 71UL);
+
+	/* Commit empty Tx 13 -> idle branch returns j_transaction_sequence (14). */
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_ASSERT_TRUE(test, wait_for_stats_tid(fx->journal, 3));
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_log_tail(fx->journal, &tid, &blk),
+			1);
+	KUNIT_EXPECT_EQ(test, tid, 14U);
+	KUNIT_EXPECT_EQ(test, blk, 72UL);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/* 2. tid_gt across 32-bit TID wraparound (0xffffffff -> 0 -> 1). */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 0xfffffffeU;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail_sequence, 0xffffffffU);
+
+	handle = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_log_tail(fx->journal, &tid, &blk),
+			1);
+	KUNIT_EXPECT_EQ(test, tid, 0U);
+	KUNIT_EXPECT_EQ(test, blk, 66UL);
+
+	handle = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_get_log_tail(fx->journal, &tid, &blk),
+			1);
+	KUNIT_EXPECT_EQ(test, tid, 1U);
+	KUNIT_EXPECT_EQ(test, blk, 67UL);
+}
+
+static void test_update_log_tail_forward_wrap_nomove_and_err(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	journal_superblock_t *disk_sb;
+	unsigned long long blk;
+	unsigned long tail_before, free_before;
+	tid_t seq_before;
+	int i, ret;
+
+	/* 1. Forward advance, no-move, stale-tid filter, and SB write error. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 10;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	for (i = 0; i < 10; i++)
+		KUNIT_ASSERT_EQ(test,
+				jbd2_journal_next_log_block(fx->journal, &blk),
+				0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 75UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 1973UL);
+
+	jbd2_test_io_log_reset(fx->j_disk);
+	mutex_lock_io(&fx->journal->j_checkpoint_mutex);
+	ret = __jbd2_update_log_tail(fx->journal, 12, 75);
+	mutex_unlock(&fx->journal->j_checkpoint_mutex);
+
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 75UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail_sequence, 12U);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 1983UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FLUSHED, 0UL);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_io_log_has(fx->j_disk, JBD2_IO_WRITE, true,
+					       64, REQ_FUA, true));
+	disk_sb = (journal_superblock_t *)jbd2_test_block(fx->j_disk, 64);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_sequence), 12U);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_start), 75U);
+
+	/* No-move (block == j_tail) frees 0 blocks and advances sequence. */
+	mutex_lock_io(&fx->journal->j_checkpoint_mutex);
+	ret = __jbd2_update_log_tail(fx->journal, 13, 75);
+	mutex_unlock(&fx->journal->j_checkpoint_mutex);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 75UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail_sequence, 13U);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 1983UL);
+
+	/* jbd2_update_log_tail() ignores stale tid <= j_tail_sequence. */
+	jbd2_test_io_log_reset(fx->j_disk);
+	jbd2_update_log_tail(fx->journal, 13, 80);
+	jbd2_update_log_tail(fx->journal, 12, 80);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_WRITE, true),
+			0U);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 75UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail_sequence, 13U);
+
+	/* Newer tid passes jbd2_update_log_tail() and writes superblock. */
+	for (i = 0; i < 5; i++)
+		KUNIT_ASSERT_EQ(test,
+				jbd2_journal_next_log_block(fx->journal, &blk),
+				0);
+	jbd2_update_log_tail(fx->journal, 14, 80);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_WRITE, true),
+			1U);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 80UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail_sequence, 14U);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 1983UL);
+
+	/* Injected SB write error leaves j_tail, j_free, j_tail_sequence intact. */
+	for (i = 0; i < 4; i++)
+		KUNIT_ASSERT_EQ(test,
+				jbd2_journal_next_log_block(fx->journal, &blk),
+				0);
+	tail_before = fx->journal->j_tail;
+	free_before = fx->journal->j_free;
+	seq_before = fx->journal->j_tail_sequence;
+
+	KUNIT_ASSERT_GE(test,
+			jbd2_test_fault_add_write(fx->j_disk, JBD2_IO_WRITE,
+						  true, 64, 64, 0,
+						  BLK_STS_IOERR),
+			0);
+	mutex_lock_io(&fx->journal->j_checkpoint_mutex);
+	ret = __jbd2_update_log_tail(fx->journal, seq_before + 1, 84);
+	mutex_unlock(&fx->journal->j_checkpoint_mutex);
+
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, tail_before);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, free_before);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail_sequence, seq_before);
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), -EIO);
+
+	/* 2. Wrapped tail advance (block < j_tail) across ring end + TID wrap. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 0xfffffffeU;
+	p.s_head = 2040;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_CYCLE_RECORD | JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 2040UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail_sequence, 0xffffffffU);
+
+	for (i = 0; i < 20; i++)
+		KUNIT_ASSERT_EQ(test,
+				jbd2_journal_next_log_block(fx->journal, &blk),
+				0);
+	/* 8 blocks (2040..2047) + 12 blocks (65..76) -> j_head == 77. */
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 77UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 1963UL);
+
+	/* Stale TID before wrap is ignored; wrapped TID 0 advances tail. */
+	jbd2_test_io_log_reset(fx->j_disk);
+	jbd2_update_log_tail(fx->journal, 0xfffffffeU, 77);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_WRITE, true),
+			0U);
+
+	jbd2_update_log_tail(fx->journal, 0U, 77);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 77UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail_sequence, 0U);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 1983UL);
+}
+
+static void test_mark_journal_empty_fields_and_fc_preservation(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	journal_superblock_t *disk_sb;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 10;
+	p.s_num_fc_blks = 16;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x51), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FLUSHED, 0UL);
+
+	KUNIT_ASSERT_EQ(test, jbd2_journal_flush(fx->journal, 0), 0);
+	KUNIT_EXPECT_NE(test, fx->journal->j_flags & JBD2_FLUSHED, 0UL);
+	KUNIT_EXPECT_TRUE(test, jbd2_has_feature_fast_commit(fx->journal));
+
+	disk_sb = (journal_superblock_t *)jbd2_test_block(fx->j_disk, 64);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_start), 0U);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_sequence), 12U);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_head), 68U);
+	KUNIT_EXPECT_EQ(test,
+			be32_to_cpu(disk_sb->s_feature_incompat) &
+			JBD2_FEATURE_INCOMPAT_FAST_COMMIT,
+			0U);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_checksum),
+			be32_to_cpu(jbd2_test_sb_csum(disk_sb)));
+
+	/* Second flush on an already-empty journal writes nothing. */
+	jbd2_test_io_log_reset(fx->j_disk);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_flush(fx->journal, 0), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_WRITE, true),
+			0U);
+}
+
+/*
+ * Prepare a separate-disk journal where 1 transaction has been committed,
+ * checkpointed, and its tail advanced so on-disk s_start == j_head != 0 while
+ * j_tail == j_head and j_checkpoint_transactions == NULL.  The next
+ * jbd2_journal_flush() or jbd2_journal_destroy() therefore reaches
+ * jbd2_mark_journal_empty() directly without any prior SB write.
+ */
+static struct jbd2_test_fx *
+setup_clean_tail_nonzero_s_start(struct kunit *test, unsigned int j_disk_flags)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct shrink_control sc = { .gfp_mask = GFP_KERNEL, .nr_to_scan = 16 };
+	journal_superblock_t *disk_sb;
+
+	fx = jbd2_test_fx_create(test, 1024, true, j_disk_flags, 0);
+	jbd2_test_sb_params_default(&p, 1024, true);
+	p.s_sequence = 10;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x44), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_ASSERT_TRUE(test, wait_for_stats_tid(fx->journal, 1));
+
+	sync_blockdev(fx->fs_disk->bdev);
+	cond_resched();
+	KUNIT_ASSERT_EQ(test,
+			fx->journal->j_shrinker->scan_objects(fx->journal->j_shrinker,
+							      &sc),
+			1UL);
+	KUNIT_ASSERT_NULL(test, fx->journal->j_checkpoint_transactions);
+
+	jbd2_update_log_tail(fx->journal, fx->journal->j_transaction_sequence,
+			     fx->journal->j_head);
+	disk_sb = (journal_superblock_t *)jbd2_test_block(fx->j_disk, 0);
+	KUNIT_ASSERT_EQ(test, be32_to_cpu(disk_sb->s_start), 4U);
+	return fx;
+}
+
+static void test_mark_empty_flush_sb_write_error(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	journal_superblock_t *disk_sb;
+
+	jbd2_test_known_bug(test,
+			    "jbd2_mark_journal_empty() ignores jbd2_write_superblock() failure and sets JBD2_FLUSHED");
+
+	fx = setup_clean_tail_nonzero_s_start(test, 0);
+	KUNIT_ASSERT_GE(test,
+			jbd2_test_fault_add_write(fx->j_disk, JBD2_IO_WRITE,
+						  true, 0, 0, 0, BLK_STS_IOERR),
+			0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_flush(fx->journal, 0), -EIO);
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FLUSHED, 0UL);
+	disk_sb = (journal_superblock_t *)jbd2_test_block(fx->j_disk, 0);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_start), 4U);
+}
+
+/*
+ * Item 8: Commit requests, waiting & data-barrier predicate (non-pause-gate).
+ */
+
+static void test_log_start_commit_paths_and_wrap(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	handle_t *handle;
+	tid_t tid;
+	int ret;
+
+	/* 1. Older TID, impossible future TID, running TID, already requested. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 10;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_request, 10U);
+
+	/* Equal and older TIDs return 0 without warning. */
+	KUNIT_EXPECT_EQ(test, jbd2_log_start_commit(fx->journal, 10U), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_log_start_commit(fx->journal, 9U), 0);
+
+	/* Impossible future TID without running txn triggers WARN_ONCE -> 0. */
+	kunit_warning_suppress(test) {
+		ret = jbd2_log_start_commit(fx->journal, 20U);
+	}
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_request, 10U);
+
+	/* Hold handle open so kjournald2 waits while we check already-requested. */
+	handle = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+	tid = handle->h_transaction->t_tid;
+	KUNIT_EXPECT_EQ(test, tid, 11U);
+	KUNIT_EXPECT_EQ(test, jbd2_log_start_commit(fx->journal, tid), 1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_request, 11U);
+	KUNIT_EXPECT_EQ(test, jbd2_log_start_commit(fx->journal, tid), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_log_start_commit(fx->journal, tid - 1), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_log_wait_commit(fx->journal, tid), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_sequence, 11U);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/* 2. TID wraparound across 0xffffffff -> 0. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 0xfffffffeU;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	handle = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+	tid = handle->h_transaction->t_tid;
+	KUNIT_EXPECT_EQ(test, tid, 0xffffffffU);
+	KUNIT_EXPECT_EQ(test, jbd2_log_start_commit(fx->journal, 0xffffffffU),
+			1);
+	KUNIT_EXPECT_EQ(test, jbd2_log_start_commit(fx->journal, 0xffffffffU),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_log_wait_commit(fx->journal, 0xffffffffU), 0);
+
+	handle = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+	tid = handle->h_transaction->t_tid;
+	KUNIT_EXPECT_EQ(test, tid, 0U);
+	KUNIT_EXPECT_EQ(test, jbd2_log_start_commit(fx->journal, 0xffffffffU),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_log_start_commit(fx->journal, 0U), 1);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_log_wait_commit(fx->journal, 0U), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_sequence, 0U);
+}
+
+static void
+test_journal_start_commit_running_idle_and_null_ptid(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	handle_t *handle;
+	tid_t tid;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 5;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* Idle: returns 0, leaves *ptid untouched, tolerates NULL ptid. */
+	tid = 0xdeadbeefU;
+	KUNIT_EXPECT_EQ(test, jbd2_journal_start_commit(fx->journal, &tid), 0);
+	KUNIT_EXPECT_EQ(test, tid, 0xdeadbeefU);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_start_commit(fx->journal, NULL), 0);
+
+	/* Running with non-NULL ptid. */
+	handle = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+	tid = 0;
+	KUNIT_EXPECT_EQ(test, jbd2_journal_start_commit(fx->journal, &tid), 1);
+	KUNIT_EXPECT_EQ(test, tid, 6U);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_request, 6U);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_log_wait_commit(fx->journal, 6U), 0);
+
+	/* Running with NULL ptid. */
+	handle = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+	KUNIT_EXPECT_EQ(test, jbd2_journal_start_commit(fx->journal, NULL), 1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_request, 7U);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_log_wait_commit(fx->journal, 7U), 0);
+}
+
+static void test_force_commit_and_nested(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	handle_t *handle;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 1;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* Idle: both return 0 and commit nothing. */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit_nested(fx->journal), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_sequence, 1U);
+
+	/* Running txn: force_commit maps progress to 0. */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x11), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_sequence, 2U);
+
+	/* Running txn without active handle: force_commit_nested returns 1. */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 11, 0x22), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit_nested(fx->journal), 1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_sequence, 3U);
+
+	/*
+	 * With an active current->journal_info handle, _nested skips the
+	 * running transaction without deadlocking and returns 0.
+	 */
+	handle = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit_nested(fx->journal), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_sequence, 3U);
+	KUNIT_EXPECT_NOT_NULL(test, fx->journal->j_running_transaction);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit_nested(fx->journal), 1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_sequence, 4U);
+
+	/* Aborted commit: _nested maps negative -EIO to 0 (ret > 0 == 0). */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 12, 0x33), 0);
+	KUNIT_ASSERT_GE(test,
+			jbd2_test_fault_add_write(fx->j_disk, JBD2_IO_WRITE,
+						  true, JBD2_TEST_SINGLE_JFIRST,
+						  JBD2_TEST_SINGLE_JMAXLEN - 1,
+						  0, BLK_STS_IOERR),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit_nested(fx->journal), 0);
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), -EIO);
+
+	/* Aborted commit: force_commit propagates negative -EIO. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_format(fx->j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 13, 0x44), 0);
+	KUNIT_ASSERT_GE(test,
+			jbd2_test_fault_add_write(fx->j_disk, JBD2_IO_WRITE,
+						  true, JBD2_TEST_SINGLE_JFIRST,
+						  JBD2_TEST_SINGLE_JMAXLEN - 1,
+						  0, BLK_STS_IOERR),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_force_commit(fx->journal), -EIO);
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
+}
+
+static void test_log_wait_commit_committed_and_aborted(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 7;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* Already committed TID returns 0 immediately. */
+	KUNIT_EXPECT_EQ(test, jbd2_log_wait_commit(fx->journal, 7U), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_log_wait_commit(fx->journal, 6U), 0);
+
+	/* Started running txn waits cleanly and returns 0. */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x42), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_log_start_commit(fx->journal, 8U), 1);
+	KUNIT_EXPECT_EQ(test, jbd2_log_wait_commit(fx->journal, 8U), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_sequence, 8U);
+
+	/* Aborted journal returns -EIO even for an already-committed TID. */
+	jbd2_journal_abort(fx->journal, -EIO);
+	KUNIT_EXPECT_EQ(test, jbd2_log_wait_commit(fx->journal, 8U), -EIO);
+}
+
+static void test_complete_transaction_and_committed_wrap(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 0xfffffffeU;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* Stale vs future TIDs before wrap. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_transaction_committed(fx->journal, 0xfffffffeU),
+			1);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_transaction_committed(fx->journal, 0xfffffffdU),
+			1);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_transaction_committed(fx->journal, 0xffffffffU),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_transaction_committed(fx->journal, 0U), 0);
+
+	/* Completing stale or non-existent idle TID returns 0 without commit. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_complete_transaction(fx->journal, 0xfffffffeU), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_complete_transaction(fx->journal, 5U), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_sequence, 0xfffffffeU);
+
+	/* Running TID 0xffffffff completes cleanly. */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0xaa), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_transaction_committed(fx->journal, 0xffffffffU),
+			0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_complete_transaction(fx->journal, 0xffffffffU), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_transaction_committed(fx->journal, 0xffffffffU),
+			1);
+	KUNIT_EXPECT_EQ(test, jbd2_transaction_committed(fx->journal, 0U), 0);
+
+	/* Wrapped running TID 0 completes cleanly. */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 11, 0xbb), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_complete_transaction(fx->journal, 0U), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_transaction_committed(fx->journal, 0U), 1);
+	KUNIT_EXPECT_EQ(test, jbd2_transaction_committed(fx->journal, 1U), 0);
+
+	/* Repeating complete on now-stale TID 0 is a no-op returning 0. */
+	KUNIT_EXPECT_EQ(test, jbd2_complete_transaction(fx->journal, 0U), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_sequence, 0U);
+}
+
+static void test_trans_will_send_data_barrier_non_committing(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	transaction_t *txn;
+	handle_t *handle;
+	int ret;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 10;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* 1. !JBD2_BARRIER always returns 0 without setting t_need_data_flush. */
+	write_lock(&fx->journal->j_state_lock);
+	fx->journal->j_flags &= ~JBD2_BARRIER;
+	write_unlock(&fx->journal->j_state_lock);
+	handle = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+	txn = handle->h_transaction;
+	KUNIT_EXPECT_EQ(test,
+			jbd2_trans_will_send_data_barrier(fx->journal,
+							  txn->t_tid),
+			0);
+	KUNIT_EXPECT_EQ(test, txn->t_need_data_flush, 0);
+
+	/* 2. With JBD2_BARRIER: committed TID returns 0. */
+	write_lock(&fx->journal->j_state_lock);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	write_unlock(&fx->journal->j_state_lock);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_trans_will_send_data_barrier(fx->journal, 10U), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_trans_will_send_data_barrier(fx->journal, 9U), 0);
+
+	/* 3. Running TID sets t_need_data_flush = 1 and returns 1. */
+	KUNIT_EXPECT_EQ(test,
+			jbd2_trans_will_send_data_barrier(fx->journal,
+							  txn->t_tid),
+			1);
+	KUNIT_EXPECT_EQ(test, txn->t_need_data_flush, 1);
+
+	/* 4. Unknown future TID while a different txn is running -> WARN + 0. */
+	kunit_warning_suppress(test) {
+		ret = jbd2_trans_will_send_data_barrier(fx->journal,
+							txn->t_tid + 5);
+	}
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+
+	/* Commit Tx 11 so journal is idle, then test unknown future TID -> 0. */
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	kunit_warning_suppress(test) {
+		ret = jbd2_trans_will_send_data_barrier(fx->journal, 99U);
+	}
+	KUNIT_EXPECT_EQ(test, ret, 0);
+}
+
+/*
+ * Item 9: Abort, errno & superblock write.
+ */
+
+static void test_abort_precedence_and_sb_errno(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	journal_superblock_t *disk_sb;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 3;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* Create a running transaction so first abort kicks off its commit. */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x2a), 0);
+	KUNIT_ASSERT_NOT_NULL(test, fx->journal->j_running_transaction);
+
+	jbd2_journal_abort(fx->journal, -EIO);
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
+	KUNIT_EXPECT_EQ(test, fx->journal->j_errno, -EIO);
+	KUNIT_EXPECT_EQ(test, jbd2_log_wait_commit(fx->journal, 4U), -EIO);
+	KUNIT_ASSERT_TRUE(test, wait_for_stats_tid(fx->journal, 1));
+	KUNIT_EXPECT_EQ(test, fx->journal->j_commit_sequence, 4U);
+
+	disk_sb = (journal_superblock_t *)jbd2_test_block(fx->j_disk, 64);
+	KUNIT_EXPECT_EQ(test, (int)be32_to_cpu(disk_sb->s_errno), -EIO);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_checksum),
+			be32_to_cpu(jbd2_test_sb_csum(disk_sb)));
+
+	/* Second abort with non-ESHUTDOWN does not overwrite -EIO or write SB. */
+	jbd2_test_io_log_reset(fx->j_disk);
+	jbd2_journal_abort(fx->journal, -ENOMEM);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_errno, -EIO);
+	KUNIT_EXPECT_EQ(test, (int)be32_to_cpu(disk_sb->s_errno), -EIO);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_WRITE, true),
+			0U);
+
+	/* Subsequent abort with -ESHUTDOWN overwrites j_errno and writes s_errno=0. */
+	jbd2_test_io_log_reset(fx->j_disk);
+	jbd2_journal_abort(fx->journal, -ESHUTDOWN);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_errno, -ESHUTDOWN);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_errno), 0U);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_io_log_has(fx->j_disk, JBD2_IO_WRITE, true,
+					       64, REQ_FUA, true));
+
+	/* Repeated -ESHUTDOWN is a no-op (no second SB write). */
+	jbd2_test_io_log_reset(fx->j_disk);
+	jbd2_journal_abort(fx->journal, -ESHUTDOWN);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_WRITE, true),
+			0U);
+}
+
+static void test_errno_ack_clear_and_reopen_persistence(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	journal_superblock_t *disk_sb;
+	handle_t *handle;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* Non-aborted, no error. */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_errno(fx->journal), 0);
+	jbd2_journal_ack_err(fx->journal);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_ACK_ERR, 0UL);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_clear_err(fx->journal), 0);
+
+	/* Aborted: errno and clear_err return -EROFS; ack_err sets flag. */
+	jbd2_journal_abort(fx->journal, -EIO);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_errno(fx->journal), -EROFS);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_clear_err(fx->journal), -EROFS);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_errno, -EIO);
+	jbd2_journal_ack_err(fx->journal);
+	KUNIT_EXPECT_NE(test, fx->journal->j_flags & JBD2_ACK_ERR, 0UL);
+
+	/* Close, flush/invalidate cache, and reopen: s_errno persists on disk. */
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), -EIO);
+	sync_blockdev(fx->j_disk->bdev);
+	invalidate_bdev(fx->j_disk->bdev);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_FALSE(test, is_journal_aborted(fx->journal));
+	KUNIT_EXPECT_EQ(test, jbd2_journal_errno(fx->journal), -EIO);
+
+	/* New handle blocked with -EROFS until error is acked or cleared. */
+	handle = jbd2_journal_start(fx->journal, 1);
+	KUNIT_EXPECT_TRUE(test, IS_ERR(handle));
+	if (IS_ERR(handle))
+		KUNIT_EXPECT_EQ(test, PTR_ERR(handle), -EROFS);
+	else
+		jbd2_journal_stop(handle);
+
+	/* Acking lets handles start while preserving j_errno. */
+	jbd2_journal_ack_err(fx->journal);
+	KUNIT_EXPECT_NE(test, fx->journal->j_flags & JBD2_ACK_ERR, 0UL);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_errno(fx->journal), -EIO);
+	handle = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+
+	/* Clearing resets j_errno and update_sb_errno persists 0 to disk. */
+	KUNIT_EXPECT_EQ(test, jbd2_journal_clear_err(fx->journal), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_errno(fx->journal), 0);
+	jbd2_journal_update_sb_errno(fx->journal);
+	disk_sb = (journal_superblock_t *)jbd2_test_block(fx->j_disk, 64);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_errno), 0U);
+}
+
+static void restore_sb_mapped_action(void *arg)
+{
+	struct jbd2_test_fx *fx = arg;
+
+	if (fx && fx->journal_alive && fx->journal && fx->journal->j_sb_buffer)
+		set_buffer_mapped(fx->journal->j_sb_buffer);
+}
+
+static void test_write_superblock_paths(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct buffer_head *sb_bh;
+	bool locked;
+	int ret;
+
+	/* 1. !JBD2_BARRIER strips FUA|PREFLUSH; retry after pre-existing EIO; !mapped. */
+	fx = jbd2_test_fx_create(test, 1024, true, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, true);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test,
+			kunit_add_action_or_reset(test,
+						  restore_sb_mapped_action, fx),
+			0);
+	sb_bh = fx->journal->j_sb_buffer;
+
+	/* Without JBD2_BARRIER, REQ_FUA | REQ_PREFLUSH are stripped. */
+	fx->journal->j_flags &= ~JBD2_BARRIER;
+	jbd2_test_io_log_reset(fx->j_disk);
+	mutex_lock_io(&fx->journal->j_checkpoint_mutex);
+	ret = jbd2_journal_update_sb_log_tail(fx->journal,
+					      fx->journal->j_tail_sequence,
+					      fx->journal->j_tail,
+					      REQ_PREFLUSH | REQ_FUA);
+	mutex_unlock(&fx->journal->j_checkpoint_mutex);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_WRITE, true),
+			1U);
+	KUNIT_EXPECT_FALSE(test,
+			   jbd2_test_io_log_has(fx->j_disk, JBD2_IO_WRITE, true,
+						0, REQ_FUA, true));
+	KUNIT_EXPECT_FALSE(test,
+			   jbd2_test_io_log_has(fx->j_disk, JBD2_IO_WRITE, true,
+						0, REQ_PREFLUSH, true));
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_io_log_has(fx->j_disk, JBD2_IO_WRITE, true,
+					       0, JBD2_JOURNAL_REQ_FLAGS,
+					       true));
+
+	/* With JBD2_BARRIER, REQ_PREFLUSH | REQ_FUA are preserved. */
+	fx->journal->j_flags |= JBD2_BARRIER;
+	jbd2_test_io_log_reset(fx->j_disk);
+	mutex_lock_io(&fx->journal->j_checkpoint_mutex);
+	ret = jbd2_journal_update_sb_log_tail(fx->journal,
+					      fx->journal->j_tail_sequence,
+					      fx->journal->j_tail,
+					      REQ_PREFLUSH | REQ_FUA);
+	mutex_unlock(&fx->journal->j_checkpoint_mutex);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_io_log_has(fx->j_disk, JBD2_IO_WRITE, true,
+					       0, REQ_PREFLUSH | REQ_FUA,
+					       true));
+
+	/* Pre-existing BH_Write_EIO is cleared and retried successfully. */
+	set_buffer_write_io_error(sb_bh);
+	clear_buffer_uptodate(sb_bh);
+	mutex_lock_io(&fx->journal->j_checkpoint_mutex);
+	ret = jbd2_journal_update_sb_log_tail(fx->journal,
+					      fx->journal->j_tail_sequence,
+					      fx->journal->j_tail, REQ_FUA);
+	mutex_unlock(&fx->journal->j_checkpoint_mutex);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_FALSE(test, buffer_write_io_error(sb_bh));
+	KUNIT_EXPECT_TRUE(test, buffer_uptodate(sb_bh));
+	KUNIT_EXPECT_FALSE(test, is_journal_aborted(fx->journal));
+
+	/* !buffer_mapped(j_sb_buffer) returns -EIO with buffer unlocked. */
+	clear_buffer_mapped(sb_bh);
+	mutex_lock_io(&fx->journal->j_checkpoint_mutex);
+	ret = jbd2_journal_update_sb_log_tail(fx->journal,
+					      fx->journal->j_tail_sequence,
+					      fx->journal->j_tail, REQ_FUA);
+	mutex_unlock(&fx->journal->j_checkpoint_mutex);
+	locked = buffer_locked(sb_bh);
+	set_buffer_mapped(sb_bh);
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+	KUNIT_EXPECT_FALSE(test, locked);
+
+	/* Injected SB write failure aborts journal and returns -EIO. */
+	KUNIT_ASSERT_GE(test,
+			jbd2_test_fault_add_write(fx->j_disk, JBD2_IO_WRITE,
+						  true, 0, 0, 0, BLK_STS_IOERR),
+			0);
+	mutex_lock_io(&fx->journal->j_checkpoint_mutex);
+	ret = jbd2_journal_update_sb_log_tail(fx->journal,
+					      fx->journal->j_tail_sequence,
+					      fx->journal->j_tail, REQ_FUA);
+	mutex_unlock(&fx->journal->j_checkpoint_mutex);
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
+	KUNIT_EXPECT_EQ(test, fx->journal->j_errno, -EIO);
+	KUNIT_EXPECT_FALSE(test, buffer_write_io_error(sb_bh));
+	KUNIT_EXPECT_TRUE(test, buffer_uptodate(sb_bh));
+
+	/* Once aborted, update_sb_log_tail exits early with -EIO and 0 writes. */
+	jbd2_test_io_log_reset(fx->j_disk);
+	mutex_lock_io(&fx->journal->j_checkpoint_mutex);
+	ret = jbd2_journal_update_sb_log_tail(fx->journal,
+					      fx->journal->j_tail_sequence,
+					      fx->journal->j_tail, REQ_FUA);
+	mutex_unlock(&fx->journal->j_checkpoint_mutex);
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_WRITE, true),
+			0U);
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), -EIO);
+
+	/* 2. Async fs_dev wb_err aborts journal and returns -EIO. */
+	fx = jbd2_test_fx_create(test, 1024, true, 0, 0);
+	jbd2_test_format(fx->j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	mapping_set_error(fx->fs_disk->bdev->bd_mapping, -EIO);
+	mutex_lock_io(&fx->journal->j_checkpoint_mutex);
+	ret = jbd2_journal_update_sb_log_tail(fx->journal,
+					      fx->journal->j_tail_sequence,
+					      fx->journal->j_tail, REQ_FUA);
+	mutex_unlock(&fx->journal->j_checkpoint_mutex);
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
+}
+
+/*
+ * Item 10: Flush, erase (discard/zeroout), wipe & destroy.
+ */
+
+static void test_flush_basic_and_aborted(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	journal_superblock_t *disk_sb;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 5;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* Leave running txn uncommitted so flush must commit + checkpoint + empty. */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x6b), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 10)[0], (u8)0x00);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_flush(fx->journal, 0), 0);
+	KUNIT_EXPECT_NULL(test, fx->journal->j_running_transaction);
+	KUNIT_EXPECT_NULL(test, fx->journal->j_committing_transaction);
+	KUNIT_EXPECT_NULL(test, fx->journal->j_checkpoint_transactions);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, fx->journal->j_tail);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail_sequence,
+			fx->journal->j_transaction_sequence);
+	KUNIT_EXPECT_NE(test, fx->journal->j_flags & JBD2_FLUSHED, 0UL);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 10)[0], (u8)0x6b);
+
+	disk_sb = (journal_superblock_t *)jbd2_test_block(fx->j_disk, 64);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_start), 0U);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_sequence), 7U);
+
+	/* Aborted journal returns -EIO. */
+	jbd2_journal_abort(fx->journal, -EIO);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_flush(fx->journal, 0), -EIO);
+}
+
+static void test_erase_flag_validation_and_nodiscard(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	/* Disk with discard support: invalid flag combinations -> -EINVAL. */
+	fx = jbd2_test_fx_create(test, 1024, false, JBD2_TEST_DISK_DISCARD, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(fx->j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_flush(fx->journal,
+					   JBD2_JOURNAL_FLUSH_DISCARD |
+					   JBD2_JOURNAL_FLUSH_ZEROOUT),
+			-EINVAL);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_flush(fx->journal, BIT(4)), -EINVAL);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_flush(fx->journal,
+					   JBD2_JOURNAL_FLUSH_DISCARD | BIT(8)),
+			-EINVAL);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/* Disk without discard support: DISCARD -> -EOPNOTSUPP. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_format(fx->j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_flush(fx->journal,
+					   JBD2_JOURNAL_FLUSH_DISCARD),
+			-EOPNOTSUPP);
+}
+
+struct erase_io_summary {
+	u64 starts[8];
+	u32 lens[8];
+	unsigned int nr_erases;
+	unsigned int nr_flushes;
+	int last_erase_idx;
+	int first_flush_idx;
+};
+
+static void collect_erase_io(struct jbd2_test_disk *d, enum jbd2_io_op erase_op,
+			     struct erase_io_summary *s)
+{
+	unsigned long flags;
+	unsigned int i;
+
+	memset(s, 0, sizeof(*s));
+	s->last_erase_idx = -1;
+	s->first_flush_idx = -1;
+
+	spin_lock_irqsave(&d->io_lock, flags);
+	for (i = 0; i < d->io_log_count; i++) {
+		const struct jbd2_io_event *ev = &d->io_log[i];
+
+		if (ev->task != current)
+			continue;
+		if (ev->op == erase_op) {
+			if (s->nr_erases < ARRAY_SIZE(s->starts)) {
+				s->starts[s->nr_erases] = ev->blocknr;
+				s->lens[s->nr_erases] = ev->nr_blocks;
+			}
+			s->nr_erases++;
+			s->last_erase_idx = (int)i;
+		} else if (ev->op == JBD2_IO_FLUSH) {
+			if (s->first_flush_idx < 0)
+				s->first_flush_idx = (int)i;
+			s->nr_flushes++;
+		}
+	}
+	spin_unlock_irqrestore(&d->io_lock, flags);
+}
+
+static void test_erase_contiguous_and_discontiguous_extents(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct erase_io_summary sum;
+	journal_superblock_t *disk_sb;
+
+	/*
+	 * 1. Contiguous coalescing on single disk: FS [0, 64), SB at 64,
+	 * log [65, 2048).  Must erase only [65, 2048) in 1 op + final FLUSH.
+	 */
+	fx = jbd2_test_fx_create(test, 1024, false,
+				 JBD2_TEST_DISK_DISCARD |
+				 JBD2_TEST_DISK_DISCARD_POISON, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x55), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_flush(fx->journal, 0), 0);
+
+	jbd2_test_io_log_reset(fx->j_disk);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_flush(fx->journal,
+					   JBD2_JOURNAL_FLUSH_DISCARD),
+			0);
+	collect_erase_io(fx->j_disk, JBD2_IO_DISCARD, &sum);
+	KUNIT_EXPECT_EQ(test, sum.nr_erases, 1U);
+	KUNIT_EXPECT_EQ(test, sum.starts[0], 65ULL);
+	KUNIT_EXPECT_EQ(test, sum.lens[0], 1983U);
+	KUNIT_EXPECT_EQ(test, sum.nr_flushes, 1U);
+	KUNIT_EXPECT_GT(test, sum.first_flush_idx, sum.last_erase_idx);
+
+	disk_sb = (journal_superblock_t *)jbd2_test_block(fx->j_disk, 64);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_header.h_magic),
+			(u32)JBD2_MAGIC_NUMBER);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 10)[0], (u8)0x55);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->j_disk, 65)[0],
+			(u8)JBD2_TEST_DISCARD_POISON_BYTE);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->j_disk, 2047)[0],
+			(u8)JBD2_TEST_DISCARD_POISON_BYTE);
+
+	/* Contiguous ZEROOUT overwrites poisoned blocks with 0x00 + FLUSH. */
+	jbd2_test_io_log_reset(fx->j_disk);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_flush(fx->journal,
+					   JBD2_JOURNAL_FLUSH_ZEROOUT),
+			0);
+	collect_erase_io(fx->j_disk, JBD2_IO_WRITE_ZEROES, &sum);
+	KUNIT_EXPECT_EQ(test, sum.nr_erases, 1U);
+	KUNIT_EXPECT_EQ(test, sum.starts[0], 65ULL);
+	KUNIT_EXPECT_EQ(test, sum.lens[0], 1983U);
+	KUNIT_EXPECT_EQ(test, sum.nr_flushes, 1U);
+	KUNIT_EXPECT_GT(test, sum.first_flush_idx, sum.last_erase_idx);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_header.h_magic),
+			(u32)JBD2_MAGIC_NUMBER);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->j_disk, 65)[0], (u8)0x00);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->j_disk, 2047)[0], (u8)0x00);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/*
+	 * 2. Discontiguous j_bmap extent splitting (3 extents + gap blocks)
+	 * for both DISCARD and ZEROOUT.
+	 */
+	disk = jbd2_test_disk_create(test, 1024, 2048,
+				     JBD2_TEST_DISK_DISCARD |
+				     JBD2_TEST_DISK_DISCARD_POISON);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk, 0, 1024);
+	jbd2_test_sb_params_default(&p, 1024, true);
+	p.s_maxlen = 1024;
+	jbd2_test_format(disk, &p);
+
+	/* Sentinel byte in gap blocks between physical extents. */
+	memset(jbd2_test_block(disk, 600), 0xab, 1024);
+	memset(jbd2_test_block(disk, 650), 0xab, 1024);
+	memset(jbd2_test_block(disk, 699), 0xab, 1024);
+	memset(jbd2_test_block(disk, 1250), 0xab, 1024);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	fx->journal->j_bmap = bmap_three_extents_cb;
+
+	jbd2_test_io_log_reset(disk);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_flush(fx->journal,
+					   JBD2_JOURNAL_FLUSH_DISCARD),
+			0);
+	collect_erase_io(disk, JBD2_IO_DISCARD, &sum);
+	KUNIT_EXPECT_EQ(test, sum.nr_erases, 3U);
+	KUNIT_EXPECT_EQ(test, sum.starts[0], 100ULL);
+	KUNIT_EXPECT_EQ(test, sum.lens[0], 500U);
+	KUNIT_EXPECT_EQ(test, sum.starts[1], 700ULL);
+	KUNIT_EXPECT_EQ(test, sum.lens[1], 522U);
+	KUNIT_EXPECT_EQ(test, sum.starts[2], 1300ULL);
+	KUNIT_EXPECT_EQ(test, sum.lens[2], 1U);
+	KUNIT_EXPECT_EQ(test, sum.nr_flushes, 1U);
+	KUNIT_EXPECT_GT(test, sum.first_flush_idx, sum.last_erase_idx);
+
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 100)[0],
+			(u8)JBD2_TEST_DISCARD_POISON_BYTE);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 599)[0],
+			(u8)JBD2_TEST_DISCARD_POISON_BYTE);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 700)[0],
+			(u8)JBD2_TEST_DISCARD_POISON_BYTE);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 1221)[0],
+			(u8)JBD2_TEST_DISCARD_POISON_BYTE);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 1300)[0],
+			(u8)JBD2_TEST_DISCARD_POISON_BYTE);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 600)[0], (u8)0xab);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 650)[0], (u8)0xab);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 699)[0], (u8)0xab);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 1250)[0], (u8)0xab);
+
+	jbd2_test_io_log_reset(disk);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_flush(fx->journal,
+					   JBD2_JOURNAL_FLUSH_ZEROOUT),
+			0);
+	collect_erase_io(disk, JBD2_IO_WRITE_ZEROES, &sum);
+	KUNIT_EXPECT_EQ(test, sum.nr_erases, 3U);
+	KUNIT_EXPECT_EQ(test, sum.starts[0], 100ULL);
+	KUNIT_EXPECT_EQ(test, sum.lens[0], 500U);
+	KUNIT_EXPECT_EQ(test, sum.starts[1], 700ULL);
+	KUNIT_EXPECT_EQ(test, sum.lens[1], 522U);
+	KUNIT_EXPECT_EQ(test, sum.starts[2], 1300ULL);
+	KUNIT_EXPECT_EQ(test, sum.lens[2], 1U);
+	KUNIT_EXPECT_EQ(test, sum.nr_flushes, 1U);
+	KUNIT_EXPECT_GT(test, sum.first_flush_idx, sum.last_erase_idx);
+
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 100)[0], (u8)0x00);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 1221)[0], (u8)0x00);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 1300)[0], (u8)0x00);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 600)[0], (u8)0xab);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 1250)[0], (u8)0xab);
+
+	fx->journal->j_bmap = NULL;
+}
+
+static void test_erase_error_propagation(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	fx = jbd2_test_fx_create(test, 1024, true, JBD2_TEST_DISK_DISCARD, 0);
+	jbd2_test_sb_params_default(&p, 1024, true);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	/* 1. Discard error stops before final flush. */
+	jbd2_test_io_log_reset(fx->j_disk);
+	KUNIT_ASSERT_GE(test,
+			jbd2_test_fault_add_write(fx->j_disk, JBD2_IO_DISCARD,
+						  false, 0, 0, 0,
+						  BLK_STS_IOERR),
+			0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_flush(fx->journal,
+					   JBD2_JOURNAL_FLUSH_DISCARD),
+			-EIO);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_FLUSH, true),
+			0U);
+	jbd2_test_fault_clear(fx->j_disk);
+
+	/* 2. Zeroout error stops before final flush. */
+	jbd2_test_io_log_reset(fx->j_disk);
+	KUNIT_ASSERT_GE(test,
+			jbd2_test_fault_add_write(fx->j_disk,
+						  JBD2_IO_WRITE_ZEROES, false,
+						  0, 0, 0, BLK_STS_IOERR),
+			0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_flush(fx->journal,
+					   JBD2_JOURNAL_FLUSH_ZEROOUT),
+			-EIO);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_FLUSH, true),
+			0U);
+	jbd2_test_fault_clear(fx->j_disk);
+
+	/* 3. j_bmap error aborts scan before issuing any discard. */
+	jbd2_test_io_log_reset(fx->j_disk);
+	fx->journal->j_bmap = bmap_fail_at_100_cb;
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_flush(fx->journal,
+					   JBD2_JOURNAL_FLUSH_DISCARD),
+			-EIO);
+	fx->journal->j_bmap = NULL;
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_DISCARD,
+					       true),
+			0U);
+
+	/* 4. Final flush error propagates after discard completes. */
+	jbd2_test_io_log_reset(fx->j_disk);
+	KUNIT_ASSERT_GE(test,
+			jbd2_test_fault_add_write(fx->j_disk, JBD2_IO_FLUSH,
+						  false, 0, 0, 0,
+						  BLK_STS_IOERR),
+			0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_flush(fx->journal,
+					   JBD2_JOURNAL_FLUSH_DISCARD),
+			-EIO);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_DISCARD,
+					       true),
+			1U);
+	jbd2_test_fault_clear(fx->j_disk);
+}
+
+static void test_erase_skips_after_sb_write_error(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	journal_superblock_t *disk_sb;
+
+	jbd2_test_known_bug(test,
+			    "jbd2_journal_flush() runs __jbd2_journal_erase() and returns 0 after jbd2_mark_journal_empty() superblock write failure");
+
+	fx = setup_clean_tail_nonzero_s_start(test, JBD2_TEST_DISK_DISCARD);
+	KUNIT_ASSERT_GE(test,
+			jbd2_test_fault_add_write(fx->j_disk, JBD2_IO_WRITE,
+						  true, 0, 0, 0, BLK_STS_IOERR),
+			0);
+
+	jbd2_test_io_log_reset(fx->j_disk);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_flush(fx->journal,
+					   JBD2_JOURNAL_FLUSH_ZEROOUT),
+			-EIO);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_WRITE_ZEROES,
+					       true),
+			0U);
+	disk_sb = (journal_superblock_t *)jbd2_test_block(fx->j_disk, 0);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_start), 4U);
+}
+
+static void write_dirty_log_txns(struct kunit *test, struct jbd2_test_disk *d,
+				 const struct jbd2_test_sb_params *p,
+				 unsigned int nr_txns, bool corrupt_first)
+{
+	struct jbd2_img_tag tag;
+	u8 *payload;
+	unsigned int i;
+
+	payload = kunit_kzalloc(test, p->blocksize, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, payload);
+
+	for (i = 0; i < nr_txns; i++) {
+		u64 base = p->s_start + (u64)i * 3;
+		u32 tid = p->s_sequence + i;
+
+		memset(payload, (u8)(0xa0 + i), p->blocksize);
+		tag.blocknr = 10 + i;
+		tag.flags = 0;
+		tag.data = payload;
+
+		jbd2_img_write_descriptor(d, base, tid, p->s_feature_incompat,
+					  p->uuid, &tag, 1, false);
+		jbd2_img_write_data(d, base + 1, payload, p->blocksize);
+		jbd2_img_write_commit(d, base + 2, tid, p->s_feature_compat,
+				      p->s_feature_incompat, p->uuid, 100 + i,
+				      0, 0, false, corrupt_first && i == 0);
+	}
+}
+
+static void test_wipe_clean_and_dirty_modes(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	journal_superblock_t *disk_sb;
+
+	/* 1. Clean journal (s_start == 0): wipe(0) and wipe(1) are no-ops. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_start = 0;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	jbd2_test_io_log_reset(fx->j_disk);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_wipe(fx->journal, 0), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_wipe(fx->journal, 1), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_NONE, true),
+			0U);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/* 2. Dirty journal with write = 0: skips recovery, touches no blocks. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 10;
+	p.s_start = 65;
+	jbd2_test_format(fx->j_disk, &p);
+	write_dirty_log_txns(test, fx->j_disk, &p, 2, false);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	jbd2_test_io_log_reset(fx->j_disk);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_wipe(fx->journal, 0), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 0UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_transaction_sequence, 13U);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 71UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FLUSHED, 0UL);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_WRITE, true),
+			0U);
+	disk_sb = (journal_superblock_t *)jbd2_test_block(fx->j_disk, 64);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_start), 65U);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 10)[0], (u8)0x00);
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), -EIO);
+
+	/* 3. Dirty journal with write = 1: marks SB empty and sets JBD2_FLUSHED. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_format(fx->j_disk, &p);
+	write_dirty_log_txns(test, fx->j_disk, &p, 2, false);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	jbd2_test_io_log_reset(fx->j_disk);
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_wipe(fx->journal, 1), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 0UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_transaction_sequence, 13U);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 71UL);
+	KUNIT_EXPECT_NE(test, fx->journal->j_flags & JBD2_FLUSHED, 0UL);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_io_log_has(fx->j_disk, JBD2_IO_WRITE, true,
+					       64, REQ_FUA, true));
+	disk_sb = (journal_superblock_t *)jbd2_test_block(fx->j_disk, 64);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_start), 0U);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_head), 71U);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 10)[0], (u8)0x00);
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), -EIO);
+}
+
+static void test_wipe_nowrite_then_load_no_sb_write(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	jbd2_test_known_bug(test,
+			    "jbd2_journal_wipe(journal, 0) followed by jbd2_journal_load() still writes the superblock");
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 10;
+	p.s_start = 65;
+	jbd2_test_format(fx->j_disk, &p);
+	write_dirty_log_txns(test, fx->j_disk, &p, 1, false);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	jbd2_test_io_log_reset(fx->j_disk);
+
+	KUNIT_ASSERT_EQ(test, jbd2_journal_wipe(fx->journal, 0), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_test_io_log_count(fx->j_disk, JBD2_IO_WRITE, true),
+			0U);
+	KUNIT_EXPECT_NE(test, fx->journal->j_flags & JBD2_FLUSHED, 0UL);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 10)[0], (u8)0x00);
+}
+
+static void test_wipe_then_load_preserves_next_tid(struct kunit *test)
+{
+	static const int write_modes[] = { 1, 0 };
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	int i;
+
+	jbd2_test_known_bug(test,
+			    "jbd2_journal_wipe() followed by jbd2_journal_load() resets j_transaction_sequence to s_sequence + 1");
+
+	for (i = 0; i < ARRAY_SIZE(write_modes); i++) {
+		fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+		jbd2_test_sb_params_default(&p, 1024, false);
+		p.s_sequence = 10;
+		p.s_start = 65;
+		jbd2_test_format(fx->j_disk, &p);
+		write_dirty_log_txns(test, fx->j_disk, &p, 3, false);
+
+		KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+		KUNIT_ASSERT_EQ(test,
+				jbd2_journal_wipe(fx->journal, write_modes[i]),
+				0);
+		KUNIT_EXPECT_EQ(test, fx->journal->j_transaction_sequence, 14U);
+		KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+		KUNIT_EXPECT_EQ(test, fx->journal->j_transaction_sequence, 14U);
+		KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+	}
+}
+
+static void test_wipe_corrupt_commit_then_load_succeeds(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	jbd2_test_known_bug(test,
+			    "j_failed_commit set during jbd2_journal_wipe() scan makes subsequent jbd2_journal_load() fail with -EFSCORRUPTED");
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 10;
+	p.s_start = 65;
+	jbd2_test_format(fx->j_disk, &p);
+	write_dirty_log_txns(test, fx->j_disk, &p, 1, true);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_wipe(fx->journal, 1), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_failed_commit, 0U);
+}
+
+static void test_destroy_normal_aborted_and_checkpoint_err(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	journal_superblock_t *disk_sb;
+
+	/* 1. Normal destroy commits pending txn, checkpoints, bumps s_sequence. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 20;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x77), 0);
+
+	jbd2_test_io_log_reset(fx->j_disk);
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 10)[0], (u8)0x77);
+	disk_sb = (journal_superblock_t *)jbd2_test_block(fx->j_disk, 64);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_start), 0U);
+	/* Tx 21 committed -> j_transaction_sequence=22 -> ++ -> s_sequence=23. */
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_sequence), 23U);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_io_log_has(fx->j_disk, JBD2_IO_WRITE, true,
+					       64, REQ_PREFLUSH | REQ_FUA,
+					       true));
+
+	/* 2. Aborted journal destroy returns -EIO. */
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_format(fx->j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	jbd2_journal_abort(fx->journal, -EIO);
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), -EIO);
+
+	/* 3. Checkpoint write failure returns -EIO and tears down remaining txns. */
+	fx = jbd2_test_fx_create(test, 1024, true, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, true);
+	jbd2_test_format(fx->j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x81), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 11, 0x82), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+
+	KUNIT_ASSERT_GE(test,
+			jbd2_test_fault_add_write(fx->fs_disk, JBD2_IO_WRITE,
+						  true, 10, 10, 0,
+						  BLK_STS_IOERR),
+			0);
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), -EIO);
+	disk_sb = (journal_superblock_t *)jbd2_test_block(fx->j_disk, 0);
+	KUNIT_EXPECT_NE(test, be32_to_cpu(disk_sb->s_start), 0U);
+	KUNIT_EXPECT_EQ(test, (int)be32_to_cpu(disk_sb->s_errno), -EIO);
+}
+
+static void test_destroy_sb_write_error_mark_empty(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	journal_superblock_t *disk_sb;
+
+	jbd2_test_known_bug(test,
+			    "jbd2_journal_destroy() returns 0 when final jbd2_mark_journal_empty() superblock write fails");
+
+	fx = setup_clean_tail_nonzero_s_start(test, 0);
+	KUNIT_ASSERT_GE(test,
+			jbd2_test_fault_add_write(fx->j_disk, JBD2_IO_WRITE,
+						  true, 0, 0, 0, BLK_STS_IOERR),
+			0);
+
+	KUNIT_EXPECT_EQ(test, jbd2_test_close(fx), -EIO);
+	disk_sb = (journal_superblock_t *)jbd2_test_block(fx->j_disk, 0);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_start), 4U);
+}
+
+/*
+ * Item 11: Fast-commit JBD2 APIs (non-2nd-thread).
+ */
+
+static void test_fc_begin_commit_states(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 10;
+	p.s_num_fc_blks = 16;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+
+	/* ts_tid == 0 -> -EINVAL. */
+	KUNIT_EXPECT_EQ(test, jbd2_fc_begin_commit(fx->journal, 11U), -EINVAL);
+
+	/* Perform one full commit -> ts_tid == 1, j_commit_sequence == 11. */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x31), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_ASSERT_TRUE(test, wait_for_stats_tid(fx->journal, 1));
+
+	/* Already-committed TID -> -EALREADY. */
+	KUNIT_EXPECT_EQ(test, jbd2_fc_begin_commit(fx->journal, 11U),
+			-EALREADY);
+	KUNIT_EXPECT_EQ(test, jbd2_fc_begin_commit(fx->journal, 10U),
+			-EALREADY);
+
+	/* Uncommitted TID succeeds and sets JBD2_FAST_COMMIT_ONGOING. */
+	KUNIT_EXPECT_EQ(test, jbd2_fc_begin_commit(fx->journal, 12U), 0);
+	KUNIT_EXPECT_NE(test, fx->journal->j_flags & JBD2_FAST_COMMIT_ONGOING,
+			0UL);
+	KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit(fx->journal), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FAST_COMMIT_ONGOING,
+			0UL);
+
+	/* JBD2_FLUSHED set (after flush) -> -EINVAL even with ts_tid > 0. */
+	KUNIT_ASSERT_EQ(test, jbd2_journal_flush(fx->journal, 0), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_fc_begin_commit(fx->journal, 12U), -EINVAL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FAST_COMMIT_ONGOING,
+			0UL);
+
+	/* Aborted journal -> -EIO. */
+	jbd2_journal_abort(fx->journal, -EIO);
+	KUNIT_EXPECT_EQ(test, jbd2_fc_begin_commit(fx->journal, 12U), -EIO);
+}
+
+struct fc_cleanup_rec {
+	unsigned int count;
+	int full[4];
+	tid_t tid[4];
+};
+
+static DEFINE_SPINLOCK(fc_cleanup_lock);
+static struct fc_cleanup_rec fc_cleanup_log;
+
+static void test_fc_cleanup_cb(journal_t *journal, int full, tid_t tid)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&fc_cleanup_lock, flags);
+	if (fc_cleanup_log.count < ARRAY_SIZE(fc_cleanup_log.full)) {
+		fc_cleanup_log.full[fc_cleanup_log.count] = full;
+		fc_cleanup_log.tid[fc_cleanup_log.count] = tid;
+	}
+	fc_cleanup_log.count++;
+	spin_unlock_irqrestore(&fc_cleanup_lock, flags);
+}
+
+static void reset_fc_cleanup_log(void)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&fc_cleanup_lock, flags);
+	memset(&fc_cleanup_log, 0, sizeof(fc_cleanup_log));
+	spin_unlock_irqrestore(&fc_cleanup_lock, flags);
+}
+
+static void test_fc_end_commit_and_fallback(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct fc_cleanup_rec snap;
+	unsigned long flags;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 10;
+	p.s_num_fc_blks = 16;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+
+	/* Seed one full commit so ts_tid == 1 and JBD2_FLUSHED is clear. */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x11), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_ASSERT_TRUE(test, wait_for_stats_tid(fx->journal, 1));
+
+	fx->journal->j_fc_cleanup_callback = test_fc_cleanup_cb;
+
+	/* 1. Normal jbd2_fc_end_commit: callback(journal, 0, 0), flags clear. */
+	KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(fx->journal, 12U), 0);
+	reset_fc_cleanup_log();
+	KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit(fx->journal), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FAST_COMMIT_ONGOING,
+			0UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FULL_COMMIT_ONGOING,
+			0UL);
+
+	spin_lock_irqsave(&fc_cleanup_lock, flags);
+	snap = fc_cleanup_log;
+	spin_unlock_irqrestore(&fc_cleanup_lock, flags);
+	KUNIT_EXPECT_EQ(test, snap.count, 1U);
+	KUNIT_EXPECT_EQ(test, snap.full[0], 0);
+	KUNIT_EXPECT_EQ(test, snap.tid[0], 0U);
+
+	/* 2. jbd2_fc_end_commit_fallback with running Tx 12 commits it. */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 11, 0x22), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(fx->journal, 12U), 0);
+	reset_fc_cleanup_log();
+	KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit_fallback(fx->journal), 0);
+	KUNIT_ASSERT_TRUE(test, wait_for_stats_tid(fx->journal, 2));
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FAST_COMMIT_ONGOING,
+			0UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FULL_COMMIT_ONGOING,
+			0UL);
+	KUNIT_EXPECT_EQ(test, jbd2_transaction_committed(fx->journal, 12U), 1);
+
+	spin_lock_irqsave(&fc_cleanup_lock, flags);
+	snap = fc_cleanup_log;
+	spin_unlock_irqrestore(&fc_cleanup_lock, flags);
+	KUNIT_EXPECT_EQ(test, snap.count, 2U);
+	KUNIT_EXPECT_EQ(test, snap.full[0], 0);
+	KUNIT_EXPECT_EQ(test, snap.tid[0], 12U);
+	KUNIT_EXPECT_EQ(test, snap.full[1], 1);
+	KUNIT_EXPECT_EQ(test, snap.tid[1], 12U);
+
+	fx->journal->j_fc_cleanup_callback = NULL;
+}
+
+static void test_fc_end_commit_fallback_no_running_txn(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+
+	jbd2_test_known_bug(test,
+			    "jbd2_fc_end_commit_fallback() strands JBD2_FULL_COMMIT_ONGOING when j_running_transaction is NULL");
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_sequence = 10;
+	p.s_num_fc_blks = 16;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x41), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_ASSERT_TRUE(test, wait_for_stats_tid(fx->journal, 1));
+	KUNIT_ASSERT_NULL(test, fx->journal->j_running_transaction);
+
+	KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(fx->journal, 12U), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit_fallback(fx->journal), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FAST_COMMIT_ONGOING,
+			0UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FULL_COMMIT_ONGOING,
+			0UL);
+}
+
+static void test_fc_get_buf_allocation_full_and_bmap_err(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct buffer_head *bh;
+	int i;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	p.s_num_fc_blks = 8;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+	/* j_last=2040, j_fc_first=2041, j_fc_last=2048 -> 7 usable FC blocks. */
+	KUNIT_ASSERT_EQ(test, fx->journal->j_fc_first, 2041UL);
+	KUNIT_ASSERT_EQ(test, fx->journal->j_fc_last, 2048UL);
+
+	for (i = 0; i < 7; i++) {
+		bh = NULL;
+		if (jbd2_fc_get_buf(fx->journal, &bh) != 0 || !bh) {
+			KUNIT_FAIL(test, "jbd2_fc_get_buf(%d) failed", i);
+			goto out_release;
+		}
+		KUNIT_EXPECT_EQ(test, (u64)bh->b_blocknr, (u64)(2041 + i));
+		KUNIT_EXPECT_EQ(test, fx->journal->j_fc_off, i + 1);
+		KUNIT_EXPECT_PTR_EQ(test, fx->journal->j_fc_wbuf[i], bh);
+	}
+
+	/* Full FC area returns -EINVAL leaving j_fc_off unchanged. */
+	bh = ERR_PTR(-EINVAL);
+	KUNIT_EXPECT_EQ(test, jbd2_fc_get_buf(fx->journal, &bh), -EINVAL);
+	KUNIT_EXPECT_NULL(test, bh);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_fc_off, 7);
+
+	jbd2_fc_release_bufs(fx->journal);
+	fx->journal->j_fc_off = 0;
+
+	/* j_bmap failure returns error leaving j_fc_off unchanged. */
+	if (jbd2_fc_get_buf(fx->journal, &bh) != 0 ||
+	    jbd2_fc_get_buf(fx->journal, &bh) != 0) {
+		KUNIT_FAIL(test, "jbd2_fc_get_buf() setup failed");
+		goto out_release;
+	}
+	KUNIT_EXPECT_EQ(test, fx->journal->j_fc_off, 2);
+
+	fx->journal->j_bmap = bmap_fail_eio_cb;
+	bh = ERR_PTR(-EINVAL);
+	KUNIT_EXPECT_EQ(test, jbd2_fc_get_buf(fx->journal, &bh), -EIO);
+	fx->journal->j_bmap = NULL;
+	KUNIT_EXPECT_NULL(test, bh);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_fc_off, 2);
+	KUNIT_EXPECT_NULL(test, fx->journal->j_fc_wbuf[2]);
+	KUNIT_EXPECT_FALSE(test, is_journal_aborted(fx->journal));
+
+out_release:
+	jbd2_fc_release_bufs(fx->journal);
+}
+
+static void submit_fc_buf(struct buffer_head *bh, u8 fill)
+{
+	lock_buffer(bh);
+	memset(bh->b_data, fill, bh->b_size);
+	clear_buffer_dirty(bh);
+	set_buffer_uptodate(bh);
+	bh_submit(bh, REQ_OP_WRITE | JBD2_JOURNAL_REQ_FLAGS, bh_end_write);
+}
+
+static void test_fc_wait_and_release_bufs_and_older_err(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct buffer_head *bhs[4];
+	int i;
+
+	/* 1. Normal wait releases all buffers and persists written data. */
+	fx = jbd2_test_fx_create(test, 1024, true, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, true);
+	p.s_num_fc_blks = 8;
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+
+	for (i = 0; i < 3; i++) {
+		if (jbd2_fc_get_buf(fx->journal, &bhs[i]) != 0) {
+			KUNIT_FAIL(test, "jbd2_fc_get_buf(%d) failed", i);
+			jbd2_fc_wait_bufs(fx->journal, i);
+			jbd2_fc_release_bufs(fx->journal);
+			return;
+		}
+		submit_fc_buf(bhs[i], (u8)(0xa1 + i));
+	}
+
+	KUNIT_EXPECT_EQ(test, jbd2_fc_wait_bufs(fx->journal, 3), 0);
+	for (i = 0; i < 3; i++) {
+		KUNIT_EXPECT_NULL(test, fx->journal->j_fc_wbuf[i]);
+		KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->j_disk, 2041 + i)[0],
+				(u8)(0xa1 + i));
+	}
+	/* Releasing again after all buffers are NULL is a safe no-op. */
+	jbd2_fc_release_bufs(fx->journal);
+	KUNIT_ASSERT_EQ(test, jbd2_test_close(fx), 0);
+
+	/*
+	 * 2. Write error on an older buffer (index 1 of 4): reverse-order wait
+	 * releases indices 3 and 2, sets j_fc_off = i + 1 (2), and returns
+	 * -EIO so jbd2_fc_release_bufs() cleanly releases indices 1 and 0.
+	 */
+	fx = jbd2_test_fx_create(test, 1024, true, 0, 0);
+	jbd2_test_format(fx->j_disk, &p);
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+
+	/* Fail only FC block index 1 (physical block 2042). */
+	KUNIT_ASSERT_GE(test,
+			jbd2_test_fault_add_write(fx->j_disk, JBD2_IO_WRITE,
+						  true, 2042, 2042, 0,
+						  BLK_STS_IOERR),
+			0);
+	for (i = 0; i < 4; i++) {
+		if (jbd2_fc_get_buf(fx->journal, &bhs[i]) != 0) {
+			KUNIT_FAIL(test, "jbd2_fc_get_buf(%d) failed", i);
+			jbd2_fc_wait_bufs(fx->journal, i);
+			jbd2_fc_release_bufs(fx->journal);
+			return;
+		}
+		submit_fc_buf(bhs[i], (u8)(0xb0 + i));
+	}
+
+	KUNIT_EXPECT_EQ(test, jbd2_fc_wait_bufs(fx->journal, 4), -EIO);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_fc_off, 2);
+	KUNIT_EXPECT_NULL(test, fx->journal->j_fc_wbuf[3]);
+	KUNIT_EXPECT_NULL(test, fx->journal->j_fc_wbuf[2]);
+	KUNIT_EXPECT_NOT_NULL(test, fx->journal->j_fc_wbuf[1]);
+	KUNIT_EXPECT_NOT_NULL(test, fx->journal->j_fc_wbuf[0]);
+
+	jbd2_fc_release_bufs(fx->journal);
+	KUNIT_EXPECT_NULL(test, fx->journal->j_fc_wbuf[1]);
+	KUNIT_EXPECT_NULL(test, fx->journal->j_fc_wbuf[0]);
+}
+
+/*
+ * Item 12: Metadata shadowing, journal_head, jbd2_inode, shrinker & procfs.
+ */
+
+struct test_frozen_trigger {
+	struct jbd2_buffer_trigger_type base;
+	unsigned int calls;
+	bool write_magic;
+	u8 marker;
+};
+
+static void test_frozen_trigger_fn(struct jbd2_buffer_trigger_type *type,
+				   struct buffer_head *bh, void *mapped_data,
+				   size_t size)
+{
+	struct test_frozen_trigger *t =
+		container_of(type, struct test_frozen_trigger, base);
+	u8 *buf = mapped_data;
+
+	t->calls++;
+	if (t->write_magic)
+		*(__be32 *)buf = cpu_to_be32(JBD2_MAGIC_NUMBER);
+	else if (size > 8)
+		buf[8] = t->marker;
+}
+
+static void cleanup_shadowed_buf(struct kunit *test, handle_t *handle,
+				 struct buffer_head *bh,
+				 struct journal_head *jh,
+				 struct buffer_head *new_bh)
+{
+	if (new_bh) {
+		clear_buffer_dirty(new_bh);
+		__brelse(new_bh);
+		free_buffer_head(new_bh);
+	}
+	clear_buffer_shadow(bh);
+	jbd2_journal_set_triggers(bh, NULL);
+	spin_lock(&jh->b_state_lock);
+	kfree(jh->b_frozen_data);
+	jh->b_frozen_data = NULL;
+	jh->b_frozen_triggers = NULL;
+	spin_unlock(&jh->b_state_lock);
+	jbd2_journal_put_journal_head(jh);
+	KUNIT_EXPECT_EQ(test, jbd2_journal_forget(handle, bh), 0);
+}
+
+static void test_write_metadata_buffer_direct_folio_reuse(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct test_frozen_trigger trig = {
+		.base.t_frozen = test_frozen_trigger_fn,
+		.marker = 0x42,
+	};
+	struct buffer_head *bh, *new_bh = NULL;
+	struct journal_head *jh;
+	handle_t *handle;
+	int err, esc;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	handle = jbd2_journal_start(fx->journal, 1);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+
+	bh = __getblk(fx->fs_disk->bdev, 10, 1024);
+	KUNIT_EXPECT_NOT_NULL(test, bh);
+	if (!bh)
+		goto out_stop;
+
+	err = jbd2_journal_get_write_access(handle, bh);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	if (err) {
+		brelse(bh);
+		goto out_stop;
+	}
+
+	memset(bh->b_data, 0x24, 1024);
+	set_buffer_uptodate(bh);
+	jbd2_journal_set_triggers(bh, &trig.base);
+	err = jbd2_journal_dirty_metadata(handle, bh);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	if (err) {
+		jbd2_journal_set_triggers(bh, NULL);
+		brelse(bh);
+		goto out_stop;
+	}
+
+	jh = jbd2_journal_grab_journal_head(bh);
+	KUNIT_EXPECT_NOT_NULL(test, jh);
+	if (!jh) {
+		brelse(bh);
+		goto out_stop;
+	}
+
+	esc = jbd2_journal_write_metadata_buffer(handle->h_transaction, jh,
+						 &new_bh, 65);
+	KUNIT_EXPECT_EQ(test, esc, 0);
+	KUNIT_EXPECT_EQ(test, trig.calls, 1U);
+	KUNIT_EXPECT_EQ(test, (u8)bh->b_data[8], (u8)0x42);
+	KUNIT_EXPECT_TRUE(test, buffer_shadow(bh));
+	KUNIT_EXPECT_EQ(test, jh->b_jlist, BJ_Shadow);
+	KUNIT_EXPECT_NULL(test, jh->b_frozen_data);
+	KUNIT_EXPECT_NOT_NULL(test, new_bh);
+	if (new_bh) {
+		KUNIT_EXPECT_PTR_EQ(test, new_bh->b_folio, bh->b_folio);
+		KUNIT_EXPECT_PTR_EQ(test, new_bh->b_data, bh->b_data);
+		KUNIT_EXPECT_EQ(test, new_bh->b_size, bh->b_size);
+		KUNIT_EXPECT_PTR_EQ(test, new_bh->b_bdev, fx->j_disk->bdev);
+		KUNIT_EXPECT_EQ(test, (u64)new_bh->b_blocknr, 65ULL);
+		KUNIT_EXPECT_PTR_EQ(test, new_bh->b_private, bh);
+		KUNIT_EXPECT_TRUE(test, buffer_mapped(new_bh));
+		KUNIT_EXPECT_TRUE(test, buffer_dirty(new_bh));
+	}
+
+	cleanup_shadowed_buf(test, handle, bh, jh, new_bh);
+out_stop:
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+}
+
+static void
+test_write_metadata_buffer_escape_copy_and_trigger(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct test_frozen_trigger trig = {
+		.base.t_frozen = test_frozen_trigger_fn,
+		.write_magic = true,
+	};
+	struct buffer_head *bh, *new_bh;
+	struct journal_head *jh;
+	transaction_t *txn;
+	handle_t *handle;
+	int err, esc;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	handle = jbd2_journal_start(fx->journal, 2);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+	txn = handle->h_transaction;
+
+	/* 1. Data starting with JBD2_MAGIC_NUMBER gets escaped slab copy. */
+	bh = __getblk(fx->fs_disk->bdev, 10, 1024);
+	KUNIT_EXPECT_NOT_NULL(test, bh);
+	if (bh) {
+		err = jbd2_journal_get_write_access(handle, bh);
+		KUNIT_EXPECT_EQ(test, err, 0);
+		if (!err) {
+			memset(bh->b_data, 0x55, 1024);
+			*(__be32 *)bh->b_data = cpu_to_be32(JBD2_MAGIC_NUMBER);
+			set_buffer_uptodate(bh);
+			err = jbd2_journal_dirty_metadata(handle, bh);
+			KUNIT_EXPECT_EQ(test, err, 0);
+		}
+		jh = !err ? jbd2_journal_grab_journal_head(bh) : NULL;
+		if (jh) {
+			new_bh = NULL;
+			esc = jbd2_journal_write_metadata_buffer(txn, jh,
+								 &new_bh, 65);
+			KUNIT_EXPECT_EQ(test, esc, 1);
+			KUNIT_EXPECT_TRUE(test, buffer_shadow(bh));
+			KUNIT_EXPECT_EQ(test, jh->b_jlist, BJ_Shadow);
+			KUNIT_EXPECT_NOT_NULL(test, jh->b_frozen_data);
+			KUNIT_EXPECT_EQ(test,
+					be32_to_cpup((const __be32 *)bh->b_data),
+					(u32)JBD2_MAGIC_NUMBER);
+			KUNIT_EXPECT_NOT_NULL(test, new_bh);
+			if (new_bh) {
+				KUNIT_EXPECT_NULL(test, new_bh->b_folio);
+				KUNIT_EXPECT_PTR_EQ(test, new_bh->b_data,
+						    jh->b_frozen_data);
+				KUNIT_EXPECT_EQ(test,
+						be32_to_cpup((const __be32 *)new_bh->b_data),
+						0U);
+				KUNIT_EXPECT_EQ(test, (u8)new_bh->b_data[4],
+						(u8)0x55);
+			}
+			cleanup_shadowed_buf(test, handle, bh, jh, new_bh);
+		} else {
+			brelse(bh);
+		}
+	}
+
+	/* 2. t_frozen trigger writing JBD2_MAGIC_NUMBER triggers escaping. */
+	bh = __getblk(fx->fs_disk->bdev, 11, 1024);
+	KUNIT_EXPECT_NOT_NULL(test, bh);
+	if (bh) {
+		err = jbd2_journal_get_write_access(handle, bh);
+		KUNIT_EXPECT_EQ(test, err, 0);
+		if (!err) {
+			memset(bh->b_data, 0x77, 1024);
+			set_buffer_uptodate(bh);
+			jbd2_journal_set_triggers(bh, &trig.base);
+			err = jbd2_journal_dirty_metadata(handle, bh);
+			KUNIT_EXPECT_EQ(test, err, 0);
+		}
+		jh = !err ? jbd2_journal_grab_journal_head(bh) : NULL;
+		if (jh) {
+			new_bh = NULL;
+			esc = jbd2_journal_write_metadata_buffer(txn, jh,
+								 &new_bh, 66);
+			KUNIT_EXPECT_EQ(test, esc, 1);
+			KUNIT_EXPECT_EQ(test, trig.calls, 1U);
+			KUNIT_EXPECT_PTR_EQ(test, jh->b_frozen_triggers,
+					    &trig.base);
+			KUNIT_EXPECT_EQ(test,
+					be32_to_cpup((const __be32 *)bh->b_data),
+					(u32)JBD2_MAGIC_NUMBER);
+			KUNIT_EXPECT_NOT_NULL(test, new_bh);
+			if (new_bh) {
+				KUNIT_EXPECT_NULL(test, new_bh->b_folio);
+				KUNIT_EXPECT_PTR_EQ(test, new_bh->b_data,
+						    jh->b_frozen_data);
+				KUNIT_EXPECT_EQ(test,
+						be32_to_cpup((const __be32 *)new_bh->b_data),
+						0U);
+				KUNIT_EXPECT_EQ(test, (u8)new_bh->b_data[4],
+						(u8)0x77);
+			}
+			cleanup_shadowed_buf(test, handle, bh, jh, new_bh);
+		} else {
+			if (buffer_jbd(bh))
+				jbd2_journal_set_triggers(bh, NULL);
+			brelse(bh);
+		}
+	}
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+}
+
+static void test_write_metadata_buffer_reuses_frozen_data(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct test_frozen_trigger trig = {
+		.base.t_frozen = test_frozen_trigger_fn,
+		.marker = 0x99,
+	};
+	struct buffer_head *bh, *new_bh;
+	struct journal_head *jh;
+	transaction_t *txn;
+	handle_t *handle;
+	char *frozen;
+	int err, esc;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	handle = jbd2_journal_start(fx->journal, 2);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(handle));
+	txn = handle->h_transaction;
+
+	/* 1. Existing b_frozen_data without magic: reused directly, no trigger. */
+	bh = __getblk(fx->fs_disk->bdev, 10, 1024);
+	KUNIT_EXPECT_NOT_NULL(test, bh);
+	if (bh) {
+		err = jbd2_journal_get_write_access(handle, bh);
+		KUNIT_EXPECT_EQ(test, err, 0);
+		if (!err) {
+			memset(bh->b_data, 0x11, 1024);
+			set_buffer_uptodate(bh);
+			jbd2_journal_set_triggers(bh, &trig.base);
+			err = jbd2_journal_dirty_metadata(handle, bh);
+			KUNIT_EXPECT_EQ(test, err, 0);
+		}
+		jh = !err ? jbd2_journal_grab_journal_head(bh) : NULL;
+		frozen = jh ? kmalloc(1024, GFP_NOFS) : NULL;
+		KUNIT_EXPECT_NOT_NULL(test, frozen);
+		if (jh && frozen) {
+			memset(frozen, 0x66, 1024);
+			spin_lock(&jh->b_state_lock);
+			jh->b_frozen_data = frozen;
+			spin_unlock(&jh->b_state_lock);
+
+			new_bh = NULL;
+			esc = jbd2_journal_write_metadata_buffer(txn, jh,
+								 &new_bh, 65);
+			KUNIT_EXPECT_EQ(test, esc, 0);
+			KUNIT_EXPECT_EQ(test, trig.calls, 0U);
+			KUNIT_EXPECT_NOT_NULL(test, new_bh);
+			if (new_bh) {
+				KUNIT_EXPECT_NULL(test, new_bh->b_folio);
+				KUNIT_EXPECT_PTR_EQ(test, new_bh->b_data,
+						    frozen);
+				KUNIT_EXPECT_EQ(test, (u8)frozen[0], (u8)0x66);
+			}
+			cleanup_shadowed_buf(test, handle, bh, jh, new_bh);
+		} else {
+			kfree(frozen);
+			if (jh) {
+				jbd2_journal_set_triggers(bh, NULL);
+				jbd2_journal_put_journal_head(jh);
+			} else if (buffer_jbd(bh)) {
+				jbd2_journal_set_triggers(bh, NULL);
+			}
+			brelse(bh);
+		}
+	}
+
+	/* 2. Existing b_frozen_data with magic: escaped in place, original intact. */
+	bh = __getblk(fx->fs_disk->bdev, 11, 1024);
+	KUNIT_EXPECT_NOT_NULL(test, bh);
+	if (bh) {
+		err = jbd2_journal_get_write_access(handle, bh);
+		KUNIT_EXPECT_EQ(test, err, 0);
+		if (!err) {
+			memset(bh->b_data, 0x77, 1024);
+			set_buffer_uptodate(bh);
+			jbd2_journal_set_triggers(bh, &trig.base);
+			err = jbd2_journal_dirty_metadata(handle, bh);
+			KUNIT_EXPECT_EQ(test, err, 0);
+		}
+		jh = !err ? jbd2_journal_grab_journal_head(bh) : NULL;
+		frozen = jh ? kmalloc(1024, GFP_NOFS) : NULL;
+		KUNIT_EXPECT_NOT_NULL(test, frozen);
+		if (jh && frozen) {
+			memset(frozen, 0x88, 1024);
+			*(__be32 *)frozen = cpu_to_be32(JBD2_MAGIC_NUMBER);
+			spin_lock(&jh->b_state_lock);
+			jh->b_frozen_data = frozen;
+			spin_unlock(&jh->b_state_lock);
+
+			new_bh = NULL;
+			esc = jbd2_journal_write_metadata_buffer(txn, jh,
+								 &new_bh, 66);
+			KUNIT_EXPECT_EQ(test, esc, 1);
+			KUNIT_EXPECT_EQ(test, trig.calls, 0U);
+			KUNIT_EXPECT_EQ(test, (u8)bh->b_data[0], (u8)0x77);
+			KUNIT_EXPECT_NOT_NULL(test, new_bh);
+			if (new_bh) {
+				KUNIT_EXPECT_NULL(test, new_bh->b_folio);
+				KUNIT_EXPECT_PTR_EQ(test, new_bh->b_data,
+						    frozen);
+				KUNIT_EXPECT_EQ(test,
+						be32_to_cpup((const __be32 *)frozen),
+						0U);
+				KUNIT_EXPECT_EQ(test, (u8)frozen[4], (u8)0x88);
+			}
+			cleanup_shadowed_buf(test, handle, bh, jh, new_bh);
+		} else {
+			kfree(frozen);
+			if (jh) {
+				jbd2_journal_set_triggers(bh, NULL);
+				jbd2_journal_put_journal_head(jh);
+			} else if (buffer_jbd(bh)) {
+				jbd2_journal_set_triggers(bh, NULL);
+			}
+			brelse(bh);
+		}
+	}
+
+	KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+}
+
+static void test_journal_head_add_grab_put_lifecycle(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct buffer_head *bh;
+	struct journal_head *jh, *jh2, *jh3;
+	int b_count_init;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	bh = __getblk(fx->fs_disk->bdev, 10, 1024);
+	KUNIT_ASSERT_NOT_NULL(test, bh);
+	b_count_init = atomic_read(&bh->b_count);
+
+	/* Grab on non-JBD buffer returns NULL without altering b_count. */
+	KUNIT_EXPECT_FALSE(test, buffer_jbd(bh));
+	KUNIT_EXPECT_NULL(test, jbd2_journal_grab_journal_head(bh));
+	KUNIT_EXPECT_EQ(test, atomic_read(&bh->b_count), b_count_init);
+
+	/* First add attaches journal_head, sets BH_JBD, elevates b_count by 1. */
+	jh = jbd2_journal_add_journal_head(bh);
+	KUNIT_EXPECT_NOT_NULL(test, jh);
+	if (jh) {
+		KUNIT_EXPECT_TRUE(test, buffer_jbd(bh));
+		KUNIT_EXPECT_PTR_EQ(test, bh->b_private, jh);
+		KUNIT_EXPECT_PTR_EQ(test, jh->b_bh, bh);
+		KUNIT_EXPECT_EQ(test, jh->b_jcount, 1);
+		KUNIT_EXPECT_EQ(test, atomic_read(&bh->b_count),
+				b_count_init + 1);
+
+		/* Second add reuses same jh, increments b_jcount, keeps b_count. */
+		jh2 = jbd2_journal_add_journal_head(bh);
+		KUNIT_EXPECT_PTR_EQ(test, jh2, jh);
+		KUNIT_EXPECT_EQ(test, jh->b_jcount, 2);
+		KUNIT_EXPECT_EQ(test, atomic_read(&bh->b_count),
+				b_count_init + 1);
+
+		/* Grab on JBD buffer increments b_jcount. */
+		jh3 = jbd2_journal_grab_journal_head(bh);
+		KUNIT_EXPECT_PTR_EQ(test, jh3, jh);
+		KUNIT_EXPECT_EQ(test, jh->b_jcount, 3);
+
+		/* Putting references down to 0 detaches and frees jh cleanly. */
+		jbd2_journal_put_journal_head(jh3);
+		KUNIT_EXPECT_EQ(test, jh->b_jcount, 2);
+		KUNIT_EXPECT_TRUE(test, buffer_jbd(bh));
+
+		jbd2_journal_put_journal_head(jh2);
+		KUNIT_EXPECT_EQ(test, jh->b_jcount, 1);
+		KUNIT_EXPECT_TRUE(test, buffer_jbd(bh));
+
+		jbd2_journal_put_journal_head(jh);
+		KUNIT_EXPECT_FALSE(test, buffer_jbd(bh));
+		KUNIT_EXPECT_NULL(test, bh->b_private);
+		KUNIT_EXPECT_EQ(test, atomic_read(&bh->b_count), b_count_init);
+		KUNIT_EXPECT_NULL(test, jbd2_journal_grab_journal_head(bh));
+	}
+
+	brelse(bh);
+}
+
+static void test_jbd_inode_init_and_release(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct inode *dummy_inode;
+	struct jbd2_inode *jinode;
+	handle_t *handle;
+	int err;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	dummy_inode = kunit_kzalloc(test, sizeof(*dummy_inode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, dummy_inode);
+	dummy_inode->i_ino = 42;
+
+	jinode = jbd2_alloc_inode(GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, jinode);
+	memset(jinode, 0x5a, sizeof(*jinode));
+
+	jbd2_journal_init_jbd_inode(jinode, dummy_inode);
+	KUNIT_EXPECT_NULL(test, jinode->i_transaction);
+	KUNIT_EXPECT_NULL(test, jinode->i_next_transaction);
+	KUNIT_EXPECT_PTR_EQ(test, jinode->i_vfs_inode, dummy_inode);
+	KUNIT_EXPECT_EQ(test, jinode->i_flags, 0UL);
+	KUNIT_EXPECT_EQ(test, jinode->i_dirty_start_page, 0UL);
+	KUNIT_EXPECT_EQ(test, jinode->i_dirty_end_page, 0UL);
+	KUNIT_EXPECT_TRUE(test, list_empty(&jinode->i_list));
+
+	/* NULL journal and unattached release are safe no-ops. */
+	jbd2_journal_release_jbd_inode(NULL, jinode);
+	jbd2_journal_release_jbd_inode(fx->journal, jinode);
+	KUNIT_EXPECT_NULL(test, jinode->i_transaction);
+
+	/* Attach to running transaction and release before commit. */
+	handle = jbd2_journal_start(fx->journal, 1);
+	KUNIT_EXPECT_FALSE(test, IS_ERR(handle));
+	if (!IS_ERR(handle)) {
+		err = jbd2_journal_inode_ranged_write(handle, jinode, 0,
+						      PAGE_SIZE);
+		KUNIT_EXPECT_EQ(test, err, 0);
+		KUNIT_EXPECT_PTR_EQ(test, jinode->i_transaction,
+				    handle->h_transaction);
+		KUNIT_EXPECT_FALSE(test, list_empty(&jinode->i_list));
+
+		jbd2_journal_release_jbd_inode(fx->journal, jinode);
+		KUNIT_EXPECT_NULL(test, jinode->i_transaction);
+		KUNIT_EXPECT_TRUE(test,
+				  list_empty(&handle->h_transaction->t_inode_list));
+
+		KUNIT_EXPECT_EQ(test, jbd2_journal_stop(handle), 0);
+	}
+	jbd2_free_inode(jinode);
+}
+
+static void test_shrinker_count_and_scan_objects(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct shrink_control sc = { .gfp_mask = GFP_KERNEL };
+	struct shrinker *sh;
+	unsigned long ret;
+	int i;
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	sh = fx->journal->j_shrinker;
+	KUNIT_ASSERT_NOT_NULL(test, sh);
+
+	/* Empty checkpoint list: count == 0, scan returns SHRINK_STOP. */
+	sc.nr_to_scan = 16;
+	sc.nr_scanned = 0;
+	KUNIT_EXPECT_EQ(test, sh->count_objects(sh, &sc), 0UL);
+	KUNIT_EXPECT_EQ(test, sh->scan_objects(sh, &sc), SHRINK_STOP);
+	KUNIT_EXPECT_EQ(test, sc.nr_scanned, 0UL);
+
+	/* Commit 3 dirty buffers (all busy on checkpoint list). */
+	for (i = 0; i < 3; i++)
+		KUNIT_ASSERT_EQ(test,
+				jbd2_test_journal_block(fx, 10 + i,
+							(u8)(0x50 + i)),
+				0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_ASSERT_TRUE(test, wait_for_stats_tid(fx->journal, 1));
+
+	/* Fold all CPUs' deltas into fbc->count so count_objects is exact on SMP. */
+	percpu_counter_set(&fx->journal->j_checkpoint_jh_count,
+			   percpu_counter_sum(&fx->journal->j_checkpoint_jh_count));
+	KUNIT_EXPECT_EQ(test, sh->count_objects(sh, &sc), 3UL);
+
+	/* Non-empty list with all buffers busy returns 0, NOT SHRINK_STOP. */
+	cond_resched();
+	sc.nr_to_scan = 16;
+	sc.nr_scanned = 0;
+	ret = sh->scan_objects(sh, &sc);
+	KUNIT_EXPECT_EQ(test, ret, 0UL);
+	KUNIT_EXPECT_NE(test, ret, SHRINK_STOP);
+	KUNIT_EXPECT_EQ(test, sc.nr_scanned, 3UL);
+
+	/* After writeback cleans buffers, scan reclaims all 3 and stops next. */
+	sync_blockdev(fx->fs_disk->bdev);
+	cond_resched();
+	sc.nr_to_scan = 16;
+	sc.nr_scanned = 0;
+	KUNIT_EXPECT_EQ(test, sh->scan_objects(sh, &sc), 3UL);
+	KUNIT_EXPECT_EQ(test, sc.nr_scanned, 3UL);
+
+	percpu_counter_set(&fx->journal->j_checkpoint_jh_count,
+			   percpu_counter_sum(&fx->journal->j_checkpoint_jh_count));
+	KUNIT_EXPECT_EQ(test, sh->count_objects(sh, &sc), 0UL);
+
+	sc.nr_to_scan = 16;
+	sc.nr_scanned = 0;
+	KUNIT_EXPECT_EQ(test, sh->scan_objects(sh, &sc), SHRINK_STOP);
+	KUNIT_EXPECT_EQ(test, sc.nr_scanned, 0UL);
+}
+
+static void test_procfs_info_stats_branches(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	char *buf;
+	ssize_t n;
+	tid_t tid;
+
+	if (!IS_ENABLED(CONFIG_PROC_FS))
+		kunit_skip(test, "CONFIG_PROC_FS is disabled");
+
+	fx = jbd2_test_fx_create(test, 1024, false, 0, 0);
+	jbd2_test_sb_params_default(&p, 1024, false);
+	jbd2_test_format(fx->j_disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	buf = kunit_kzalloc(test, 1024, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, buf);
+
+	/* 1. ts_tid == 0: header line only, no averages block. */
+	n = jbd2_test_read_proc_info(test, fx->journal->j_devname, buf, 1024);
+	KUNIT_EXPECT_GT(test, n, (ssize_t)0);
+	KUNIT_EXPECT_NOT_NULL(test, strstr(buf, "0 transactions (0 requested)"));
+	KUNIT_EXPECT_NULL(test, strstr(buf, "average:"));
+
+	/*
+	 * 2. ts_tid > 0 with ts_requested == 0 (no divide-by-zero): drive a
+	 * timer-style commit without setting t_requested.
+	 */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 10, 0x11), 0);
+	write_lock(&fx->journal->j_state_lock);
+	tid = fx->journal->j_running_transaction->t_tid;
+	fx->journal->j_commit_request = tid;
+	write_unlock(&fx->journal->j_state_lock);
+	wake_up(&fx->journal->j_wait_commit);
+	KUNIT_ASSERT_EQ(test, jbd2_log_wait_commit(fx->journal, tid), 0);
+	KUNIT_ASSERT_TRUE(test, wait_for_stats_tid(fx->journal, 1));
+
+	memset(buf, 0, 1024);
+	n = jbd2_test_read_proc_info(test, fx->journal->j_devname, buf, 1024);
+	KUNIT_EXPECT_GT(test, n, (ssize_t)0);
+	KUNIT_EXPECT_NOT_NULL(test, strstr(buf, "1 transactions (0 requested)"));
+	KUNIT_EXPECT_NOT_NULL(test, strstr(buf, "average:"));
+	KUNIT_EXPECT_NOT_NULL(test, strstr(buf, "0ms request delay"));
+	KUNIT_EXPECT_NOT_NULL(test, strstr(buf, "1 handles per transaction"));
+	KUNIT_EXPECT_NOT_NULL(test, strstr(buf, "1 blocks per transaction"));
+
+	/* 3. ts_tid > 0 with ts_requested > 0: explicit requested commit. */
+	KUNIT_ASSERT_EQ(test, jbd2_test_journal_block(fx, 11, 0x22), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal), 0);
+	KUNIT_ASSERT_TRUE(test, wait_for_stats_tid(fx->journal, 2));
+
+	memset(buf, 0, 1024);
+	n = jbd2_test_read_proc_info(test, fx->journal->j_devname, buf, 1024);
+	KUNIT_EXPECT_GT(test, n, (ssize_t)0);
+	KUNIT_EXPECT_NOT_NULL(test, strstr(buf, "2 transactions (1 requested)"));
+	KUNIT_EXPECT_NOT_NULL(test, strstr(buf, "request delay"));
+	KUNIT_EXPECT_NOT_NULL(test, strstr(buf, "average transaction commit time"));
+	KUNIT_EXPECT_NOT_NULL(test, strstr(buf, "logged blocks per transaction"));
+}
+
 static struct kunit_case jbd2_journal_test_cases[] = {
 	KUNIT_CASE_PARAM(test_smoke_load_commit_destroy,
 			 jbd2_blksize_gen_params),
@@ -2029,6 +4925,50 @@ static struct kunit_case jbd2_journal_test_cases[] = {
 	KUNIT_CASE(test_feature_set_and_clear),
 	KUNIT_CASE(test_feature_set_csum_v3_on_v2_clears_v2),
 	KUNIT_CASE(test_feature_clear_and_reenable_fc),
+	/*
+	 * Phase 7: log alloc, tail, commit requests, abort, flush/erase/wipe,
+	 * fast-commit APIs, metadata shadowing, shrinker, and procfs.
+	 */
+	KUNIT_CASE(test_next_log_block_advance_wrap_and_full_lap),
+	KUNIT_CASE(test_journal_bmap_identity_and_custom_cb),
+	KUNIT_CASE(test_get_descriptor_buffer_and_bmap_failure),
+	KUNIT_CASE(test_descriptor_block_csum_set),
+	KUNIT_CASE(test_get_log_tail_priority_and_wrap),
+	KUNIT_CASE(test_update_log_tail_forward_wrap_nomove_and_err),
+	KUNIT_CASE(test_mark_journal_empty_fields_and_fc_preservation),
+	KUNIT_CASE(test_mark_empty_flush_sb_write_error),
+	KUNIT_CASE(test_log_start_commit_paths_and_wrap),
+	KUNIT_CASE(test_journal_start_commit_running_idle_and_null_ptid),
+	KUNIT_CASE(test_force_commit_and_nested),
+	KUNIT_CASE(test_log_wait_commit_committed_and_aborted),
+	KUNIT_CASE(test_complete_transaction_and_committed_wrap),
+	KUNIT_CASE(test_trans_will_send_data_barrier_non_committing),
+	KUNIT_CASE(test_abort_precedence_and_sb_errno),
+	KUNIT_CASE(test_errno_ack_clear_and_reopen_persistence),
+	KUNIT_CASE(test_write_superblock_paths),
+	KUNIT_CASE(test_flush_basic_and_aborted),
+	KUNIT_CASE(test_erase_flag_validation_and_nodiscard),
+	KUNIT_CASE(test_erase_contiguous_and_discontiguous_extents),
+	KUNIT_CASE(test_erase_error_propagation),
+	KUNIT_CASE(test_erase_skips_after_sb_write_error),
+	KUNIT_CASE(test_wipe_clean_and_dirty_modes),
+	KUNIT_CASE(test_wipe_nowrite_then_load_no_sb_write),
+	KUNIT_CASE(test_wipe_then_load_preserves_next_tid),
+	KUNIT_CASE(test_wipe_corrupt_commit_then_load_succeeds),
+	KUNIT_CASE(test_destroy_normal_aborted_and_checkpoint_err),
+	KUNIT_CASE(test_destroy_sb_write_error_mark_empty),
+	KUNIT_CASE(test_fc_begin_commit_states),
+	KUNIT_CASE(test_fc_end_commit_and_fallback),
+	KUNIT_CASE(test_fc_end_commit_fallback_no_running_txn),
+	KUNIT_CASE(test_fc_get_buf_allocation_full_and_bmap_err),
+	KUNIT_CASE(test_fc_wait_and_release_bufs_and_older_err),
+	KUNIT_CASE(test_write_metadata_buffer_direct_folio_reuse),
+	KUNIT_CASE(test_write_metadata_buffer_escape_copy_and_trigger),
+	KUNIT_CASE(test_write_metadata_buffer_reuses_frozen_data),
+	KUNIT_CASE(test_journal_head_add_grab_put_lifecycle),
+	KUNIT_CASE(test_jbd_inode_init_and_release),
+	KUNIT_CASE(test_shrinker_count_and_scan_objects),
+	KUNIT_CASE(test_procfs_info_stats_branches),
 	{}
 };
 
diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index ad0f3f5fcd4f..d2dfcf620617 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -438,6 +438,7 @@ int jbd2_journal_write_metadata_buffer(transaction_t *transaction,
 
 	return do_escape;
 }
+EXPORT_SYMBOL_FOR_JBD2_TEST(jbd2_journal_write_metadata_buffer);
 
 /*
  * Allocation code for the journal file.  Manage the space left in the
@@ -494,6 +495,7 @@ int jbd2_log_start_commit(journal_t *journal, tid_t tid)
 	write_unlock(&journal->j_state_lock);
 	return ret;
 }
+EXPORT_SYMBOL_FOR_JBD2_TEST(jbd2_log_start_commit);
 
 /*
  * Force and wait any uncommitted transactions.  We can only force the running
@@ -844,6 +846,7 @@ int jbd2_journal_next_log_block(journal_t *journal, unsigned long long *retp)
 	write_unlock(&journal->j_state_lock);
 	return jbd2_journal_bmap(journal, blocknr, retp);
 }
+EXPORT_SYMBOL_FOR_JBD2_TEST(jbd2_journal_next_log_block);
 
 /* Map one fast commit buffer for use by the file system */
 int jbd2_fc_get_buf(journal_t *journal, struct buffer_head **bh_out)
@@ -965,6 +968,7 @@ int jbd2_journal_bmap(journal_t *journal, unsigned long blocknr,
 	}
 	return err;
 }
+EXPORT_SYMBOL_FOR_JBD2_TEST(jbd2_journal_bmap);
 
 /*
  * We play buffer_head aliasing tricks to write data/metadata blocks to
@@ -1005,6 +1009,7 @@ jbd2_journal_get_descriptor_buffer(transaction_t *transaction, int type)
 	BUFFER_TRACE(bh, "return this buffer");
 	return bh;
 }
+EXPORT_SYMBOL_FOR_JBD2_TEST(jbd2_journal_get_descriptor_buffer);
 
 void jbd2_descriptor_block_csum_set(journal_t *j, struct buffer_head *bh)
 {
@@ -1020,6 +1025,7 @@ void jbd2_descriptor_block_csum_set(journal_t *j, struct buffer_head *bh)
 	csum = jbd2_chksum(j->j_csum_seed, bh->b_data, j->j_blocksize);
 	tail->t_checksum = cpu_to_be32(csum);
 }
+EXPORT_SYMBOL_FOR_JBD2_TEST(jbd2_descriptor_block_csum_set);
 
 /*
  * Return tid of the oldest transaction in the journal and block in the journal
@@ -1059,6 +1065,7 @@ int jbd2_journal_get_log_tail(journal_t *journal, tid_t *tid,
 
 	return ret;
 }
+EXPORT_SYMBOL_FOR_JBD2_TEST(jbd2_journal_get_log_tail);
 
 /*
  * Update information in journal structure and in on disk journal superblock
@@ -1106,6 +1113,7 @@ int __jbd2_update_log_tail(journal_t *journal, tid_t tid, unsigned long block)
 out:
 	return ret;
 }
+EXPORT_SYMBOL_FOR_JBD2_TEST(__jbd2_update_log_tail);
 
 /*
  * This is a variation of __jbd2_update_log_tail which checks for validity of
@@ -1119,6 +1127,7 @@ void jbd2_update_log_tail(journal_t *journal, tid_t tid, unsigned long block)
 		__jbd2_update_log_tail(journal, tid, block);
 	mutex_unlock(&journal->j_checkpoint_mutex);
 }
+EXPORT_SYMBOL_FOR_JBD2_TEST(jbd2_update_log_tail);
 
 struct jbd2_stats_proc_session {
 	journal_t *journal;
@@ -1911,6 +1920,7 @@ int jbd2_journal_update_sb_log_tail(journal_t *journal, tid_t tail_tid,
 out:
 	return ret;
 }
+EXPORT_SYMBOL_FOR_JBD2_TEST(jbd2_journal_update_sb_log_tail);
 
 /**
  * jbd2_mark_journal_empty() - Mark on disk journal as empty.
-- 
2.53.0

