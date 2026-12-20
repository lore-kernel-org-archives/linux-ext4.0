Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807914;
	b=wD7YmIO57vr44s/f1SZJefweyitOVoL5StkhzYEZsYIwAkfNx+iAk/mDQEAKrVsSpQfo
	 Zxo9KdqGORhjdRVVV8fsM7wkrxyzHHTWHtNObZ4lhPviGyCM1kc1GlnyXtTzPtYxjtS8B
	 +HlSFKYrpngimoGpGoNDMnUZEsWJTAlw4Nh6ai6Doj1jx656RETlXvmBXnV1YdUq9Gkub
	 VUHwrWt98wNNMQrExY9fGb6z8RlhOTyVnJfd3eP01Dl4xRG5b47QjuU2jl4O7PnZEhbqL
	 VT4VzXoyRjTiddyT3IOdoCp1AuZO8uTIqfFf4yhVU265aVoOcMxZgMNBLnPkK0v/KVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4toYJvl8ls0MKSY50C3gjTyVkhKHvzY0KWy8/XkuI68=;
	b=RGxVlD6lBlui3SkRpvN3zEnYetIPPHPtxLdK4Z4beBiipmMN4AJmWGb6Q54DMXxecJcQ
	 DsMd+MUXJtd0Iie+YvqmVeYd6w2TP1Ar2cUpFabFV+MI+mkfYgJsSUXbCoZz5VKheUBJ8
	 yndA1DzlUEhH7Q1EbvJbn0Cr47oSGBB71y0poNur4N5HJUVUPAbRMbgXPgZiOYhF0sLXv
	 mcYFj/Oja0NNCtNh0CCtMxCHAeL0pLnXcdanxGx8YfSMlGkp3zrfRiwU2HNXncvaIo9jL
	 RjOAIoFP8YDnCsXSCBx7JKl/jDmot30zX116U8TR+Kk5mdQI0lmXwnF5NGHxRTSF6JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rkQ4MYw6;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C23606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 23:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rkQ4MYw6
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f717c96531so3963935ad.3
        for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 15:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797807913; x=1798412713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4toYJvl8ls0MKSY50C3gjTyVkhKHvzY0KWy8/XkuI68=;
        b=rkQ4MYw6oRF5J3J3p9wpo7dQ7Ye3VcqRR6jr6rPiyycMlD0B5CTBuolC1LVMpi+NQQ
         OakK+CVLsvDviB9ZHD+cowJYAb60uUaDlUCOtZFTxsBj2O2GtwJJCpdMN7TXTzUMuVJP
         5nJJaBHRCdl5Qjl0KKrA0GVmCESFs8lAJYMZ2sg6jOH3qWRulIxqLxcSaKz4MSOKiUcH
         zeTbXp8YC6YjgovHUPnf/HtHijOVs0B7QnzcCRK0P5SIaM4eGcyvsHyl+UalJ4IrVKHb
         1i0rPvZgOTnhhB8z6DvwpPqlqyn2Wfum2YHf4azcfLg+oNlipeKcRXkEkAYSGiZLfwZf
         Bj+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797807913; x=1798412713;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4toYJvl8ls0MKSY50C3gjTyVkhKHvzY0KWy8/XkuI68=;
        b=SKyhH3u8fCRENA+6rWw3CA9GajvYqaxNAdBmRkqlSjvc7noE0IhaXa9FQP7YmvQb8L
         IG/a0lMPZtH9kXVBbTW5tFIYGloFFie3XQuxY/IbgU0qEE3Fs2uv2k4oy5ZFqK5qDPwG
         gnfDcMbdrPXrCRgX5IasxIaLUtVolsvfOSwkUWjaXXtzqfKI0dBDJGcLsCGO+yw0/fcr
         i5O5Q6eRQ4MZwtra+rJ7fZdqipG5LDTaHNLvVvdwZgQ2nezQhs1HgUgOSj+dZpnJUlMb
         6zePUTlx9+xUGqT8VqwkA7r371ZcXn9L0CVJUk+bFg89Ys+EaJmmmqiW+7oNADScmZxS
         jJrQ==
X-Gm-Message-State: AB4q+uH0gSn3koniwh5zBPq5V5lq79/+hmZH0GSzBlWl5MZw63nTjs4K
	V5PrUmnBwkSV7MyxX/DtHK0oeAyDAToX4pLzUW0EnFEhbL+oVDtka9fDMIDnXLj/86c=
X-Gm-Gg: AZFdTZfHcfQuxGoO7HtPjXxJaaY0Rm1hiqb8/fSH1ZVtQGsF4LJaNpEdRXeIvTFaQBo
	hM35qelej+4saa/el+W1EncySl1/gQVX+fuMRRwSAdS1yYytc1VeC/eTcLo05EvXkpGjjo0rTjw
	FDOrbwZ5DzlYvSx+cUZYXpdwd5WobWDwWDnzLXYWT/SYaUp9yTx59xl8YWGYCZzJgN9hVnpZfRx
	W5mxOqKMdSnlOk8b+OsJnrOwof7R4X3vw2n6A8Cq1tlgZ8S7XGlJmKFymYjICnqkdiwXPAhnfaW
	ogHvyfPpqHUHppNo0zqImlcsQ7n9pcBGLbtfC7FOdBiMSQxQ/a5kbgzovfQfgVtQZJFjK4edQhA
	EntiG0iwsFVKnu8Egbhyn2csQmwJQvAopCWIC0VpCtTYSHvOMsJrX5PQz1ePhdUy8OCXVT7ooqf
	dpsqQ0RdClGHOCivNerIE+vqyTQh6YJVU3P6hsNpxVWwb+chWsnZhRTGJk0qbVfmS3C5hA1R8v4
	m3hB5Fc2YN6MCrwvYf9ob+eTVAd+WeZBpZeUQrw7jUf8MaAWYoD2SWabI2Zz6hKfdKe6VRsqMhB
	dbBh94oBpy3xqWeZ6UOe/avsjlFopmyRszUayQXsfr5EfuEJBFhLyp5RQU/ycOezAqTdHXx67AO
	khi1KtAPt8ybq1VPgkMoc+zGdhm631H+NiYaa
X-Received: by 2002:a17:903:32c6:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f58ccc5779mr42324715ad.31.1797807913102;
        Sun, 20 Dec 2026 15:05:13 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a072dd7sm32055835ad.0.2026.12.20.15.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:05:12 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Theodore Ts'o <tytso@mit.edu>
Cc: linux-ext4@vger.kernel.org,
	Andreas Dilger <adilger@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Subject: [RFC PATCH 1/2] ext4: add a journal credit declaration context
Date: Sun, 20 Dec 2026 16:04:40 -0700
Message-ID: <20261220230454.1130621-2-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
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
starts a handle by declaring each change the handle will make:
ext4_tcred_inode(), ext4_tcred_inode_alloc(), ext4_tcred_map(),
ext4_tcred_xattr_set(), ext4_tcred_dir_add(), ext4_tcred_dir_del(),
ext4_tcred_orphan(), ext4_tcred_quota() and, for anything else,
ext4_tcred_groups() and ext4_tcred_blocks().  The context remembers
what was counted, so that blocks shared between the changes are
reserved once:

- the superblock, once per handle
- an inode table block, once per object and per table block
- block and inode bitmaps and group descriptors, at most once per
  group and per descriptor block of the filesystem
- the old external xattr block of an inode, once
- a quota entry, once per (type, id) at the largest change declared,
  and the quota file inode once per quota type.  Only an entry that
  may be allocated is counted in full.  An entry that an inode
  holds already (ext4_tcred_quota_held()) is only rewritten, and is
  counted for each object (ext4_tcred_quota_obj()), as another thread
  may change the id of one of them.  An entry whose usage drops to
  zero is released by quota_release_workfn() in its own handle since
  commit dabc8b207566 ("quota: fix dqput() to follow the guarantees
  dquot_srcu should provide")

Objects are named by a key, normally the inode, so that an inode
allocated in the same handle can be declared before it exists.
ext4_tcred_once() tells a caller whether a change was already
declared for an object.  Each call returns the credits it added, and
ext4_tcred_total() is the number of credits to start the handle with.

The context holds 8 objects and 12 quota ids, small enough for the
stack.  The object table is reallocated, up to 1024 entries, for a
handle that changes more objects, and ext4_tcred_fini() frees it.
An object or quota id that cannot be tracked is counted in full.

The code is in a new file that isn't used yet, ext4_tcred.c.

The per-change estimates are the existing ones, split into blocks
that only one change modifies and the shared ones: no handle may
reserve fewer credits than its changes can dirty.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/Makefile     |   3 +-
 fs/ext4/ext4_jbd2.h  | 108 +++++++
 fs/ext4/ext4_tcred.c | 669 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 779 insertions(+), 1 deletion(-)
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
index be54e93bde..b3b550c1ab 100644
--- a/fs/ext4/ext4_jbd2.h
+++ b/fs/ext4/ext4_jbd2.h
@@ -459,4 +459,112 @@ static inline int ext4_journal_destroy(struct ext4_sb_info *sbi, journal_t *jour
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
+ * - a quota entry, once per (type, id) at the largest change declared,
+ *   and the quota file inode once per quota type;
+ * - block and inode bitmaps and group descriptors, at most once per
+ *   group and once per descriptor block in the filesystem;
+ * - the old block of an inode's external xattr block, once per inode.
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
+ */
+#define EXT4_TCRED_OBJS		8
+#define EXT4_TCRED_OBJS_MAX	1024
+#define EXT4_TCRED_QIDS		12
+
+enum ext4_tcred_qop {
+	EXT4_TCRED_QUOTA_UPDATE	= 1,	/* change an existing quota entry */
+	EXT4_TCRED_QUOTA_DEL	= 2,	/* usage may drop to zero, as UPDATE */
+	EXT4_TCRED_QUOTA_INIT	= 3,	/* entry may have to be allocated */
+};
+
+struct ext4_tcred_obj {
+	const void	*eto_key;
+	u32		 eto_itb;	/* inode table block + 1, 0 if new */
+	u32		 eto_flags;	/* EXT4_TCO_* */
+};
+
+#define EXT4_TCO_INODE		0x01	/* inode table block counted */
+#define EXT4_TCO_XATTR_OLD	0x02	/* old xattr block counted */
+#define EXT4_TCO_ORPHAN		0x04	/* orphan list update counted */
+#define EXT4_TCO_QUOTA(type)	(0x10 << (type)) /* held entry counted */
+#define EXT4_TCO_USER		0x100	/* first flag for ext4_tcred_once() */
+
+struct ext4_tcred_qid {
+	u32	etq_id;
+	u8	etq_type;
+	u8	etq_op;
+};
+
+struct ext4_tcred {
+	struct super_block	*etc_sb;
+	unsigned int		 etc_credits;	/* deduplicated total */
+	unsigned int		 etc_bbitmaps;	/* block bitmap changes */
+	unsigned int		 etc_ibitmaps;	/* inode bitmap changes */
+	unsigned int		 etc_gdescs;	/* group descriptor changes */
+	unsigned int		 etc_qfiles;	/* quota file inodes counted */
+	unsigned short		 etc_nobjs;
+	unsigned short		 etc_maxobjs;
+	struct ext4_tcred_obj	*etc_objs;	/* etc_iobjs or allocated */
+	unsigned short		 etc_nqids;
+	struct ext4_tcred_obj	 etc_iobjs[EXT4_TCRED_OBJS];
+	struct ext4_tcred_qid	 etc_qids[EXT4_TCRED_QIDS];
+};
+
+void ext4_tcred_init(struct ext4_tcred *tc, struct super_block *sb);
+void ext4_tcred_fini(struct ext4_tcred *tc);
+unsigned int ext4_tcred_blocks(struct ext4_tcred *tc, unsigned int blocks);
+unsigned int ext4_tcred_groups(struct ext4_tcred *tc, unsigned int bbitmaps,
+			       unsigned int ibitmaps, unsigned int gdescs);
+unsigned int ext4_tcred_inode(struct ext4_tcred *tc, const void *key,
+			      struct inode *inode);
+bool ext4_tcred_once(struct ext4_tcred *tc, const void *key,
+		     struct inode *inode, unsigned int flag);
+unsigned int ext4_tcred_inode_alloc(struct ext4_tcred *tc, const void *key);
+unsigned int ext4_tcred_orphan(struct ext4_tcred *tc, const void *key,
+			       struct inode *inode);
+unsigned int ext4_tcred_quota(struct ext4_tcred *tc, int type, u32 id,
+			      enum ext4_tcred_qop op);
+bool ext4_tcred_quota_held(struct inode *inode, int type, u32 id);
+unsigned int ext4_tcred_quota_obj(struct ext4_tcred *tc, const void *key,
+				  struct inode *inode, int type);
+unsigned int ext4_tcred_quota_inode(struct ext4_tcred *tc,
+				    struct inode *inode,
+				    enum ext4_tcred_qop op);
+unsigned int ext4_tcred_map(struct ext4_tcred *tc, const void *key,
+			    struct inode *inode, unsigned int nblocks,
+			    unsigned int nextents, unsigned int jblocks);
+unsigned int ext4_tcred_xattr_set(struct ext4_tcred *tc, const void *key,
+				  struct inode *inode, size_t value_len,
+				  bool is_create);
+unsigned int ext4_tcred_dir_add(struct ext4_tcred *tc, const void *key,
+				struct inode *dir);
+unsigned int ext4_tcred_dir_del(struct ext4_tcred *tc, const void *key,
+				struct inode *dir);
+
+static inline unsigned int ext4_tcred_total(const struct ext4_tcred *tc)
+{
+	return tc->etc_credits;
+}
+
 #endif	/* _EXT4_JBD2_H */
diff --git a/fs/ext4/ext4_tcred.c b/fs/ext4/ext4_tcred.c
new file mode 100644
index 0000000000..5b41b17421
--- /dev/null
+++ b/fs/ext4/ext4_tcred.c
@@ -0,0 +1,669 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Journal credit declaration, see the comment above struct ext4_tcred.
+ *
+ * The caller declares the changes that a handle will make, and the
+ * credits of blocks that several changes modify are counted once.
+ */
+
+#include <linux/slab.h>
+#include <linux/quotaops.h>
+
+#include "ext4.h"
+#include "ext4_jbd2.h"
+#include "ext4_extents.h"
+#include "xattr.h"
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
+/* double the object table; on failure the new object is not tracked */
+static bool ext4_tcred_grow(struct ext4_tcred *tc)
+{
+	unsigned int max = tc->etc_maxobjs * 2;
+	struct ext4_tcred_obj *objs;
+
+	if (!max || max > EXT4_TCRED_OBJS_MAX)
+		return false;
+	objs = kmalloc_array(max, sizeof(*objs), GFP_NOFS | __GFP_NOWARN);
+	if (!objs)
+		return false;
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
+ * Return: credits added, always @blocks
+ */
+unsigned int ext4_tcred_blocks(struct ext4_tcred *tc, unsigned int blocks)
+{
+	tc->etc_credits += blocks;
+	return blocks;
+}
+
+static unsigned int ext4_tcred_groups_sum(struct ext4_tcred *tc)
+{
+	unsigned int ngroups = ext4_get_groups_count(tc->etc_sb);
+	unsigned int gdb = EXT4_SB(tc->etc_sb)->s_gdb_count;
+
+	return min(tc->etc_bbitmaps, ngroups) + min(tc->etc_ibitmaps, ngroups) +
+	       min(tc->etc_gdescs, gdb);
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
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_groups(struct ext4_tcred *tc, unsigned int bbitmaps,
+			       unsigned int ibitmaps, unsigned int gdescs)
+{
+	unsigned int old = ext4_tcred_groups_sum(tc);
+
+	tc->etc_bbitmaps += bbitmaps;
+	tc->etc_ibitmaps += ibitmaps;
+	tc->etc_gdescs += gdescs;
+
+	return ext4_tcred_blocks(tc, ext4_tcred_groups_sum(tc) - old);
+}
+
+/*
+ * Find or add the object @key (@inode if @key is NULL).  Returns NULL
+ * when it cannot be tracked, and the caller must then count everything.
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
+	struct ext4_tcred_obj *to = ext4_tcred_obj(tc, key, inode);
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
+ * ext4_tcred_once() - check for a repeated declaration on an object
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @inode
+ * @inode: the inode, or NULL if it is allocated in this handle
+ * @flag: caller's flag for the change, EXT4_TCO_USER or above
+ *
+ * For a change that modifies the same blocks however often it is made
+ * to an object in one handle, so that the caller declares it only the
+ * first time.
+ *
+ * Return: true the first time @flag is seen for the object, and always
+ * if the object cannot be tracked
+ */
+bool ext4_tcred_once(struct ext4_tcred *tc, const void *key,
+		     struct inode *inode, unsigned int flag)
+{
+	struct ext4_tcred_obj *to = ext4_tcred_obj(tc, key, inode);
+
+	if (!to)
+		return true;
+	if (to->eto_flags & flag)
+		return false;
+	to->eto_flags |= flag;
+
+	return true;
+}
+
+/**
+ * ext4_tcred_inode_alloc() - declare the allocation of a new inode
+ * @tc: declaration context
+ * @key: identity of the new object, used by later declarations on it
+ *
+ * Counts the inode table block, the inode bitmap, the block bitmap
+ * (initialized if the group is BLOCK_UNINIT) and the group descriptor.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_inode_alloc(struct ext4_tcred *tc, const void *key)
+{
+	return ext4_tcred_inode(tc, key, NULL) +
+	       ext4_tcred_groups(tc, 1, 1, 1);
+}
+
+/**
+ * ext4_tcred_orphan() - declare adding an inode to the orphan list
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @inode
+ * @inode: the inode
+ *
+ * Counts the inode and the orphan file block, or the previous inode on
+ * the orphan list when it is removed again, once per object.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_orphan(struct ext4_tcred *tc, const void *key,
+			       struct inode *inode)
+{
+	struct ext4_tcred_obj *to = ext4_tcred_obj(tc, key, inode);
+	unsigned int credits = ext4_tcred_inode(tc, key, inode);
+
+	if (to && (to->eto_flags & EXT4_TCO_ORPHAN))
+		return credits;
+	if (to)
+		to->eto_flags |= EXT4_TCO_ORPHAN;
+
+	return credits + ext4_tcred_blocks(tc, 1);
+}
+
+#ifdef CONFIG_QUOTA
+/*
+ * Blocks changed for one quota entry, beyond the quota inode and groups.
+ *
+ * An entry whose usage drops to zero is not deleted in this handle:
+ * since v6.6 (commit dabc8b207566 "quota: fix dqput() to follow the
+ * guarantees dquot_srcu should provide") dqput() leaves the release to
+ * quota_release_workfn(), and ext4_release_dquot() starts its own handle
+ * there.  So EXT4_TCRED_QUOTA_DEL only rewrites the entry, which exists
+ * as long as the quota file agrees with the usage of the inodes.
+ */
+static unsigned int ext4_tcred_qop_blocks(struct super_block *sb,
+					  enum ext4_tcred_qop op)
+{
+	switch (op) {
+	case EXT4_TCRED_QUOTA_INIT:
+		return DQUOT_INIT_ALLOC *
+		       (EXT4_SINGLEDATA_TRANS_BLOCKS(sb) - 3) +
+		       DQUOT_INIT_REWRITE;
+	case EXT4_TCRED_QUOTA_DEL:
+	case EXT4_TCRED_QUOTA_UPDATE:
+		return 1;
+	}
+	return 0;
+}
+
+/**
+ * ext4_tcred_quota() - declare a change of a quota entry
+ * @tc: declaration context
+ * @type: quota type (USRQUOTA, GRPQUOTA, PRJQUOTA)
+ * @id: quota id
+ * @op: how much the entry may change
+ *
+ * Each (@type, @id) is counted once, for the largest @op declared.  An
+ * entry that may be allocated also changes the quota file inode and a
+ * block bitmap and group descriptor, counted once per type as
+ * EXT4_QUOTA_INIT_BLOCKS() assumes.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_quota(struct ext4_tcred *tc, int type, u32 id,
+			      enum ext4_tcred_qop op)
+{
+	struct super_block *sb = tc->etc_sb;
+	struct ext4_tcred_qid *tq = NULL;
+	unsigned int credits;
+	int i;
+
+	if (!ext4_quota_capable(sb))
+		return 0;
+
+	for (i = 0; i < tc->etc_nqids; i++) {
+		if (tc->etc_qids[i].etq_type == type &&
+		    tc->etc_qids[i].etq_id == id) {
+			tq = &tc->etc_qids[i];
+			break;
+		}
+	}
+
+	if (tq) {
+		if (tq->etq_op >= op)
+			return 0;
+		credits = ext4_tcred_qop_blocks(sb, op) -
+			  ext4_tcred_qop_blocks(sb, tq->etq_op);
+		tq->etq_op = op;
+	} else {
+		credits = ext4_tcred_qop_blocks(sb, op);
+		if (tc->etc_nqids < EXT4_TCRED_QIDS) {
+			tq = &tc->etc_qids[tc->etc_nqids++];
+			tq->etq_type = type;
+			tq->etq_id = id;
+			tq->etq_op = op;
+		}
+	}
+	credits = ext4_tcred_blocks(tc, credits);
+
+	if (op == EXT4_TCRED_QUOTA_INIT &&
+	    (!tq || !(tc->etc_qfiles & BIT(type)))) {
+		tc->etc_qfiles |= BIT(type);
+		credits += ext4_tcred_blocks(tc, 1) +
+			   ext4_tcred_groups(tc, 1, 0, 1);
+	}
+
+	return credits;
+}
+
+/**
+ * ext4_tcred_quota_held() - check if an inode holds a quota entry
+ * @inode: the inode
+ * @type: quota type (USRQUOTA, GRPQUOTA, PRJQUOTA)
+ * @id: quota id
+ *
+ * An inode with initialized dquots holds a reference on the entry of
+ * each of its ids, which keeps the entry allocated in the quota file.
+ * A change of the inode's usage then only rewrites the entry, and the
+ * caller can declare EXT4_TCRED_QUOTA_UPDATE for it.  If another thread
+ * changes the inode's id before the handle runs, that thread allocates
+ * the entry of the new id in its own handle and the inode holds it the
+ * same way, so the handle still rewrites one entry of this @type for
+ * this inode.  That is why ext4_tcred_quota_obj() counts such an entry
+ * for each inode, even if several inodes of the handle have the same id.
+ *
+ * Return: true if @id is the inode's id of @type and its entry is held
+ */
+bool ext4_tcred_quota_held(struct inode *inode, int type, u32 id)
+{
+	u32 cur;
+
+	switch (type) {
+	case USRQUOTA:
+		cur = i_uid_read(inode);
+		break;
+	case GRPQUOTA:
+		cur = i_gid_read(inode);
+		break;
+	case PRJQUOTA:
+		cur = from_kprojid(&init_user_ns, EXT4_I(inode)->i_projid);
+		break;
+	default:
+		return false;
+	}
+
+	return cur == id && rcu_access_pointer(EXT4_I(inode)->i_dquot[type]);
+}
+
+/**
+ * ext4_tcred_quota_obj() - declare a rewrite of a quota entry an inode holds
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @inode
+ * @inode: the inode, for which ext4_tcred_quota_held() is true
+ * @type: quota type (USRQUOTA, GRPQUOTA, PRJQUOTA)
+ *
+ * The entry is counted once per object and @type, see
+ * ext4_tcred_quota_held().
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_quota_obj(struct ext4_tcred *tc, const void *key,
+				  struct inode *inode, int type)
+{
+	struct ext4_tcred_obj *to = ext4_tcred_obj(tc, key, inode);
+
+	if (to && (to->eto_flags & EXT4_TCO_QUOTA(type)))
+		return 0;
+	if (to)
+		to->eto_flags |= EXT4_TCO_QUOTA(type);
+
+	return ext4_tcred_blocks(tc, 1);
+}
+
+static unsigned int ext4_tcred_quota_ids(struct ext4_tcred *tc,
+					 const void *key, struct inode *inode,
+					 enum ext4_tcred_qop op)
+{
+	u32 ids[] = {
+		[USRQUOTA] = i_uid_read(inode),
+		[GRPQUOTA] = i_gid_read(inode),
+		[PRJQUOTA] = from_kprojid(&init_user_ns,
+					  EXT4_I(inode)->i_projid),
+	};
+	unsigned int credits = 0;
+	int type;
+
+	if (!ext4_quota_capable(tc->etc_sb))
+		return 0;
+
+	for (type = 0; type < ARRAY_SIZE(ids); type++) {
+		if (ext4_tcred_quota_held(inode, type, ids[type]))
+			credits += ext4_tcred_quota_obj(tc, key, inode, type);
+		else
+			credits += ext4_tcred_quota(tc, type, ids[type], op);
+	}
+
+	return credits;
+}
+
+/**
+ * ext4_tcred_quota_inode() - declare a change of an inode's quota usage
+ * @tc: declaration context
+ * @inode: the inode, whose user, group and project ids are charged
+ * @op: how much the entries may change
+ *
+ * An entry that the inode holds is only rewritten, whatever the @op,
+ * see ext4_tcred_quota_obj().
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_quota_inode(struct ext4_tcred *tc,
+				    struct inode *inode,
+				    enum ext4_tcred_qop op)
+{
+	return ext4_tcred_quota_ids(tc, NULL, inode, op);
+}
+#else
+bool ext4_tcred_quota_held(struct inode *inode, int type, u32 id)
+{
+	return false;
+}
+
+unsigned int ext4_tcred_quota_obj(struct ext4_tcred *tc, const void *key,
+				  struct inode *inode, int type)
+{
+	return 0;
+}
+
+static unsigned int ext4_tcred_quota_ids(struct ext4_tcred *tc,
+					 const void *key, struct inode *inode,
+					 enum ext4_tcred_qop op)
+{
+	return 0;
+}
+
+unsigned int ext4_tcred_quota(struct ext4_tcred *tc, int type, u32 id,
+			      enum ext4_tcred_qop op)
+{
+	return 0;
+}
+
+unsigned int ext4_tcred_quota_inode(struct ext4_tcred *tc,
+				    struct inode *inode,
+				    enum ext4_tcred_qop op)
+{
+	return 0;
+}
+#endif
+
+/**
+ * ext4_tcred_map() - declare a block mapping change of an inode
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @inode
+ * @inode: the inode, or NULL if it is allocated in this handle
+ * @nblocks: blocks that may be allocated, 0 if all are mapped already
+ * @nextents: number of discontiguous extents of the @nblocks
+ * @jblocks: data blocks written through the journal
+ *
+ * Counts the inode, the journaled data blocks, the extent tree (or
+ * indirect) blocks that may be changed or allocated, and the bitmaps
+ * and descriptors of the allocated blocks.  The extent tree is taken
+ * to be at most one level deeper than it is now when the handle starts
+ * (ext4_ext_index_trans_blocks() assumes the full depth), so the caller
+ * must keep it from growing further.  The caller also declares the
+ * owner's quota for the allocated blocks.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_map(struct ext4_tcred *tc, const void *key,
+			    struct inode *inode, unsigned int nblocks,
+			    unsigned int nextents, unsigned int jblocks)
+{
+	struct super_block *sb = tc->etc_sb;
+	unsigned int credits, idx, newblocks;
+
+	credits = ext4_tcred_inode(tc, key, inode);
+	credits += ext4_tcred_blocks(tc, jblocks);
+	if (!nblocks)
+		return credits;
+	if (!nextents)
+		nextents = 1;
+
+	if (inode ? ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS) :
+		    ext4_has_feature_extents(sb)) {
+		int depth = inode ? ext_depth(inode) : 0;
+
+		depth = min(max(depth, 1) + 1, EXT4_MAX_EXTENT_DEPTH);
+		if (nextents == 1) {
+			idx = depth * 2;
+			newblocks = depth;
+		} else {
+			idx = depth * 3 * nextents;
+			newblocks = depth * 2 * nextents;
+		}
+	} else {
+		/*
+		 * N / addr_per_block + 1 indirect, 2 dindirect, 1 tindirect,
+		 * for each extent as they may be far apart
+		 */
+		newblocks = DIV_ROUND_UP(nblocks, EXT4_ADDR_PER_BLOCK(sb)) + 4;
+		newblocks *= nextents;
+		idx = newblocks;
+	}
+	credits += ext4_tcred_blocks(tc, idx);
+	credits += ext4_tcred_groups(tc, nextents + newblocks, 0,
+				     nextents + newblocks);
+
+	return credits;
+}
+
+/**
+ * ext4_tcred_xattr_set() - declare setting or removing an xattr
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @inode
+ * @inode: the inode, or NULL if it is allocated in this handle
+ * @value_len: length of the new value
+ * @is_create: no old value is replaced
+ *
+ * As __ext4_xattr_set_credits(), an xattr change may clone the shared
+ * external xattr block: the old block changes its reference count or
+ * is freed, and a new block is allocated, each with its bitmap and
+ * group descriptor.  The old block of an inode is counted once per
+ * handle: after the first change the inode's block is either unchanged
+ * or one already in this handle.  The quota of a new block is charged
+ * to the inode's owner; for a new inode the caller declares it.  With
+ * the ea_inode feature, the value may be stored in a new EA inode, and
+ * unless @is_create the old value may be in an EA inode that is freed,
+ * as __ext4_xattr_set_credits() assumes.  The references taken on the
+ * EA inodes of a shared xattr block when it is cloned are not counted.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_xattr_set(struct ext4_tcred *tc, const void *key,
+				  struct inode *inode, size_t value_len,
+				  bool is_create)
+{
+	struct super_block *sb = tc->etc_sb;
+	struct ext4_tcred_obj *to = ext4_tcred_obj(tc, key, inode);
+	unsigned int credits = ext4_tcred_inode(tc, key, inode);
+
+	if (!to || !(to->eto_flags & EXT4_TCO_XATTR_OLD)) {
+		if (to)
+			to->eto_flags |= EXT4_TCO_XATTR_OLD;
+		credits += ext4_tcred_blocks(tc, 1) +
+			   ext4_tcred_groups(tc, 1, 0, 1);
+	}
+	credits += ext4_tcred_blocks(tc, 1) + ext4_tcred_groups(tc, 1, 0, 1);
+
+	if (inode)
+		credits += ext4_tcred_quota_ids(tc, key, inode,
+						EXT4_TCRED_QUOTA_UPDATE);
+	if (inode && ext4_has_inline_data(inode))
+		credits += ext4_tcred_blocks(tc,
+				ext4_chunk_trans_extent(inode, 1) + 1);
+	if (ext4_has_feature_ea_inode(sb)) {
+		/* value blocks and one extent tree block */
+		unsigned int blocks = DIV_ROUND_UP(value_len,
+						   sb->s_blocksize) + 1;
+		struct inode *root = d_inode(sb->s_root);
+
+		/*
+		 * Until its quota is moved to @inode, the new EA inode is
+		 * charged to the caller's ids and to the project that it
+		 * inherits from the root directory.
+		 */
+		credits += ext4_tcred_quota(tc, USRQUOTA,
+				from_kuid(&init_user_ns, current_fsuid()),
+				EXT4_TCRED_QUOTA_UPDATE) +
+			   ext4_tcred_quota(tc, GRPQUOTA,
+				from_kgid(&init_user_ns, current_fsgid()),
+				EXT4_TCRED_QUOTA_UPDATE) +
+			   ext4_tcred_quota(tc, PRJQUOTA,
+				from_kprojid(&init_user_ns,
+					     EXT4_I(root)->i_projid),
+				EXT4_TCRED_QUOTA_UPDATE);
+		credits += ext4_tcred_inode_alloc(tc, NULL) +
+			   ext4_tcred_blocks(tc, blocks) +
+			   ext4_tcred_groups(tc, blocks, 0, blocks);
+		if (!is_create) {
+			/* old EA inode and its blocks are freed */
+			blocks = (XATTR_SIZE_MAX >> sb->s_blocksize_bits) + 1;
+			credits += ext4_tcred_blocks(tc, 1) +
+				   ext4_tcred_groups(tc, blocks + 1, 1,
+						     blocks + 1);
+		}
+	}
+
+	return credits;
+}
+
+/**
+ * ext4_tcred_dir_add() - declare adding a directory entry
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @dir
+ * @dir: the directory, or NULL if it is created in this handle
+ *
+ * Counts a new directory block with its mapping and, for an htree
+ * directory, the split of every index level (old and new index block,
+ * bitmap and descriptor, as EXT4_INDEX_EXTRA_TRANS_BLOCKS).
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_dir_add(struct ext4_tcred *tc, const void *key,
+				struct inode *dir)
+{
+	unsigned int levels = ext4_dir_htree_level(tc->etc_sb);
+
+	return ext4_tcred_map(tc, key, dir, 1, 1, 1) +
+	       ext4_tcred_blocks(tc, 2 * levels) +
+	       ext4_tcred_groups(tc, levels, 0, levels);
+}
+
+/**
+ * ext4_tcred_dir_del() - declare removing a directory entry
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @dir
+ * @dir: the directory
+ *
+ * Counts the directory inode and the block holding the entry.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_dir_del(struct ext4_tcred *tc, const void *key,
+				struct inode *dir)
+{
+	return ext4_tcred_inode(tc, key, dir) + ext4_tcred_blocks(tc, 1);
+}
-- 
2.43.0

