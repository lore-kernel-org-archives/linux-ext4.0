Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280064;
	b=bYLnlWIYYfNoiUKMmYd2G7bToxWpYO+jwqthUCaFn1WqK33czCufPE6F75kJL7lD1jl+
	 iYnn+4SDydac1E9SNODnUb0yZFoqNs1ynEY4TqZ72vVZlplKJ8VJSIg6EBfu5pXooS/Bk
	 YAq1gKwr/tZ2BUXQh9HOl2aN/4pytAqdfObNqcu9xcmYUD/4I8TK8+lLqk3TvWg87+rAi
	 HhYa7eI+nCArrZe+N+ehdk+dmJP3dB4y88x3w+zZABDLE3O05/Wv1aNqDSE2x625dVrw3
	 IagE81jOy+PYBrEQm4+sfTWj9odPMnd+TpRLDtFYJvWSL+fLq+r6kaXQrpgl99PNyng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280064;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=BiEgumNUM8kNnsr6g7C4Dz8zyg+F9Io3PuHimwb8ChI=;
	b=HpQJXqae3sMaJPPAEmth5haZYscZ8Ejsg/IDe1+NSeVV9jaEqxuLfuqQDk6Nw/5Yp8n9
	 7MUF8bcSoy9oLK1+EOn+aCGeWglJRcMs2UrydoJNYflq2gaj902jMTjvFiBM8L5hduYPT
	 WYMzS0k+gzkSwCGUr/5/gUpDfy7UIkWTEfrNqfSwnZzm2GZRNK4ZtjnWACUZ7tG0oJkvz
	 HXPvonH1WtNflGqESkmZEz1EjZa1Lum62sIzfMCG8kKDwqkbCEy0JbpUoDNFPxBCovsPp
	 ls91gn74ZyZKVjAw8w3OCLqdAI1Fv0OOVlluVVI/DTqU7lodisHlyGyhLWxf4y5M2ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="mA/Wa6CG";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="mA/Wa6CG";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F370606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 10:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F370606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mA/Wa6CG;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mA/Wa6CG
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6DB2622407
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 10:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798280055; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=BiEgumNUM8kNnsr6g7C4Dz8zyg+F9Io3PuHimwb8ChI=;
	b=mA/Wa6CGF2nBVzNucDP2822vALGBiga5jQbGfYO1n9yokHvYpS9ggorneHzlGO2evCT5n5
	R8WzCvhhfvTI84yglEzTWEKl5aeiyCzEm2slABq6/7mNT7Uck34VRGGqL2znURYCXcz9xO
	me0zGcwggA2ZPBTlhejrP014lk5iL7k=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b="mA/Wa6CG"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798280055; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=BiEgumNUM8kNnsr6g7C4Dz8zyg+F9Io3PuHimwb8ChI=;
	b=mA/Wa6CGF2nBVzNucDP2822vALGBiga5jQbGfYO1n9yokHvYpS9ggorneHzlGO2evCT5n5
	R8WzCvhhfvTI84yglEzTWEKl5aeiyCzEm2slABq6/7mNT7Uck34VRGGqL2znURYCXcz9xO
	me0zGcwggA2ZPBTlhejrP014lk5iL7k=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 333AC132D3
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 10:14:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 0sYDIHWTL2trUgAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 10:14:13 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-ext4@vger.kernel.org
Subject: [PATCH v2] ext4: reject verity for bs > ps cases
Date: Sat, 26 Dec 2026 20:43:51 +1030
Message-ID: <bfd4b94996c010404f910a4e26a737f0c5a78874.1798280020.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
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
X-Rspamd-Queue-Id: 6DB2622407
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	PREVIOUSLY_DELIVERED(0.00)[linux-ext4@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_DN_NONE(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.01

[BUG]
With 16K block size and 4K page size, test case generic/572 crashes
reliably:

 EXT4-fs (dm-3): mounted filesystem af55a886-dab3-43e7-a35b-c4d63e50bb98 r/w with ordered data mode. Quota mode: none.
 page: refcount:5 mapcount:0 mapping:0000000083f66a1a index:0x20 pfn:0x13c250
 head: order:2 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
 aops:ext4_da_aops [ext4] ino:1ff82 dentry name(?):"file.fsv"
 flags: 0x17ffffc800086c(referenced|uptodate|lru|owner_2|head|node=0|zone=2|lastcpupid=0x1fffff)
 page dumped because: VM_BUG_ON_PAGE(1 && PageCompound(page))
 ------------[ cut here ]------------
 kernel BUG at ./include/linux/page-flags.h:554!
 Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS unknown 02/02/2022
 Workqueue: fsverity_read_queue verity_work [ext4]
 RIP: 0010:fsverity_verify_pending_blocks+0x899/0x920
 Call Trace:
  <TASK>
  fsverity_add_data_blocks+0xc8/0x100
  fsverity_verify_bio+0xb0/0x210
  verity_work+0x3a/0x50 [ext4 3c199cc2d5b8230bc44e373773bfe77c8b41f627]
  process_scheduled_works+0x210/0x480
  worker_thread+0x1f7/0x2f0
  kthread+0x104/0x130
  ret_from_fork+0xd9/0x250
  ret_from_fork_asm+0x11/0x20
  </TASK>

[CAUSE]
ext4 caches the Merkle tree in the page cache of the inode, past EOF.
For bs > ps cases the mapping requires a minimal folio order, so that
each folio covers at least one block, thus every Merkle tree page
belongs to a large folio.

But the fsverity core expects every Merkle tree page to be an order 0
one, as is_hash_block_verified() uses the per-page PG_checked flag,
which can not be used on a page of a large folio.

[FIX]
Reject the following operations for bs > ps cases:

- Mounting a filesystem with the verity feature

- Enabling fsverity on a file

- Setting the verity feature through EXT4_IOC_SET_TUNE_SB_PARAM
  Otherwise the filesystem can no longer be mounted.

Fixes: cab8cbcb923a ("ext4: enable block size larger than page size")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
v2:
- Add the rejection at fsverity enable time too
- Add the rejection at EXT4_IOC_SET_TUNE_SB_PARAM time too
---
 fs/ext4/ioctl.c  | 4 ++++
 fs/ext4/super.c  | 6 ++++++
 fs/ext4/verity.c | 9 +++++++++
 3 files changed, 19 insertions(+)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712..fddce6a339db 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -1477,6 +1477,10 @@ static int ext4_validate_tune_sb_params(struct super_block *sb,
 			~le32_to_cpu(es->s_feature_incompat);
 		params->set_feature_ro_compat_mask &=
 			~le32_to_cpu(es->s_feature_ro_compat);
+		if ((params->set_feature_ro_compat_mask &
+		     EXT4_FEATURE_RO_COMPAT_VERITY) &&
+		    sb->s_blocksize > PAGE_SIZE)
+			return -EOPNOTSUPP;
 		if (params->set_feature_incompat_mask &
 		    EXT4_FEATURE_INCOMPAT_CASEFOLD) {
 			enabling_casefold = 1;
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04..a0882ac61faa 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5220,6 +5220,12 @@ static int ext4_check_large_folio(struct super_block *sb)
 {
 	const char *err_str = NULL;
 
+	if (ext4_has_feature_verity(sb) && sb->s_blocksize > PAGE_SIZE) {
+		ext4_msg(sb, KERN_ERR, "bs(%lu) > ps(%lu) unsupported for verity",
+			 sb->s_blocksize, PAGE_SIZE);
+		return -EINVAL;
+	}
+
 	if (ext4_has_feature_encrypt(sb))
 		err_str = "encrypt";
 
diff --git a/fs/ext4/verity.c b/fs/ext4/verity.c
index 56fe3e5b33e0..8874a82705da 100644
--- a/fs/ext4/verity.c
+++ b/fs/ext4/verity.c
@@ -83,6 +83,15 @@ static int ext4_begin_enable_verity(struct file *filp)
 	if (IS_DAX(inode) || ext4_test_inode_flag(inode, EXT4_INODE_DAX))
 		return -EINVAL;
 
+	/*
+	 * Verity is not supported when the block size is larger than the page
+	 * size.  This is rejected at mount time by ext4_check_large_folio(),
+	 * and this check here is for the case when the 'verity' feature is
+	 * enabled on a mounted filesystem.
+	 */
+	if (inode->i_sb->s_blocksize > PAGE_SIZE)
+		return -EOPNOTSUPP;
+
 	if (ext4_verity_in_progress(inode))
 		return -EBUSY;
 
-- 
2.98.0

