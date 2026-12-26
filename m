Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322759;
	b=SH4+ucWEXceTqmOCkr9psWfIlAqLeJk2KcQARpfarQ6uvr+x/Vt+syjDbfijFkociZA2
	 qvbalInFeXEOK4dbrtCGGXQrWPBOSMe+6mX0g0WRvScug+IsyzsdxaHdhjtIqroxb1J12
	 SyG4vZrfe3T7oyKdOfMWrBdwMAWHYIRM+5h5vlahHl0YIhHmfX+2jvL7vERI4RD0qZE56
	 uFQF4gzwWyANS5Swx40NV70QmsaBKamUeGAonmnUXKRv5yppDOkVH9qymbcV1yBOOe6pc
	 LsVs3X01rQf01ub8Yvm0p12nmrD0s+2Wcjlr8KY+bv/frW0aQ3b8Sa/CUgJVNydz2CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322759;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:
	 X-Spam-Level;
	bh=auwOJj4Cz7THM7j4BE6jhsWywwho6CkJ6ir1OYUvj9w=;
	b=K22gzpIoUeXFthxnEbWZ9iz5ZYJJnITVlJXqWFQvVdCsVMSNXdVcKbe7PU2oTiCpR7Ms
	 GgE3FeefOWrbsogGuS3q5ynklQS4EGS1gdm6me5DxJAlNM6AqMq/MktOYIdp0uXXS/4bJ
	 6Qq7nBeLrBBbLNlXWFaDYixIgKrdvr9LKEUiTX3LC5OVnEUV36/QAE1f5II3ID1He8LuM
	 wLSn7UZ1FMTd3C/cDV0e1x7zEeBQEukOe2xhdNkP1163nPPRHEvdPOIa+VioPzsCV/e/f
	 oB0EIlsLkCwOvLgGe51hyDvbadVPCoWh0MIBVJXIg6PNWh8kTKo5XbHt1NwFai0scgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fhnYR9vt;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fhnYR9vt;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08DA606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 22:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C08DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fhnYR9vt;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fhnYR9vt
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id BDC2922567
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 22:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798322756; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=auwOJj4Cz7THM7j4BE6jhsWywwho6CkJ6ir1OYUvj9w=;
	b=fhnYR9vtsRsQFYfHq5z1WDqyh+ywgm8F5S/sazJwAKXhnl7dxJlWtggham80+JBg3kHEBR
	4DKlYksrn0SJEBn+6ADCDPtAwgr/0BDaDD18NvjWQZdpuMnnWX9XqwjVCB+/6fwvLqtPrq
	bsDWsZ8peaaIlitMQebhlYAKzir4JSk=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798322756; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=auwOJj4Cz7THM7j4BE6jhsWywwho6CkJ6ir1OYUvj9w=;
	b=fhnYR9vtsRsQFYfHq5z1WDqyh+ywgm8F5S/sazJwAKXhnl7dxJlWtggham80+JBg3kHEBR
	4DKlYksrn0SJEBn+6ADCDPtAwgr/0BDaDD18NvjWQZdpuMnnWX9XqwjVCB+/6fwvLqtPrq
	bsDWsZ8peaaIlitMQebhlYAKzir4JSk=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6CA3C13353
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 22:05:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id AbFJLkI6MGvYTgAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 22:05:55 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-ext4@vger.kernel.org
Subject: [PATCH v3] ext4: reject verity for bs > ps cases
Date: Sun, 27 Dec 2026 08:35:32 +1030
Message-ID: <5b6ce7862f16a7fe8abe744e12045ff2bd551579.1798322668.git.wqu@suse.com>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-ext4@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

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
Reject fsverity for bs > ps cases at runtime:

- Enabling fsverity on a file

- Getting the verity descriptor
  This makes opening an existing verity file fail with -EOPNOTSUPP,
  before any Merkle tree page is read.

This follows the same fix as btrfs, which still allows mounting an fs
with VERITY feature, but only rejecting reading and enabling verity.

Fixes: cab8cbcb923a ("ext4: enable block size larger than page size")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
v3:
- Drop the mount time and EXT4_IOC_SET_TUNE_SB_PARAM rejection, follow
  btrfs to reject at enable and descriptor read time instead

  A mount time check is not enough anyway, as ext4_set_inode_flags() sets
  S_VERITY for any inode with EXT4_VERITY_FL, even if the filesystem does
  not have the verity feature.

  Meanwhile filesystems with the verity feature but without verity files
  can still be mounted and used with bs > ps.

v2:
- Add the rejection at fsverity enable time too
- Add the rejection at EXT4_IOC_SET_TUNE_SB_PARAM time too
---
 fs/ext4/verity.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/ext4/verity.c b/fs/ext4/verity.c
index 56fe3e5b33e0..89e473dc83b9 100644
--- a/fs/ext4/verity.c
+++ b/fs/ext4/verity.c
@@ -73,6 +73,16 @@ static int pagecache_write(struct inode *inode, const void *buf, size_t count,
 	return 0;
 }
 
+/*
+ * The fsverity core requires the Merkle tree pages to be order 0 (it uses the
+ * per-page PG_checked flag), but for bs > ps the page cache of the inode can
+ * only hold large folios.
+ */
+static bool ext4_verity_supported(const struct inode *inode)
+{
+	return inode->i_sb->s_blocksize <= PAGE_SIZE;
+}
+
 static int ext4_begin_enable_verity(struct file *filp)
 {
 	struct inode *inode = file_inode(filp);
@@ -83,6 +93,9 @@ static int ext4_begin_enable_verity(struct file *filp)
 	if (IS_DAX(inode) || ext4_test_inode_flag(inode, EXT4_INODE_DAX))
 		return -EINVAL;
 
+	if (!ext4_verity_supported(inode))
+		return -EOPNOTSUPP;
+
 	if (ext4_verity_in_progress(inode))
 		return -EBUSY;
 
@@ -321,6 +334,9 @@ static int ext4_get_verity_descriptor(struct inode *inode, void *buf,
 	u64 desc_pos = 0;
 	int err;
 
+	if (!ext4_verity_supported(inode))
+		return -EOPNOTSUPP;
+
 	err = ext4_get_verity_descriptor_location(inode, &desc_size, &desc_pos);
 	if (err)
 		return err;
-- 
2.98.0

