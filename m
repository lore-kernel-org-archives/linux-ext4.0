Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427310;
	b=OarXk/GLSMK/4IKGiZBtHT52I8DWj3+foDOYnJpblhy8xvVDbJCV9eeM8vdD7r+6Nyb1
	 Rnz19aNqk6PANN3yspEno8bKAnyPpWU4lUoM8Yd8aMOZExgVDq47yVT43q9zX8TmWk4Xp
	 ChFVSPksvUsp7IyCBrRtyLDThJOrgreN6TQnrkg/vkp7UCy8wgNfi7ejlH2jmGRCNhpP7
	 WL/5V1rke4doo8BMGVq0jvpEintMJMM4sAgqtnp7LqR+qDSB44SDvvLtrHf4d1/MRn/0s
	 HBBf0fRw298c00Ty4p1Cq0kh/iLqqY4JVEF/66Hptnal0pt/QgXthDCKwNlEw3vt5Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427310;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=zQUhXteO50Ef5OjgIg+5hpnVmM5iIx0+WJDA8KndFHY=;
	b=R4DPF4LfXKSPFo52rorpAxXNDvTuZf3wmGKdzTNrCyJacE6Dlh8Oq3AQYdlZInFKRXFJ
	 6Ycevsu30CB89qVKKncA44IxV3itdHj9yKAedDzWtFAFpxfZ6ig0+TYWiLcH5LWkZHu6D
	 0ci0mVX4l4wJMRCNcpOI5xSCF4K603xhVUi+Noa7nNFJU/u8p7dpciuzF5wE71ZurwI7j
	 rDOJ+7AVXLDkla5oU5h2BEa/t6FLkpsKsCgPh+bX8q/lCrNsvy8yC08cts8ZuyT2ANnZ1
	 QMmEbKa1vBwa2yEJdBSRFwkvCC69pR3oPlkK4W7ZPmhHyfFrbz5GGmSEWfBW9UZOpMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=oNMzh8vQ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=oNMzh8vQ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD83606A682
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD83606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=oNMzh8vQ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=oNMzh8vQ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 785C822046
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798427307; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zQUhXteO50Ef5OjgIg+5hpnVmM5iIx0+WJDA8KndFHY=;
	b=oNMzh8vQxHL+GGcsEXap+wRJsESm3IWycdfVJE/EQUVj9+0OB/dPwpli/yds7g+KpK7+7s
	2NlUau5/RUKoSkHeY0Ehi2ExsTH+vCip85Ydci/+1B5vhVIxi2LGOoUuhUdN7R1V+6tPpt
	mcOyuTF0xCozMOxNAUigGOScZd0VI1U=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=oNMzh8vQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798427307; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zQUhXteO50Ef5OjgIg+5hpnVmM5iIx0+WJDA8KndFHY=;
	b=oNMzh8vQxHL+GGcsEXap+wRJsESm3IWycdfVJE/EQUVj9+0OB/dPwpli/yds7g+KpK7+7s
	2NlUau5/RUKoSkHeY0Ehi2ExsTH+vCip85Ydci/+1B5vhVIxi2LGOoUuhUdN7R1V+6tPpt
	mcOyuTF0xCozMOxNAUigGOScZd0VI1U=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3AC26132EA
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:08:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id EyajNqfSMWtwawAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:08:25 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-ext4@vger.kernel.org
Subject: [PATCH 1/2] btrfs-progs: introduce csum_unit for data checksum granularity
Date: Mon, 28 Dec 2026 13:38:04 +1030
Message-ID: <693c6dfb5ff6eeb4ff3a7aa85e57fcdc0f9de62e.1798426948.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798426948.git.wqu@suse.com>
References: <cover.1798426948.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 785C822046
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.com:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	PREVIOUSLY_DELIVERED(0.00)[linux-ext4@vger.kernel.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim]
X-Spam-Level: 
X-Spam-Score: -12.01

Introduce btrfs_fs_info::csum_unit (always initialized to sectorsize for
now) and migrate data checksum coverage, tree-checker, file-item,
dump-tree, and btrfs check paths to use csum_unit instead of sectorsize.

This prepares btrfs-progs for the experimental csum_unit incompat
feature without changing on-disk format or runtime behavior.
---
 check/main.c                 | 12 ++++++------
 check/mode-common.c          |  4 ++--
 cmds/rescue-chunk-recover.c  |  1 +
 kernel-shared/ctree.h        |  1 +
 kernel-shared/disk-io.c      |  1 +
 kernel-shared/file-item.c    | 30 +++++++++++++++---------------
 kernel-shared/print-tree.c   |  8 ++++----
 kernel-shared/tree-checker.c |  8 ++++----
 8 files changed, 34 insertions(+), 31 deletions(-)

diff --git a/check/main.c b/check/main.c
index 86369b1e5d20..5ee138746b38 100644
--- a/check/main.c
+++ b/check/main.c
@@ -5960,15 +5960,15 @@ static int check_extent_csums(struct btrfs_root *root, u64 bytenr,
 				goto out;
 
 			data_checked = 0;
-			/* verify every 4k data's checksum */
+			/* verify every csum unit's checksum */
 			while (data_checked < read_len) {
 				tmp = offset + data_checked;
 
 				btrfs_csum_data(csum_type, data + tmp,
-						result, gfs_info->sectorsize);
+						result, gfs_info->csum_unit);
 
 				csum_offset = leaf_offset +
-					 tmp / gfs_info->sectorsize * csum_size;
+					 tmp / gfs_info->csum_unit * csum_size;
 				read_extent_buffer(eb, (char *)&csum_expected,
 						   csum_offset, csum_size);
 				if (memcmp(result, csum_expected, csum_size) != 0) {
@@ -5983,7 +5983,7 @@ static int check_extent_csums(struct btrfs_root *root, u64 bytenr,
 				"mirror %d bytenr %llu csum %s expected csum %s\n",
 						mirror, bytenr + tmp, found, want);
 				}
-				data_checked += gfs_info->sectorsize;
+				data_checked += gfs_info->csum_unit;
 			}
 		}
 		offset += read_len;
@@ -6208,7 +6208,7 @@ static int check_csum_root(struct btrfs_root *root)
 			errors++;
 		}
 		num_entries = btrfs_item_size(leaf, path.slots[0]) / csum_size;
-		data_len = (u64)num_entries * gfs_info->sectorsize;
+		data_len = (u64)num_entries * gfs_info->csum_unit;
 
 		if (num_entries > max_entries) {
 			error(
@@ -9990,7 +9990,7 @@ static int check_range_csummed(struct btrfs_root *root, u64 addr, u64 length)
 			break;
 
 		num_entries = btrfs_item_size(leaf, path.slots[0]) / gfs_info->csum_size;
-		data_len = (u64)num_entries * gfs_info->sectorsize;
+		data_len = (u64)num_entries * gfs_info->csum_unit;
 
 		if (addr >= key.offset && addr <= key.offset + data_len) {
 			u64 end = min(addr + length, key.offset + data_len);
diff --git a/check/mode-common.c b/check/mode-common.c
index 1cb5e13ae413..0fe2cf68e652 100644
--- a/check/mode-common.c
+++ b/check/mode-common.c
@@ -346,8 +346,8 @@ int count_csum_range(u64 start, u64 len, u64 *found)
 			start = key.offset;
 
 		size = btrfs_item_size(leaf, path.slots[0]);
-		csum_end = key.offset + (size / csum_size) *
-			   gfs_info->sectorsize;
+		csum_end = key.offset + (u64)(size / csum_size) *
+			   gfs_info->csum_unit;
 		if (csum_end > start) {
 			size = min(csum_end - start, len);
 			len -= size;
diff --git a/cmds/rescue-chunk-recover.c b/cmds/rescue-chunk-recover.c
index e879208c462b..4be5a5d19d8b 100644
--- a/cmds/rescue-chunk-recover.c
+++ b/cmds/rescue-chunk-recover.c
@@ -1486,6 +1486,7 @@ open_ctree_with_broken_chunk(struct recover_control *rc)
 	fs_info->sectorsize = btrfs_super_sectorsize(disk_super);
 	fs_info->nodesize = btrfs_super_nodesize(disk_super);
 	fs_info->stripesize = btrfs_super_stripesize(disk_super);
+	fs_info->csum_unit = fs_info->sectorsize;
 
 	ret = btrfs_check_fs_compatibility(disk_super, OPEN_CTREE_WRITES);
 	if (ret)
diff --git a/kernel-shared/ctree.h b/kernel-shared/ctree.h
index 3a5f456df315..1ee2c2b114cb 100644
--- a/kernel-shared/ctree.h
+++ b/kernel-shared/ctree.h
@@ -388,6 +388,7 @@ struct btrfs_fs_info {
 	u32 nodesize;
 	u32 sectorsize;
 	u32 stripesize;
+	u32 csum_unit;
 
 	/*
 	 * For open_ctree_fs_info() to hold the initial fd until close.
diff --git a/kernel-shared/disk-io.c b/kernel-shared/disk-io.c
index 7a5e605e318d..6b01fe5f7f03 100644
--- a/kernel-shared/disk-io.c
+++ b/kernel-shared/disk-io.c
@@ -1694,6 +1694,7 @@ static struct btrfs_fs_info *__open_ctree_fd(int fp, struct open_ctree_args *oca
 	fs_info->sectorsize = btrfs_super_sectorsize(disk_super);
 	fs_info->nodesize = btrfs_super_nodesize(disk_super);
 	fs_info->stripesize = btrfs_super_stripesize(disk_super);
+	fs_info->csum_unit = fs_info->sectorsize;
 	fs_info->csum_type = btrfs_super_csum_type(disk_super);
 	fs_info->csum_size = btrfs_super_csum_size(disk_super);
 
diff --git a/kernel-shared/file-item.c b/kernel-shared/file-item.c
index 8e8bb00650bd..78efca5cb3ed 100644
--- a/kernel-shared/file-item.c
+++ b/kernel-shared/file-item.c
@@ -163,7 +163,7 @@ btrfs_lookup_csum(struct btrfs_trans_handle *trans,
 			goto fail;
 
 		csum_offset = (bytenr - found_key.offset) /
-				root->fs_info->sectorsize;
+				root->fs_info->csum_unit;
 		csums_in_item = btrfs_item_size(leaf, path->slots[0]);
 		csums_in_item /= csum_size;
 
@@ -196,7 +196,7 @@ int btrfs_insert_file_block_csum(struct btrfs_trans_handle *trans, u64 logical,
 	struct btrfs_csum_item *item;
 	struct extent_buffer *leaf = NULL;
 	u64 csum_offset;
-	u32 sectorsize = root->fs_info->sectorsize;
+	u32 csum_unit = root->fs_info->csum_unit;
 	u32 nritems;
 	u32 ins_size;
 	u16 csum_size = btrfs_csum_type_size(csum_type);
@@ -270,7 +270,7 @@ int btrfs_insert_file_block_csum(struct btrfs_trans_handle *trans, u64 logical,
 	path->slots[0]--;
 	leaf = path->nodes[0];
 	btrfs_item_key_to_cpu(leaf, &found_key, path->slots[0]);
-	csum_offset = (file_key.offset - found_key.offset) / sectorsize;
+	csum_offset = (file_key.offset - found_key.offset) / csum_unit;
 	if (found_key.objectid != csum_objectid ||
 	    found_key.type != BTRFS_EXTENT_CSUM_KEY ||
 	    csum_offset >= MAX_CSUM_ITEMS(root, csum_size)) {
@@ -290,9 +290,9 @@ insert:
 	btrfs_release_path(path);
 	csum_offset = 0;
 	if (found_next) {
-		u64 tmp = min(logical + sectorsize, next_offset);
+		u64 tmp = min(logical + csum_unit, next_offset);
 		tmp -= file_key.offset;
-		tmp /= sectorsize;
+		tmp /= csum_unit;
 		tmp = max((u64)1, tmp);
 		tmp = min(tmp, (u64)MAX_CSUM_ITEMS(root, csum_size));
 		ins_size = csum_size * tmp;
@@ -326,9 +326,9 @@ int btrfs_csum_file_block(struct btrfs_trans_handle *trans, u64 logical,
 			  u64 csum_objectid, u32 csum_type, const char *data)
 {
 	u8 csum_result[BTRFS_CSUM_SIZE];
-	u32 sectorsize = trans->fs_info->sectorsize;
+	u32 csum_unit = trans->fs_info->csum_unit;
 
-	btrfs_csum_data(csum_type, (u8 *)data, csum_result, sectorsize);
+	btrfs_csum_data(csum_type, (u8 *)data, csum_result, csum_unit);
 
 	return btrfs_insert_file_block_csum(trans, logical, csum_objectid,
 					    csum_type, csum_result);
@@ -354,11 +354,11 @@ static noinline int truncate_one_csum(struct btrfs_root *root,
 	u16 csum_size = root->fs_info->csum_size;
 	u64 csum_end;
 	u64 end_byte = bytenr + len;
-	u32 blocksize = root->fs_info->sectorsize;
+	u32 csum_unit = root->fs_info->csum_unit;
 
 	leaf = path->nodes[0];
 	csum_end = btrfs_item_size(leaf, path->slots[0]) / csum_size;
-	csum_end *= root->fs_info->sectorsize;
+	csum_end *= csum_unit;
 	csum_end += key->offset;
 
 	if (key->offset < bytenr && csum_end <= end_byte) {
@@ -368,7 +368,7 @@ static noinline int truncate_one_csum(struct btrfs_root *root,
 		 *   [csum     ]
 		 *   A simple truncate off the end of the item
 		 */
-		u32 new_size = (bytenr - key->offset) / blocksize;
+		u32 new_size = (bytenr - key->offset) / csum_unit;
 		new_size *= csum_size;
 		btrfs_truncate_item(path, new_size, 1);
 	} else if (key->offset >= bytenr && csum_end > end_byte &&
@@ -379,7 +379,7 @@ static noinline int truncate_one_csum(struct btrfs_root *root,
 		 *                 [csum     ]
 		 * we need to truncate from the beginning of the csum
 		 */
-		u32 new_size = (csum_end - end_byte) / blocksize;
+		u32 new_size = (csum_end - end_byte) / csum_unit;
 		new_size *= csum_size;
 
 		btrfs_truncate_item(path, new_size, 0);
@@ -406,7 +406,7 @@ int btrfs_del_csums(struct btrfs_trans_handle *trans, struct btrfs_root *root,
 	struct extent_buffer *leaf;
 	int ret;
 	u16 csum_size = trans->fs_info->csum_size;
-	int blocksize = trans->fs_info->sectorsize;
+	u32 csum_unit = trans->fs_info->csum_unit;
 
 	path = btrfs_alloc_path();
 	if (!path)
@@ -435,7 +435,7 @@ int btrfs_del_csums(struct btrfs_trans_handle *trans, struct btrfs_root *root,
 			break;
 
 		csum_end = btrfs_item_size(leaf, path->slots[0]) / csum_size;
-		csum_end *= blocksize;
+		csum_end *= csum_unit;
 		csum_end += key.offset;
 
 		/* this csum ends before we start, we're done */
@@ -468,10 +468,10 @@ int btrfs_del_csums(struct btrfs_trans_handle *trans, struct btrfs_root *root,
 			 * a nicely formed csum item that we can neatly
 			 * truncate.
 			 */
-			offset = (bytenr - key.offset) / blocksize;
+			offset = (bytenr - key.offset) / csum_unit;
 			offset *= csum_size;
 
-			shift_len = (len / blocksize) * csum_size;
+			shift_len = (len / csum_unit) * csum_size;
 
 			item_offset = btrfs_item_ptr_offset(leaf,
 							    path->slots[0]);
diff --git a/kernel-shared/print-tree.c b/kernel-shared/print-tree.c
index 3ce525b6e546..69107ee5105a 100644
--- a/kernel-shared/print-tree.c
+++ b/kernel-shared/print-tree.c
@@ -1300,14 +1300,14 @@ static void print_extent_csum(struct extent_buffer *eb,
 
 	/*
 	 * If we don't have fs_info, only output its start position as we
-	 * don't have sectorsize for the calculation
+	 * don't have csum_unit for the calculation
 	 */
 	if (!fs_info) {
 		printf("\t\trange start %llu\n", offset);
 		return;
 	}
 	csum_size = fs_info->csum_size;
-	size = (item_size / csum_size) * fs_info->sectorsize;
+	size = (item_size / csum_size) * fs_info->csum_unit;
 	printf("\t\trange start %llu end %llu length %u\n", offset, offset + size, size);
 
 
@@ -1336,8 +1336,8 @@ static void print_extent_csum(struct extent_buffer *eb,
 			printf("[%llu] 0x", offset);
 			for (i = 0; i < csum_size; i++)
 				printf("%02x", *csum++);
-			offset += fs_info->sectorsize;
-			size -= fs_info->sectorsize;
+			offset += fs_info->csum_unit;
+			size -= fs_info->csum_unit;
 			curline--;
 		}
 		putchar('\n');
diff --git a/kernel-shared/tree-checker.c b/kernel-shared/tree-checker.c
index cd3d5d27b70b..66a55bc7a8d9 100644
--- a/kernel-shared/tree-checker.c
+++ b/kernel-shared/tree-checker.c
@@ -377,7 +377,7 @@ static int check_csum_item(struct extent_buffer *leaf, struct btrfs_key *key,
 			   int slot, struct btrfs_key *prev_key)
 {
 	struct btrfs_fs_info *fs_info = leaf->fs_info;
-	u32 sectorsize = fs_info->sectorsize;
+	const u32 csum_unit = fs_info->csum_unit;
 	const u32 csumsize = fs_info->csum_size;
 
 	/* For fs under csum change, we should not check the regular csum items. */
@@ -391,10 +391,10 @@ static int check_csum_item(struct extent_buffer *leaf, struct btrfs_key *key,
 			key->objectid, BTRFS_EXTENT_CSUM_OBJECTID);
 		return -EUCLEAN;
 	}
-	if (unlikely(!IS_ALIGNED(key->offset, sectorsize))) {
+	if (unlikely(!IS_ALIGNED(key->offset, csum_unit))) {
 		generic_err(leaf, slot,
 	"unaligned key offset for csum item, have %llu should be aligned to %u",
-			key->offset, sectorsize);
+			key->offset, csum_unit);
 		return -EUCLEAN;
 	}
 	if (unlikely(!IS_ALIGNED(btrfs_item_size(leaf, slot), csumsize))) {
@@ -408,7 +408,7 @@ static int check_csum_item(struct extent_buffer *leaf, struct btrfs_key *key,
 		u32 prev_item_size;
 
 		prev_item_size = btrfs_item_size(leaf, slot - 1);
-		prev_csum_end = (prev_item_size / csumsize) * sectorsize;
+		prev_csum_end = (u64)(prev_item_size / csumsize) * csum_unit;
 		prev_csum_end += prev_key->offset;
 		if (unlikely(prev_csum_end > key->offset)) {
 			generic_err(leaf, slot - 1,
-- 
2.98.0

