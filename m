Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168895;
	b=JRcgpLh4l5lsEogi15vSGJWw/V8GJwgMHrEphnleaHOood0AUYLnWGrhgwX6MnjqR43T
	 L8P6gowrNp2PRvpLAxFIKY7NFDk++4wpxNN8cJ9epd0Fpyl4EK9GIY2zE1SKaxz0ZajdO
	 RYiJEk+WlRVfKUHUCAk6p4RcBfBD5hZZmqyqVwrxffmTIi7EnMnflPQxxYWuYqw3A2VTk
	 98Ll+Pt7SIWb2Ro5IlnkPpQgY8c57/GZ1/vbprH+hQc+0Ye6hPrwwrGG9AOohRRuKWESw
	 3pvihpp076voPCZ0t0R8PvT9HqPWNQU51HJUrriFMEQwG05xgF3wLnpq31qUt5J6Yaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168895;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=P/FYqyoSepYF1pLTznoQ9TeG5Y2KKa/9ddQFbMw4ES4=;
	b=EsfhZSLKiBRHJQo8ZJg2Nae8wCE+BG33WJI/wGsRuYNHI4ZWISRjH0kJfTp5S2v+e2XC
	 +Os0odDTYLJq2rIkgHJv7tAVEqBQTaFNi0i+nCK7heLTwFCT7HYSw5bYAmhsvCf8L4fjh
	 RqpJ8vVm5yeETrGyyMXXwh3PRR1MYujn0srOYJO3An7coJSX6jxj5L9YlqFnoud7yGkLA
	 +D8AVKpgsnPRuCPWE2cfhDVJyUeNPD4sMBktsXFw47FPOBKPapcGp+v0yEarM0k+39XmT
	 gnf3bxyk+3VTxfUVsC+IhcJ6DZncRiorgMrx095/xaJwdEgOUs+HS532+9BA8ylFgBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dJan4dEt;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9B2606A31A;
	Fri, 25 Dec 2026 03:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dJan4dEt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=P/
	FYqyoSepYF1pLTznoQ9TeG5Y2KKa/9ddQFbMw4ES4=; b=dJan4dEt3AJe+NHVOr
	DOGdrQr5odOEdu8W0StYhjIaU954u7uwiGmByDvvU3CtHdkxfkRHiW19HWo2r1vx
	mCCMyGklfZTkfaHY24J724hIxJmSQcO9Zfd79+WDEJI9E/csaXp0vUHB8Sb9KucK
	j/q/m3xyPpXf3B/g7XFJjupzI=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3fwIN4S1rpMQiSQ--.8723S2;
	Fri, 25 Dec 2026 11:20:47 +0800 (CST)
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
Subject: [PATCH v2] ext4: roll back inode body after xattr update failure
Date: Fri, 25 Dec 2026 11:20:45 +0800
Message-ID: <20261225032045.1550699-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <sashiko-outbox-287586@kernel.org>
References: <20261224173933.2976765-1-foresthhys@163.com> <sashiko-outbox-287586@kernel.org>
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
X-CM-TRANSID:_____wD3fwIN4S1rpMQiSQ--.8723S2
X-Coremail-Antispam: 1Uf129KBjvJXoWfGw1xKF1kKw4kJFykCr1kGrg_yoWDWF1DpF
	y3K34DAw45Wryqgr40kr1UZa4a93ZrGrWUZrWxG34rAF1UXrn7tFyrtFn5CF4Yvr4kWa1q
	qF4DGw1UXanxK3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jCfO7UUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC0A+hqGst4Q-cuAAA3a

When replacing an external xattr with a value that fits in the inode
body, ext4_xattr_set_handle() updates the inode body before removing the
old external entry. If the external update fails, the modified inode
body remains in the buffer without an inode checksum update. A retry
can then report success, and removing the inode-body entry can expose
the old external value again.

Maintain an undo state only for this external-to-ibody transition.
Restore the inode body under i_raw_lock and recompute its checksum on
failure. Keep a new EA inode reference until the update succeeds, and
stage external block updates in a private copy so a later quota or
cache failure cannot leave the old entry deleted in place.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>

---

Changes in v2:
- Restrict ibody undo to external-to-ibody transitions.
- Stage external block updates and restore inode body under
  i_raw_lock with a checksum update.
- Keep only the EA inode reference changes required by this path.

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
- KUnit run with a temporary fault-injection test: 563/563 tests
  passed.
- checkpatch --strict: 0 errors, 0 warnings, 0 checks.

Reproducer, config, and logs: https://gist.github.com/ForestHYS/b96e22b8a3c8c2fff0e903f74c8c0d66

diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
index 277731c424a0..495e79255589 100644
--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -1647,6 +1647,14 @@ static struct inode *ext4_xattr_inode_lookup_create(handle_t *handle,
  */
 #define EXT4_XATTR_BLOCK_RESERVE(inode)	min(i_blocksize(inode)/8, 1024U)
 
+struct ext4_xattr_ibody_undo {
+	void			*data;
+	size_t			size;
+	struct inode		*new_ea_inode;
+	u16			inline_off;
+	bool			had_xattr;
+};
+
 static int ext4_xattr_set_entry(struct ext4_xattr_info *i,
 				struct ext4_xattr_search *s,
 				handle_t *handle, struct inode *inode,
@@ -1931,7 +1939,8 @@ ext4_xattr_block_find(struct inode *inode, struct ext4_xattr_info *i,
 static int
 ext4_xattr_block_set(handle_t *handle, struct inode *inode,
 		     struct ext4_xattr_info *i,
-		     struct ext4_xattr_block_find *bs)
+		     struct ext4_xattr_block_find *bs,
+		     bool force_clone)
 {
 	struct super_block *sb = inode->i_sb;
 	struct buffer_head *new_bh = NULL;
@@ -1970,7 +1979,8 @@ ext4_xattr_block_set(handle_t *handle, struct inode *inode,
 
 		lock_buffer(bs->bh);
 
-		if (header(s->base)->h_refcount == cpu_to_le32(1)) {
+		if (!force_clone &&
+		    header(s->base)->h_refcount == cpu_to_le32(1)) {
 			__u32 hash = le32_to_cpu(BHDR(bs->bh)->h_hash);
 
 			/*
@@ -1994,7 +2004,8 @@ ext4_xattr_block_set(handle_t *handle, struct inode *inode,
 			}
 			ea_bdebug(bs->bh, "modifying in-place");
 			error = ext4_xattr_set_entry(i, s, handle, inode,
-					     ea_inode, true /* is_block */);
+						     ea_inode,
+						     true /* is_block */);
 			ext4_xattr_block_csum_set(inode, bs->bh);
 			unlock_buffer(bs->bh);
 			if (error == -EFSCORRUPTED)
@@ -2301,9 +2312,83 @@ int ext4_xattr_ibody_find(struct inode *inode, struct ext4_xattr_info *i,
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
+	struct ext4_inode_info *ei = EXT4_I(inode);
+
+	if (!undo->data)
+		return;
+
+	raw_inode = ext4_raw_inode(iloc);
+	spin_lock(&ei->i_raw_lock);
+	memcpy(IHDR(inode, raw_inode), undo->data, undo->size);
+	ext4_inode_csum_set(inode, raw_inode, ei);
+	spin_unlock(&ei->i_raw_lock);
+	if (undo->had_xattr)
+		ext4_set_inode_state(inode, EXT4_STATE_XATTR);
+	else
+		ext4_clear_inode_state(inode, EXT4_STATE_XATTR);
+	ei->i_inline_off = undo->inline_off;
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
+}
+
+static void ext4_xattr_ibody_undo_commit(struct ext4_xattr_ibody_undo *undo)
+{
+	if (undo->new_ea_inode) {
+		ext4_put_ea_inode(undo->new_ea_inode);
+		undo->new_ea_inode = NULL;
+	}
+}
+
+static int __ext4_xattr_ibody_set(handle_t *handle, struct inode *inode,
+				  struct ext4_xattr_info *i,
+				  struct ext4_xattr_ibody_find *is,
+				  struct ext4_xattr_ibody_undo *undo)
 {
 	struct ext4_xattr_ibody_header *header;
 	struct ext4_xattr_search *s = &is->s;
@@ -2355,9 +2440,20 @@ int ext4_xattr_ibody_set(handle_t *handle, struct inode *inode,
 		header->h_magic = cpu_to_le32(0);
 		ext4_clear_inode_state(inode, EXT4_STATE_XATTR);
 	}
-	ext4_put_ea_inode(ea_inode);
+	if (undo && undo->data && ea_inode)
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
@@ -2422,6 +2518,7 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 	struct ext4_xattr_block_find bs = {
 		.s = { .not_found = -ENODATA, },
 	};
+	struct ext4_xattr_ibody_undo undo = { };
 	int no_expand;
 	int error;
 
@@ -2489,7 +2586,8 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 		if (!is.s.not_found)
 			error = ext4_xattr_ibody_set(handle, inode, &i, &is);
 		else if (!bs.s.not_found)
-			error = ext4_xattr_block_set(handle, inode, &i, &bs);
+			error = ext4_xattr_block_set(handle, inode, &i, &bs,
+						     false);
 	} else {
 		error = 0;
 		/* Xattr value did not change? Save us some work and bail out */
@@ -2498,15 +2596,23 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 		if (!bs.s.not_found && ext4_xattr_value_same(&bs.s, &i))
 			goto cleanup;
 
+		if (is.s.not_found && !bs.s.not_found) {
+			error = ext4_xattr_ibody_undo_start(inode, &is.iloc, &undo);
+			if (error)
+				goto cleanup;
+		}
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
-			error = ext4_xattr_block_set(handle, inode, &i, &bs);
+			error = ext4_xattr_block_set(handle, inode, &i, &bs,
+						     !!undo.data);
 		} else if (error == -ENOSPC) {
 			if (EXT4_I(inode)->i_file_acl && !bs.s.base) {
 				brelse(bs.bh);
@@ -2515,11 +2621,12 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 				if (error)
 					goto cleanup;
 			}
-			error = ext4_xattr_block_set(handle, inode, &i, &bs);
+			error = ext4_xattr_block_set(handle, inode, &i, &bs,
+						     !!undo.data);
 			if (!error && !is.s.not_found) {
 				i.value = NULL;
-				error = ext4_xattr_ibody_set(handle, inode, &i,
-							     &is);
+				error = __ext4_xattr_ibody_set(handle, inode, &i,
+							       &is, &undo);
 			} else if (error == -ENOSPC) {
 				/*
 				 * Xattr does not fit in the block, store at
@@ -2534,6 +2641,9 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
 		}
 	}
 	if (!error) {
+		ext4_xattr_ibody_undo_commit(&undo);
+		kfree(undo.data);
+		undo.data = NULL;
 		ext4_xattr_update_super_block(handle, inode->i_sb);
 		inode_set_ctime_current(inode);
 		inode_inc_iversion(inode);
@@ -2551,6 +2661,11 @@ ext4_xattr_set_handle(handle_t *handle, struct inode *inode, int name_index,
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
@@ -2730,7 +2845,7 @@ static int ext4_xattr_move_to_block(handle_t *handle, struct inode *inode,
 		goto out;
 
 	/* Move ea entry from the inode into the block */
-	error = ext4_xattr_block_set(handle, inode, &i, bs);
+	error = ext4_xattr_block_set(handle, inode, &i, bs, false);
 	if (error)
 		goto out;
 

