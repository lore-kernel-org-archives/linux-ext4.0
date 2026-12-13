Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139578;
	b=laH3y+ALcDcI7rs75vLmL4QCc9tY5bNwTrK70XQryleI5UNtl8+5sd+1nGgnUglJasS1
	 SjmC+mvrU5azvmV3SPeyFkNLj5qrvDIE2OqmkFpa5di6WHKOi7OUjTy8Q7ULy/7Xrql7p
	 p4iB9TEAexJfOX042yuh1j6de8tdKnDmdLfwWJ6F5/8U2SozMiewhLYs+6bmg01r24bGs
	 HhsTYUXuG26mJp6RT4YgSzAJP32xa1sLykXgfmOp79OPnchzCUlty+ZTD3mHFkPIrpIw3
	 gwU9RhdcxSUrgrKgzAJg/+5AOTRRTY26gti7KEyyQaolzLz7PgTfwj9mQAr6a4DWCJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9qgp0VtTZDdN6dTJyoOmWKAU+Smk8ylx1hwPo7X7FI8=;
	b=igYMQYiSOqM+NHWn5qFo7fzbBfk/OQoWExih7gZG6d0zFExmyqF2D2n2lbuzqJAL8TEM
	 76e0p4BjmjGNMEZwJNQs74b69lhrSdKYnGIf933PWcdv4knDu0Bta3/rSV6foPQ0lrTsj
	 w0suR7kkwGnFDGNTgY6HgG/zvPRVuluJka9HYw3o/kRBIG5iDXIbTjiyqtraPOPImqAvQ
	 fp+Y87q7ST/kFdW+k+9GaVowiG9f8bI2KauyrQ3ffnOxuwYI/jcUTRrjZcn8bOLY6t/fc
	 QOU/zxIkDuDxDj0vhgm8Ki2KkyfKDQZJZejke4OrXaCRgvoytYrwBsxBWAd/O4Hkq+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=minP1GLq;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F923606A330
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F923606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=minP1GLq
Received: from trampoline.thunk.org (pool-173-48-102-67.bstnma.fios.verizon.net [173.48.102.67])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BD5Q7t6032387
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 00:26:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797139568; bh=9qgp0VtTZDdN6dTJyoOmWKAU+Smk8ylx1hwPo7X7FI8=;
	h=From:Subject:Date:Message-ID:MIME-Version;
	b=minP1GLqJhXrgEyLe3JYsR8apzHlXNWRP7SdB20oiGyjuq6FOZf+qLobgeZnZYuIf
	 vQJU7FouoK630se9uBTjy0cUBggW7ueJfkaAvG6ZJD7MvpJrVXWK78wQd+jyaaaZjo
	 BtutX7ZokkEFMztLBvraYP2nuA603oG8lAQrpETY/75/l9XnBTXJkjJQYVJAPqOGOa
	 jOw1I7nxWoFwbWcpxoDUcv5n0Gs00UNVW1G3IJya98osZ9egzkw7GEdUgKL9focsQY
	 SM0la8dsdJt8Sma01j2VS+lYBPjaLaR3NAS0vXIMpS4dweF4eggWcasoQDjiW0c7/0
	 SfNXTOeQvNr5A==
Received: by trampoline.thunk.org (Postfix, from userid 15806)
	id 7EA952E0136; Sun, 13 Dec 2026 00:26:05 -0500 (EST)
From: "Theodore Ts'o" <tytso@mit.edu>
To: Ext4 Developers List <linux-ext4@vger.kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>
Subject: [PATCH 06/15] jbd2: add KUnit regression tests for recovery and fast-commit fixes
Date: Sun, 13 Dec 2026 00:25:52 -0500
Message-ID: <20261213052604.3026989-7-tytso@mit.edu>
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

Add KUnit regression tests covering the three bugs fixed at the base
of this series.  Each regression test was verified to fail before the
corresponding fix and pass after it.

Signed-off-by: Theodore Ts'o <tytso@mit.edu>
---
 fs/jbd2/Makefile        |   2 +-
 fs/jbd2/journal-test.c  | 187 +++++++++++++++++++++++
 fs/jbd2/recovery-test.c | 330 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 518 insertions(+), 1 deletion(-)
 create mode 100644 fs/jbd2/recovery-test.c

diff --git a/fs/jbd2/Makefile b/fs/jbd2/Makefile
index c8892eec66e2..da19183d882e 100644
--- a/fs/jbd2/Makefile
+++ b/fs/jbd2/Makefile
@@ -7,7 +7,7 @@ obj-$(CONFIG_JBD2) += jbd2.o
 
 jbd2-objs := transaction.o commit.o recovery.o checkpoint.o revoke.o journal.o
 
-jbd2-test-objs := jbd2-test-lib.o journal-test.o
+jbd2-test-objs := jbd2-test-lib.o journal-test.o recovery-test.o
 obj-$(CONFIG_JBD2_KUNIT_TESTS) += jbd2-test.o
 
 ifdef CONFIG_GCOV_PROFILE_JBD2
diff --git a/fs/jbd2/journal-test.c b/fs/jbd2/journal-test.c
index fdfc08774a3e..326a87db86d1 100644
--- a/fs/jbd2/journal-test.c
+++ b/fs/jbd2/journal-test.c
@@ -478,6 +478,190 @@ static void test_smoke_pause_gates_bio_and_callback(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, w->ret, 0);
 }
 
+/*
+ * Enabling FAST_COMMIT after a clean load with JBD2_CYCLE_RECORD whose s_head
+ * lies in the last num_fc_blks blocks must reset j_head/j_tail below the new
+ * j_last without writing the superblock (JBD2_FLUSHED remains set).
+ */
+static void test_fc_enable_after_cycle_record_clean(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	int i;
+
+	disk = jbd2_test_disk_create(test, JBD2_TEST_DEFAULT_BLKSIZE, 1088, 0);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk, 64, 1088);
+
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	p.s_maxlen = 1088;
+	p.s_sequence = 10;
+	p.s_start = 0;
+	p.s_head = 1080;
+	p.s_num_fc_blks = 16;
+	jbd2_test_format(disk, &p);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_CYCLE_RECORD | JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 1080UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 1080UL);
+	KUNIT_EXPECT_NE(test, fx->journal->j_flags & JBD2_FLUSHED, 0UL);
+
+	jbd2_test_io_log_reset(disk);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_last, 1072UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_fc_first, 1073UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_fc_last, 1088UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 65UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 65UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_free, 1007UL);
+	KUNIT_EXPECT_EQ(test, jbd2_test_io_log_count(disk, JBD2_IO_WRITE, true),
+			0U);
+
+	for (i = 0; i < 4; i++) {
+		KUNIT_ASSERT_EQ(test,
+				jbd2_test_journal_block(fx, 10 + i,
+							(u8)(0x20 + i)),
+				0);
+		KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal),
+				0);
+		KUNIT_EXPECT_FALSE(test, is_journal_aborted(fx->journal));
+		KUNIT_EXPECT_LT(test, fx->journal->j_head, fx->journal->j_last);
+	}
+}
+
+/*
+ * Enabling FAST_COMMIT after crash recovery with JBD2_CYCLE_RECORD where the
+ * recovered head landed inside the last num_fc_blks blocks must reset
+ * j_head/j_tail AND persist the updated s_start on disk with REQ_FUA.
+ */
+static void test_fc_enable_after_cycle_record_post_recovery(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_img_tag tag;
+	journal_superblock_t *disk_sb;
+	u8 *payload;
+	int i;
+
+	disk = jbd2_test_disk_create(test, JBD2_TEST_DEFAULT_BLKSIZE, 1088, 0);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk, 64, 1088);
+
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	p.s_maxlen = 1088;
+	p.s_sequence = 10;
+	p.s_start = 1077;
+	p.s_num_fc_blks = 16;
+	jbd2_test_format(disk, &p);
+
+	payload = kunit_kzalloc(test, JBD2_TEST_DEFAULT_BLKSIZE, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, payload);
+	memset(payload, 0x5c, JBD2_TEST_DEFAULT_BLKSIZE);
+
+	tag.blocknr = 16;
+	tag.flags = 0;
+	tag.data = payload;
+	jbd2_img_write_descriptor(disk, 1077, 10, p.s_feature_incompat, p.uuid,
+				  &tag, 1, false);
+	jbd2_img_write_data(disk, 1078, payload, JBD2_TEST_DEFAULT_BLKSIZE);
+	jbd2_img_write_commit(disk, 1079, 10, 0, p.s_feature_incompat, p.uuid,
+			      100, 0, 0, false, false);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_CYCLE_RECORD | JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(disk, 16)[0], (u8)0x5c);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 1080UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 1080UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_flags & JBD2_FLUSHED, 0UL);
+
+	disk_sb = (journal_superblock_t *)jbd2_test_block(disk, 64);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_start), 1080U);
+
+	jbd2_test_io_log_reset(disk);
+	KUNIT_ASSERT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			1);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_last, 1072UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_head, 65UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_tail, 65UL);
+	KUNIT_EXPECT_EQ(test, be32_to_cpu(disk_sb->s_start), 65U);
+	KUNIT_EXPECT_TRUE(test,
+			  jbd2_test_io_log_has(disk, JBD2_IO_WRITE, true, 64,
+					       REQ_FUA, true));
+
+	for (i = 0; i < 4; i++) {
+		KUNIT_ASSERT_EQ(test,
+				jbd2_test_journal_block(fx, 20 + i,
+							(u8)(0x30 + i)),
+				0);
+		KUNIT_ASSERT_EQ(test, jbd2_journal_force_commit(fx->journal),
+				0);
+		KUNIT_EXPECT_FALSE(test, is_journal_aborted(fx->journal));
+		KUNIT_EXPECT_LT(test, fx->journal->j_head, fx->journal->j_last);
+	}
+}
+
+/*
+ * If updating the superblock tail fails while enabling FAST_COMMIT on a
+ * post-recovery cycle-recorded head, jbd2_journal_set_features() must fail
+ * cleanly without mutating j_last or leaking j_fc_wbuf.
+ */
+static void test_fc_enable_after_cycle_record_sb_err(struct kunit *test)
+{
+	struct jbd2_test_disk *disk;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_img_tag tag;
+	u8 *payload;
+
+	disk = jbd2_test_disk_create(test, JBD2_TEST_DEFAULT_BLKSIZE, 1088, 0);
+	fx = jbd2_test_fx_create_with_disks(test, disk, disk, 64, 1088);
+
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	p.s_maxlen = 1088;
+	p.s_sequence = 10;
+	p.s_start = 1077;
+	p.s_num_fc_blks = 16;
+	jbd2_test_format(disk, &p);
+
+	payload = kunit_kzalloc(test, JBD2_TEST_DEFAULT_BLKSIZE, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, payload);
+	memset(payload, 0x5d, JBD2_TEST_DEFAULT_BLKSIZE);
+
+	tag.blocknr = 17;
+	tag.flags = 0;
+	tag.data = payload;
+	jbd2_img_write_descriptor(disk, 1077, 10, p.s_feature_incompat, p.uuid,
+				  &tag, 1, false);
+	jbd2_img_write_data(disk, 1078, payload, JBD2_TEST_DEFAULT_BLKSIZE);
+	jbd2_img_write_commit(disk, 1079, 10, 0, p.s_feature_incompat, p.uuid,
+			      100, 0, 0, false, false);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	fx->journal->j_flags |= JBD2_CYCLE_RECORD | JBD2_BARRIER;
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+
+	KUNIT_ASSERT_GE(test,
+			jbd2_test_fault_add_write(disk, JBD2_IO_WRITE, true,
+						  64, 64, 0, BLK_STS_IOERR),
+			0);
+	KUNIT_EXPECT_EQ(test,
+			jbd2_journal_set_features(fx->journal, 0, 0,
+						  JBD2_FEATURE_INCOMPAT_FAST_COMMIT),
+			0);
+	KUNIT_EXPECT_NULL(test, fx->journal->j_fc_wbuf);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_last, 1088UL);
+	KUNIT_EXPECT_FALSE(test, jbd2_has_feature_fast_commit(fx->journal));
+	KUNIT_EXPECT_TRUE(test, is_journal_aborted(fx->journal));
+}
+
 static struct kunit_case jbd2_journal_test_cases[] = {
 	KUNIT_CASE_PARAM(test_smoke_load_commit_destroy,
 			 jbd2_blksize_gen_params),
@@ -491,6 +675,9 @@ static struct kunit_case jbd2_journal_test_cases[] = {
 	KUNIT_CASE(test_smoke_worker_blocked_and_released),
 	KUNIT_CASE(test_smoke_procfs_info_read),
 	KUNIT_CASE(test_smoke_pause_gates_bio_and_callback),
+	KUNIT_CASE(test_fc_enable_after_cycle_record_clean),
+	KUNIT_CASE(test_fc_enable_after_cycle_record_post_recovery),
+	KUNIT_CASE(test_fc_enable_after_cycle_record_sb_err),
 	{}
 };
 
diff --git a/fs/jbd2/recovery-test.c b/fs/jbd2/recovery-test.c
new file mode 100644
index 000000000000..7e87241235ac
--- /dev/null
+++ b/fs/jbd2/recovery-test.c
@@ -0,0 +1,330 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for fs/jbd2/recovery.c.
+ */
+
+#include <kunit/test.h>
+#include <linux/jbd2.h>
+#include <linux/module.h>
+#include <linux/string.h>
+
+#include "jbd2-test-lib.h"
+
+struct csum_async_case {
+	const char *name;
+	u32 incompat;
+};
+
+static const struct csum_async_case csum_async_cases[] = {
+	{
+		.name = "csum_v2_async",
+		.incompat = JBD2_FEATURE_INCOMPAT_CSUM_V2 |
+			    JBD2_FEATURE_INCOMPAT_ASYNC_COMMIT,
+	},
+	{
+		.name = "csum_v3_async",
+		.incompat = JBD2_FEATURE_INCOMPAT_CSUM_V3 |
+			    JBD2_FEATURE_INCOMPAT_ASYNC_COMMIT,
+	},
+};
+
+static void csum_async_case_desc(const struct csum_async_case *c, char *desc)
+{
+	strscpy(desc, c->name, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(jbd2_csum_async, csum_async_cases, csum_async_case_desc);
+
+/*
+ * Under CSUM_V2/CSUM_V3 + ASYNC_COMMIT, a corrupt commit block on Tx N
+ * followed by a valid commit block on Tx N+1 must report journal corruption
+ * (-EFSCORRUPTED, j_failed_commit == N) and must not replay Tx N or Tx N+1.
+ */
+static void test_recovery_async_corrupt_then_valid(struct kunit *test)
+{
+	const struct csum_async_case *c = test->param_value;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_img_tag tag10, tag11;
+	u8 *data10, *data11;
+	int err;
+
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, false, 0, 0);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	p.s_sequence = 10;
+	p.s_start = JBD2_TEST_SINGLE_JFIRST;
+	p.s_feature_incompat = c->incompat;
+	jbd2_test_format(fx->j_disk, &p);
+
+	data10 = kunit_kzalloc(test, JBD2_TEST_DEFAULT_BLKSIZE, GFP_KERNEL);
+	data11 = kunit_kzalloc(test, JBD2_TEST_DEFAULT_BLKSIZE, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, data10);
+	KUNIT_ASSERT_NOT_NULL(test, data11);
+	memset(data10, 0xaa, JBD2_TEST_DEFAULT_BLKSIZE);
+	memset(data11, 0xbb, JBD2_TEST_DEFAULT_BLKSIZE);
+
+	tag10.blocknr = 10;
+	tag10.flags = 0;
+	tag10.data = data10;
+	jbd2_img_write_descriptor(fx->j_disk, 65, 10, p.s_feature_incompat,
+				  p.uuid, &tag10, 1, false);
+	jbd2_img_write_data(fx->j_disk, 66, data10, JBD2_TEST_DEFAULT_BLKSIZE);
+	jbd2_img_write_commit(fx->j_disk, 67, 10, 0, p.s_feature_incompat,
+			      p.uuid, 100, 0, 0, false, true);
+
+	tag11.blocknr = 11;
+	tag11.flags = 0;
+	tag11.data = data11;
+	jbd2_img_write_descriptor(fx->j_disk, 68, 11, p.s_feature_incompat,
+				  p.uuid, &tag11, 1, false);
+	jbd2_img_write_data(fx->j_disk, 69, data11, JBD2_TEST_DEFAULT_BLKSIZE);
+	jbd2_img_write_commit(fx->j_disk, 70, 11, 0, p.s_feature_incompat,
+			      p.uuid, 200, 0, 0, false, false);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	err = jbd2_test_load(fx);
+	KUNIT_EXPECT_EQ(test, err, -EFSCORRUPTED);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_failed_commit, 10U);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 10)[0], (u8)0x00);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 11)[0], (u8)0x00);
+}
+
+/*
+ * Under CSUM_V2/CSUM_V3 + ASYNC_COMMIT, two consecutive corrupt commit blocks
+ * (Tx N and Tx N+1) must report corruption on Tx N (-EFSCORRUPTED,
+ * j_failed_commit == N) and must not overwrite end_transaction and replay Tx N.
+ */
+static void test_recovery_async_two_corrupt_commits(struct kunit *test)
+{
+	const struct csum_async_case *c = test->param_value;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_img_tag tag10, tag11;
+	u8 *data10, *data11;
+	int err;
+
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, false, 0, 0);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	p.s_sequence = 10;
+	p.s_start = JBD2_TEST_SINGLE_JFIRST;
+	p.s_feature_incompat = c->incompat;
+	jbd2_test_format(fx->j_disk, &p);
+
+	data10 = kunit_kzalloc(test, JBD2_TEST_DEFAULT_BLKSIZE, GFP_KERNEL);
+	data11 = kunit_kzalloc(test, JBD2_TEST_DEFAULT_BLKSIZE, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, data10);
+	KUNIT_ASSERT_NOT_NULL(test, data11);
+	memset(data10, 0xaa, JBD2_TEST_DEFAULT_BLKSIZE);
+	memset(data11, 0xbb, JBD2_TEST_DEFAULT_BLKSIZE);
+
+	tag10.blocknr = 10;
+	tag10.flags = 0;
+	tag10.data = data10;
+	jbd2_img_write_descriptor(fx->j_disk, 65, 10, p.s_feature_incompat,
+				  p.uuid, &tag10, 1, false);
+	jbd2_img_write_data(fx->j_disk, 66, data10, JBD2_TEST_DEFAULT_BLKSIZE);
+	jbd2_img_write_commit(fx->j_disk, 67, 10, 0, p.s_feature_incompat,
+			      p.uuid, 100, 0, 0, false, true);
+
+	tag11.blocknr = 11;
+	tag11.flags = 0;
+	tag11.data = data11;
+	jbd2_img_write_descriptor(fx->j_disk, 68, 11, p.s_feature_incompat,
+				  p.uuid, &tag11, 1, false);
+	jbd2_img_write_data(fx->j_disk, 69, data11, JBD2_TEST_DEFAULT_BLKSIZE);
+	jbd2_img_write_commit(fx->j_disk, 70, 11, 0, p.s_feature_incompat,
+			      p.uuid, 200, 0, 0, false, true);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	err = jbd2_test_load(fx);
+	KUNIT_EXPECT_EQ(test, err, -EFSCORRUPTED);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_failed_commit, 10U);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 10)[0], (u8)0x00);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 11)[0], (u8)0x00);
+}
+
+/*
+ * Under CSUM_V2/CSUM_V3 + ASYNC_COMMIT, a single trailing corrupt commit block
+ * with no following transaction is treated as an interrupted commit: earlier
+ * valid transactions replay and recovery succeeds with j_failed_commit == 0.
+ */
+static void test_recovery_async_corrupt_last_is_interrupted(struct kunit *test)
+{
+	const struct csum_async_case *c = test->param_value;
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_img_tag tag10, tag11;
+	u8 *data10, *data11;
+
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, false, 0, 0);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	p.s_sequence = 10;
+	p.s_start = JBD2_TEST_SINGLE_JFIRST;
+	p.s_feature_incompat = c->incompat;
+	jbd2_test_format(fx->j_disk, &p);
+
+	data10 = kunit_kzalloc(test, JBD2_TEST_DEFAULT_BLKSIZE, GFP_KERNEL);
+	data11 = kunit_kzalloc(test, JBD2_TEST_DEFAULT_BLKSIZE, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, data10);
+	KUNIT_ASSERT_NOT_NULL(test, data11);
+	memset(data10, 0x55, JBD2_TEST_DEFAULT_BLKSIZE);
+	memset(data11, 0xcc, JBD2_TEST_DEFAULT_BLKSIZE);
+
+	tag10.blocknr = 10;
+	tag10.flags = 0;
+	tag10.data = data10;
+	jbd2_img_write_descriptor(fx->j_disk, 65, 10, p.s_feature_incompat,
+				  p.uuid, &tag10, 1, false);
+	jbd2_img_write_data(fx->j_disk, 66, data10, JBD2_TEST_DEFAULT_BLKSIZE);
+	jbd2_img_write_commit(fx->j_disk, 67, 10, 0, p.s_feature_incompat,
+			      p.uuid, 100, 0, 0, false, false);
+
+	tag11.blocknr = 11;
+	tag11.flags = 0;
+	tag11.data = data11;
+	jbd2_img_write_descriptor(fx->j_disk, 68, 11, p.s_feature_incompat,
+				  p.uuid, &tag11, 1, false);
+	jbd2_img_write_data(fx->j_disk, 69, data11, JBD2_TEST_DEFAULT_BLKSIZE);
+	jbd2_img_write_commit(fx->j_disk, 70, 11, 0, p.s_feature_incompat,
+			      p.uuid, 200, 0, 0, false, true);
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_ASSERT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_failed_commit, 0U);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 10)[0], (u8)0x55);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 11)[0], (u8)0x00);
+}
+
+struct fc_replay_rec {
+	unsigned int scan_calls;
+	unsigned int revoke_calls;
+	unsigned int replay_calls;
+	int max_scan_off;
+	int max_replay_off;
+	bool bad_tid;
+	bool bad_marker;
+	tid_t expected_tid;
+};
+
+static int fc_replay_continue_all_cb(journal_t *journal, struct buffer_head *bh,
+				     enum passtype pass, int off,
+				     tid_t expected_commit_id)
+{
+	struct fc_replay_rec *rec = journal->j_private;
+
+	if (expected_commit_id != rec->expected_tid)
+		rec->bad_tid = true;
+	if (((const u8 *)bh->b_data)[0] != (u8)(0x40 + off))
+		rec->bad_marker = true;
+
+	switch (pass) {
+	case PASS_SCAN:
+		rec->scan_calls++;
+		if (off > rec->max_scan_off)
+			rec->max_scan_off = off;
+		break;
+	case PASS_REVOKE:
+		rec->revoke_calls++;
+		break;
+	case PASS_REPLAY:
+		rec->replay_calls++;
+		if (off > rec->max_replay_off)
+			rec->max_replay_off = off;
+		break;
+	}
+
+	return JBD2_FC_REPLAY_CONTINUE;
+}
+
+/*
+ * Fast-commit replay must stop at j_fc_last (exclusive) rather than attempting
+ * to read block j_fc_last == j_total_len when the entire fast-commit area is
+ * filled and the callback returns JBD2_FC_REPLAY_CONTINUE on every block.
+ */
+static void test_recovery_fc_full_area_bounds(struct kunit *test)
+{
+	struct jbd2_test_fx *fx;
+	struct jbd2_test_sb_params p;
+	struct jbd2_img_tag tag;
+	struct fc_replay_rec rec = {
+		.max_scan_off = -1,
+		.max_replay_off = -1,
+		.expected_tid = 11,
+	};
+	u8 *payload;
+	u8 *fc_blk;
+	unsigned long blk;
+	unsigned int nr_usable;
+
+	fx = jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, false, 0, 0);
+	jbd2_test_sb_params_default(&p, JBD2_TEST_DEFAULT_BLKSIZE, false);
+	p.s_sequence = 10;
+	p.s_start = JBD2_TEST_SINGLE_JFIRST;
+	p.s_num_fc_blks = 16;
+	p.s_feature_incompat = JBD2_FEATURE_INCOMPAT_CSUM_V3 |
+			       JBD2_FEATURE_INCOMPAT_FAST_COMMIT;
+	jbd2_test_format(fx->j_disk, &p);
+
+	payload = kunit_kzalloc(test, JBD2_TEST_DEFAULT_BLKSIZE, GFP_KERNEL);
+	fc_blk = kunit_kzalloc(test, JBD2_TEST_DEFAULT_BLKSIZE, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, payload);
+	KUNIT_ASSERT_NOT_NULL(test, fc_blk);
+	memset(payload, 0x77, JBD2_TEST_DEFAULT_BLKSIZE);
+
+	tag.blocknr = 15;
+	tag.flags = 0;
+	tag.data = payload;
+	jbd2_img_write_descriptor(fx->j_disk, 65, 10, p.s_feature_incompat,
+				  p.uuid, &tag, 1, false);
+	jbd2_img_write_data(fx->j_disk, 66, payload, JBD2_TEST_DEFAULT_BLKSIZE);
+	jbd2_img_write_commit(fx->j_disk, 67, 10, 0, p.s_feature_incompat,
+			      p.uuid, 100, 0, 0, false, false);
+
+	/*
+	 * With s_maxlen = 2048 and s_num_fc_blks = 16: j_last = 2032,
+	 * j_fc_first = 2033, j_fc_last = 2048 -> 15 usable FC blocks.
+	 */
+	nr_usable = 15;
+	for (blk = 0; blk < nr_usable; blk++) {
+		memset(fc_blk, (u8)(0x40 + blk), JBD2_TEST_DEFAULT_BLKSIZE);
+		jbd2_img_write_fc_block(fx->j_disk, 2033 + blk, fc_blk,
+					JBD2_TEST_DEFAULT_BLKSIZE);
+	}
+
+	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_fc_first, 2033UL);
+	KUNIT_EXPECT_EQ(test, fx->journal->j_fc_last, 2048UL);
+	fx->journal->j_private = &rec;
+	fx->journal->j_fc_replay_callback = fc_replay_continue_all_cb;
+
+	KUNIT_EXPECT_EQ(test, jbd2_test_load(fx), 0);
+	KUNIT_EXPECT_EQ(test, rec.scan_calls, nr_usable);
+	KUNIT_EXPECT_EQ(test, rec.revoke_calls, 0U);
+	KUNIT_EXPECT_EQ(test, rec.replay_calls, nr_usable);
+	KUNIT_EXPECT_EQ(test, rec.max_scan_off, (int)(nr_usable - 1));
+	KUNIT_EXPECT_EQ(test, rec.max_replay_off, (int)(nr_usable - 1));
+	KUNIT_EXPECT_FALSE(test, rec.bad_tid);
+	KUNIT_EXPECT_FALSE(test, rec.bad_marker);
+	KUNIT_EXPECT_EQ(test, jbd2_test_block(fx->fs_disk, 15)[0], (u8)0x77);
+}
+
+static struct kunit_case jbd2_recovery_test_cases[] = {
+	KUNIT_CASE_PARAM(test_recovery_async_corrupt_then_valid,
+			 jbd2_csum_async_gen_params),
+	KUNIT_CASE_PARAM(test_recovery_async_two_corrupt_commits,
+			 jbd2_csum_async_gen_params),
+	KUNIT_CASE_PARAM(test_recovery_async_corrupt_last_is_interrupted,
+			 jbd2_csum_async_gen_params),
+	KUNIT_CASE(test_recovery_fc_full_area_bounds),
+	{}
+};
+
+static struct kunit_suite jbd2_recovery_test_suite = {
+	.name = "jbd2_recovery_test",
+	.test_cases = jbd2_recovery_test_cases,
+};
+
+kunit_test_suites(&jbd2_recovery_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for fs/jbd2/recovery.c");
+MODULE_LICENSE("GPL");
-- 
2.53.0

