Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278763;
	b=0UyoOiky2glSS6ePosB24nKXUOLLdoACwAamgF8SB9Jt5w6mSzCMSKBsHsvOQRF4YxNS
	 ATMzSOwZfOo0nuYf4MfeEcn59XVumgdIvBuHfZhFwHGbuP9BueMtdLibH62syXo22sueD
	 rZ6qzDILm5Un6tX/oAZGQ4a+tUx40pZBxbWpoq4a6bg5Cj8sVTnjc6Z4nTl2uZ0qOgpRF
	 CQxHnoujTDnS4X4uJCZPhbMinDjkZmnceYLcnl/yxqTVkyG7J/Jtf2GzKto4UKNYk9vAy
	 eYYGOIVLWph43ebftfQ6cpE3fk2Op2pPX5cOknhc6MN3OVXuaOF7d9mpNCbbZdEYySA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278763;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=Zs1J4hUcLbHPkaN5/v2L3NysZv95IKbawlHsdGC9T34=;
	b=jvmStbc0CH4mGMygJMvGXP1L9HCAqPJnNHg9Ivcu0eRDx2JRTF6OMDzSJFXkqtrwRyI1
	 mCK2syyV1m87L1qye4VB4aiiyt2RgfSOs0C4YBwQCGTdhWowfSumtJbHr4ekO4n1+nyHg
	 wzdT0dyuc/Y/WAYJ7dIN7iuoXo7XJzJ/LNfdUPz+WZcfak7jvYEPK4JT7uJMdlonniWIj
	 Smkiep00+g2ieLgFL3SopdBChAGbkCyzaj/Ne+XwKTQUuieAmM9IxDE8aLJwKnf0efJSE
	 AEJw3McMINecP3DPWn6Q1+Oz8D7VHkvlRCs1L439Fh6EGGvnQXnmliVyb+0LfGNtJCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=rQWRZBDC;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=rQWRZBDC;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42ABB606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 09:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42ABB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=rQWRZBDC;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=rQWRZBDC
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 73E981F750
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 09:52:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798278761; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Zs1J4hUcLbHPkaN5/v2L3NysZv95IKbawlHsdGC9T34=;
	b=rQWRZBDC798uEjoTs3RrVpAuMqP1/o3FUNFJaesjqBKNnWmepG+VzY327iyM+CEIaltdIw
	q3v8aQmj3MxqOpDvH/US891hSjal7d/Hn0Ng1PFZejSsltnIvq9lGZR7/mPO7VrfzD36RO
	7cMi3PHBR40bnbg6wJpFFGQFNxeD/Jw=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798278761; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Zs1J4hUcLbHPkaN5/v2L3NysZv95IKbawlHsdGC9T34=;
	b=rQWRZBDC798uEjoTs3RrVpAuMqP1/o3FUNFJaesjqBKNnWmepG+VzY327iyM+CEIaltdIw
	q3v8aQmj3MxqOpDvH/US891hSjal7d/Hn0Ng1PFZejSsltnIvq9lGZR7/mPO7VrfzD36RO
	7cMi3PHBR40bnbg6wJpFFGQFNxeD/Jw=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 742B0132D3
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 09:52:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id BGW0MGeOL2tjPwAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 09:52:40 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-ext4@vger.kernel.org
Subject: [PATCH] ext4: reject verity for bs > ps cases
Date: Sat, 26 Dec 2026 20:22:21 +1030
Message-ID: <29b055abc4bd52ea9b50b4944c6d04e92026575d.1798278712.git.wqu@suse.com>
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
X-Spam-Flag: NO
X-Spam-Score: -11.80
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-ext4@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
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
Like the encrypt feature, reject mounting a filesystem with the verity
feature for bs > ps cases, until the fsverity core can handle Merkle
tree pages in large folios.

Fixes: cab8cbcb923a ("ext4: enable block size larger than page size")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/ext4/super.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04..0ef2dbf19201 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5220,6 +5220,17 @@ static int ext4_check_large_folio(struct super_block *sb)
 {
 	const char *err_str = NULL;
 
+	/*
+	 * The fsverity core requires the Merkle tree pages to be order 0 to
+	 * use the per-page PG_checked flag, but for bs > ps the page cache
+	 * can only hold large folios.
+	 */
+	if (ext4_has_feature_verity(sb) && sb->s_blocksize > PAGE_SIZE) {
+		ext4_msg(sb, KERN_ERR, "bs(%lu) > ps(%lu) unsupported for verity",
+			 sb->s_blocksize, PAGE_SIZE);
+		return -EINVAL;
+	}
+
 	if (ext4_has_feature_encrypt(sb))
 		err_str = "encrypt";
 
-- 
2.98.0

