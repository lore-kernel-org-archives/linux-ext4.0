Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134004;
	b=C8dmcbx8d/t0E85ntQ83pXMsSyjKmJ04D5e68nYz6DIZTnneJYq8VY9uwSXKfysgarT+
	 519qqmHZ8j4nsLdjDD8Gt/eD119/DIkVm1z4+3ZXT0an57yr72wDzTfy+BmwstaUJ7n3K
	 WuaarmW4LW7IW2otK6NMXdR942ZxVuuNOpicWstVMDcymjFZFz7NFOLAq1Rwl13EmdONm
	 glUCiEUqw3z+nrjJ+abeieqzhS1gGP4b3qHFsGsquenR42j3TDGOpsxiI4xaEOFRR5Bqd
	 vuC0mngs9LlQnH77koHY4jX4Zr3tXL4cgVbMm/qj2XiazxJmq1P15FJjCq1zM8BJCwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=pi+nIvgRMxQtoOB9Dr8xj6TkdnHWyVSYqDtjRNLXP4w=;
	b=jLImLOPZXiT45zgscEZULxw5acvy+/yrO42wQSgSDsx7n8a3s4W10Mfn4ljDKTNQqYR4
	 fLxsHn4zRa9a72H8+tQVkhm9x7Es9kN/xF2bNvV99B+JVeMK25c04Bj56JLoN2iBwRZi1
	 lXLS/6fKSPb1KtgGjHyG90zPqSpYZrOtlbaqf+0j5qMiuCanD8iBR8RNLTq3z4iT80o51
	 9eKv/Go9O6uWXlQKDf/zKLYB65Y2fUF9/Kc/T8W1kd4dvrh7dqfcnAqMCA4oIYhKcTI+k
	 atFcWhZ2EutGdRvw8EuVrtxZ/KXjL6l1rJqGYHPHbk/Kz4RMvDhMv4CCAKLMq7W9Vyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qYZRgjps;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E68606A31A;
	Thu, 24 Dec 2026 17:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qYZRgjps
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=pi
	+nIvgRMxQtoOB9Dr8xj6TkdnHWyVSYqDtjRNLXP4w=; b=qYZRgjpsvBlDmGmlZO
	GkmyPQMGPLkZXElyDxaIDgPqAYrBQ086KVZcKNznfSKtUgMebN/8pXKxcMzSfn5p
	ZkMKyy3LIreRDS07IvHtndAziDJA9lVbvTcNiW9PSilZS5DMcyX6VG5z6xftZ0Jd
	dTPPdUX49RgjEPX1VvdEeAzVs=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDXHyTVWC1rcw69Mw--.1751S2;
	Fri, 25 Dec 2026 01:39:34 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ext4: roll back inode body after xattr update failure
Date: Fri, 25 Dec 2026 01:39:33 +0800
Message-ID: <20261224173933.2976765-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:PSgvCgDXHyTVWC1rcw69Mw--.1751S2
X-Coremail-Antispam: 1Uf129KBjvJXoWfJF4xZw4xGr1DGrykZFy3CFg_yoWkXr18pF
	W3K34kAw45WryqgF40kr1UZ3Wa93ZrGr4UZrWxK34rAF1jqrn7tFyrtr1UCF4Yvr4kWa1q
	qF4DGw1UZanxK3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07bU9N3UUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8hZxeGstWNYitAAA3z

When replacing an external xattr with a value that fits in the inode
body, ext4_xattr_set_handle() updates the inode body before removing the
old external entry. If the external update fails, the modified inode
body remains in the buffer without an inode checksum update. A retry
can then report success, and removing the inode-body entry can expose
the old external value again.

Roll back the inode-body xattr data, cached xattr state, and inline-data
offset on failure. Keep the new and old EA inode references for the
whole update and undo their reference and quota changes when the
operation fails.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>

---

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
- Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled out-of-tree KVM
  build.
- Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.

Testing:
- Unmodified kernel: the first xattr shrink returned ENOSPC; a retry
  returned success, and removing the attribute resurrected the old
  200-byte value.
- Patched kernel: the first xattr shrink returned ENOSPC and the retry
  also returned ENOSPC; false success and stale-value resurrection were
  not observed.
- ext4_xattr_test: 21/21 tests passed.
- Full KUnit run with fs/ext4/.kunitconfig: 562/562 tests passed.
- checkpatch --strict: 0 errors, 0 warnings, 0 checks.

Reproducer, config, and logs: 
https://gist.github.com/ForestHYS/b96e22b8a3c8c2fff0e903f74c8c0d66

The patch was prepared with assistance from AI.

diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
index 277731c424a0..ff63345e841e 100644
--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -1647,18 +1647,29 @@ static struct inode *ext4_xattr_inode_lookup_create(handle_t *handle,
  */
 #define EXT4_XATTR_BLOCK_RESERVE(inode)	min(i_blocksize(inode)/8, 1024U)
 
+struct ext4_xattr_ibody_undo {
+	void			*data;
+	size_t			size;
+	struct inode		*old_ea_inode;
+	size_t			old_ea_inode_size;
+	struct inode		*new_ea_inode;
+	u16			inline_off;
+	bool			had_xattr;
+};
+
 static int ext4_xattr_set_entry(struct ext4_xattr_info *i,
 				struct ext4_xattr_search *s,
 				handle_t *handle, struct inode *inode,
 				struct inode *new_ea_inode,
-				bool is_block)
+				bool is_block,
+				struct ext4_xattr_ibody_undo *undo)
 {
 	struct ext4_xattr_entry *last, *next;
 	struct ext4_xattr_entry *here = s->here;
 	size_t min_offs = s->end - s->base, name_len = strlen(i->name);
 	int in_inode = i->in_inode;
 	struct inode *old_ea_inode = NULL;
-	size_t old_size, new_size;
+	size_t old_size, new_size, old_ea_inode_size;
 	int ret;
 
 	/* Space used by old and new values. */
@@ -1755,13 +1766,26 @@ static int ext4_xattr_set_entry(struct ext4_xattr_info *i,
 			goto out;
 		}
 
-		/* We are ready to release ref count on the old_ea_inode. */
-		ret = ext4_xattr_inode_dec_ref(handle, old_ea_inode);
-		if (ret)
-			goto out;
+		old_ea_inode_size = le32_to_cpu(here->e_value_size);
+
+		/*
+		 * The inode body may still be changed again by the external
+		 * xattr block update.  Defer dropping the old reference until
+		 * the entire xattr update succeeds so a failure can leave the
+		 * original entry valid.
+		 */
+		if (undo) {
+			undo->old_ea_inode = old_ea_inode;
+			undo->old_ea_inode_size = old_ea_inode_size;
+			old_ea_inode = NULL;
+		} else {
+			/* We are ready to release ref count on the old_ea_inode. */
+			ret = ext4_xattr_inode_dec_ref(handle, old_ea_inode);
+			if (ret)
+				goto out;
 
-		ext4_xattr_inode_free_quota(inode, old_ea_inode,
-					    le32_to_cpu(here->e_value_size));
+			ext4_xattr_inode_free_quota(inode, old_ea_inode, old_ea_inode_size);
+		}
 	}
 
 	/* No failures allowed past this point. */
@@ -1994,7 +2018,8 @@ ext4_xattr_block_set(handle_t *handle, struct inode *inode,
 			}
 			ea_bdebug(bs->bh, "modifying in-place");
 			error = ext4_xattr_set_entry(i, s, handle, inode,
-					     ea_inode, true /* is_block */);
+					     ea_inode, true /* is_block */,
+					     NULL);
 			ext4_xattr_block_csum_set(inode, bs->bh);
 			unlock_buffer(bs->bh);
 			if (error == -EFSCORRUPTED)
@@ -2063,7 +2088,7 @@ ext4_xattr_block_set(handle_t *handle, struct inode *inode,
 	}
 
 	error = ext4_xattr_set_entry(i, s, handle, inode, ea_inode,
-				     true /* is_block */);
+				     true /* is_block */, NULL);
 	if (error == -EFSCORRUPTED)
 		goto bad_block;
 	if (error)
@@ -2301,9 +2326,97 @@ int ext4_xattr_ibody_find(struct inode *inode, struct ext4_xattr_info *i,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_xattr_ibody_find);
 
-int ext4_xattr_ibody_set(handle_t *handle, struct inode *inode,
-				struct ext4_xattr_info *i,
-				struct ext4_xattr_ibody_find *is)
+static int ext4_xattr_ibody_undo_start(struct inode *inode,
+				       struct ext4_iloc *iloc,
+				       struct ext4_xattr_ibody_undo *undo)
+{
+	struct ext4_inode *raw_inode;
+	struct ext4_xattr_ibody_header *header;
+	void *end;
+
+	if (!EXT4_INODE_HAS_XATTR_SPACE(inode))
+		return 0;
+
+	raw_inode = ext4_raw_inode(iloc);
+	header = IHDR(inode, raw_inode);
+	end = ITAIL(inode, raw_inode);
+	undo->size = end - (void *)header;
+	undo->data = kmemdup(header, undo->size, GFP_NOFS);
+	if (!undo->data)
+		return -ENOMEM;
+
+	undo->had_xattr = ext4_test_inode_state(inode, EXT4_STATE_XATTR);
+	undo->inline_off = EXT4_I(inode)->i_inline_off;
+	return 0;
+}
+
+static void
+ext4_xattr_ibody_undo_restore(struct inode *inode,
+			      struct ext4_iloc *iloc,
+			      struct ext4_xattr_ibody_undo *undo)
+{
+	struct ext4_inode *raw_inode;
+
+	if (!undo->data)
+		return;
+
+	raw_inode = ext4_raw_inode(iloc);
+	memcpy(IHDR(inode, raw_inode), undo->data, undo->size);
+	if (undo->had_xattr)
+		ext4_set_inode_state(inode, EXT4_STATE_XATTR);
+	else
+		ext4_clear_inode_state(inode, EXT4_STATE_XATTR);
+	EXT4_I(inode)->i_inline_off = undo->inline_off;
+}
+
+static void ext4_xattr_ibody_undo_abort(handle_t *handle,
+					struct inode *inode,
+					struct ext4_xattr_ibody_undo *undo)
+{
+	if (undo->new_ea_inode) {
+		int error;
+
+		error = ext4_xattr_inode_dec_ref(handle, undo->new_ea_inode);
+		if (error)
+			ext4_warning_inode(undo->new_ea_inode,
+					   "dec ref error=%d", error);
+		ext4_xattr_inode_free_quota(inode, undo->new_ea_inode,
+					    i_size_read(undo->new_ea_inode));
+		ext4_put_ea_inode(undo->new_ea_inode);
+		undo->new_ea_inode = NULL;
+	}
+	if (undo->old_ea_inode) {
+		ext4_put_ea_inode(undo->old_ea_inode);
+		undo->old_ea_inode = NULL;
+	}
+}
+
+static int ext4_xattr_ibody_undo_commit(handle_t *handle,
+					struct inode *inode,
+					struct ext4_xattr_ibody_undo *undo)
+{
+	int error;
+
+	if (undo->old_ea_inode) {
+		error = ext4_xattr_inode_dec_ref(handle, undo->old_ea_inode);
+		if (error)
+			return error;
+		ext4_xattr_inode_free_quota(inode, undo->old_ea_inode,
+					    undo->old_ea_inode_size);
+		ext4_put_ea_inode(undo->old_ea_inode);
+		undo->old_ea_inode = NULL;
+	}
+	if (undo->new_ea_inode) {
+		ext4_put_ea_inode(undo->new_ea_inode);
+		undo->new_ea_inode = NULL;
+	}
+	return 0;
+}
+
+static int __ext4_xattr_ibody_set(handle_t *handle, struct inode *inode,
+				  struct ext4_xattr_info *i,
+				  struct ext4_xattr_ibody_find *is,
+				  struct ext4_xattr_ibody_undo *undo)
 {
 	struct ext4_xattr_ibody_header *header;
 	struct ext4_xattr_search *s = &is->s;
@@ -2331,7 +2444,7 @@ int ext4_xattr_ibody_set(handle_t *handle, struct inode *inode,
 		*(__u32 *)s->first = 0;
 
 	error = ext4_xattr_set_entry(i, s, handle, inode, ea_inode,
-				     false /* is_block */);
+				     false /* is_block */, undo);
 	if (error) {
 		if (ea_inode) {
 			int error2;
@@ -2355,9 +2468,20 @@ int ext4_xattr_ibody_set(handle_t *handle, struct inode *inode,
 		header->h_magic = cpu_to_le32(0);
 		ext4_clear_inode_state(inode, EXT4_STATE_XATTR);
 	}
-	ext4_put_ea_inode(ea_inode);
+	if (undo && ea_inode)
+		undo->new_ea_inode = ea_inode;
+	else
+		ext4_put_ea_inode(ea_inode);
 	return 0;
 }
+
+int
+ext4_xattr_ibody_set(handle_t *handle, struct inode *inode,
+		     struct ext4_xattr_info *i,
+		     struct ext4_xattr_ibody_find *is)
+{
+	return __ext4_xattr_ibody_set(handle, inode, i, is, NULL);
+}
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_xattr_ibody_set);
 
 static int ext4_xattr_value_same(struct ext4_xattr_search *s,
@@ -2422,6 +2546,7 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 	struct ext4_xattr_block_find bs = {
 		.s = { .not_found = -ENODATA, },
 	};
+	struct ext4_xattr_ibody_undo undo = { };
 	int no_expand;
 	int error;
 
@@ -2486,10 +2611,15 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 	}
 
 	if (!value) {
-		if (!is.s.not_found)
-			error = ext4_xattr_ibody_set(handle, inode, &i, &is);
-		else if (!bs.s.not_found)
+		if (!is.s.not_found) {
+			error = ext4_xattr_ibody_undo_start(inode, &is.iloc, &undo);
+			if (error)
+				goto cleanup;
+			error = __ext4_xattr_ibody_set(handle, inode, &i, &is,
+						       &undo);
+		} else if (!bs.s.not_found) {
 			error = ext4_xattr_block_set(handle, inode, &i, &bs);
+		}
 	} else {
 		error = 0;
 		/* Xattr value did not change? Save us some work and bail out */
@@ -2498,12 +2628,17 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 		if (!bs.s.not_found && ext4_xattr_value_same(&bs.s, &i))
 			goto cleanup;
 
+		error = ext4_xattr_ibody_undo_start(inode, &is.iloc, &undo);
+		if (error)
+			goto cleanup;
+
 		if (ext4_has_feature_ea_inode(inode->i_sb) &&
 		    (EXT4_XATTR_SIZE(i.value_len) >
 			EXT4_XATTR_MIN_LARGE_EA_SIZE(inode->i_sb->s_blocksize)))
 			i.in_inode = 1;
 retry_inode:
-		error = ext4_xattr_ibody_set(handle, inode, &i, &is);
+		error = __ext4_xattr_ibody_set(handle, inode, &i, &is,
+					       &undo);
 		if (!error && !bs.s.not_found) {
 			i.value = NULL;
 			error = ext4_xattr_block_set(handle, inode, &i, &bs);
@@ -2518,8 +2653,8 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 			error = ext4_xattr_block_set(handle, inode, &i, &bs);
 			if (!error && !is.s.not_found) {
 				i.value = NULL;
-				error = ext4_xattr_ibody_set(handle, inode, &i,
-							     &is);
+				error = __ext4_xattr_ibody_set(handle, inode, &i,
+							       &is, &undo);
 			} else if (error == -ENOSPC) {
 				/*
 				 * Xattr does not fit in the block, store at
@@ -2533,7 +2668,11 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 			}
 		}
 	}
+	if (!error)
+		error = ext4_xattr_ibody_undo_commit(handle, inode, &undo);
 	if (!error) {
+		kfree(undo.data);
+		undo.data = NULL;
 		ext4_xattr_update_super_block(handle, inode->i_sb);
 		inode_set_ctime_current(inode);
 		inode_inc_iversion(inode);
@@ -2551,6 +2690,11 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 	ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR, handle);
 
 cleanup:
+	if (error) {
+		ext4_xattr_ibody_undo_restore(inode, &is.iloc, &undo);
+		ext4_xattr_ibody_undo_abort(handle, inode, &undo);
+	}
+	kfree(undo.data);
 	brelse(is.iloc.bh);
 	brelse(bs.bh);
 	ext4_write_unlock_xattr(inode, &no_expand);

