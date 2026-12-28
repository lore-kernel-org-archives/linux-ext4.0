Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426958;
	b=YBAuJmPId5NxUHhY6c9dWThkESxFQQqDjtKOkuGchc7zgRULbD5nADQG7eZ0D0m4TJKk
	 6qL0zJ9ivIqsJqzk5JAccolO8xKJiG1+4NY8DC1JI9DOprmfKiCGgy0XKx/QCDm7ayoJE
	 DeQMarXsviLrBGB3fq5iWk6kiMsKAoK7J5mOf1q4gtj3I1EF+QKW8J3RUwCyfvjjbR5FC
	 upozNpWr3R56XvVqlubNwPBRlwf52k8BXWOXtp7mYhr3mxRI8UD5VDPELpRacadVItybC
	 G6Lx1kLZ87FITDcXsg6mb1us9wN8r69eUeAKXvkt4ntYTTtEYuaUHV1P70ynqiNkdoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426958;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=Hrr38OHorVEZ8rv1wy56rx1YLFVV2drEoKg098h3tpo=;
	b=OKQyWxOsWmzAmLSybNjo182Yv3gxK2RdNzmE/864QNdj1dRVVoVpF6O3VUx3kIsSWvmS
	 wBTeRnmLcQDwGCC5y5/YYue+WZs7z/qqc4U2zTOtRhRarOx1U6DolFhjwBHZdSo69g9ZX
	 FSlRT9C3Q7juZ0OgeK+ntymkQBYDn1bUt/MrzUwxQgeRIiwkemaysW1SWIRJCgb+NGk7G
	 uSUiLzQhIK1+GqMg9E7wAMcbbVfniouupa+nfYxTztNtDjSSj7Uxa18HDvFTA5/KTXrQ1
	 u1Tt8JMtOCOExR09ga2biSUoA3N7+llE9hhcfiDDclR2xOl1h8oalpQYgUcYaUa4K0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Ozm4hm88;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Ozm4hm88;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5D2606A31F
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B5D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Ozm4hm88;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Ozm4hm88
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4AA0A1F387
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798426949; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hrr38OHorVEZ8rv1wy56rx1YLFVV2drEoKg098h3tpo=;
	b=Ozm4hm88xcQkFt3SH0IeloQeu5IpyOLQHxFGzHrf0zDGgJvUUKE54rRg687I4KnJVpF0Nb
	pom8yLrWngXwwXBuNoluzYu/B8/qqNDHCE/JzUIiUkt6cmxJMNPAanSB+sTbnIE4U1RuSH
	YbSHqEdLcQxNfnUEA4yYJmFQMpKitfk=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=Ozm4hm88
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798426949; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hrr38OHorVEZ8rv1wy56rx1YLFVV2drEoKg098h3tpo=;
	b=Ozm4hm88xcQkFt3SH0IeloQeu5IpyOLQHxFGzHrf0zDGgJvUUKE54rRg687I4KnJVpF0Nb
	pom8yLrWngXwwXBuNoluzYu/B8/qqNDHCE/JzUIiUkt6cmxJMNPAanSB+sTbnIE4U1RuSH
	YbSHqEdLcQxNfnUEA4yYJmFQMpKitfk=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E7F04132EA
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:02:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id AAX+JUHRMWsgZgAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:02:27 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-ext4@vger.kernel.org
Subject: [PATCH 1/2] btrfs: introduce csum_unit for data checksum granularity
Date: Mon, 28 Dec 2026 13:32:02 +1030
Message-ID: <224e07ee3eedc1a3d486d2f457480129b5b67446.1798425538.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798425537.git.wqu@suse.com>
References: <cover.1798425537.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 4AA0A1F387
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -12.01

Introduce btrfs_fs_info::csum_unit and csum_unit_bits to separate data
checksum granularity from fs_info::sectorsize, in preparation for
supporting data checksum units smaller than sectorsize (which is needed
for future variable stripe length RAID56).

The idea is that, if we have a sectorsize of 32K, and csum unit of 4K,
all IO will be 32K aligned, and we can still repair corrupted blocks in
4K unit.

This means later when a RAID56 chunk with 8 devices, and stripe length
of 4K, every 32K write will be a full stripe write, so we have no write
hole problems (but with a much larger write amplification)

For now fs_info::csum_unit is always initialized to sectorsize, so this
patch introduces no on-disk format or runtime behavioral changes.

There are several special notes:

- BTRFS_IOC_GET_CSUMS ioctl change
- Scrub error records/dev status
  Now both follow csum_unit. For now there is no behavior difference as
  csum_unit always matches sectorsize.

- EXTENT_NODATASUM handling for data reloc tree
  Since repair is done per csum-unit, not sectorsize, but extent io tree
  still require sectorsize alignment, we can no longer directly clear
  the EXTENT_NODATASUM flag on each csum unit.

  Delay the EXTENT_NODATASUM clearing to the end of either the repair of
  a full block, or the full bio finishing.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/bio.c               |  74 ++++++++++++++---------
 fs/btrfs/btrfs_inode.h       |   4 +-
 fs/btrfs/direct-io.c         |   2 +-
 fs/btrfs/disk-io.c           |   4 ++
 fs/btrfs/file-item.c         | 112 +++++++++++++++++++----------------
 fs/btrfs/fs.h                |   4 +-
 fs/btrfs/inode.c             |  54 ++++++++---------
 fs/btrfs/ioctl.c             |   7 ++-
 fs/btrfs/print-tree.c        |   2 +-
 fs/btrfs/raid56.c            |  94 ++++++++++++++---------------
 fs/btrfs/scrub.c             |  94 ++++++++++++++---------------
 fs/btrfs/tests/btrfs-tests.c |   2 +
 fs/btrfs/tree-checker.c      |   8 +--
 13 files changed, 250 insertions(+), 211 deletions(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index c2416d867f9c..57286765cf68 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -174,9 +174,20 @@ static int prev_repair_mirror(const struct btrfs_failed_bio *fbio, int cur_mirro
 	return cur_mirror - 1;
 }
 
+static void clear_data_reloc_nodatasum(struct btrfs_bio *bbio)
+{
+	struct btrfs_inode *inode = bbio->inode;
+
+	if (btrfs_is_data_reloc_root(inode->root))
+		btrfs_clear_extent_bit(&inode->io_tree, bbio->file_offset,
+				       bbio->file_offset + bbio->saved_iter.bi_size - 1,
+				       EXTENT_NODATASUM, NULL);
+}
+
 static void btrfs_repair_done(struct btrfs_failed_bio *fbio)
 {
 	if (atomic_dec_and_test(&fbio->repair_count)) {
+		clear_data_reloc_nodatasum(fbio->bbio);
 		btrfs_bio_end_io(fbio->bbio, fbio->bbio->bio.bi_status);
 		mempool_free(fbio, &btrfs_failed_bio_pool);
 	}
@@ -190,8 +201,8 @@ static void btrfs_end_repair_bio(struct btrfs_bio *repair_bbio,
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
 	int mirror = repair_bbio->mirror_num;
 
-	/* Repair bbio should be exactly one block sized. */
-	ASSERT(repair_bbio->saved_iter.bi_size == fs_info->sectorsize);
+	/* Repair bbio should be exactly one csum unit sized. */
+	ASSERT(repair_bbio->saved_iter.bi_size == fs_info->csum_unit);
 
 	if (repair_bbio->bio.bi_status ||
 	    !btrfs_bio_data_csum_ok(repair_bbio, &repair_bbio->saved_iter, dev)) {
@@ -200,7 +211,7 @@ static void btrfs_end_repair_bio(struct btrfs_bio *repair_bbio,
 
 		/*
 		 * The mirror that failed for the original bio is tried last,
-		 * as it may still be good for this block.
+		 * as it may still be good for this csum unit.
 		 */
 		if (mirror == fbio->bbio->mirror_num) {
 			btrfs_debug(fs_info, "no mirror left");
@@ -214,8 +225,8 @@ static void btrfs_end_repair_bio(struct btrfs_bio *repair_bbio,
 	}
 
 	/*
-	 * The original mirror is good for this block. The other mirrors are
-	 * bad, but leave them to scrub.
+	 * The original mirror is good for this csum unit. The other mirrors
+	 * are bad, but leave them to scrub.
 	 */
 	if (mirror == fbio->bbio->mirror_num)
 		goto done;
@@ -223,7 +234,7 @@ static void btrfs_end_repair_bio(struct btrfs_bio *repair_bbio,
 	do {
 		mirror = prev_repair_mirror(fbio, mirror);
 		btrfs_repair_bbio_failure(repair_bbio, &repair_bbio->saved_iter,
-					  fs_info->sectorsize, mirror);
+					  fs_info->csum_unit, mirror);
 	} while (mirror != fbio->bbio->mirror_num);
 
 done:
@@ -232,22 +243,23 @@ static void btrfs_end_repair_bio(struct btrfs_bio *repair_bbio,
 }
 
 /*
- * Try to kick off a repair read to the next available mirror for a bad sector.
+ * Try to kick off a repair read to the next available mirror for a bad csum
+ * unit.
  *
  * This primarily tries to recover good data to serve the actual read request,
  * but also tries to write the good data back to the bad mirror(s) when a
  * read succeeded to restore the redundancy.
  */
-static struct btrfs_failed_bio *repair_one_sector(struct btrfs_bio *failed_bbio,
-						  const struct bvec_iter *orig_iter,
-						  struct btrfs_failed_bio *fbio)
+static struct btrfs_failed_bio *repair_one_unit(struct btrfs_bio *failed_bbio,
+						const struct bvec_iter *orig_iter,
+						struct btrfs_failed_bio *fbio)
 {
 	struct btrfs_inode *inode = failed_bbio->inode;
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
 	struct btrfs_bio *repair_bbio;
 	struct bio *repair_bio;
 	struct bvec_iter iter = *orig_iter;
-	const u32 sectorsize = fs_info->sectorsize;
+	const u32 csum_unit = fs_info->csum_unit;
 	const u32 bio_offset = ((iter.bi_sector - failed_bbio->saved_iter.bi_sector) <<
 				SECTOR_SHIFT);
 	const u64 logical = (iter.bi_sector << SECTOR_SHIFT);
@@ -258,7 +270,7 @@ static struct btrfs_failed_bio *repair_one_sector(struct btrfs_bio *failed_bbio,
 	btrfs_debug(fs_info, "repair read error: read error at %llu",
 		    failed_bbio->file_offset + bio_offset);
 
-	num_copies = btrfs_num_copies(fs_info, logical, sectorsize);
+	num_copies = btrfs_num_copies(fs_info, logical, csum_unit);
 	if (num_copies == 1) {
 		btrfs_debug(fs_info, "no copy to repair from");
 		failed_bbio->bio.bi_status = BLK_STS_IOERR;
@@ -274,14 +286,14 @@ static struct btrfs_failed_bio *repair_one_sector(struct btrfs_bio *failed_bbio,
 
 	atomic_inc(&fbio->repair_count);
 
-	repair_bio = bio_alloc_bioset(NULL, max(1, sectorsize >> PAGE_SHIFT),
+	repair_bio = bio_alloc_bioset(NULL, max(1, csum_unit >> PAGE_SHIFT),
 				      REQ_OP_READ, GFP_NOFS, &btrfs_repair_bioset);
 	repair_bio->bi_iter.bi_sector = logical >> SECTOR_SHIFT;
-	while (cur < sectorsize) {
+	while (cur < csum_unit) {
 		struct page *page = bio_iter_page(&failed_bbio->bio, iter);
 		const u32 pg_off = bio_iter_offset(&failed_bbio->bio, iter);
 		const u32 cur_len = min(bio_iter_len(&failed_bbio->bio, iter),
-					sectorsize - cur);
+					csum_unit - cur);
 		int ret;
 
 		ret = bio_add_page(repair_bio, page, cur_len, pg_off);
@@ -305,7 +317,7 @@ static void btrfs_check_read_bio(struct btrfs_bio *bbio, struct btrfs_device *de
 {
 	struct btrfs_inode *inode = bbio->inode;
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
-	const u32 sectorsize = fs_info->sectorsize;
+	const u32 csum_unit = fs_info->csum_unit;
 	struct bvec_iter iter;
 	blk_status_t status = bbio->bio.bi_status;
 	struct btrfs_failed_bio *fbio = NULL;
@@ -313,8 +325,8 @@ static void btrfs_check_read_bio(struct btrfs_bio *bbio, struct btrfs_device *de
 	/* Read-repair requires the inode field to be set by the submitter. */
 	ASSERT(inode);
 
-	/* The original bbio should be sectorsize aligned. */
-	ASSERT(IS_ALIGNED(bbio->saved_iter.bi_size, sectorsize));
+	/* The bbio should be csum_unit aligned. */
+	ASSERT(IS_ALIGNED(bbio->saved_iter.bi_size, csum_unit));
 
 	/*
 	 * Hand off repair bios to the repair code as there is no upper level
@@ -329,17 +341,19 @@ static void btrfs_check_read_bio(struct btrfs_bio *bbio, struct btrfs_device *de
 	bbio->bio.bi_status = BLK_STS_OK;
 
 	for (iter = bbio->saved_iter; iter.bi_size;
-	     bio_advance_iter(&bbio->bio, &iter, sectorsize)) {
+	     bio_advance_iter(&bbio->bio, &iter, csum_unit)) {
 		if (status || !btrfs_bio_data_csum_ok(bbio, &iter, dev))
-			fbio = repair_one_sector(bbio, &iter, fbio);
+			fbio = repair_one_unit(bbio, &iter, fbio);
 	}
 	if (bbio->csum != bbio->csum_inline)
 		kvfree(bbio->csum);
 
-	if (fbio)
+	if (fbio) {
 		btrfs_repair_done(fbio);
-	else
+	} else {
+		clear_data_reloc_nodatasum(bbio);
 		btrfs_bio_end_io(bbio, bbio->bio.bi_status);
+	}
 }
 
 static void btrfs_log_dev_io_error(const struct bio *bio, struct btrfs_device *dev)
@@ -770,11 +784,17 @@ static void assert_bbio_alignment(struct btrfs_bio *bbio)
 	struct btrfs_fs_info *fs_info = bbio->inode->root->fs_info;
 	struct bio_vec bvec;
 	struct bvec_iter iter;
-	const u32 blocksize = fs_info->sectorsize;
-	const u32 alignment = min(blocksize, PAGE_SIZE);
+	u32 blocksize;
+	u32 alignment;
 	const u64 logical = bbio->bio.bi_iter.bi_sector << SECTOR_SHIFT;
 	const u32 length = bbio->bio.bi_iter.bi_size;
 
+	if (bbio->bio.bi_pool == &btrfs_repair_bioset || bbio->is_scrub)
+		blocksize = fs_info->csum_unit;
+	else
+		blocksize = fs_info->sectorsize;
+	alignment = min(blocksize, PAGE_SIZE);
+
 	/* The logical and length should still be aligned to blocksize. */
 	ASSERT(IS_ALIGNED(logical, blocksize) && IS_ALIGNED(length, blocksize) &&
 	       length != 0, "root=%llu inode=%llu logical=%llu length=%u",
@@ -834,9 +854,9 @@ int btrfs_repair_bbio_failure(struct btrfs_bio *bbio, const struct bvec_iter *or
 	BUG_ON(!mirror_num);
 
 	/* Basic alignment checks. */
-	ASSERT(IS_ALIGNED(logical, fs_info->sectorsize));
-	ASSERT(IS_ALIGNED(length, fs_info->sectorsize));
-	ASSERT(IS_ALIGNED(fileoff, fs_info->sectorsize));
+	ASSERT(IS_ALIGNED(logical, fs_info->csum_unit));
+	ASSERT(IS_ALIGNED(length, fs_info->csum_unit));
+	ASSERT(IS_ALIGNED(fileoff, fs_info->csum_unit));
 	/* Either it's a single data or metadata block. */
 	ASSERT(length <= BTRFS_MAX_BLOCKSIZE);
 
diff --git a/fs/btrfs/btrfs_inode.h b/fs/btrfs/btrfs_inode.h
index 289d29a25915..9777f3d3259b 100644
--- a/fs/btrfs/btrfs_inode.h
+++ b/fs/btrfs/btrfs_inode.h
@@ -520,8 +520,8 @@ static inline void btrfs_set_inode_mapping_order(struct btrfs_inode *inode)
 
 bool btrfs_bio_data_csum_ok(struct btrfs_bio *bbio, const struct bvec_iter *orig_iter,
 			    struct btrfs_device *dev);
-void btrfs_csum_one_bio_block(struct btrfs_fs_info *fs_info, struct bio *bio,
-			      const struct bvec_iter *orig_iter, u8 *csum);
+void btrfs_csum_one_bio_unit(struct btrfs_fs_info *fs_info, struct bio *bio,
+			     const struct bvec_iter *orig_iter, u8 *csum);
 noinline int can_nocow_extent(struct btrfs_inode *inode, u64 offset, u64 *len,
 			      struct btrfs_file_extent *file_extent,
 			      bool nowait);
diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
index e714decb708d..1bd7922bb559 100644
--- a/fs/btrfs/direct-io.c
+++ b/fs/btrfs/direct-io.c
@@ -475,7 +475,7 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
 	 * to allocate a contiguous array for the checksums.
 	 */
 	if (!write)
-		len = min_t(u64, len, fs_info->sectorsize * BIO_MAX_VECS);
+		len = min_t(u64, len, fs_info->csum_unit * BIO_MAX_VECS);
 
 	lockstart = start;
 	lockend = start + len - 1;
diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 20302219fa4e..e2234f1e4621 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -2969,6 +2969,8 @@ void btrfs_init_fs_info(struct btrfs_fs_info *fs_info)
 	fs_info->nodesize = 4096;
 	fs_info->sectorsize = 4096;
 	fs_info->sectorsize_bits = ilog2(4096);
+	fs_info->csum_unit = 4096;
+	fs_info->csum_unit_bits = ilog2(4096);
 
 	/* Default compress algorithm when user does -o compress */
 	fs_info->compress_type = BTRFS_COMPRESS_ZLIB;
@@ -3534,6 +3536,8 @@ int __cold open_ctree(struct super_block *sb, struct btrfs_fs_devices *fs_device
 	fs_info->nodesize_bits = ilog2(nodesize);
 	fs_info->sectorsize = sectorsize;
 	fs_info->sectorsize_bits = ilog2(sectorsize);
+	fs_info->csum_unit = sectorsize;
+	fs_info->csum_unit_bits = ilog2(sectorsize);
 	fs_info->block_min_order = ilog2(round_up(sectorsize, PAGE_SIZE) >> PAGE_SHIFT);
 	/*
 	 * For HIGHMEM, a large folio cannot be mapped in one go, breaking a lot
diff --git a/fs/btrfs/file-item.c b/fs/btrfs/file-item.c
index 109806482733..5aeb80949f1c 100644
--- a/fs/btrfs/file-item.c
+++ b/fs/btrfs/file-item.c
@@ -127,16 +127,16 @@ int btrfs_inode_clear_file_extent_range(struct btrfs_inode *inode, u64 start,
 
 static size_t bytes_to_csum_size(const struct btrfs_fs_info *fs_info, u32 bytes)
 {
-	ASSERT(IS_ALIGNED(bytes, fs_info->sectorsize));
+	ASSERT(IS_ALIGNED(bytes, fs_info->csum_unit));
 
-	return (bytes >> fs_info->sectorsize_bits) * fs_info->csum_size;
+	return (bytes >> fs_info->csum_unit_bits) * fs_info->csum_size;
 }
 
 static size_t csum_size_to_bytes(const struct btrfs_fs_info *fs_info, u32 csum_size)
 {
 	ASSERT(IS_ALIGNED(csum_size, fs_info->csum_size));
 
-	return (csum_size / fs_info->csum_size) << fs_info->sectorsize_bits;
+	return (csum_size / fs_info->csum_size) << fs_info->csum_unit_bits;
 }
 
 static inline u32 max_ordered_sum_bytes(const struct btrfs_fs_info *fs_info)
@@ -228,7 +228,7 @@ btrfs_lookup_csum(struct btrfs_trans_handle *trans,
 			goto fail;
 
 		csum_offset = (bytenr - found_key.offset) >>
-				fs_info->sectorsize_bits;
+				fs_info->csum_unit_bits;
 		csums_in_item = btrfs_item_size(leaf, path->slots[0]);
 		csums_in_item /= csum_size;
 
@@ -269,9 +269,9 @@ int btrfs_lookup_file_extent(struct btrfs_trans_handle *trans,
  * Find checksums for logical bytenr range [disk_bytenr, disk_bytenr + len) and
  * store the result to @dst.
  *
- * Return >0 for the number of sectors we found.
- * Return 0 for the range [disk_bytenr, disk_bytenr + sectorsize) has no csum
- * for it. Caller may want to try next sector until one range is hit.
+ * Return >0 for the number of csum units we found.
+ * Return 0 for the range [disk_bytenr, disk_bytenr + csum_unit) has no csum
+ * for it. Caller may want to try next csum unit until one range is hit.
  * Return <0 for fatal error.
  */
 static int search_csum_tree(struct btrfs_fs_info *fs_info,
@@ -281,15 +281,15 @@ static int search_csum_tree(struct btrfs_fs_info *fs_info,
 	struct btrfs_root *csum_root;
 	struct btrfs_csum_item *item = NULL;
 	struct btrfs_key key;
-	const u32 sectorsize = fs_info->sectorsize;
+	const u32 csum_unit = fs_info->csum_unit;
 	const u32 csum_size = fs_info->csum_size;
 	u32 itemsize;
 	int ret;
 	u64 csum_start;
 	u64 csum_len;
 
-	ASSERT(IS_ALIGNED(disk_bytenr, sectorsize) &&
-	       IS_ALIGNED(len, sectorsize));
+	ASSERT(IS_ALIGNED(disk_bytenr, csum_unit) &&
+	       IS_ALIGNED(len, csum_unit));
 
 	/* Check if the current csum item covers disk_bytenr */
 	if (path->nodes[0]) {
@@ -299,10 +299,14 @@ static int search_csum_tree(struct btrfs_fs_info *fs_info,
 		itemsize = btrfs_item_size(path->nodes[0], path->slots[0]);
 
 		csum_start = key.offset;
-		csum_len = (itemsize / csum_size) * sectorsize;
+		csum_len = (u64)(itemsize / csum_size) * csum_unit;
 
-		if (in_range(disk_bytenr, csum_start, csum_len))
+		if (in_range(disk_bytenr, csum_start, csum_len)) {
+			item = (struct btrfs_csum_item *)((unsigned char *)item +
+				bytes_to_csum_size(fs_info,
+						   disk_bytenr - csum_start));
 			goto found;
+		}
 	}
 
 	/* Current item doesn't contain the desired range, search again */
@@ -324,14 +328,14 @@ static int search_csum_tree(struct btrfs_fs_info *fs_info,
 	itemsize = btrfs_item_size(path->nodes[0], path->slots[0]);
 
 	csum_start = key.offset;
-	csum_len = (itemsize / csum_size) * sectorsize;
+	csum_len = (u64)(itemsize / csum_size) * csum_unit;
 	ASSERT(in_range(disk_bytenr, csum_start, csum_len),
 	       "disk_bytenr=%llu csum_start=%llu csum_len=%llu",
 	       disk_bytenr, csum_start, csum_len);
 
 found:
 	ret = (min(csum_start + csum_len, disk_bytenr + len) -
-		   disk_bytenr) >> fs_info->sectorsize_bits;
+		   disk_bytenr) >> fs_info->csum_unit_bits;
 	read_extent_buffer(path->nodes[0], dst, (unsigned long)item,
 			ret * csum_size);
 out:
@@ -351,11 +355,11 @@ int btrfs_lookup_bio_sums(struct btrfs_bio *bbio)
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
 	struct bio *bio = &bbio->bio;
 	BTRFS_PATH_AUTO_FREE(path);
-	const u32 sectorsize = fs_info->sectorsize;
+	const u32 csum_unit = fs_info->csum_unit;
 	const u32 csum_size = fs_info->csum_size;
 	u32 orig_len = bio->bi_iter.bi_size;
 	u64 orig_disk_bytenr = bio->bi_iter.bi_sector << SECTOR_SHIFT;
-	const unsigned int nblocks = orig_len >> fs_info->sectorsize_bits;
+	const unsigned int nr_csums = orig_len >> fs_info->csum_unit_bits;
 	int ret = 0;
 	u32 bio_offset = 0;
 	bool using_commit_root = false;
@@ -381,8 +385,8 @@ int btrfs_lookup_bio_sums(struct btrfs_bio *bbio)
 	if (!path)
 		return -ENOMEM;
 
-	if (nblocks * csum_size > BTRFS_BIO_INLINE_CSUM_SIZE) {
-		bbio->csum = kvcalloc(nblocks, csum_size, GFP_NOFS);
+	if (nr_csums * csum_size > BTRFS_BIO_INLINE_CSUM_SIZE) {
+		bbio->csum = kvcalloc(nr_csums, csum_size, GFP_NOFS);
 		if (!bbio->csum)
 			return -ENOMEM;
 	} else {
@@ -390,10 +394,10 @@ int btrfs_lookup_bio_sums(struct btrfs_bio *bbio)
 	}
 
 	/*
-	 * If requested number of sectors is larger than one leaf can contain,
+	 * If requested number of csums is larger than one leaf can contain,
 	 * kick the readahead for csum tree.
 	 */
-	if (nblocks > fs_info->csums_per_leaf)
+	if (nr_csums > fs_info->csums_per_leaf)
 		path->reada = READA_FORWARD;
 
 	/*
@@ -431,7 +435,7 @@ int btrfs_lookup_bio_sums(struct btrfs_bio *bbio)
 		int count;
 		u64 cur_disk_bytenr = orig_disk_bytenr + bio_offset;
 		u8 *csum_dst = bbio->csum +
-			(bio_offset >> fs_info->sectorsize_bits) * csum_size;
+			(bio_offset >> fs_info->csum_unit_bits) * csum_size;
 
 		count = search_csum_tree(fs_info, path, cur_disk_bytenr,
 					 orig_len - bio_offset, csum_dst);
@@ -480,18 +484,24 @@ int btrfs_lookup_bio_sums(struct btrfs_bio *bbio)
 			count = 1;
 
 			if (btrfs_is_data_reloc_root(inode->root)) {
-				u64 file_offset = bbio->file_offset + bio_offset;
+				/*
+				 * The inode io_tree requires sectorsize aligned
+				 * extent states, so expand to cover the full
+				 * sectorsize block.
+				 */
+				u64 file_offset = round_down(bbio->file_offset + bio_offset,
+							     fs_info->sectorsize);
 
 				btrfs_set_extent_bit(&inode->io_tree, file_offset,
-						     file_offset + sectorsize - 1,
+						     file_offset + fs_info->sectorsize - 1,
 						     EXTENT_NODATASUM, NULL);
 			} else {
 				btrfs_warn_rl(fs_info,
 			"csum hole found for disk bytenr range [%llu, %llu)",
-				cur_disk_bytenr, cur_disk_bytenr + sectorsize);
+				cur_disk_bytenr, cur_disk_bytenr + csum_unit);
 			}
 		}
-		bio_offset += count * sectorsize;
+		bio_offset += count * csum_unit;
 	}
 
 	if (using_commit_root)
@@ -525,8 +535,8 @@ int btrfs_lookup_csums_list(struct btrfs_root *root, u64 start, u64 end,
 	int ret;
 	bool found_csums = false;
 
-	ASSERT(IS_ALIGNED(start, fs_info->sectorsize) &&
-	       IS_ALIGNED(end + 1, fs_info->sectorsize));
+	ASSERT(IS_ALIGNED(start, fs_info->csum_unit) &&
+	       IS_ALIGNED(end + 1, fs_info->csum_unit));
 
 	path = btrfs_alloc_path();
 	if (!path)
@@ -654,7 +664,7 @@ int btrfs_lookup_csums_list(struct btrfs_root *root, u64 start, u64 end,
  *
  * This version will set the corresponding bits in @csum_bitmap to represent
  * that there is a csum found.
- * Each bit represents a sector. Thus caller should ensure @csum_buf passed
+ * Each bit represents a csum unit. Thus caller should ensure @csum_buf passed
  * in is large enough to contain all csums.
  */
 int btrfs_lookup_csums_bitmap(struct btrfs_root *root, struct btrfs_path *path,
@@ -669,8 +679,8 @@ int btrfs_lookup_csums_bitmap(struct btrfs_root *root, struct btrfs_path *path,
 	bool free_path = false;
 	int ret;
 
-	ASSERT(IS_ALIGNED(start, fs_info->sectorsize) &&
-	       IS_ALIGNED(end + 1, fs_info->sectorsize));
+	ASSERT(IS_ALIGNED(start, fs_info->csum_unit) &&
+	       IS_ALIGNED(end + 1, fs_info->csum_unit));
 
 	if (!path) {
 		path = btrfs_alloc_path();
@@ -772,8 +782,8 @@ int btrfs_lookup_csums_bitmap(struct btrfs_root *root, struct btrfs_path *path,
 					   bytes_to_csum_size(fs_info, size));
 
 			bitmap_set(csum_bitmap,
-				(start - orig_start) >> fs_info->sectorsize_bits,
-				size >> fs_info->sectorsize_bits);
+				(start - orig_start) >> fs_info->csum_unit_bits,
+				size >> fs_info->csum_unit_bits);
 
 			start += size;
 		}
@@ -791,13 +801,13 @@ static void csum_one_bio(struct btrfs_bio *bbio)
 	struct btrfs_inode *inode = bbio->inode;
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
 	struct btrfs_ordered_sum *sums = bbio->sums;
-	const u32 blocksize = fs_info->sectorsize;
+	const u32 csum_unit = fs_info->csum_unit;
 	int index = 0;
 
 	for (struct bvec_iter *iter = &bbio->csum_saved_iter;
 	     iter->bi_size;
-	     bio_advance_iter(&bbio->bio, iter, blocksize)) {
-		btrfs_csum_one_bio_block(fs_info, &bbio->bio, iter, sums->sums + index);
+	     bio_advance_iter(&bbio->bio, iter, csum_unit)) {
+		btrfs_csum_one_bio_unit(fs_info, &bbio->bio, iter, sums->sums + index);
 
 		index += fs_info->csum_size;
 	}
@@ -888,11 +898,11 @@ static noinline void truncate_one_csum(struct btrfs_trans_handle *trans,
 	const u32 csum_size = fs_info->csum_size;
 	u64 csum_end;
 	u64 end_byte = bytenr + len;
-	u32 blocksize_bits = fs_info->sectorsize_bits;
+	const u32 csum_unit_bits = fs_info->csum_unit_bits;
 
 	leaf = path->nodes[0];
 	csum_end = btrfs_item_size(leaf, path->slots[0]) / csum_size;
-	csum_end <<= blocksize_bits;
+	csum_end <<= csum_unit_bits;
 	csum_end += key->offset;
 
 	if (key->offset < bytenr && csum_end <= end_byte) {
@@ -902,7 +912,7 @@ static noinline void truncate_one_csum(struct btrfs_trans_handle *trans,
 		 *   [csum     ]
 		 *   A simple truncate off the end of the item
 		 */
-		u32 new_size = (bytenr - key->offset) >> blocksize_bits;
+		u32 new_size = (bytenr - key->offset) >> csum_unit_bits;
 		new_size *= csum_size;
 		btrfs_truncate_item(trans, path, new_size, 1);
 	} else if (key->offset >= bytenr && csum_end > end_byte &&
@@ -913,7 +923,7 @@ static noinline void truncate_one_csum(struct btrfs_trans_handle *trans,
 		 *                 [csum     ]
 		 * we need to truncate from the beginning of the csum
 		 */
-		u32 new_size = (csum_end - end_byte) >> blocksize_bits;
+		u32 new_size = (csum_end - end_byte) >> csum_unit_bits;
 		new_size *= csum_size;
 
 		btrfs_truncate_item(trans, path, new_size, 0);
@@ -939,7 +949,7 @@ int btrfs_del_csums(struct btrfs_trans_handle *trans,
 	struct extent_buffer *leaf;
 	int ret = 0;
 	const u32 csum_size = fs_info->csum_size;
-	u32 blocksize_bits = fs_info->sectorsize_bits;
+	const u32 csum_unit_bits = fs_info->csum_unit_bits;
 
 	ASSERT(btrfs_root_id(root) == BTRFS_CSUM_TREE_OBJECTID ||
 	       btrfs_root_id(root) == BTRFS_TREE_LOG_OBJECTID);
@@ -975,7 +985,7 @@ int btrfs_del_csums(struct btrfs_trans_handle *trans,
 			break;
 
 		csum_end = btrfs_item_size(leaf, path->slots[0]) / csum_size;
-		csum_end <<= blocksize_bits;
+		csum_end <<= csum_unit_bits;
 		csum_end += key.offset;
 
 		/* this csum ends before we start, we're done */
@@ -1037,10 +1047,10 @@ int btrfs_del_csums(struct btrfs_trans_handle *trans,
 			 * a nicely formed csum item that we can neatly
 			 * truncate.
 			 */
-			offset = (bytenr - key.offset) >> blocksize_bits;
+			offset = (bytenr - key.offset) >> csum_unit_bits;
 			offset *= csum_size;
 
-			shift_len = (len >> blocksize_bits) * csum_size;
+			shift_len = (len >> csum_unit_bits) * csum_size;
 
 			item_offset = btrfs_item_ptr_offset(leaf,
 							    path->slots[0]);
@@ -1180,7 +1190,7 @@ int btrfs_insert_data_csums(struct btrfs_trans_handle *trans,
 	if (btrfs_leaf_free_space(leaf) >= csum_size) {
 		btrfs_item_key_to_cpu(leaf, &found_key, path->slots[0]);
 		csum_offset = (bytenr - found_key.offset) >>
-			fs_info->sectorsize_bits;
+			fs_info->csum_unit_bits;
 		goto extend_csum;
 	}
 
@@ -1200,7 +1210,7 @@ int btrfs_insert_data_csums(struct btrfs_trans_handle *trans,
 
 	leaf = path->nodes[0];
 	btrfs_item_key_to_cpu(leaf, &found_key, path->slots[0]);
-	csum_offset = (bytenr - found_key.offset) >> fs_info->sectorsize_bits;
+	csum_offset = (bytenr - found_key.offset) >> fs_info->csum_unit_bits;
 
 	if (found_key.type != BTRFS_EXTENT_CSUM_KEY ||
 	    found_key.objectid != BTRFS_EXTENT_CSUM_OBJECTID ||
@@ -1216,7 +1226,7 @@ int btrfs_insert_data_csums(struct btrfs_trans_handle *trans,
 		u32 diff;
 
 		tmp = sums->len - total_bytes;
-		tmp >>= fs_info->sectorsize_bits;
+		tmp >>= fs_info->csum_unit_bits;
 		WARN_ON(tmp < 1);
 		extend_nr = max_t(int, 1, tmp);
 
@@ -1255,7 +1265,7 @@ int btrfs_insert_data_csums(struct btrfs_trans_handle *trans,
 			if (ret < 0)
 				return ret;
 
-			tmp = (next_offset - bytenr) >> fs_info->sectorsize_bits;
+			tmp = (next_offset - bytenr) >> fs_info->csum_unit_bits;
 			if (tmp <= INT_MAX)
 				extend_nr = min_t(int, extend_nr, tmp);
 		}
@@ -1281,9 +1291,9 @@ int btrfs_insert_data_csums(struct btrfs_trans_handle *trans,
 		u64 tmp;
 
 		tmp = sums->len - total_bytes;
-		tmp >>= fs_info->sectorsize_bits;
+		tmp >>= fs_info->csum_unit_bits;
 		tmp = min(tmp, (next_offset - file_key.offset) >>
-					 fs_info->sectorsize_bits);
+					 fs_info->csum_unit_bits);
 
 		tmp = max_t(u64, 1, tmp);
 		tmp = min_t(u64, tmp, MAX_CSUM_ITEMS(fs_info, csum_size));
@@ -1303,7 +1313,7 @@ int btrfs_insert_data_csums(struct btrfs_trans_handle *trans,
 	item = (struct btrfs_csum_item *)((unsigned char *)item +
 					  csum_offset * csum_size);
 found:
-	ins_size = (u32)(sums->len - total_bytes) >> fs_info->sectorsize_bits;
+	ins_size = (u32)(sums->len - total_bytes) >> fs_info->csum_unit_bits;
 	ins_size *= csum_size;
 	ins_size = min_t(u32, (unsigned long)item_end - (unsigned long)item,
 			      ins_size);
@@ -1312,7 +1322,7 @@ int btrfs_insert_data_csums(struct btrfs_trans_handle *trans,
 
 	index += ins_size;
 	ins_size /= csum_size;
-	total_bytes += (ins_size << fs_info->sectorsize_bits);
+	total_bytes += ((u64)ins_size << fs_info->csum_unit_bits);
 
 	if (total_bytes < sums->len) {
 		btrfs_release_path(path);
diff --git a/fs/btrfs/fs.h b/fs/btrfs/fs.h
index de6ddb474584..2be634a63c77 100644
--- a/fs/btrfs/fs.h
+++ b/fs/btrfs/fs.h
@@ -880,6 +880,8 @@ struct btrfs_fs_info {
 	u32 block_min_order;
 	u32 block_max_order;
 	u32 writeback_bio_size;
+	u32 csum_unit;
+	u32 csum_unit_bits;
 	u32 csum_size;
 	u32 csums_per_leaf;
 	u32 csum_type;
@@ -1020,7 +1022,7 @@ static inline u64 btrfs_get_last_root_drop_gen(const struct btrfs_fs_info *fs_in
 static inline u64 btrfs_csum_bytes_to_leaves(
 			const struct btrfs_fs_info *fs_info, u64 csum_bytes)
 {
-	const u64 num_csums = csum_bytes >> fs_info->sectorsize_bits;
+	const u64 num_csums = csum_bytes >> fs_info->csum_unit_bits;
 
 	return DIV_ROUND_UP_ULL(num_csums, fs_info->csums_per_leaf);
 }
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index b7bfe02b48ed..90a1e4d5be80 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -3481,20 +3481,20 @@ int btrfs_finish_ordered_io(struct btrfs_ordered_extent *ordered)
 	return btrfs_finish_one_ordered(ordered);
 }
 
-/* Generate data checksum for a single fs block, pointed to by @orig_iter. */
-void btrfs_csum_one_bio_block(struct btrfs_fs_info *fs_info, struct bio *bio,
-			      const struct bvec_iter *orig_iter, u8 *csum)
+/* Generate data checksum for a single csum unit, pointed to by @orig_iter. */
+void btrfs_csum_one_bio_unit(struct btrfs_fs_info *fs_info, struct bio *bio,
+			     const struct bvec_iter *orig_iter, u8 *csum)
 {
 	struct btrfs_csum_ctx cctx;
 	struct bvec_iter iter = *orig_iter;
-	const u32 blocksize = fs_info->sectorsize;
+	const u32 csum_unit = fs_info->csum_unit;
 	u32 cur = 0;
 
 	btrfs_csum_init(&cctx, fs_info->csum_type);
-	while (cur < blocksize) {
+	while (cur < csum_unit) {
 		struct page *page = bio_iter_page(bio, iter);
 		const u32 pg_off = bio_iter_offset(bio, iter);
-		const u32 cur_len = min(bio_iter_len(bio, iter), blocksize - cur);
+		const u32 cur_len = min(bio_iter_len(bio, iter), csum_unit - cur);
 		void *kaddr;
 
 		kaddr = kmap_local_page(page) + pg_off;
@@ -3508,17 +3508,18 @@ void btrfs_csum_one_bio_block(struct btrfs_fs_info *fs_info, struct bio *bio,
 }
 
 /*
- * Verify the checksum of a single data sector, which can be scattered at
+ * Verify the checksum of a single csum unit, which can be scattered at
  * different noncontiguous pages.
  *
  * @bbio:	btrfs_io_bio which contains the csum
- * @orig_iter:	bvec iter pointing to the start of the block
- * @dev:	device the sector is on (optional)
+ * @orig_iter:	bvec iter pointing to the start of the csum unit
+ * @dev:	device the csum unit is on (optional)
  *
- * Check if the checksum on a data block is valid.  When a checksum mismatch is
- * detected, report the error and fill the corrupted range with zero.
+ * Check if the checksum on a data csum unit is valid.  When a checksum
+ * mismatch is detected, report the error and fill the corrupted range with
+ * zero.
  *
- * Return %true if the sector is ok or had no checksum to start with, else %false.
+ * Return %true if the csum unit is ok or had no checksum to start with, else %false.
  */
 bool btrfs_bio_data_csum_ok(struct btrfs_bio *bbio,
 			    const struct bvec_iter *orig_iter,
@@ -3527,10 +3528,10 @@ bool btrfs_bio_data_csum_ok(struct btrfs_bio *bbio,
 	struct btrfs_inode *inode = bbio->inode;
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
 	struct bvec_iter iter = *orig_iter;
-	const u32 blocksize = fs_info->sectorsize;
+	const u32 csum_unit = fs_info->csum_unit;
 	const u32 bio_offset = (iter.bi_sector - bbio->saved_iter.bi_sector) << SECTOR_SHIFT;
 	u64 file_offset = bbio->file_offset + bio_offset;
-	u64 end = file_offset + blocksize - 1;
+	u64 end = file_offset + csum_unit - 1;
 	u8 *csum_expected;
 	u8 csum[BTRFS_CSUM_SIZE];
 	u32 cur = 0;
@@ -3540,31 +3541,30 @@ bool btrfs_bio_data_csum_ok(struct btrfs_bio *bbio,
 	if (!bbio->csum)
 		return true;
 
+	/*
+	 * Skip the range without csum for data reloc inode.  EXTENT_NODATASUM
+	 * is cleared once when the original read bio completes so concurrent
+	 * repair units of the same block do not race on the bit.
+	 */
 	if (btrfs_is_data_reloc_root(inode->root) &&
 	    btrfs_test_range_bit(&inode->io_tree, file_offset, end, EXTENT_NODATASUM,
-				 NULL)) {
-		/* Skip the range without csum for data reloc inode */
-		btrfs_clear_extent_bit(&inode->io_tree, file_offset, end,
-				       EXTENT_NODATASUM, NULL);
+				 NULL))
 		return true;
-	}
 
-	csum_expected = bbio->csum + (bio_offset >> fs_info->sectorsize_bits) *
+	csum_expected = bbio->csum + (bio_offset >> fs_info->csum_unit_bits) *
 				fs_info->csum_size;
-	btrfs_csum_one_bio_block(fs_info, &bbio->bio, orig_iter, csum);
-	if (unlikely(memcmp(csum, csum_expected, fs_info->csum_size) != 0))
-		goto zeroit;
-	return true;
+	btrfs_csum_one_bio_unit(fs_info, &bbio->bio, orig_iter, csum);
+	if (likely(memcmp(csum, csum_expected, fs_info->csum_size) == 0))
+		return true;
 
-zeroit:
 	btrfs_print_data_csum_error(inode, file_offset, csum, csum_expected,
 				    bbio->mirror_num);
 	if (dev)
 		btrfs_dev_stat_inc_and_print(dev, BTRFS_DEV_STAT_CORRUPTION_ERRS);
-	while (cur < blocksize) {
+	while (cur < csum_unit) {
 		struct page *page = bio_iter_page(&bbio->bio, iter);
 		const u32 pg_off = bio_iter_offset(&bbio->bio, iter);
-		const u32 cur_len = min(bio_iter_len(&bbio->bio, iter), blocksize - cur);
+		const u32 cur_len = min(bio_iter_len(&bbio->bio, iter), csum_unit - cur);
 
 		memzero_page(page, pg_off, cur_len);
 
diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index c85f874bfe06..1a5c404b5794 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -5315,8 +5315,8 @@ static int copy_csums_to_user(struct btrfs_fs_info *fs_info, u64 disk_bytenr,
 		sums = list_first_entry(&list, struct btrfs_ordered_sum, list);
 		list_del(&sums->list);
 
-		offset = ((sums->logical - disk_bytenr) >> fs_info->sectorsize_bits) * csum_size;
-		copy_size = (sums->len >> fs_info->sectorsize_bits) * csum_size;
+		offset = ((sums->logical - disk_bytenr) >> fs_info->csum_unit_bits) * csum_size;
+		copy_size = (sums->len >> fs_info->csum_unit_bits) * csum_size;
 
 		if (copy_to_user(buf + offset, sums->sums, copy_size)) {
 			kfree(sums);
@@ -5548,7 +5548,8 @@ static int btrfs_ioctl_get_csums(struct file *file, void __user *argp)
 				entry_csum_size = 0;
 			} else {
 				entry.type = BTRFS_GET_CSUMS_HAS_CSUMS;
-				entry_csum_size = (range_len >> fs_info->sectorsize_bits) * csum_size;
+				entry_csum_size = (range_len >> fs_info->csum_unit_bits) *
+						  csum_size;
 			}
 		}
 
diff --git a/fs/btrfs/print-tree.c b/fs/btrfs/print-tree.c
index 53e726119ca7..659ae8fefd25 100644
--- a/fs/btrfs/print-tree.c
+++ b/fs/btrfs/print-tree.c
@@ -336,7 +336,7 @@ static void print_extent_csum(const struct extent_buffer *eb, int i)
 {
 	const struct btrfs_fs_info *fs_info = eb->fs_info;
 	const u32 size = btrfs_item_size(eb, i);
-	const u32 csum_bytes = (size / fs_info->csum_size) * fs_info->sectorsize;
+	const u32 csum_bytes = (size / fs_info->csum_size) * fs_info->csum_unit;
 	struct btrfs_key key;
 
 	btrfs_item_key_to_cpu(eb, &key, i);
diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
index d32731d2e434..adee22436361 100644
--- a/fs/btrfs/raid56.c
+++ b/fs/btrfs/raid56.c
@@ -233,7 +233,7 @@ int btrfs_alloc_stripe_hash_table(struct btrfs_fs_info *info)
 
 static void memcpy_from_bio_to_stripe(struct btrfs_raid_bio *rbio, unsigned int sector_nr)
 {
-	const u32 step = min(rbio->bioc->fs_info->sectorsize, PAGE_SIZE);
+	const u32 step = min(rbio->bioc->fs_info->csum_unit, PAGE_SIZE);
 
 	ASSERT(sector_nr < rbio->nr_sectors);
 	for (int i = 0; i < rbio->sector_nsteps; i++) {
@@ -317,7 +317,7 @@ static int rbio_bucket(struct btrfs_raid_bio *rbio)
  */
 static void index_stripe_sectors(struct btrfs_raid_bio *rbio)
 {
-	const u32 step = min(rbio->bioc->fs_info->sectorsize, PAGE_SIZE);
+	const u32 step = min(rbio->bioc->fs_info->csum_unit, PAGE_SIZE);
 	u32 offset;
 	int i;
 
@@ -346,7 +346,7 @@ static void index_stripe_sectors(struct btrfs_raid_bio *rbio)
 static void steal_rbio(struct btrfs_raid_bio *src, struct btrfs_raid_bio *dest)
 {
 	const u32 nr_data_blocks = rbio_nr_data_sectors(src);
-	const u32 last_data_pos = nr_data_blocks << src->bioc->fs_info->sectorsize_bits;
+	const u32 last_data_pos = nr_data_blocks << src->bioc->fs_info->csum_unit_bits;
 	const u32 last_pindex = round_up(last_data_pos, PAGE_SIZE) >> PAGE_SHIFT;
 
 	if (!test_bit(RBIO_CACHE_READY_BIT, &src->flags))
@@ -972,18 +972,18 @@ static struct btrfs_raid_bio *alloc_rbio(struct btrfs_fs_info *fs_info,
 	const unsigned int num_pages = round_up(stripe_len * real_stripes, PAGE_SIZE) >>
 				       PAGE_SHIFT;
 	const unsigned int stripe_nsectors =
-		stripe_len >> fs_info->sectorsize_bits;
+		stripe_len >> fs_info->csum_unit_bits;
 	const unsigned int num_sectors = stripe_nsectors * real_stripes;
-	const unsigned int step = min(fs_info->sectorsize, PAGE_SIZE);
-	const unsigned int sector_nsteps = fs_info->sectorsize / step;
+	const unsigned int step = min(fs_info->csum_unit, PAGE_SIZE);
+	const unsigned int sector_nsteps = fs_info->csum_unit / step;
 	struct btrfs_raid_bio *rbio;
 
 	/*
-	 * For bs <= ps cases, ps must be aligned to bs.
-	 * For bs > ps cases, bs must be aligned to ps.
+	 * For csum_unit <= ps cases, ps must be aligned to csum_unit.
+	 * For csum_unit > ps cases, csum_unit must be aligned to ps.
 	 */
-	ASSERT(IS_ALIGNED(PAGE_SIZE, fs_info->sectorsize) ||
-	       IS_ALIGNED(fs_info->sectorsize, PAGE_SIZE));
+	ASSERT(IS_ALIGNED(PAGE_SIZE, fs_info->csum_unit) ||
+	       IS_ALIGNED(fs_info->csum_unit, PAGE_SIZE));
 	/*
 	 * Our current stripe len should be fixed to 64k thus stripe_nsectors
 	 * (at most 16) should be no larger than BITS_PER_LONG.
@@ -1151,8 +1151,8 @@ static int rbio_add_io_paddrs(struct btrfs_raid_bio *rbio, struct bio_list *bio_
 			      phys_addr_t *paddrs, unsigned int stripe_nr,
 			      unsigned int sector_nr, enum req_op op)
 {
-	const u32 sectorsize = rbio->bioc->fs_info->sectorsize;
-	const u32 step = min(sectorsize, PAGE_SIZE);
+	const u32 csum_unit = rbio->bioc->fs_info->csum_unit;
+	const u32 step = min(csum_unit, PAGE_SIZE);
 	struct bio *last = bio_list->tail;
 	int ret;
 	struct bio *bio;
@@ -1171,7 +1171,7 @@ static int rbio_add_io_paddrs(struct btrfs_raid_bio *rbio, struct bio_list *bio_
 	ASSERT(paddrs != NULL);
 
 	stripe = &rbio->bioc->stripes[stripe_nr];
-	disk_start = stripe->physical + sector_nr * sectorsize;
+	disk_start = stripe->physical + sector_nr * csum_unit;
 
 	/* if the device is missing, just fail this stripe */
 	if (!stripe->dev->bdev) {
@@ -1200,7 +1200,7 @@ static int rbio_add_io_paddrs(struct btrfs_raid_bio *rbio, struct bio_list *bio_
 		if (last_end == disk_start && !last->bi_status &&
 		    last->bi_bdev == stripe->dev->bdev) {
 			ret = bio_add_paddrs(last, paddrs, rbio->sector_nsteps, step);
-			if (ret == sectorsize)
+			if (ret == csum_unit)
 				return 0;
 		}
 	}
@@ -1213,7 +1213,7 @@ static int rbio_add_io_paddrs(struct btrfs_raid_bio *rbio, struct bio_list *bio_
 	bio->bi_private = rbio;
 
 	ret = bio_add_paddrs(bio, paddrs, rbio->sector_nsteps, step);
-	ASSERT(ret == sectorsize);
+	ASSERT(ret == csum_unit);
 	bio_list_add(bio_list, bio);
 	return 0;
 }
@@ -1221,8 +1221,8 @@ static int rbio_add_io_paddrs(struct btrfs_raid_bio *rbio, struct bio_list *bio_
 static void index_one_bio(struct btrfs_raid_bio *rbio, struct bio *bio)
 {
 	struct btrfs_fs_info *fs_info = rbio->bioc->fs_info;
-	const u32 step = min(fs_info->sectorsize, PAGE_SIZE);
-	const u32 step_bits = min(fs_info->sectorsize_bits, PAGE_SHIFT);
+	const u32 step = min(fs_info->csum_unit, PAGE_SIZE);
+	const u32 step_bits = min(fs_info->csum_unit_bits, PAGE_SHIFT);
 	struct bvec_iter iter = bio->bi_iter;
 	phys_addr_t paddr;
 	u32 offset = (bio->bi_iter.bi_sector << SECTOR_SHIFT) -
@@ -1322,7 +1322,7 @@ static void generate_pq_vertical_step(struct btrfs_raid_bio *rbio, unsigned int
 				      unsigned int step_nr)
 {
 	void **pointers = rbio->finish_pointers;
-	const u32 step = min(rbio->bioc->fs_info->sectorsize, PAGE_SIZE);
+	const u32 step = min(rbio->bioc->fs_info->csum_unit, PAGE_SIZE);
 	int stripe;
 	const bool has_qstripe = rbio->bioc->map_type & BTRFS_BLOCK_GROUP_RAID6;
 
@@ -1477,12 +1477,12 @@ static void set_rbio_range_error(struct btrfs_raid_bio *rbio, struct bio *bio)
 	struct btrfs_fs_info *fs_info = rbio->bioc->fs_info;
 	u32 offset = (bio->bi_iter.bi_sector << SECTOR_SHIFT) -
 		     rbio->bioc->full_stripe_logical;
-	int total_nr_sector = offset >> fs_info->sectorsize_bits;
+	int total_nr_sector = offset >> fs_info->csum_unit_bits;
 
 	ASSERT(total_nr_sector < rbio_nr_data_sectors(rbio));
 
 	bitmap_set(rbio->error_bitmap, total_nr_sector,
-		   bio->bi_iter.bi_size >> fs_info->sectorsize_bits);
+		   bio->bi_iter.bi_size >> fs_info->csum_unit_bits);
 
 	/*
 	 * Special handling for raid56_alloc_missing_rbio() used by
@@ -1526,8 +1526,8 @@ static int find_stripe_sector_nr(struct btrfs_raid_bio *rbio, phys_addr_t paddr)
  */
 static void set_bio_pages_uptodate(struct btrfs_raid_bio *rbio, struct bio *bio)
 {
-	const u32 sectorsize = rbio->bioc->fs_info->sectorsize;
-	const u32 step = min(sectorsize, PAGE_SIZE);
+	const u32 csum_unit = rbio->bioc->fs_info->csum_unit;
+	const u32 step = min(csum_unit, PAGE_SIZE);
 	u32 offset = 0;
 	phys_addr_t paddr;
 
@@ -1535,7 +1535,7 @@ static void set_bio_pages_uptodate(struct btrfs_raid_bio *rbio, struct bio *bio)
 
 	btrfs_bio_for_each_block_all(paddr, bio, step) {
 		/* Hitting the first step of a sector. */
-		if (IS_ALIGNED(offset, sectorsize)) {
+		if (IS_ALIGNED(offset, csum_unit)) {
 			int sector_nr = find_stripe_sector_nr(rbio, paddr);
 
 			ASSERT(sector_nr >= 0);
@@ -1573,7 +1573,7 @@ static void rbio_update_error_bitmap(struct btrfs_raid_bio *rbio, struct bio *bi
 	 * Instead use set_bit() for each bit, as set_bit() itself is atomic.
 	 */
 	for (int i = total_sector_nr; i < total_sector_nr +
-	     (bio_size >> rbio->bioc->fs_info->sectorsize_bits); i++)
+	     (bio_size >> rbio->bioc->fs_info->csum_unit_bits); i++)
 		set_bit(i, rbio->error_bitmap);
 }
 
@@ -1594,16 +1594,16 @@ static void verify_bio_data_sectors(struct btrfs_raid_bio *rbio,
 
 	for (struct bvec_iter iter = init_bvec_iter_for_bio(bio);
 	     iter.bi_size;
-	     bio_advance_iter(bio, &iter, fs_info->sectorsize), total_sector_nr++) {
+	     bio_advance_iter(bio, &iter, fs_info->csum_unit), total_sector_nr++) {
 		u8 csum_buf[BTRFS_CSUM_SIZE];
 		u8 *expected_csum;
 
-		/* No csum for this sector, skip to the next sector. */
+		/* No csum for this unit, skip to the next unit. */
 		if (!test_bit(total_sector_nr, rbio->csum_bitmap))
 			continue;
 
 		expected_csum = rbio->csum_buf + total_sector_nr * fs_info->csum_size;
-		btrfs_csum_one_bio_block(fs_info, bio, &iter, csum_buf);
+		btrfs_csum_one_bio_unit(fs_info, bio, &iter, csum_buf);
 		if (unlikely(memcmp(csum_buf, expected_csum, fs_info->csum_size) != 0))
 			set_bit(total_sector_nr, rbio->error_bitmap);
 	}
@@ -1745,7 +1745,7 @@ static void rbio_add_bio(struct btrfs_raid_bio *rbio, struct bio *orig_bio)
 	const u64 orig_logical = orig_bio->bi_iter.bi_sector << SECTOR_SHIFT;
 	const u64 full_stripe_start = rbio->bioc->full_stripe_logical;
 	const u32 orig_len = orig_bio->bi_iter.bi_size;
-	const u32 sectorsize = fs_info->sectorsize;
+	const u32 csum_unit = fs_info->csum_unit;
 	u64 cur_logical;
 
 	ASSERT_RBIO_LOGICAL(orig_logical >= full_stripe_start &&
@@ -1758,9 +1758,9 @@ static void rbio_add_bio(struct btrfs_raid_bio *rbio, struct bio *orig_bio)
 
 	/* Update the dbitmap. */
 	for (cur_logical = orig_logical; cur_logical < orig_logical + orig_len;
-	     cur_logical += sectorsize) {
+	     cur_logical += csum_unit) {
 		int bit = ((u32)(cur_logical - full_stripe_start) >>
-			   fs_info->sectorsize_bits) % rbio->stripe_nsectors;
+			   fs_info->csum_unit_bits) % rbio->stripe_nsectors;
 
 		set_bit(bit, &rbio->dbitmap);
 	}
@@ -1809,12 +1809,12 @@ void raid56_parity_write(struct bio *bio, struct btrfs_io_context *bioc)
 	start_async_work(rbio, rmw_rbio_work);
 }
 
-static void calculate_block_csum_paddrs(struct btrfs_fs_info *fs_info,
-					const phys_addr_t paddrs[], u8 *dest)
+static void calculate_unit_csum_paddrs(struct btrfs_fs_info *fs_info,
+				       const phys_addr_t paddrs[], u8 *dest)
 {
-	const u32 blocksize = fs_info->sectorsize;
-	const u32 step = min(blocksize, PAGE_SIZE);
-	const u32 nr_steps = blocksize / step;
+	const u32 csum_unit = fs_info->csum_unit;
+	const u32 step = min(csum_unit, PAGE_SIZE);
+	const u32 nr_steps = csum_unit / step;
 	struct btrfs_csum_ctx csum;
 
 	btrfs_csum_init(&csum, fs_info->csum_type);
@@ -1847,7 +1847,7 @@ static int verify_one_sector(struct btrfs_raid_bio *rbio,
 	if (stripe_nr >= rbio->nr_data)
 		return 0;
 
-	/* No data checksum for this sector. */
+	/* No data checksum for this unit. */
 	if (!test_bit(total_sector_nr, rbio->csum_bitmap))
 		return 0;
 
@@ -1855,14 +1855,13 @@ static int verify_one_sector(struct btrfs_raid_bio *rbio,
 	 * If we're rebuilding a read, we have to use pages from the
 	 * bio list if possible.
 	 */
-	if (rbio->operation == BTRFS_RBIO_READ_REBUILD) {
+	if (rbio->operation == BTRFS_RBIO_READ_REBUILD)
 		paddrs = sector_paddrs_in_rbio(rbio, stripe_nr, sector_nr, 0);
-	} else {
+	else
 		paddrs = rbio_stripe_paddrs(rbio, stripe_nr, sector_nr);
-	}
 
 	csum_expected = rbio->csum_buf + total_sector_nr * fs_info->csum_size;
-	calculate_block_csum_paddrs(fs_info, paddrs, csum_buf);
+	calculate_unit_csum_paddrs(fs_info, paddrs, csum_buf);
 	if (unlikely(memcmp(csum_buf, csum_expected, fs_info->csum_size) != 0))
 		return -EIO;
 	return 0;
@@ -1875,7 +1874,7 @@ static void recover_vertical_step(struct btrfs_raid_bio *rbio,
 				  void **pointers, void **unmap_array)
 {
 	struct btrfs_fs_info *fs_info = rbio->bioc->fs_info;
-	const u32 step = min(fs_info->sectorsize, PAGE_SIZE);
+	const u32 step = min(fs_info->csum_unit, PAGE_SIZE);
 	int stripe_nr;
 
 	ASSERT(step_nr < rbio->sector_nsteps);
@@ -2241,7 +2240,7 @@ static void fill_data_csums(struct btrfs_raid_bio *rbio)
 	struct btrfs_root *csum_root;
 	const unsigned int nr_data_sectors = rbio_nr_data_sectors(rbio);
 	const u64 start = rbio->bioc->full_stripe_logical;
-	const u32 len = nr_data_sectors << fs_info->sectorsize_bits;
+	const u32 len = nr_data_sectors << fs_info->csum_unit_bits;
 	int ret;
 
 	/* The rbio should not have its csum buffer initialized. */
@@ -2282,7 +2281,7 @@ static void fill_data_csums(struct btrfs_raid_bio *rbio)
 					rbio->csum_buf, rbio->csum_bitmap);
 	if (ret < 0)
 		goto error;
-	if (bitmap_empty(rbio->csum_bitmap, len >> fs_info->sectorsize_bits))
+	if (bitmap_empty(rbio->csum_bitmap, nr_data_sectors))
 		goto no_csum;
 	return;
 
@@ -2560,6 +2559,7 @@ struct btrfs_raid_bio *raid56_parity_alloc_scrub_rbio(struct bio *bio,
 	}
 	ASSERT_RBIO_STRIPE(i < rbio->real_stripes, rbio, i);
 
+	ASSERT(stripe_nsectors == rbio->stripe_nsectors);
 	bitmap_copy(&rbio->dbitmap, dbitmap, stripe_nsectors);
 	return rbio;
 }
@@ -2567,7 +2567,7 @@ struct btrfs_raid_bio *raid56_parity_alloc_scrub_rbio(struct bio *bio,
 static int alloc_rbio_sector_pages(struct btrfs_raid_bio *rbio,
 				  int sector_nr)
 {
-	const u32 step = min(PAGE_SIZE, rbio->bioc->fs_info->sectorsize);
+	const u32 step = min(PAGE_SIZE, rbio->bioc->fs_info->csum_unit);
 	const u32 base = sector_nr * rbio->sector_nsteps;
 
 	for (int i = base; i < base + rbio->sector_nsteps; i++) {
@@ -2614,7 +2614,7 @@ static bool verify_one_parity_step(struct btrfs_raid_bio *rbio,
 {
 	const unsigned int nr_data = rbio->nr_data;
 	const bool has_qstripe = (rbio->real_stripes - rbio->nr_data == 2);
-	const u32 step = min(rbio->bioc->fs_info->sectorsize, PAGE_SIZE);
+	const u32 step = min(rbio->bioc->fs_info->csum_unit, PAGE_SIZE);
 	void *parity;
 	bool ret = false;
 
@@ -3013,6 +3013,6 @@ void raid56_parity_cache_data_folios(struct btrfs_raid_bio *rbio,
 			       vaddr + cur_off - offset_in_full_stripe, cur_len);
 	}
 	bitmap_set(rbio->stripe_uptodate_bitmap,
-		   offset_in_full_stripe >> fs_info->sectorsize_bits,
-		   stripe_len >> fs_info->sectorsize_bits);
+		   offset_in_full_stripe >> fs_info->csum_unit_bits,
+		   stripe_len >> fs_info->csum_unit_bits);
 }
diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index e19e2b307800..9c10e2ead03b 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -136,7 +136,7 @@ struct scrub_stripe {
 
 	u16 mirror_num;
 
-	/* Should be stripe_len / sectorsize. */
+	/* Should be stripe_len / csum_unit. */
 	u16 nr_sectors;
 
 	/*
@@ -357,7 +357,7 @@ static int init_scrub_stripe(struct btrfs_fs_info *fs_info,
 	 *
 	 * This will be updated for every chunk using its stripe_len.
 	 */
-	stripe->nr_sectors = BTRFS_STRIPE_LEN >> fs_info->sectorsize_bits;
+	stripe->nr_sectors = BTRFS_STRIPE_LEN >> fs_info->csum_unit_bits;
 	stripe->stripe_len = BTRFS_STRIPE_LEN;
 	stripe->state = 0;
 
@@ -377,8 +377,8 @@ static int init_scrub_stripe(struct btrfs_fs_info *fs_info,
 	if (!stripe->sectors)
 		goto error;
 
-	stripe->csums = kcalloc(BTRFS_STRIPE_LEN >> fs_info->sectorsize_bits,
-				fs_info->csum_size, GFP_KERNEL);
+	stripe->csums = kcalloc(stripe->nr_sectors, fs_info->csum_size,
+				GFP_KERNEL);
 	if (!stripe->csums)
 		goto error;
 	return 0;
@@ -588,7 +588,7 @@ static int scrub_print_warning_inode(u64 inum, u64 offset, u64 num_bytes,
 				  btrfs_dev_name(swarn->dev),
 				  swarn->physical,
 				  root, inum, offset,
-				  fs_info->sectorsize, nlink,
+				  fs_info->csum_unit, nlink,
 				  (char *)(unsigned long)ipath->fspath->val[i]);
 
 	btrfs_put_root(local_root);
@@ -723,9 +723,9 @@ static void scrub_calc_vaddr_csum(struct btrfs_fs_info *fs_info,
 static void scrub_verify_one_metadata(struct scrub_stripe *stripe, int sector_nr)
 {
 	struct btrfs_fs_info *fs_info = stripe->bg->fs_info;
-	const u32 sectors_per_tree = fs_info->nodesize >> fs_info->sectorsize_bits;
-	const u64 logical = stripe->logical + (sector_nr << fs_info->sectorsize_bits);
-	void *first_vaddr = stripe->buffer + (sector_nr << fs_info->sectorsize_bits);
+	const u32 sectors_per_tree = fs_info->nodesize >> fs_info->csum_unit_bits;
+	const u64 logical = stripe->logical + (sector_nr << fs_info->csum_unit_bits);
+	void *first_vaddr = stripe->buffer + (sector_nr << fs_info->csum_unit_bits);
 	struct btrfs_header *header = first_vaddr;
 	u8 calculated_csum[BTRFS_CSUM_SIZE];
 
@@ -793,7 +793,7 @@ static void scrub_verify_one_sector(struct scrub_stripe *stripe, int sector_nr)
 {
 	struct btrfs_fs_info *fs_info = stripe->bg->fs_info;
 	struct scrub_sector_verification *sector = &stripe->sectors[sector_nr];
-	const u32 sectors_per_tree = fs_info->nodesize >> fs_info->sectorsize_bits;
+	const u32 sectors_per_tree = fs_info->nodesize >> fs_info->csum_unit_bits;
 	u8 csum_buf[BTRFS_CSUM_SIZE];
 
 	ASSERT(sector_nr >= 0 && sector_nr < stripe->nr_sectors);
@@ -820,7 +820,7 @@ static void scrub_verify_one_sector(struct scrub_stripe *stripe, int sector_nr)
 			btrfs_warn_rl(fs_info,
 			"scrub: tree block at %llu crosses stripe boundary %llu",
 				      stripe->logical +
-				      (sector_nr << fs_info->sectorsize_bits),
+				      (sector_nr << fs_info->csum_unit_bits),
 				      stripe->logical);
 			return;
 		}
@@ -838,8 +838,8 @@ static void scrub_verify_one_sector(struct scrub_stripe *stripe, int sector_nr)
 	}
 
 	scrub_calc_vaddr_csum(fs_info,
-			      stripe->buffer + (sector_nr << fs_info->sectorsize_bits),
-			      fs_info->sectorsize, csum_buf);
+			      stripe->buffer + (sector_nr << fs_info->csum_unit_bits),
+			      fs_info->csum_unit, csum_buf);
 	if (memcmp(csum_buf, sector->csum, fs_info->csum_size)) {
 		scrub_bitmap_set_bit_csum_error(stripe, sector_nr);
 		scrub_bitmap_set_bit_error(stripe, sector_nr);
@@ -853,7 +853,7 @@ static void scrub_verify_one_sector(struct scrub_stripe *stripe, int sector_nr)
 static void scrub_verify_one_stripe(struct scrub_stripe *stripe, unsigned long bitmap)
 {
 	struct btrfs_fs_info *fs_info = stripe->bg->fs_info;
-	const u32 sectors_per_tree = fs_info->nodesize >> fs_info->sectorsize_bits;
+	const u32 sectors_per_tree = fs_info->nodesize >> fs_info->csum_unit_bits;
 	int sector_nr;
 
 	for_each_set_bit(sector_nr, &bitmap, stripe->nr_sectors) {
@@ -871,11 +871,11 @@ static unsigned int calc_sector_number(const struct btrfs_bio *bbio)
 	/* Scrub bbios all have their @file_offset set to the logical bytenr. */
 	ASSERT(bbio->file_offset >= stripe->logical &&
 	       bbio->file_offset < stripe->logical + (stripe->nr_sectors <<
-						      fs_info->sectorsize_bits),
+						      fs_info->csum_unit_bits),
 	       "scrub bio logical=%llu stripe logical=%llu stripe len=%u",
 	       bbio->file_offset, stripe->logical,
-	       stripe->nr_sectors << fs_info->sectorsize_bits);
-	return (bbio->file_offset - stripe->logical) >> fs_info->sectorsize_bits;
+	       stripe->nr_sectors << fs_info->csum_unit_bits);
+	return (bbio->file_offset - stripe->logical) >> fs_info->csum_unit_bits;
 }
 
 /*
@@ -889,7 +889,7 @@ static void scrub_read_endio_common(struct btrfs_bio *bbio)
 	struct btrfs_fs_info *fs_info = stripe->bg->fs_info;
 	unsigned int sector_nr = calc_sector_number(bbio);
 	const u32 bio_size = bio_get_size(&bbio->bio);
-	const u32 sectors = bio_size >> fs_info->sectorsize_bits;
+	const u32 sectors = bio_size >> fs_info->csum_unit_bits;
 
 
 	/*
@@ -898,7 +898,7 @@ static void scrub_read_endio_common(struct btrfs_bio *bbio)
 	 */
 	if (is_vmalloc_addr(stripe->buffer))
 		invalidate_kernel_vmap_range(
-			stripe->buffer + (sector_nr << fs_info->sectorsize_bits),
+			stripe->buffer + (sector_nr << fs_info->csum_unit_bits),
 			bio_size);
 
 	if (bbio->bio.bi_status) {
@@ -935,19 +935,19 @@ static void scrub_bio_add_sector(struct btrfs_bio *bbio, struct scrub_stripe *st
 				 int sector_nr)
 {
 	struct btrfs_fs_info *fs_info = bbio->inode->root->fs_info;
-	const u32 offset = sector_nr << fs_info->sectorsize_bits;
+	const u32 offset = sector_nr << fs_info->csum_unit_bits;
 	int ret;
 
-	ASSERT(offset + fs_info->sectorsize <= stripe->stripe_len);
+	ASSERT(offset + fs_info->csum_unit <= stripe->stripe_len);
 
 	if (is_vmalloc_addr(stripe->buffer)) {
-		ret = bio_add_vmalloc(&bbio->bio, stripe->buffer + offset, fs_info->sectorsize);
+		ret = bio_add_vmalloc(&bbio->bio, stripe->buffer + offset, fs_info->csum_unit);
 		ASSERT(ret == true);
 		return;
 	}
 	ret = bio_add_page(&bbio->bio, virt_to_page(stripe->buffer + offset),
-			   fs_info->sectorsize, offset_in_page(stripe->buffer + offset));
-	ASSERT(ret == fs_info->sectorsize);
+			   fs_info->csum_unit, offset_in_page(stripe->buffer + offset));
+	ASSERT(ret == fs_info->csum_unit);
 }
 
 static struct btrfs_bio *alloc_scrub_bbio(struct btrfs_fs_info *fs_info,
@@ -1014,7 +1014,7 @@ static void scrub_stripe_submit_repair_read(struct scrub_stripe *stripe,
 		if (!bbio)
 			bbio = alloc_scrub_bbio(fs_info, REQ_OP_READ,
 						stripe->logical +
-						(i << fs_info->sectorsize_bits),
+						(i << fs_info->csum_unit_bits),
 						scrub_repair_read_endio, stripe);
 
 		scrub_bio_add_sector(bbio, stripe, i);
@@ -1052,7 +1052,7 @@ static void scrub_stripe_report_errors(struct scrub_ctx *sctx,
 	 * thus no need for dev/physical, error reporting still needs dev and physical.
 	 */
 	if (!bitmap_empty(&errors->init_error_bitmap, stripe->nr_sectors)) {
-		u64 mapped_len = fs_info->sectorsize;
+		u64 mapped_len = fs_info->csum_unit;
 		struct btrfs_io_context *bioc = NULL;
 		int stripe_index = stripe->mirror_num - 1;
 		int ret;
@@ -1076,9 +1076,9 @@ static void scrub_stripe_report_errors(struct scrub_ctx *sctx,
 skip:
 	for_each_set_bit(sector_nr, &extent_bitmap, stripe->nr_sectors) {
 		const u64 sector_logical = stripe->logical +
-					   ((u64)sector_nr << fs_info->sectorsize_bits);
+					   ((u64)sector_nr << fs_info->csum_unit_bits);
 		const u64 sector_physical = physical +
-					   ((u64)sector_nr << fs_info->sectorsize_bits);
+					   ((u64)sector_nr << fs_info->csum_unit_bits);
 		bool repaired = false;
 
 		if (scrub_bitmap_test_bit_is_metadata(stripe, sector_nr)) {
@@ -1154,14 +1154,14 @@ static void scrub_stripe_report_errors(struct scrub_ctx *sctx,
 		btrfs_dev_stat_inc_and_print(stripe->dev, BTRFS_DEV_STAT_CORRUPTION_ERRS);
 	/* Generation mismatch error is based on each metadata, not each block. */
 	for (int i = 0; i < errors->nr_meta_gen_errors;
-	     i += (fs_info->nodesize >> fs_info->sectorsize_bits))
+	     i += (fs_info->nodesize >> fs_info->csum_unit_bits))
 		btrfs_dev_stat_inc_and_print(stripe->dev, BTRFS_DEV_STAT_GENERATION_ERRS);
 
 	spin_lock(&sctx->stat_lock);
 	sctx->stat.data_extents_scrubbed += stripe->nr_data_extents;
 	sctx->stat.tree_extents_scrubbed += stripe->nr_meta_extents;
-	sctx->stat.data_bytes_scrubbed += nr_data_sectors << fs_info->sectorsize_bits;
-	sctx->stat.tree_bytes_scrubbed += nr_meta_sectors << fs_info->sectorsize_bits;
+	sctx->stat.data_bytes_scrubbed += nr_data_sectors << fs_info->csum_unit_bits;
+	sctx->stat.tree_bytes_scrubbed += nr_meta_sectors << fs_info->csum_unit_bits;
 	sctx->stat.no_csum += nr_nodatacsum_sectors;
 	sctx->stat.read_errors += errors->nr_io_errors;
 	sctx->stat.csum_errors += errors->nr_csum_errors;
@@ -1252,7 +1252,7 @@ static void scrub_stripe_read_repair_worker(struct work_struct *work)
 		const unsigned long old_error_bitmap = scrub_bitmap_read_error(stripe);
 
 		scrub_stripe_submit_repair_read(stripe, mirror,
-						fs_info->sectorsize, true);
+						fs_info->csum_unit, true);
 		wait_scrub_stripe_io(stripe);
 		scrub_verify_one_stripe(stripe, old_error_bitmap);
 		if (scrub_bitmap_empty_error(stripe))
@@ -1303,9 +1303,9 @@ static void scrub_write_endio(struct btrfs_bio *bbio)
 
 		spin_lock_irqsave(&stripe->write_error_lock, flags);
 		bitmap_set(&stripe->write_error_bitmap, sector_nr,
-			   bio_size >> fs_info->sectorsize_bits);
+			   bio_size >> fs_info->csum_unit_bits);
 		spin_unlock_irqrestore(&stripe->write_error_lock, flags);
-		for (int i = 0; i < (bio_size >> fs_info->sectorsize_bits); i++)
+		for (int i = 0; i < (bio_size >> fs_info->csum_unit_bits); i++)
 			btrfs_dev_stat_inc_and_print(stripe->dev,
 						     BTRFS_DEV_STAT_WRITE_ERRS);
 	}
@@ -1338,7 +1338,7 @@ static void scrub_submit_write_bio(struct scrub_ctx *sctx,
 	 * And also need to update the write pointer if write finished
 	 * successfully.
 	 */
-	if (!test_bit(bio_off >> fs_info->sectorsize_bits,
+	if (!test_bit(bio_off >> fs_info->csum_unit_bits,
 		      &stripe->write_error_bitmap))
 		sctx->write_pointer += bio_len;
 }
@@ -1384,7 +1384,7 @@ static void scrub_write_sectors(struct scrub_ctx *sctx, struct scrub_stripe *str
 		if (!bbio)
 			bbio = alloc_scrub_bbio(fs_info, REQ_OP_WRITE,
 					stripe->logical +
-					(sector_nr << fs_info->sectorsize_bits),
+					(sector_nr << fs_info->csum_unit_bits),
 					scrub_write_endio, stripe);
 		scrub_bio_add_sector(bbio, stripe, sector_nr);
 	}
@@ -1655,9 +1655,9 @@ static void fill_one_extent_info(struct btrfs_fs_info *fs_info,
 	for (u64 cur_logical = max(stripe->logical, extent_start);
 	     cur_logical < min(stripe->logical + stripe->stripe_len,
 			       extent_start + extent_len);
-	     cur_logical += fs_info->sectorsize) {
+	     cur_logical += fs_info->csum_unit) {
 		const int nr_sector = (cur_logical - stripe->logical) >>
-				      fs_info->sectorsize_bits;
+				      fs_info->csum_unit_bits;
 		struct scrub_sector_verification *sector =
 						&stripe->sectors[nr_sector];
 
@@ -1779,13 +1779,13 @@ static int scrub_find_fill_first_stripe(struct btrfs_block_group *bg,
 		/*
 		 * Our csum bitmap should be large enough, as stripe_len is no
 		 * larger than BTRFS_STRIPE_LEN, and BTRFS_STRIPE_LEN contains
-		 * at most 16 sectors (4K sector size).
+		 * at most 16 csum units (4K csum unit).
 		 *
-		 * So (stripe_len >> sectorsize_bits) should be at most 16,
+		 * So (stripe_len >> csum_unit_bits) should be at most 16,
 		 * not reaching BITS_PER_LONG.
 		 */
 		ASSERT(BITS_PER_LONG >= (stripe->stripe_len >>
-					 fs_info->sectorsize_bits));
+					 fs_info->csum_unit_bits));
 
 		ret = btrfs_lookup_csums_bitmap(csum_root, csum_path,
 						stripe->logical, stripe_end,
@@ -1832,7 +1832,7 @@ static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe, int mir
 {
 	struct btrfs_fs_info *fs_info = stripe->bg->fs_info;
 	struct btrfs_bio *bbio = NULL;
-	unsigned int nr_sectors = stripe_length(stripe) >> fs_info->sectorsize_bits;
+	unsigned int nr_sectors = stripe_length(stripe) >> fs_info->csum_unit_bits;
 	const unsigned long has_extent = scrub_bitmap_read_has_extent(stripe);
 	u64 stripe_len = stripe->stripe_len;
 	int i;
@@ -1859,11 +1859,11 @@ static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe, int mir
 			struct btrfs_io_stripe io_stripe = {};
 			struct btrfs_io_context *bioc = NULL;
 			const u64 logical = stripe->logical +
-					    (i << fs_info->sectorsize_bits);
+					    (i << fs_info->csum_unit_bits);
 			int ret;
 
 			io_stripe.rst_search_commit_root = true;
-			stripe_len = (nr_sectors - i) << fs_info->sectorsize_bits;
+			stripe_len = (nr_sectors - i) << fs_info->csum_unit_bits;
 			/*
 			 * For RST cases, we need to manually split the bbio to
 			 * follow the RST boundary.
@@ -1932,7 +1932,7 @@ static void scrub_submit_initial_read(struct scrub_ctx *sctx,
 {
 	struct btrfs_fs_info *fs_info = sctx->fs_info;
 	struct btrfs_bio *bbio;
-	unsigned int nr_sectors = stripe_length(stripe) >> fs_info->sectorsize_bits;
+	unsigned int nr_sectors = stripe_length(stripe) >> fs_info->csum_unit_bits;
 	int mirror = stripe->mirror_num;
 
 	ASSERT(stripe->bg);
@@ -1972,7 +1972,7 @@ static bool stripe_has_metadata_error(struct scrub_stripe *stripe)
 			btrfs_err(fs_info,
 		    "scrub: stripe %llu has unrepaired metadata sector at logical %llu",
 				  stripe->logical,
-				  stripe->logical + (i << fs_info->sectorsize_bits));
+				  stripe->logical + (i << fs_info->csum_unit_bits));
 			return true;
 		}
 	}
@@ -2183,7 +2183,7 @@ static int scrub_raid56_cached_parity(struct scrub_ctx *sctx,
 	/* For RAID56 write there must be an @bioc allocated. */
 	ASSERT(bioc);
 	rbio = raid56_parity_alloc_scrub_rbio(&bio, bioc, scrub_dev, extent_bitmap,
-				map->stripe_len >> fs_info->sectorsize_bits,
+				map->stripe_len >> fs_info->csum_unit_bits,
 				sctx->readonly);
 	btrfs_put_bioc(bioc);
 	if (!rbio) {
@@ -2488,7 +2488,7 @@ static void update_scrub_stripe_len(const struct btrfs_fs_info *fs_info,
 				    struct scrub_stripe *stripe)
 {
 	stripe->stripe_len = map->stripe_len;
-	stripe->nr_sectors = map->stripe_len >> fs_info->sectorsize_bits;
+	stripe->nr_sectors = map->stripe_len >> fs_info->csum_unit_bits;
 }
 
 static noinline_for_stack int scrub_stripe(struct scrub_ctx *sctx,
diff --git a/fs/btrfs/tests/btrfs-tests.c b/fs/btrfs/tests/btrfs-tests.c
index cebc9a17b94d..ab6f707bd0ae 100644
--- a/fs/btrfs/tests/btrfs-tests.c
+++ b/fs/btrfs/tests/btrfs-tests.c
@@ -140,6 +140,8 @@ struct btrfs_fs_info *btrfs_alloc_dummy_fs_info(u32 nodesize, u32 sectorsize)
 	fs_info->nodesize = nodesize;
 	fs_info->sectorsize = sectorsize;
 	fs_info->sectorsize_bits = ilog2(sectorsize);
+	fs_info->csum_unit = sectorsize;
+	fs_info->csum_unit_bits = ilog2(sectorsize);
 
 	/* CRC32C csum size. */
 	fs_info->csum_size = 4;
diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index 8a5135af2fc5..cc732115cef0 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -434,7 +434,7 @@ static int check_csum_item(struct extent_buffer *leaf, struct btrfs_key *key,
 			   int slot, struct btrfs_key *prev_key)
 {
 	struct btrfs_fs_info *fs_info = leaf->fs_info;
-	u32 sectorsize = fs_info->sectorsize;
+	const u32 csum_unit = fs_info->csum_unit;
 	const u32 csumsize = fs_info->csum_size;
 
 	if (unlikely(key->objectid != BTRFS_EXTENT_CSUM_OBJECTID)) {
@@ -443,10 +443,10 @@ static int check_csum_item(struct extent_buffer *leaf, struct btrfs_key *key,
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
@@ -460,7 +460,7 @@ static int check_csum_item(struct extent_buffer *leaf, struct btrfs_key *key,
 		u32 prev_item_size;
 
 		prev_item_size = btrfs_item_size(leaf, slot - 1);
-		prev_csum_end = (prev_item_size / csumsize) * sectorsize;
+		prev_csum_end = (u64)(prev_item_size / csumsize) * csum_unit;
 		prev_csum_end += prev_key->offset;
 		if (unlikely(prev_csum_end > key->offset)) {
 			generic_err(leaf, slot - 1,
-- 
2.98.0

