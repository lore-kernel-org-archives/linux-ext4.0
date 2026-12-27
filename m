Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365953;
	b=mlT4DgxP3063Ied5JxJkUAfrPpJukCbZ/XE5KMfvwfdi1+gWZBxqYgxV68lkij9kMV8o
	 WnSJb0yQS0JuOXA8Ffi2KNWAaTOd8rg02DNiCjLimwOBaTu3RKhuQuwnlZGLhjK3NayNM
	 ay1xI4FNU6v2D86TlcbvxddVcvJBSDpKwNlQ90rZFPBd+WzAdhLTLZsmzoD+kj7z1zXwo
	 jK1zrrG4sKsnzFY5Orv0b3Ipy9uiAUI8Tg58g8VLycrcXEjVciv10EwAMZZTEelTV9LPk
	 HWOhy05+3H0EAA161tEuCW4ggq/wcGTZyoF7RjomKOiP7M73Z0dgb3yLP91jutYZjxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F/AI3SSDMf3M3r1oUVLaFrj/0/nMOQqXMv707+0o+0I=;
	b=1TBI57hjGNZy4py/WfpapII3D4l17f0BbfVUtas+ZIctEAK5VCcWcD8IU3SbJd9lx1oX
	 fhPF7O9A7pWEilZe/o+8WCzo2eHH4E7epxpm/2JEpFg0HYlr6ZWJBp1W7cz7iDLQIQGMO
	 fAQ2vF3lVMXDE4g566gtZODQcDPhYOvRsf+qz7OnMYFH1IfG69WkGoHcc9fjy2OyM6cBi
	 NG5MnUX6QRv+cz9TWNS230TEnc2UY/pDxmtXY0edxtjtc5FZ8MTa8bdQeGBvUJcgW33s3
	 TTzK1jo3EuTLZ+r5jln1w9kDVilyIeueaZicDS9AeAO6rs6+aJpuQrm/DUmYRMFYPww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="h6Zct2L/";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4D4606A321
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E4D4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=h6Zct2L/
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f71bcc2762so24306765ad.3
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 02:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798365952; x=1798970752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/AI3SSDMf3M3r1oUVLaFrj/0/nMOQqXMv707+0o+0I=;
        b=h6Zct2L/G41V28G6VsYwVb+4LM1+YcFs2isQC5N2Mje6OLj+hERk9TmZBghitwRBLo
         SA/QBcCDivahGpRRMfIFz9ieT22WzK6UrONAWyqrNoSoOM23u8ARPbId7vo9/C0s15ts
         xjhZIW2RFojhQw/Hdm0gi5r0tgJNpmw4QrVK1zVrz4IplKhCUJG3aof0v2H+Sxj9C4dK
         IpuHAhYodw9NSxA3EuHvEEnyRDUE52uivb31JecGRKBBcyFAee26fHrr+HjuWDBHYyE9
         b1eM16OJLrY/YwfeyL68IRD9zyHluBDW8yB1Bqj10k5qijLWQatZE/Hnh9DBdh/F9TyI
         1OKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365952; x=1798970752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F/AI3SSDMf3M3r1oUVLaFrj/0/nMOQqXMv707+0o+0I=;
        b=1yGwcC5tV0hAu8Utq2prE/DximvHwM6fu34lTdZ6MTvGxot0p5oUL8nUyJPIjNqrH1
         G5czP5/pj+BX/qeQHhz/6Pam8rX9QpMIMsAc/Wh/glVXC/IaaStkFNMdvUO6gFHNjlnd
         RYtT5BEiB/RPSpH2sz+vb3bJhs6tUem+bn+kDY4vJ3t8+Zwbz74XxO9B4d7bR/f+DE0d
         EPTrvU6tIyp6GrG2BwSDiapAoaNulssHr1YjTIwxF8GMP1e+yNIAV2x1NU3Q7dbz8mpn
         6zngy4uO3JFJenaA6x0xeln/fcCVwjju6qZWeONgLxGCGfd2ROHmrQbKp/nSZrJMFEbM
         Hq/Q==
X-Gm-Message-State: AB4q+uGVpMSa4j8vaHzBG4OKWzbbeARnPHSTZgQQge+hR5xTEvAJDYBb
	UIoJa+NPUXlfr+Gm7mGycKOWRqhxH0dq2GzMvFzDg2S7NkBrDWAxGFyq9qF6SfWjPN7wht/zCw9
	H7NJz+Oc=
X-Gm-Gg: AZFdTZeD74A6WjL77GVGURsbSr3mbV6ZEv4+XBHWVuy5dZChlIPUwUwVL5m/cVqEH7d
	xRYISe2tc6F/+E4X8SDDix0du5CFk6c3HKflvhj9Z3nubRJ8W6j432xJAmQdN1xSvgIdcpTu1sZ
	Ucv4txO39SilTVi1earXW4MRZLogxayhLik48tKESn41Go9SxoDtPu1W44tuX34R4gU23DTfjIj
	yfXQMHFNZPB9bgifLC+nsVQWwcIxa8uJdLyo0fUDDwVgjxDSEsGW/AT1T7UHbUhloOmiLLTnHxd
	ULEQjH1LTNmBN7cvIbykxS7uQ65GI6JzliAHcz2pDd6FljwV5jm6QQpkqun7MxMtokB5bYRMDDH
	/FAu72peL2fS30OKfBJlqEvpnZTXWHUqj/NeA8pQKNnhsYx4FuAuKer6vLD39vu4J6LcvqKjG76
	hYDtNQEvU1xwGc6sq37dtJKBX38B6xq33Ue/znyb4QvLjLqUF72QIiwU/ARvqF7cwsoeL8wF+ri
	rpNgzzYnUMKoz6mfUdIQDdwEsI0uOiN2XBNKCiPEHGQ7ukeTkep+AUBd9v6pxVqpfGl2/vJY90T
	9HYHnp9JtLjv/4DCyd6h5qr4kVZt4ziJqyxr2RMCRAuJ2IDdJVIvzO0ig4qcFndZKhUDU6oOceJ
	Q/DKJAJLvJ++Amp8=
X-Received: by 2002:a17:903:244f:b0:2f7:55c1:41fd with SMTP id d9443c01a7336-2f772321142mr144260655ad.32.1798365951762;
        Sun, 27 Dec 2026 02:05:51 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm17802871b3a.53.2026.12.27.02.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:05:51 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [RFC PATCH v2 07/12] ext4: declare the credits of xattr changes
Date: Sun, 27 Dec 2026 03:03:17 -0700
Message-ID: <20261227100543.692846-8-adilger@dilger.ca>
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

Add ext4_tcred_inode_alloc() and ext4_tcred_xattr_set().  As
__ext4_xattr_set_credits(), an xattr change may clone the shared
external xattr block: the old block changes its reference count or
is freed, the EA inodes it references get one more reference, and a
new block is allocated, each with its bitmap and group descriptor.
The old block of an inode is counted once per handle.  With the
ea_inode feature, the value may be stored in a new EA inode, whose
project quota entry is that of ext4_new_inode() (the root directory
with PROJINHERIT, else the default project) and may be allocated in
the handle.  An old EA inode that loses its last reference only
changes its inode and the orphan list in the handle, as
ext4_put_ea_inode() frees its blocks from a work item.

Compute ext4_xattr_set_credits(), used for setxattr, ACL changes and
setting an encryption context, with these declarations.

ext4_xattr_set_handle() refused an xattr change with ENOSPC when the
handle had fewer credits left than __ext4_xattr_set_credits() for
the change alone.  A declared handle has no such margin: the blocks
the change shares with the rest of the handle are dirtied already,
and the bitmaps and descriptors are bounded by the filesystem size.
Check the credits with the same declaration instead, counting the EA
inode references of the block it holds
(ext4_xattr_block_ea_inodes()), and try to extend the handle before
failing.

Credits requested and blocks dirtied, measured as for chown:

  handle                     before   after   dirtied
  ------                     ------   -----   -------
  setxattr                       11      12         7

setxattr reserves one credit more, for the superblock that every
declared handle counts.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/ext4_jbd2.h  |  14 +++-
 fs/ext4/ext4_tcred.c | 162 +++++++++++++++++++++++++++++++++++++++++++
 fs/ext4/xattr-test.c |  24 ++++++-
 fs/ext4/xattr.c      |  73 ++++++++++++++++---
 fs/ext4/xattr.h      |   2 +
 5 files changed, 262 insertions(+), 13 deletions(-)

diff --git a/fs/ext4/ext4_jbd2.h b/fs/ext4/ext4_jbd2.h
index 7e3fa7b4fb..3a1934cf33 100644
--- a/fs/ext4/ext4_jbd2.h
+++ b/fs/ext4/ext4_jbd2.h
@@ -475,7 +475,8 @@ static inline int ext4_journal_destroy(struct ext4_sb_info *sbi, journal_t *jour
  *   allocation of an entry once per (type, id), and the quota file
  *   inode once per quota type;
  * - block and inode bitmaps and group descriptors, at most once per
- *   group and once per descriptor block in the filesystem.
+ *   group and once per descriptor block in the filesystem;
+ * - the old block of an inode's external xattr block, once per inode.
  *
  * Objects are named by a caller-supplied key, normally the inode, so
  * that an inode that does not exist yet (being created in the same
@@ -487,7 +488,8 @@ static inline int ext4_journal_destroy(struct ext4_sb_info *sbi, journal_t *jour
  * handle changes more objects than fit, up to EXT4_TCRED_OBJS_MAX; a
  * caller that may declare that many calls ext4_tcred_fini() once it has
  * the total.  An object that cannot be tracked is counted in full.
- * The declarations may sleep, to grow the table.
+ * The declarations may sleep, to grow the table or to read an inode's
+ * xattr block.
  *
  * The caller calls dquot_initialize() on the inodes whose quota it
  * declares, before the declaration: quota changes in a handle do not
@@ -510,6 +512,7 @@ struct ext4_tcred_obj {
 };
 
 #define EXT4_TCO_INODE		0x01	/* inode table block counted */
+#define EXT4_TCO_XATTR_OLD	0x02	/* old xattr block counted */
 #define EXT4_TCO_ORPHAN		0x04	/* orphan list update counted */
 #define EXT4_TCO_QUOTA(type)	(0x10 << (type)) /* held entry counted */
 
@@ -543,6 +546,7 @@ unsigned int ext4_tcred_groups(struct ext4_tcred *tc, unsigned int bbitmaps,
 			       unsigned int ibitmaps, unsigned int gdescs);
 unsigned int ext4_tcred_inode(struct ext4_tcred *tc, const void *key,
 			      struct inode *inode);
+unsigned int ext4_tcred_inode_alloc(struct ext4_tcred *tc, const void *key);
 unsigned int ext4_tcred_orphan(struct ext4_tcred *tc, const void *key,
 			       struct inode *inode);
 unsigned int ext4_tcred_quota(struct ext4_tcred *tc, int type, u32 id,
@@ -559,6 +563,12 @@ unsigned int ext4_tcred_extents(struct ext4_tcred *tc, struct inode *inode,
 unsigned int ext4_tcred_map(struct ext4_tcred *tc, const void *key,
 			    struct inode *inode, unsigned int nblocks,
 			    unsigned int nextents, unsigned int jblocks);
+unsigned int __ext4_tcred_xattr_set(struct ext4_tcred *tc, const void *key,
+				    struct inode *inode, unsigned int ea_refs,
+				    size_t value_len, bool is_create);
+unsigned int ext4_tcred_xattr_set(struct ext4_tcred *tc, const void *key,
+				  struct inode *inode, size_t value_len,
+				  bool is_create);
 
 static inline unsigned int ext4_tcred_total(const struct ext4_tcred *tc)
 {
diff --git a/fs/ext4/ext4_tcred.c b/fs/ext4/ext4_tcred.c
index 075d29c662..7c69320951 100644
--- a/fs/ext4/ext4_tcred.c
+++ b/fs/ext4/ext4_tcred.c
@@ -13,6 +13,7 @@
 #include "ext4.h"
 #include "ext4_jbd2.h"
 #include "ext4_extents.h"
+#include "xattr.h"
 
 /* jbd2 takes the credits of a handle as an int */
 #define EXT4_TCRED_MAX		((unsigned int)INT_MAX)
@@ -240,6 +241,22 @@ unsigned int ext4_tcred_inode(struct ext4_tcred *tc, const void *key,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_inode);
 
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
 static unsigned int ext4_tcred_orphan_to(struct ext4_tcred *tc,
 					 struct ext4_tcred_obj *to)
 {
@@ -488,6 +505,39 @@ unsigned int ext4_tcred_quota_inode(struct ext4_tcred *tc,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_quota_inode);
 
+/*
+ * The project quota of a new EA inode.  ext4_xattr_inode_create() gives
+ * it the user and group of its owner, which are counted with the owner,
+ * and ext4_new_inode() the project that it inherits from the root
+ * directory, or the default project.  The EA inode's dquots are
+ * initialized in the handle, so the entry may have to be allocated
+ * unless the owner or the root directory holds it.  A change of the
+ * root directory's project after the declaration is not counted.
+ */
+static unsigned int ext4_tcred_ea_quota(struct ext4_tcred *tc,
+					struct inode *owner)
+{
+	struct super_block *sb = tc->etc_sb;
+	kprojid_t projid = make_kprojid(&init_user_ns, EXT4_DEF_PROJID);
+	struct dentry *root_dentry = READ_ONCE(sb->s_root);
+	struct inode *root;
+	u32 id;
+
+	/* no EA inode is created while unmounting */
+	if (!ext4_quota_capable(sb) || !ext4_has_feature_project(sb) ||
+	    !root_dentry)
+		return 0;
+	root = d_inode(root_dentry);
+	if (ext4_test_inode_flag(root, EXT4_INODE_PROJINHERIT))
+		projid = READ_ONCE(EXT4_I(root)->i_projid);
+	id = from_kprojid(&init_user_ns, projid);
+
+	if (owner && ext4_tcred_quota_held(owner, PRJQUOTA, id))
+		return 0;
+	if (ext4_tcred_quota_held(root, PRJQUOTA, id))
+		return ext4_tcred_quota_obj(tc, root, root, PRJQUOTA);
+	return ext4_tcred_quota(tc, PRJQUOTA, id, EXT4_TCRED_QUOTA_INIT);
+}
 #else
 bool ext4_tcred_quota_held(struct inode *inode, int type, u32 id)
 {
@@ -500,6 +550,14 @@ unsigned int ext4_tcred_quota_obj(struct ext4_tcred *tc, const void *key,
 	return 0;
 }
 
+static unsigned int ext4_tcred_quota_ids(struct ext4_tcred *tc,
+					 struct ext4_tcred_obj *to,
+					 struct inode *inode,
+					 enum ext4_tcred_qop op)
+{
+	return 0;
+}
+
 unsigned int ext4_tcred_quota(struct ext4_tcred *tc, int type, u32 id,
 			      enum ext4_tcred_qop op)
 {
@@ -512,6 +570,12 @@ unsigned int ext4_tcred_quota_inode(struct ext4_tcred *tc,
 {
 	return 0;
 }
+
+static unsigned int ext4_tcred_ea_quota(struct ext4_tcred *tc,
+					struct inode *owner)
+{
+	return 0;
+}
 #endif
 
 /*
@@ -628,3 +692,101 @@ unsigned int ext4_tcred_map(struct ext4_tcred *tc, const void *key,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_map);
 
+/**
+ * __ext4_tcred_xattr_set() - declare setting or removing an xattr
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @inode
+ * @inode: the inode, or NULL if it is allocated in this handle
+ * @ea_refs: EA inodes referenced by the inode's xattr block
+ * @value_len: length of the new value
+ * @is_create: no old value is replaced
+ *
+ * As ext4_tcred_xattr_set(), for a caller that holds the inode's
+ * xattr_sem and has counted the references in its xattr block with
+ * ext4_xattr_block_ea_inodes().
+ *
+ * Return: credits added
+ */
+unsigned int __ext4_tcred_xattr_set(struct ext4_tcred *tc, const void *key,
+				    struct inode *inode, unsigned int ea_refs,
+				    size_t value_len, bool is_create)
+{
+	struct super_block *sb = tc->etc_sb;
+	struct ext4_tcred_obj *to = ext4_tcred_obj(tc, key, inode);
+	unsigned int credits = ext4_tcred_inode_to(tc, to);
+
+	if (!to || !(to->eto_flags & EXT4_TCO_XATTR_OLD)) {
+		if (to)
+			to->eto_flags |= EXT4_TCO_XATTR_OLD;
+		credits += ext4_tcred_blocks(tc, 1 + ea_refs) +
+			   ext4_tcred_groups(tc, 1, 0, 1);
+	}
+	credits += ext4_tcred_blocks(tc, 1) + ext4_tcred_groups(tc, 1, 0, 1);
+
+	if (inode) {
+		credits += ext4_tcred_quota_ids(tc, to, inode,
+						EXT4_TCRED_QUOTA_UPDATE);
+		/* inline data pushed out to a block */
+		if (ext4_has_inline_data(inode))
+			credits += ext4_tcred_blocks(tc, 1) +
+				   ext4_tcred_extents(tc, inode, 1, 1, 1);
+	}
+	if (ext4_has_feature_ea_inode(sb)) {
+		/* value blocks and one extent tree block */
+		unsigned int blocks = DIV_ROUND_UP(value_len,
+						   sb->s_blocksize) + 1;
+
+		credits += ext4_tcred_inode_alloc(tc, NULL) +
+			   ext4_tcred_blocks(tc, blocks) +
+			   ext4_tcred_groups(tc, blocks, 0, blocks);
+		/*
+		 * The reference of the old EA inode and its orphan list
+		 * entry.  Its blocks are freed later, in another handle,
+		 * by the work of ext4_put_ea_inode().
+		 */
+		if (!is_create)
+			credits += ext4_tcred_blocks(tc, 2);
+		/* last, as it may add an object */
+		credits += ext4_tcred_ea_quota(tc, inode);
+	}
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
+ * is freed, the EA inodes it references get one more reference, and a
+ * new block is allocated, each with its bitmap and group descriptor.
+ * The old block of an inode is counted once per handle: after the
+ * first change the inode's block is either unchanged or one already in
+ * this handle.  The quota of a new block or EA inode is charged to the
+ * inode's owner; for a new inode the caller declares it.  With the
+ * ea_inode feature, the value may be stored in a new EA inode, and
+ * unless @is_create the old value may be in an EA inode that loses a
+ * reference.  This may read the inode's xattr block, under its
+ * xattr_sem.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_xattr_set(struct ext4_tcred *tc, const void *key,
+				  struct inode *inode, size_t value_len,
+				  bool is_create)
+{
+	unsigned int ea_refs = 0;
+
+	if (inode && ext4_has_feature_ea_inode(tc->etc_sb) &&
+	    EXT4_I(inode)->i_file_acl)
+		ea_refs = ext4_xattr_inode_ea_inodes(inode);
+
+	return __ext4_tcred_xattr_set(tc, key, inode, ea_refs, value_len,
+				      is_create);
+}
+
diff --git a/fs/ext4/xattr-test.c b/fs/ext4/xattr-test.c
index 480bb4ac19..0e85595132 100644
--- a/fs/ext4/xattr-test.c
+++ b/fs/ext4/xattr-test.c
@@ -1596,16 +1596,34 @@ static void test_xattr_credits_usage_expand_and_delete(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ret, 0);
 	KUNIT_EXPECT_EQ(test, credits_out, 0);
 
-	/* With s_journal set, ext4_xattr_set_credits() returns credits_create */
+	/*
+	 * With s_journal set, ext4_xattr_set_credits() returns the credits
+	 * declared for the change, which share the superblock, inode and
+	 * quota blocks with the rest of a handle
+	 */
 	ctx->sbi.s_journal = fake_journal;
 	ret = ext4_xattr_set_credits(inode, 1500, true, &credits_out);
 	ctx->sbi.s_journal = NULL;
 	KUNIT_EXPECT_EQ(test, ret, 0);
-	KUNIT_EXPECT_EQ(test, credits_out, credits_create);
+	{
+		struct ext4_tcred tc;
 
-	/* Handle with only 1 buffer credit (< credits) fails with -ENOSPC */
+		ext4_tcred_init(&tc, &ctx->sb);
+		__ext4_tcred_xattr_set(&tc, NULL, inode, 0, 1500, true);
+		KUNIT_EXPECT_EQ(test, credits_out, ext4_tcred_total(&tc));
+		ext4_tcred_fini(&tc);
+	}
+	KUNIT_EXPECT_GT(test, credits_out, 0);
+
+	/*
+	 * Handle with only 1 buffer credit (< credits) that cannot be
+	 * extended (aborted, as jbd2_journal_extend() cannot use the fake
+	 * handle) fails with -ENOSPC
+	 */
+	fake_handle.h_aborted = 1;
 	ret = ext4_xattr_set_handle(&fake_handle, inode, EXT4_XATTR_INDEX_USER,
 				    "k", "v", 1, XATTR_CREATE);
+	fake_handle.h_aborted = 0;
 	KUNIT_EXPECT_EQ(test, ret, -ENOSPC);
 
 	/*
diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
index 277731c424..129cc6d8b5 100644
--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -2392,6 +2392,47 @@ static struct buffer_head *ext4_xattr_get_block(struct inode *inode)
 	return bh;
 }
 
+/*
+ * EA inodes referenced by an xattr block, each of which gets another
+ * reference if the block is cloned.
+ */
+unsigned int ext4_xattr_block_ea_inodes(struct buffer_head *block_bh)
+{
+	struct ext4_xattr_entry *entry;
+	unsigned int refs = 0;
+
+	if (!block_bh)
+		return 0;
+	for (entry = BFIRST(block_bh); !IS_LAST_ENTRY(entry);
+	     entry = EXT4_XATTR_NEXT(entry))
+		if (entry->e_value_inum)
+			refs++;
+	return refs;
+}
+
+/*
+ * The same for the xattr block of @inode, read under its xattr_sem, as
+ * another xattr change may rewrite the block.  If the block cannot be
+ * read now, count as many references as a block can hold.
+ */
+unsigned int ext4_xattr_inode_ea_inodes(struct inode *inode)
+{
+	struct buffer_head *bh;
+	unsigned int refs;
+
+	down_read(&EXT4_I(inode)->xattr_sem);
+	bh = ext4_xattr_get_block(inode);
+	if (IS_ERR(bh))
+		refs = (inode->i_sb->s_blocksize -
+			sizeof(struct ext4_xattr_header)) / EXT4_XATTR_LEN(1);
+	else
+		refs = ext4_xattr_block_ea_inodes(bh);
+	up_read(&EXT4_I(inode)->xattr_sem);
+	if (!IS_ERR(bh))
+		brelse(bh);
+	return refs;
+}
+
 /*
  * ext4_xattr_set_handle()
  *
@@ -2432,10 +2473,16 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 
 	ext4_write_lock_xattr(inode, &no_expand);
 
-	/* Check journal credits under write lock. */
+	/*
+	 * Check journal credits under write lock.  The handle may have been
+	 * started for several changes declared together, whose shared
+	 * blocks this change dirties again without using credits, so try to
+	 * extend the handle before giving up.
+	 */
 	if (ext4_handle_valid(handle)) {
 		struct buffer_head *bh;
-		int credits;
+		struct ext4_tcred tc;
+		int credits, missing;
 
 		bh = ext4_xattr_get_block(inode);
 		if (IS_ERR(bh)) {
@@ -2443,12 +2490,16 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 			goto cleanup;
 		}
 
-		credits = __ext4_xattr_set_credits(inode->i_sb, inode, bh,
-						   value_len,
-						   flags & XATTR_CREATE);
+		ext4_tcred_init(&tc, inode->i_sb);
+		__ext4_tcred_xattr_set(&tc, NULL, inode,
+				       ext4_xattr_block_ea_inodes(bh),
+				       value_len, flags & XATTR_CREATE);
+		credits = ext4_tcred_total(&tc);
+		ext4_tcred_fini(&tc);
 		brelse(bh);
 
-		if (jbd2_handle_buffer_credits(handle) < credits) {
+		missing = credits - jbd2_handle_buffer_credits(handle);
+		if (missing > 0 && ext4_journal_extend(handle, missing, 0)) {
 			error = -ENOSPC;
 			goto cleanup;
 		}
@@ -2575,8 +2626,14 @@ int ext4_xattr_set_credits(struct inode *inode, size_t value_len,
 	if (IS_ERR(bh)) {
 		err = PTR_ERR(bh);
 	} else {
-		*credits = __ext4_xattr_set_credits(inode->i_sb, inode, bh,
-						    value_len, is_create);
+		struct ext4_tcred tc;
+
+		ext4_tcred_init(&tc, inode->i_sb);
+		__ext4_tcred_xattr_set(&tc, NULL, inode,
+				       ext4_xattr_block_ea_inodes(bh),
+				       value_len, is_create);
+		*credits = ext4_tcred_total(&tc);
+		ext4_tcred_fini(&tc);
 		brelse(bh);
 		err = 0;
 	}
diff --git a/fs/ext4/xattr.h b/fs/ext4/xattr.h
index 1a72e68cea..26408c186a 100644
--- a/fs/ext4/xattr.h
+++ b/fs/ext4/xattr.h
@@ -180,6 +180,8 @@ extern int ext4_xattr_set_credits(struct inode *inode, size_t value_len,
 extern int __ext4_xattr_set_credits(struct super_block *sb, struct inode *inode,
 				struct buffer_head *block_bh, size_t value_len,
 				bool is_create);
+unsigned int ext4_xattr_block_ea_inodes(struct buffer_head *block_bh);
+unsigned int ext4_xattr_inode_ea_inodes(struct inode *inode);
 
 extern int ext4_xattr_delete_inode(handle_t *handle, struct inode *inode,
 				   int extra_credits);
-- 
2.43.0

