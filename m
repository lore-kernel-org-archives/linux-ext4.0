Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365948;
	b=nu6peoh6sztibDAATR2Pb1QRpCtZkHEigGTP3zXy+yzavA8GSNQfIABR7x9qUOnja0T3
	 ZTa0i8qTBF60CWsp2wfKMOCvLjhvUvJj+7+tHUsRX7pucMogUHDomiOEwKVdRHYcJspuF
	 bmqsZ4NWTWX9KnjMtkcOpwWCdPBqeQcQk+A5bz/smqNT25QOCsELPRIHA714AGcFl09C3
	 FFmFhIleDqSxNsBAG20juEuMT7kIGYQK6IDi21WkpISXvBfE/Id4GX7P5uMGnpGxCx5jZ
	 fgV1Ci6Ckc35Fx6QTNCpJAszcoABko+sFOwoAkp530ZCruRWaNSeD3ZudmT0FDQ5Blg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yxJaUS3QJZg2jzZa38/WEScakg9cqwmfh6IEgQmPjRE=;
	b=Z8mQBgY0UMoiS3NsBbs54T8jT+cMIwNftl+J5ZL/comFJ53ukxJhj0vaTJ+LdRw+Ww7B
	 35rCi/QUv5IwsL+iKj6/Ak5ITyflXvRsLJH8b0LkZAq8xkVehTnSJ0/cxWMftRpPRIwEZ
	 aqU7uG0dTdn/qoCH5ZDJ11/FCcZOkiC+8By9o6X9eCqoFZOI5nox8ZhOaIv8VVLtKBh9V
	 ElhHqY+Qb1u9JGsu2MgOqn1jRBx55u9TEVhaxru/WZ7lahsbwYdGePtx0/iJV+wwhDsGq
	 Z3xG0REc+9VXoTp5oa3z9Vc/2J2HaOTpJtO3Lfu5I2Pi4XlKvJyf9vmAfyXSurHtwCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Pst258Mo;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AE8606A327
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3AE8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Pst258Mo
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f29820c39fso860669b3a.0
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 02:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798365947; x=1798970747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yxJaUS3QJZg2jzZa38/WEScakg9cqwmfh6IEgQmPjRE=;
        b=Pst258Mo57ToRZTRqio7OcV8SBWIqPh7HZlZraISfHsKAYd/u/EPBrIhK8SbNk6+C+
         U6ndy56Xc5frUwoqw0GzJaqC6olVwLyGAh+vVgWurSXF2aMTdE+DsMrPvcFPHu1+WNcw
         pcRcdmlLEGlB8xTQTaBxKX1AovHg8VHM+FUqmmDIPRdq9z8xh4/T9aWWOCTmplSyMOAF
         fZq0fpTew+N3puhSghTIped8H0FI1NuKJHY73T1q9t2k2cSAyH/r8kxqOkR3em9sL1EV
         zNr7SHlrWYrmNyn7m+XIfjLd8RdRXqoX8PMzVm9ckoT2TELU5sDrLvNc+VpbE+ar5RzY
         0NCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365947; x=1798970747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yxJaUS3QJZg2jzZa38/WEScakg9cqwmfh6IEgQmPjRE=;
        b=WgmpPzQBdNEDF+IyAdueaBmkGBqZ3JnmY8I/1nS542o+K3syB5HxsDHcA0WBpo84Ev
         1uKB9kEME3claMlAa+GACYjqJ5NayjDJGdkEZ/90sjjIG2TpiZt3xYwIM2Hy9E04ybxQ
         4w3G1ocnlIEx9vM5rfNbInbVG1k94d8RgX+yej49zR5XP5AYFxnhUCyFXdKbupGDOEUX
         ZYlX7Lt0uRf+lC0USxczej/MB7y0ZOQdOI1lniFEI2lWuSsiKkiF2aOD3Hxbc9vjNYXK
         f3nh6GF2bSQqebby27BMqVcENih9C8K3e8NmPUagVW2Y3bT0ucILxRdABxfkt+CmprYC
         IRdQ==
X-Gm-Message-State: AB4q+uESjxhESkQpApZ3cWgI+T9KTS4xWqTyYE/CffiFbhpTrZyVW1gu
	qih7z6DAESh3ayCmkt1of7FOUjRHKIWOKGp9bMhNykrLZYDEY3olAMNOGxU1XoT14UtgCN9bgk+
	Gljn8kCU=
X-Gm-Gg: AZFdTZcl3Xy/yKaSUEVroRp9PcO8ti0zwlWorvAJqyF5tVcNj7rY906dIeyk9LKgVol
	YlD0sktfk3/ATuDe+DUe2DWZZi9k59+BwqTiCp3hrrVwuprcPX49POYQLEqJ/u9O0O8kyEh4C/Z
	+mzvP+UMTBdTXo0Gox+MX64ItBCwwiilB+Z/h6KRqVJQTk1nnSpZPez7IeCjLUF0nSEm40NrgEx
	08jZrRXd8RvAbqRLY0jKdJyrDLgvNkStbN/kpFgvxPWMM7aWL6WS1p1TYfu7wFhGuOEuhVLkEj5
	rrwaBCqbpD0K+mIZX+9BO3rSzBCyCir8jhv3JPIGssBUc6F2WwT95c60dgC/VN8qpPYoFusZWlb
	b8fyjjM2aM/FprD4C/+bgagpSYkH51ued8KrYrmqpweibx+x/CQcVb3V2kSK3uSAcAoQwyLMKMa
	Vf5QP8Osx7t/slWLNgLrvJzG77Z+1548kwkSgf6YR230hzLCteRfZzDnHxv1YFahaeV0c1dgnTr
	Rv7AWlUF7JKKIGeg71Oi1CnG3uh2hFyGTULM1sSk/beYj8eF6wHlCTufdG2LdKckQeRpM4JbWgi
	ZBnYuT3rdSPk2gyaZN1v5qnG9v23I0F1mPXWuyzhKAJoHD04EpkpC/B3thHOxFydCTwXoVOCCeY
	udNz0SBK4tqXAU/MQ
X-Received: by 2002:a05:6a00:301c:b0:8e0:d02a:bba2 with SMTP id d2e1a72fcca58-8f274d87dddmr13634140b3a.35.1798365947034;
        Sun, 27 Dec 2026 02:05:47 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm17802871b3a.53.2026.12.27.02.05.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:05:46 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [RFC PATCH v2 02/12] ext4: add KUnit tests for the journal credit declaration
Date: Sun, 27 Dec 2026 03:03:12 -0700
Message-ID: <20261227100543.692846-3-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227100543.692846-1-adilger@dilger.ca>
References: <20261227100543.692846-1-adilger@dilger.ca>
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

Test the core declarations of struct ext4_tcred on a superblock with
no device behind it (1TiB filesystem, 4KiB blocks): the superblock
counted once, the INT_MAX limit, the bound of bitmaps and group
descriptors by the size of the filesystem and across a resize, inode
table blocks shared between inodes, the growth of the object table
and its limit, and the block tree estimates for new inodes, regular
files, directories, indirect blocks and inline data.

The other declarations are tested in the patches that add them, or
right after them.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/Makefile          |   2 +-
 fs/ext4/ext4_tcred-test.c | 353 ++++++++++++++++++++++++++++++++++++++
 fs/ext4/ext4_tcred.c      |   7 +
 3 files changed, 361 insertions(+), 1 deletion(-)
 create mode 100644 fs/ext4/ext4_tcred-test.c

diff --git a/fs/ext4/Makefile b/fs/ext4/Makefile
index 9f52e3e7e9..0cb552d929 100644
--- a/fs/ext4/Makefile
+++ b/fs/ext4/Makefile
@@ -26,7 +26,7 @@ ext4-test-objs				+= inode-test.o mballoc-test.o \
 					   resize-test.o migrate-test.o \
 					   indirect-test.o fsmap-test.o \
 					   move_extent-test.o mmp-test.o \
-					   dir-test.o
+					   dir-test.o ext4_tcred-test.o
 obj-$(CONFIG_EXT4_KUNIT_TESTS)		+= ext4-test.o
 ext4-$(CONFIG_FS_VERITY)		+= verity.o
 ext4-$(CONFIG_FS_ENCRYPTION)		+= crypto.o
diff --git a/fs/ext4/ext4_tcred-test.c b/fs/ext4/ext4_tcred-test.c
new file mode 100644
index 0000000000..f1e9374038
--- /dev/null
+++ b/fs/ext4/ext4_tcred-test.c
@@ -0,0 +1,353 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for fs/ext4/ext4_tcred.c, the journal credit declaration.
+ *
+ * The superblock describes a 1TiB filesystem with 4KiB blocks: 8192
+ * groups, 128 group descriptor blocks and 16 inodes per table block.
+ */
+
+#include <kunit/test.h>
+#include <linux/dcache.h>
+#include <linux/fs.h>
+#include <linux/module.h>
+
+#include "ext4.h"
+#include "ext4_jbd2.h"
+
+#define TCRED_TEST_GROUPS	8192U
+#define TCRED_TEST_GDB		128U
+#define TCRED_TEST_IPB		16U
+#define TCRED_TEST_UID		100U
+#define TCRED_TEST_GID		200U
+
+struct tcred_test_ctx {
+	struct super_block *sb;
+	struct ext4_sb_info *sbi;
+	struct ext4_super_block *es;
+};
+
+static int tcred_test_init(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	ctx->sb = kunit_kzalloc(test, sizeof(*ctx->sb), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx->sb);
+	ctx->sbi = kunit_kzalloc(test, sizeof(*ctx->sbi), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx->sbi);
+	ctx->es = kunit_kzalloc(test, sizeof(*ctx->es), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx->es);
+
+	ctx->sb->s_blocksize = 4096;
+	ctx->sb->s_blocksize_bits = 12;
+	ctx->sb->s_user_ns = &init_user_ns;
+	ctx->sb->s_fs_info = ctx->sbi;
+	ctx->sbi->s_sb = ctx->sb;
+	ctx->sbi->s_es = ctx->es;
+	ctx->sbi->s_groups_count = TCRED_TEST_GROUPS;
+	ctx->sbi->s_gdb_count = TCRED_TEST_GDB;
+	ctx->sbi->s_inodes_per_group = 8192;
+	ctx->sbi->s_inodes_per_block = TCRED_TEST_IPB;
+	ext4_set_feature_extents(ctx->sb);
+
+	test->priv = ctx;
+	return 0;
+}
+
+/* an inode of the test filesystem, mapped with extents */
+static struct inode *tcred_test_inode(struct kunit *test, unsigned long ino,
+				      umode_t mode)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct ext4_inode_info *ei;
+	struct inode *inode;
+
+	ei = kunit_kzalloc(test, sizeof(*ei), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ei);
+	inode = &ei->vfs_inode;
+	inode->i_sb = ctx->sb;
+	inode->i_ino = ino;
+	inode->i_mode = mode;
+	inode->i_uid = KUIDT_INIT(TCRED_TEST_UID);
+	inode->i_gid = KGIDT_INIT(TCRED_TEST_GID);
+	ei->i_projid = KPROJIDT_INIT(EXT4_DEF_PROJID);
+	ext4_set_inode_flag(inode, EXT4_INODE_EXTENTS);
+
+	return inode;
+}
+
+/* the superblock is counted once, when the context is initialized */
+static void tcred_test_init_sb(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct ext4_tcred tc;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_total(&tc), 1U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_blocks(&tc, 3), 3U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_total(&tc), 4U);
+	ext4_tcred_fini(&tc);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_total(&tc), 4U);
+}
+
+/* the total stops at INT_MAX instead of wrapping */
+static void tcred_test_blocks_saturate(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct ext4_tcred tc;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_blocks(&tc, UINT_MAX),
+			(unsigned int)INT_MAX - 1);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_total(&tc), (unsigned int)INT_MAX);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_blocks(&tc, 1), 0U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_groups(&tc, 1, 1, 1), 0U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_total(&tc), (unsigned int)INT_MAX);
+}
+
+/* bitmaps and descriptors are bounded by the size of the filesystem */
+static void tcred_test_groups_bounded(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct ext4_tcred tc;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_groups(&tc, 1, 1, 1), 3U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_groups(&tc, 2, 0, 2), 4U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_total(&tc), 8U);
+
+	ctx->sbi->s_groups_count = 4;
+	ctx->sbi->s_gdb_count = 1;
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_groups(&tc, 10, 10, 10), 9U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_groups(&tc, 1, 1, 1), 0U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_total(&tc), 10U);
+}
+
+/* credits already counted are kept if the filesystem grows or shrinks */
+static void tcred_test_groups_resize(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct ext4_tcred tc;
+
+	ctx->sbi->s_groups_count = 2;
+	ctx->sbi->s_gdb_count = 1;
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_groups(&tc, 5, 0, 5), 3U);
+
+	/* only what the new limit allows on top of what was counted */
+	ctx->sbi->s_groups_count = 100;
+	ctx->sbi->s_gdb_count = 2;
+	KUNIT_EXPECT_EQ(test, ext4_tcred_groups(&tc, 0, 0, 0), 4U);
+
+	ctx->sbi->s_groups_count = 2;
+	ctx->sbi->s_gdb_count = 1;
+	KUNIT_EXPECT_EQ(test, ext4_tcred_groups(&tc, 1, 0, 1), 0U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_total(&tc), 8U);
+}
+
+/* an inode table block is counted once per object and once per block */
+static void tcred_test_inode_table_block(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct inode *a = tcred_test_inode(test, 1, S_IFREG | 0644);
+	struct inode *b = tcred_test_inode(test, 2, S_IFREG | 0644);
+	struct inode *c = tcred_test_inode(test, TCRED_TEST_IPB + 1,
+					   S_IFREG | 0644);
+	struct ext4_tcred tc;
+	int key;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_inode(&tc, NULL, a), 1U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_inode(&tc, NULL, a), 0U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_inode(&tc, NULL, b), 0U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_inode(&tc, NULL, c), 1U);
+
+	/* an inode allocated in the handle, named by a key */
+	KUNIT_EXPECT_EQ(test, ext4_tcred_inode(&tc, &key, NULL), 1U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_inode(&tc, &key, NULL), 0U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_total(&tc), 4U);
+	ext4_tcred_fini(&tc);
+}
+
+/* without whole table blocks per group, inodes never share a block */
+static void tcred_test_inode_uneven_groups(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct inode *a = tcred_test_inode(test, 1, S_IFREG | 0644);
+	struct inode *b = tcred_test_inode(test, 2, S_IFREG | 0644);
+	struct ext4_tcred tc;
+
+	ctx->sbi->s_inodes_per_group = 8190;
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_inode(&tc, NULL, a), 1U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_inode(&tc, NULL, b), 1U);
+	ext4_tcred_fini(&tc);
+}
+
+/*
+ * The object table grows up to EXT4_TCRED_OBJS_MAX objects; objects
+ * beyond it are counted every time.
+ */
+static void tcred_test_table_grow(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	unsigned int n = EXT4_TCRED_OBJS_MAX + 6;
+	unsigned int i, credits;
+	struct ext4_tcred tc;
+	char *keys;
+
+	keys = kunit_kzalloc(test, n, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, keys);
+
+	ext4_tcred_init(&tc, ctx->sb);
+	for (i = 0, credits = 0; i < n; i++)
+		credits += ext4_tcred_inode(&tc, &keys[i], NULL);
+	KUNIT_EXPECT_EQ(test, credits, n);
+	for (i = 0, credits = 0; i < n; i++)
+		credits += ext4_tcred_inode(&tc, &keys[i], NULL);
+	KUNIT_EXPECT_EQ(test, credits, n - EXT4_TCRED_OBJS_MAX);
+	ext4_tcred_fini(&tc);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_total(&tc),
+			1 + 2 * n - EXT4_TCRED_OBJS_MAX);
+}
+
+/* a table that failed to grow is not tried again */
+static void tcred_test_table_nogrow(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	char keys[EXT4_TCRED_OBJS + 1];
+	struct ext4_tcred tc;
+	unsigned int i;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	for (i = 0; i < EXT4_TCRED_OBJS; i++)
+		KUNIT_EXPECT_EQ(test, ext4_tcred_inode(&tc, &keys[i], NULL), 1U);
+	tc.etc_nogrow = true;
+	KUNIT_EXPECT_EQ(test, ext4_tcred_inode(&tc, &keys[i], NULL), 1U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_inode(&tc, &keys[i], NULL), 1U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_inode(&tc, &keys[0], NULL), 0U);
+	KUNIT_EXPECT_PTR_EQ(test, tc.etc_objs, &tc.etc_iobjs[0]);
+	ext4_tcred_fini(&tc);
+}
+
+/*
+ * The first extents of a new inode fit in the inode.  More extents need
+ * one index level, each extent maybe in another group.
+ */
+static void tcred_test_extents_new(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct ext4_tcred tc;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	/* bitmap and descriptor of the data extent */
+	KUNIT_EXPECT_EQ(test, ext4_tcred_extents(&tc, NULL, 1, 1, 1), 2U);
+
+	ext4_tcred_init(&tc, ctx->sb);
+	/* 3 tree blocks + 2 leaves, and 15 bitmaps and descriptors */
+	KUNIT_EXPECT_EQ(test, ext4_tcred_extents(&tc, NULL, 100, 10, 10), 35U);
+}
+
+/* the tree of a regular file may grow to EXT4_MAX_EXTENT_DEPTH */
+static void tcred_test_extents_file(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct inode *f = tcred_test_inode(test, 12, S_IFREG | 0644);
+	struct ext4_tcred tc;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	/* 2 blocks per level + 1, with the bitmap and descriptor of each */
+	KUNIT_EXPECT_EQ(test, ext4_tcred_extents(&tc, f, 1, 1, 1), 11U + 24U);
+
+	/* an unknown number of blocks is one extent */
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_extents(&tc, f, 0, 0, 0), 11U + 22U);
+
+	/* no more extents than blocks: 3 per level + 2 leaves */
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_extents(&tc, f, 2, 10, 0), 17U + 34U);
+}
+
+/* the tree of a directory grows by one level at most */
+static void tcred_test_extents_dir(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct inode *d = tcred_test_inode(test, 12, S_IFDIR | 0755);
+	struct ext4_tcred tc;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_extents(&tc, d, 1, 1, 1), 3U + 8U);
+}
+
+/* indirect blocks, and inline data pushed out to a block */
+static void tcred_test_extents_other(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct inode *f = tcred_test_inode(test, 12, S_IFREG | 0644);
+	struct inode *i = tcred_test_inode(test, 13, S_IFREG | 0644);
+	struct ext4_tcred tc;
+
+	ext4_clear_inode_flag(i, EXT4_INODE_EXTENTS);
+	ext4_tcred_init(&tc, ctx->sb);
+	/* one indirect block + 4, with bitmaps and descriptors */
+	KUNIT_EXPECT_EQ(test, ext4_tcred_extents(&tc, i, 1, 1, 1), 5U + 12U);
+
+	/* the first blocks of a new inode are direct blocks */
+	ext4_clear_feature_extents(ctx->sb);
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_extents(&tc, NULL, EXT4_NDIR_BLOCKS,
+						 1, 1), 2U);
+	ext4_set_feature_extents(ctx->sb);
+
+	ext4_set_inode_flag(f, EXT4_INODE_INLINE_DATA);
+	EXT4_I(f)->i_inline_off = 1;
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_extents(&tc, f, 1, 1, 1), 1U + 4U);
+}
+
+/* a mapping change counts the inode once */
+static void tcred_test_map(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct inode *f = tcred_test_inode(test, 12, S_IFREG | 0644);
+	struct ext4_tcred tc;
+	int key;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_map(&tc, NULL, f, 0, 0, 0), 1U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_map(&tc, NULL, f, 0, 0, 2), 2U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_map(&tc, &key, NULL, 1, 1, 0),
+			1U + 2U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_total(&tc), 7U);
+	ext4_tcred_fini(&tc);
+}
+
+static struct kunit_case tcred_test_cases[] = {
+	KUNIT_CASE(tcred_test_init_sb),
+	KUNIT_CASE(tcred_test_blocks_saturate),
+	KUNIT_CASE(tcred_test_groups_bounded),
+	KUNIT_CASE(tcred_test_groups_resize),
+	KUNIT_CASE(tcred_test_inode_table_block),
+	KUNIT_CASE(tcred_test_inode_uneven_groups),
+	KUNIT_CASE(tcred_test_table_grow),
+	KUNIT_CASE(tcred_test_table_nogrow),
+	KUNIT_CASE(tcred_test_extents_new),
+	KUNIT_CASE(tcred_test_extents_file),
+	KUNIT_CASE(tcred_test_extents_dir),
+	KUNIT_CASE(tcred_test_extents_other),
+	KUNIT_CASE(tcred_test_map),
+	{}
+};
+
+static struct kunit_suite tcred_test_suite = {
+	.name = "ext4_tcred",
+	.init = tcred_test_init,
+	.test_cases = tcred_test_cases,
+};
+
+kunit_test_suites(&tcred_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for ext4 journal credit declaration");
+MODULE_LICENSE("GPL");
diff --git a/fs/ext4/ext4_tcred.c b/fs/ext4/ext4_tcred.c
index 865cb10ad0..674007baae 100644
--- a/fs/ext4/ext4_tcred.c
+++ b/fs/ext4/ext4_tcred.c
@@ -37,6 +37,7 @@ void ext4_tcred_init(struct ext4_tcred *tc, struct super_block *sb)
 	tc->etc_objs = tc->etc_iobjs;
 	tc->etc_maxobjs = EXT4_TCRED_OBJS;
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_init);
 
 /**
  * ext4_tcred_fini() - release the object table of a context
@@ -54,6 +55,7 @@ void ext4_tcred_fini(struct ext4_tcred *tc)
 	tc->etc_maxobjs = 0;
 	tc->etc_nobjs = 0;
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_fini);
 
 /*
  * Double the object table.  The table only avoids counting blocks twice,
@@ -101,6 +103,7 @@ unsigned int ext4_tcred_blocks(struct ext4_tcred *tc, unsigned int blocks)
 	tc->etc_credits += blocks;
 	return blocks;
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_blocks);
 
 static void ext4_tcred_add(unsigned int *count, unsigned int n)
 {
@@ -147,6 +150,7 @@ unsigned int ext4_tcred_groups(struct ext4_tcred *tc, unsigned int bbitmaps,
 
 	return added;
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_groups);
 
 /*
  * Find or add the object @key (@inode if @key is NULL).  Returns NULL
@@ -233,6 +237,7 @@ unsigned int ext4_tcred_inode(struct ext4_tcred *tc, const void *key,
 {
 	return ext4_tcred_inode_to(tc, ext4_tcred_obj(tc, key, inode));
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_inode);
 
 /*
  * Extent tree or indirect blocks changed to map @nblocks logically
@@ -315,6 +320,7 @@ unsigned int ext4_tcred_extents(struct ext4_tcred *tc, struct inode *inode,
 	return ext4_tcred_blocks(tc, idx) +
 	       ext4_tcred_groups(tc, groups, 0, groups);
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_extents);
 
 /**
  * ext4_tcred_map() - declare a block mapping change of an inode
@@ -345,4 +351,5 @@ unsigned int ext4_tcred_map(struct ext4_tcred *tc, const void *key,
 					      nextents);
 	return credits;
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_map);
 
-- 
2.43.0

