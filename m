Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365947;
	b=lEjNmCX2kNYzH3jYRujTOxdrQDK29TXAbPBfqmLigumI2+r5sn3+9/L7DBR1r0H+gLLJ
	 W/vWh2tcCw6vhD05E4oS9BZp1sqyTkSSwYwGXl8Fcvx0euE8Z/RUZ9g+GBzVcMuHC3g8W
	 yHGOoVUBmK++uPzp2KG4fZ6ofDE4uIseUd+nCjvPiRV/3pNTgOiez3PBphR7plEPTwkAJ
	 1OR658e4rfR67nLtQQwFah5c2AH3NKwA0mEnc0RwsNv3ETn+ES4Is2EkYWu3rjT2MKYU5
	 MdDF9oXTafoGqJuJNZ7yiPCi7TuIK3eGwh9vRGuI/y5jek76BIsAzWmJFvia36TANug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qxFfg3PV1wyr4p07HM1VZJ+pzEW20az4I1AmqCzccLc=;
	b=rIXKoXjTVShP00QcVUubLEping1vs97rcJxWeSKkeyYuV0FFVAvEIXwEiqA4pzHIGDNP
	 82xWaocyK+OLSf1+eds72RY529SDMJBLaPndv8i24U/tweDnYoDHGUiEgmAR2hyHoJHyz
	 4EbXBlSDKh/ztx1L1BipCAQ7ICnzhDGqHH+nmkkiE3hUvbQYuvqupSUxASrJsvZWB0yoF
	 DYDwjXN3L4S8xND842MtGf6kM4c6KCmSsGcYu6mzfO/1n7HlR+XjE1RpjsepBNpqKVe7p
	 JAHW+05j4Lg0NPnFL0baRfbHjfMIyYdAWn6THhQK8Bjka/850AizMZFjMeQ6DlUfzrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CL0mVjfc;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8B5606A320
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F8B5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CL0mVjfc
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so989887a91.1
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 02:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798365946; x=1798970746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxFfg3PV1wyr4p07HM1VZJ+pzEW20az4I1AmqCzccLc=;
        b=CL0mVjfcoXH73RoBXb9NaGnyyHZdYcm51+snWktDEmu/31alUTfVUoC4eLRvtX1gWl
         EGVSqARP5SgEEajebK7NmUbPGhbhxMoMqx1nqI8GzwleexD3PvKa6o+FVW8k2aDzyCGT
         j3jxtGqy24xW/dwOo5o1ocbe5rn1cHJHZ1l3u+obW+YIg49DgUkXRXvg3lemrEQXqhnh
         ZzvWEjBeLMp7UNcJdymGlxilfM/lzGp/W4BvmxKZJC7OQbXgEXpajpIOItKQ8UCUkV2R
         nHa77C+cCwfMj3+92YFEI/CbyhCrMmXDfG0NkZxfA1MU/79tCQ+tjzEJ4ip43F6MjTBs
         psxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365946; x=1798970746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qxFfg3PV1wyr4p07HM1VZJ+pzEW20az4I1AmqCzccLc=;
        b=l9nwy+Jn/sBi/nARDC1cClcfHJkoFm8RrpHb+/rXpB1mCw4PMFeT3vk0dDcssTGax+
         XSEa79S96Es7g1Z918XJvIygO2K+AZexuwurQ32xD3FSvCvLqvgzp/pKLzDDJWIlKaKO
         xwunHfenbzpRgahBNyQVpkPwVEfurMVRnJtuJFUo0WbN3IVe/XCbnRv4yEhNm5YLl47n
         7So6lCZDkHISG81WubV2vUz5Ll4qrBG5tsXlHgteC39j+AN9D2EOKF2aSxTgxHSuImFU
         +gA23sCVHFFir410AitGtf6WGtjBiEzq/b2MsY4U/qcHuZupvZHGARSAx8eAZH68LPTx
         LYrA==
X-Gm-Message-State: AB4q+uGxYcgZRmw/P1YTOzWhdpyuv5BbPuhXvWNtpB1YozEsh1Olinky
	CrXZVd2v137jmRfbiQYM4vx5iqJR3wSmLWOEJ8qNCAHRn9J+F+YdNRUHsaz3+gx8CCVq2DMX5gP
	6957x8YQ=
X-Gm-Gg: AZFdTZfDnNbc25FdWsn1QlRPb0nfjwKqyUMiBsUh+IHp2KiSRmvuMWzBc1bzuvsGt8A
	vUCsdNah6br/GPYhrwLFNGFI7pAbqsZzVqwvGapLRTYtw/kBnTFoIxaKkTxwkAeuVH3lwdp4U/Q
	K+utpN5ykZb/oKOhFBN7OxR1vX501REX8ry5rqApyZj3rX76xvpUdm+7Hnrqk7iR2TQUtklL4x5
	f89fnSWFRoCne0uMy7fpeJ4S4Lf/bt/0E56zrEu4U9/I6UumK81qrdKQAqVk+1ob8U9KCuFDss+
	kBaUvOVHTuWeGLTRxBiaWMyXtTK61LtPRMkDme7MvhGLptd373IIeUXvk+7M7hpQHapU12izOPp
	5HfUDovkMZk+PNkbx4k3SQDLc8vM0jRXbz6det9nvHiX5bNJZ0vk8+IGVFsQzj6r/Pi3BfApgsn
	4MPuYC44ae6ibKX6whA8GzOF62YGqgJvdmxl1dAoCEVQQQlbQdU4UrZ8Xz3RCRN9GoY7NVESSx1
	r3VVAMnnJOFDM3jDJJMpyAhrGNSAKUXJQxpwRgkN8nzT9yOV6IJzLNSV+bB3QNx6zVMLt5gYkr0
	OZxva7fJ8kJnTtxgh9u94AM+fm+7S+Gkz+XsGOMLFVR6YoRlS15JH6msxen04q5wrc7IoqEfefg
	6y3No80wiqJzEqT54
X-Received: by 2002:a17:90b:57c5:b0:3bc:4d11:5def with SMTP id 98e67ed59e1d1-3bc4d116f89mr3099457a91.40.1798365946088;
        Sun, 27 Dec 2026 02:05:46 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm17802871b3a.53.2026.12.27.02.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:05:45 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [RFC PATCH v2 01/12] ext4: add a journal credit declaration context
Date: Sun, 27 Dec 2026 03:03:11 -0700
Message-ID: <20261227100543.692846-2-adilger@dilger.ca>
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

The credits of a handle are estimated per operation with fixed
macros (EXT4_DATA_TRANS_BLOCKS(), EXT4_INDEX_EXTRA_TRANS_BLOCKS,
EXT4_MAXQUOTAS_*_BLOCKS()) that are added up.  Each macro counts the
superblock, the inode, the quota entries, bitmaps and group
descriptors again, although jbd2 charges a buffer only the first
time it is dirtied in a transaction.  A rename reserves 69 credits
and dirties 3 blocks, a chown reserves 250 and dirties 3.

Add struct ext4_tcred, a context that a caller fills before it
starts a handle by declaring each change the handle will make, and
its core declarations: ext4_tcred_inode(), ext4_tcred_map() and
ext4_tcred_extents() and, for anything else, ext4_tcred_groups() and
ext4_tcred_blocks().  The context remembers what was counted, so
that blocks shared between the changes are reserved once:

- the superblock, once per handle
- an inode table block, once per object and per table block
- block and inode bitmaps and group descriptors, at most once per
  group and per descriptor block of the filesystem

Objects are named by a key, normally the inode, so that an inode
allocated in the same handle can be declared before it exists.  Each
call returns the credits it added, and ext4_tcred_total() is the
number of credits to start the handle with.

The context holds 8 objects, small enough for the stack.  The object
table is reallocated, up to 1024 entries, for a handle that changes
more objects, and ext4_tcred_fini() frees it.  An object that cannot
be tracked is counted in full.

The block tree changes are those of ext4_meta_trans_blocks(), except
that the first blocks of a new inode need no tree block, and that
the extent tree of a directory, which only changes under its inode
lock, grows by one level at most.

The code is in a new file, ext4_tcred.c.  The declarations of quota,
orphan list, xattr and directory changes are added with their first
users in the following patches.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/Makefile     |   3 +-
 fs/ext4/ext4_jbd2.h  |  71 +++++++++
 fs/ext4/ext4_tcred.c | 350 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 423 insertions(+), 1 deletion(-)
 create mode 100644 fs/ext4/ext4_tcred.c

diff --git a/fs/ext4/Makefile b/fs/ext4/Makefile
index a427f6f361..9f52e3e7e9 100644
--- a/fs/ext4/Makefile
+++ b/fs/ext4/Makefile
@@ -5,7 +5,8 @@
 
 obj-$(CONFIG_EXT4_FS) += ext4.o
 
-ext4-y	:= balloc.o bitmap.o block_validity.o dir.o ext4_jbd2.o extents.o \
+ext4-y	:= balloc.o bitmap.o block_validity.o dir.o ext4_jbd2.o \
+		ext4_tcred.o extents.o \
 		extents_status.o file.o fsmap.o fsync.o hash.o ialloc.o \
 		indirect.o inline.o inode.o ioctl.o mballoc.o migrate.o \
 		mmp.o move_extent.o namei.o page-io.o readpage.o resize.o \
diff --git a/fs/ext4/ext4_jbd2.h b/fs/ext4/ext4_jbd2.h
index be54e93bde..a3177cc82e 100644
--- a/fs/ext4/ext4_jbd2.h
+++ b/fs/ext4/ext4_jbd2.h
@@ -459,4 +459,75 @@ static inline int ext4_journal_destroy(struct ext4_sb_info *sbi, journal_t *jour
 	return err;
 }
 
+/*
+ * Journal credit declaration.
+ *
+ * A caller that knows every change a handle will make declares them
+ * one by one into a struct ext4_tcred before it starts the handle, then
+ * starts the handle with ext4_tcred_total() credits.  The context
+ * remembers which shared metadata blocks have already been counted, so
+ * that a block modified by several declared operations is reserved
+ * once, as jbd2 will charge it only once:
+ *
+ * - the superblock, once per handle;
+ * - an inode table block, once per object and once per table block;
+ * - block and inode bitmaps and group descriptors, at most once per
+ *   group and once per descriptor block in the filesystem.
+ *
+ * Objects are named by a caller-supplied key, normally the inode, so
+ * that an inode that does not exist yet (being created in the same
+ * handle) can be declared before it is allocated.  Each ext4_tcred_*()
+ * call returns the credits it added, so callers can track them per
+ * operation.
+ *
+ * The object table starts in the context and is reallocated when a
+ * handle changes more objects than fit, up to EXT4_TCRED_OBJS_MAX; a
+ * caller that may declare that many calls ext4_tcred_fini() once it has
+ * the total.  An object that cannot be tracked is counted in full.
+ * The declarations may sleep, to grow the table.
+ */
+#define EXT4_TCRED_OBJS		8
+#define EXT4_TCRED_OBJS_MAX	1024
+
+struct ext4_tcred_obj {
+	const void	*eto_key;
+	u32		 eto_itb;	/* inode table block + 1, 0 if new */
+	u32		 eto_flags;	/* EXT4_TCO_* */
+};
+
+#define EXT4_TCO_INODE		0x01	/* inode table block counted */
+
+struct ext4_tcred {
+	struct super_block	*etc_sb;
+	unsigned int		 etc_credits;	/* deduplicated total */
+	unsigned int		 etc_bbitmaps;	/* block bitmap changes */
+	unsigned int		 etc_ibitmaps;	/* inode bitmap changes */
+	unsigned int		 etc_gdescs;	/* group descriptor changes */
+	unsigned int		 etc_gcredits;	/* credits of the above */
+	unsigned short		 etc_nobjs;
+	unsigned short		 etc_maxobjs;
+	struct ext4_tcred_obj	*etc_objs;	/* etc_iobjs or allocated */
+	bool			 etc_nogrow;	/* table could not grow */
+	struct ext4_tcred_obj	 etc_iobjs[EXT4_TCRED_OBJS];
+};
+
+void ext4_tcred_init(struct ext4_tcred *tc, struct super_block *sb);
+void ext4_tcred_fini(struct ext4_tcred *tc);
+unsigned int ext4_tcred_blocks(struct ext4_tcred *tc, unsigned int blocks);
+unsigned int ext4_tcred_groups(struct ext4_tcred *tc, unsigned int bbitmaps,
+			       unsigned int ibitmaps, unsigned int gdescs);
+unsigned int ext4_tcred_inode(struct ext4_tcred *tc, const void *key,
+			      struct inode *inode);
+unsigned int ext4_tcred_extents(struct ext4_tcred *tc, struct inode *inode,
+				unsigned int nblocks, unsigned int nextents,
+				unsigned int nalloc);
+unsigned int ext4_tcred_map(struct ext4_tcred *tc, const void *key,
+			    struct inode *inode, unsigned int nblocks,
+			    unsigned int nextents, unsigned int jblocks);
+
+static inline unsigned int ext4_tcred_total(const struct ext4_tcred *tc)
+{
+	return tc->etc_credits;
+}
+
 #endif	/* _EXT4_JBD2_H */
diff --git a/fs/ext4/ext4_tcred.c b/fs/ext4/ext4_tcred.c
new file mode 100644
index 0000000000..865cb10ad0
--- /dev/null
+++ b/fs/ext4/ext4_tcred.c
@@ -0,0 +1,348 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Journal credit declaration, see the comment above struct ext4_tcred.
+ *
+ * The caller declares the changes that a handle will make, and the
+ * credits of blocks that several changes modify are counted once.
+ *
+ * Author: Andreas Dilger <adilger@dilger.ca>
+ */
+
+#include <linux/slab.h>
+#include <linux/sched/mm.h>
+
+#include "ext4.h"
+#include "ext4_jbd2.h"
+#include "ext4_extents.h"
+
+/* jbd2 takes the credits of a handle as an int */
+#define EXT4_TCRED_MAX		((unsigned int)INT_MAX)
+
+/* extents held in the root of the extent tree, in the inode itself */
+#define EXT4_TCRED_ROOT_EXTENTS						\
+	((EXT4_N_BLOCKS * sizeof(__le32) -				\
+	  sizeof(struct ext4_extent_header)) / sizeof(struct ext4_extent))
+
+/**
+ * ext4_tcred_init() - start declaring the changes of a new handle
+ * @tc: declaration context, normally in the caller's transaction
+ *	structure
+ * @sb: filesystem the handle will be started on
+ *
+ * The superblock is counted here, once for the whole handle.
+ */
+void ext4_tcred_init(struct ext4_tcred *tc, struct super_block *sb)
+{
+	memset(tc, 0, offsetof(struct ext4_tcred, etc_iobjs));
+	tc->etc_sb = sb;
+	tc->etc_credits = 1;
+	tc->etc_objs = tc->etc_iobjs;
+	tc->etc_maxobjs = EXT4_TCRED_OBJS;
+}
+
+/**
+ * ext4_tcred_fini() - release the object table of a context
+ * @tc: declaration context
+ *
+ * To be called when nothing more will be declared, if the context may
+ * have tracked more than EXT4_TCRED_OBJS objects.  The total and the
+ * counters stay valid.
+ */
+void ext4_tcred_fini(struct ext4_tcred *tc)
+{
+	if (tc->etc_objs != tc->etc_iobjs)
+		kfree(tc->etc_objs);
+	tc->etc_objs = tc->etc_iobjs;
+	tc->etc_maxobjs = 0;
+	tc->etc_nobjs = 0;
+}
+
+/*
+ * Double the object table.  The table only avoids counting blocks twice,
+ * so if it cannot grow, the new object is counted in full and later
+ * objects are not tried again.
+ */
+static bool ext4_tcred_grow(struct ext4_tcred *tc)
+{
+	unsigned int max = tc->etc_maxobjs * 2;
+	struct ext4_tcred_obj *objs;
+	unsigned int nofs;
+
+	if (tc->etc_nogrow || !max || max > EXT4_TCRED_OBJS_MAX)
+		return false;
+	nofs = memalloc_nofs_save();
+	objs = kmalloc_array(max, sizeof(*objs),
+			     GFP_KERNEL | __GFP_NORETRY | __GFP_NOWARN);
+	memalloc_nofs_restore(nofs);
+	if (!objs) {
+		tc->etc_nogrow = true;
+		return false;
+	}
+	memcpy(objs, tc->etc_objs, tc->etc_nobjs * sizeof(*objs));
+	if (tc->etc_objs != tc->etc_iobjs)
+		kfree(tc->etc_objs);
+	tc->etc_objs = objs;
+	tc->etc_maxobjs = max;
+
+	return true;
+}
+
+/**
+ * ext4_tcred_blocks() - declare blocks that only this operation changes
+ * @tc: declaration context
+ * @blocks: number of blocks
+ *
+ * The total is kept below INT_MAX, so that a handle that cannot be
+ * started fails in jbd2 instead of wrapping around.
+ *
+ * Return: credits added, @blocks unless the total reached INT_MAX
+ */
+unsigned int ext4_tcred_blocks(struct ext4_tcred *tc, unsigned int blocks)
+{
+	blocks = min(blocks, EXT4_TCRED_MAX - tc->etc_credits);
+	tc->etc_credits += blocks;
+	return blocks;
+}
+
+static void ext4_tcred_add(unsigned int *count, unsigned int n)
+{
+	if (check_add_overflow(*count, n, count))
+		*count = UINT_MAX;
+}
+
+/**
+ * ext4_tcred_groups() - declare bitmap and group descriptor changes
+ * @tc: declaration context
+ * @bbitmaps: block allocations or frees, each maybe in another group
+ * @ibitmaps: inode allocations or frees, each maybe in another group
+ * @gdescs: group descriptor changes
+ *
+ * Every change may be in a different group, but a handle can never
+ * change more bitmaps than there are groups, nor more descriptor
+ * blocks than the filesystem has, whatever the number of operations.
+ * The limit is that of the filesystem at the time of the declaration,
+ * as in ext4_meta_trans_blocks(); credits already counted are kept if
+ * the filesystem grows in between.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_groups(struct ext4_tcred *tc, unsigned int bbitmaps,
+			       unsigned int ibitmaps, unsigned int gdescs)
+{
+	u64 ngroups = ext4_get_groups_count(tc->etc_sb);
+	u64 gdb = READ_ONCE(EXT4_SB(tc->etc_sb)->s_gdb_count);
+	unsigned int added;
+	u64 sum;
+
+	ext4_tcred_add(&tc->etc_bbitmaps, bbitmaps);
+	ext4_tcred_add(&tc->etc_ibitmaps, ibitmaps);
+	ext4_tcred_add(&tc->etc_gdescs, gdescs);
+
+	sum = min_t(u64, tc->etc_bbitmaps, ngroups) +
+	      min_t(u64, tc->etc_ibitmaps, ngroups) +
+	      min_t(u64, tc->etc_gdescs, gdb);
+	if (sum <= tc->etc_gcredits)
+		return 0;
+	added = ext4_tcred_blocks(tc, min_t(u64, sum - tc->etc_gcredits,
+					    UINT_MAX));
+	tc->etc_gcredits += added;
+
+	return added;
+}
+
+/*
+ * Find or add the object @key (@inode if @key is NULL).  Returns NULL
+ * when it cannot be tracked, and the caller must then count everything.
+ * Adding an object may move the table: a caller that looks up another
+ * key must not use an object pointer it got before.
+ */
+static struct ext4_tcred_obj *ext4_tcred_obj(struct ext4_tcred *tc,
+					     const void *key,
+					     struct inode *inode)
+{
+	unsigned long ipb = EXT4_SB(tc->etc_sb)->s_inodes_per_block;
+	struct ext4_tcred_obj *to;
+	u32 itb = 0;
+	int i;
+
+	if (!key)
+		key = inode;
+	if (!key)
+		return NULL;
+	/*
+	 * An inode that is being allocated has no table block yet.  The
+	 * inode number names the table block only if every group holds
+	 * whole table blocks.
+	 */
+	if (inode && inode->i_ino && ipb &&
+	    EXT4_INODES_PER_GROUP(tc->etc_sb) % ipb == 0)
+		itb = (inode->i_ino - 1) / ipb + 1;
+
+	for (i = 0; i < tc->etc_nobjs; i++) {
+		to = &tc->etc_objs[i];
+		if (to->eto_key == key) {
+			if (!to->eto_itb)
+				to->eto_itb = itb;
+			return to;
+		}
+	}
+	if (tc->etc_nobjs >= tc->etc_maxobjs && !ext4_tcred_grow(tc))
+		return NULL;
+
+	to = &tc->etc_objs[tc->etc_nobjs++];
+	to->eto_key = key;
+	to->eto_itb = itb;
+	to->eto_flags = 0;
+
+	return to;
+}
+
+static unsigned int ext4_tcred_inode_to(struct ext4_tcred *tc,
+					struct ext4_tcred_obj *to)
+{
+	int i;
+
+	if (!to)
+		return ext4_tcred_blocks(tc, 1);
+	if (to->eto_flags & EXT4_TCO_INODE)
+		return 0;
+	to->eto_flags |= EXT4_TCO_INODE;
+
+	for (i = 0; to->eto_itb && i < tc->etc_nobjs; i++) {
+		struct ext4_tcred_obj *o = &tc->etc_objs[i];
+
+		if (o != to && o->eto_itb == to->eto_itb &&
+		    (o->eto_flags & EXT4_TCO_INODE))
+			return 0;
+	}
+
+	return ext4_tcred_blocks(tc, 1);
+}
+
+/**
+ * ext4_tcred_inode() - declare a change of an inode
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @inode
+ * @inode: the inode, or NULL if it is allocated in this handle
+ *
+ * The inode table block is counted once per object, and once for all
+ * objects whose inodes share a table block.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_inode(struct ext4_tcred *tc, const void *key,
+			      struct inode *inode)
+{
+	return ext4_tcred_inode_to(tc, ext4_tcred_obj(tc, key, inode));
+}
+
+/*
+ * Extent tree or indirect blocks changed to map @nblocks logically
+ * contiguous blocks of @inode in @nextents extents, as
+ * ext4_ext_index_trans_blocks() and ext4_ind_trans_blocks().
+ */
+static u64 ext4_tcred_index(struct ext4_tcred *tc, struct inode *inode,
+			    u64 nblocks, u64 nextents)
+{
+	struct super_block *sb = tc->etc_sb;
+	u64 epb, depth;
+
+	if (inode && ext4_has_inline_data(inode))
+		return 1;
+
+	if (inode ? !ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS) :
+		    !ext4_has_feature_extents(sb)) {
+		/* the first blocks of a new inode are direct blocks */
+		if (!inode && nblocks <= EXT4_NDIR_BLOCKS)
+			return 0;
+		return DIV_ROUND_UP_ULL(max(nblocks, nextents),
+					EXT4_ADDR_PER_BLOCK(sb)) + 4;
+	}
+
+	epb = (sb->s_blocksize - sizeof(struct ext4_extent_header)) /
+	      sizeof(struct ext4_extent);
+	if (!inode) {
+		/* the first extents of a new inode fit in the inode */
+		if (nextents <= EXT4_TCRED_ROOT_EXTENTS)
+			return 0;
+		depth = nextents <= EXT4_TCRED_ROOT_EXTENTS * epb ?
+			1 : EXT4_MAX_EXTENT_DEPTH;
+	} else if (S_ISDIR(inode->i_mode)) {
+		/* directory blocks are only mapped under the inode lock */
+		depth = min(ext_depth(inode) + 1, EXT4_MAX_EXTENT_DEPTH);
+	} else {
+		/* writeback may change the tree after the declaration */
+		depth = EXT4_MAX_EXTENT_DEPTH;
+	}
+
+	if (nextents <= 1)
+		return depth * 2 + 1;
+	return depth * 3 + DIV_ROUND_UP_ULL(nextents + epb - 1, epb);
+}
+
+/**
+ * ext4_tcred_extents() - declare a mapping change in an inode's block tree
+ * @tc: declaration context
+ * @inode: the inode, or NULL if it is allocated in this handle
+ * @nblocks: logically contiguous blocks whose mapping changes, 0 if not
+ *	known
+ * @nextents: extents the @nblocks may be mapped to, at most: each one
+ *	may be allocated separately and in another group
+ * @nalloc: extents allocated, each maybe in another group
+ *
+ * Counts the extent tree (or indirect) blocks changed or allocated,
+ * and the bitmaps and descriptors of the tree blocks and @nalloc data
+ * extents, as ext4_meta_trans_blocks().  For a new inode, the blocks
+ * are the first ones of the file.  The extent tree of a directory is
+ * taken to grow by one level at most, as its blocks are only mapped
+ * under the directory's inode lock, which the caller holds; that of
+ * another inode may change between the declaration and the handle, so
+ * its full depth is assumed.  The inode itself is not counted.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_extents(struct ext4_tcred *tc, struct inode *inode,
+				unsigned int nblocks, unsigned int nextents,
+				unsigned int nalloc)
+{
+	unsigned int idx, groups;
+
+	nextents = max(nextents, 1U);
+	if (nblocks)
+		nextents = min(nextents, nblocks);
+	idx = min_t(u64, ext4_tcred_index(tc, inode, nblocks, nextents),
+		    UINT_MAX);
+	groups = idx > UINT_MAX - nalloc ? UINT_MAX : idx + nalloc;
+
+	return ext4_tcred_blocks(tc, idx) +
+	       ext4_tcred_groups(tc, groups, 0, groups);
+}
+
+/**
+ * ext4_tcred_map() - declare a block mapping change of an inode
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @inode
+ * @inode: the inode, or NULL if it is allocated in this handle
+ * @nblocks: logically contiguous blocks that may be allocated, 0 if
+ *	all are mapped already
+ * @nextents: extents of the @nblocks, each allocated separately
+ * @jblocks: data blocks written through the journal
+ *
+ * Counts the inode, the journaled data blocks, and the changes to the
+ * block tree of ext4_tcred_extents().  Blocks far apart in the file are
+ * declared with one call per range.  The caller also declares the
+ * owner's quota for the allocated blocks.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_map(struct ext4_tcred *tc, const void *key,
+			    struct inode *inode, unsigned int nblocks,
+			    unsigned int nextents, unsigned int jblocks)
+{
+	unsigned int credits = ext4_tcred_inode(tc, key, inode) +
+			       ext4_tcred_blocks(tc, jblocks);
+
+	if (nblocks)
+		credits += ext4_tcred_extents(tc, inode, nblocks, nextents,
+					      nextents);
+	return credits;
+}
+
-- 
2.43.0

