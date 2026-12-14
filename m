Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259585;
	b=eeqRM12ekx1TC29FvxkWyC4KbpK8IOhcb5AzSkXmaHC+1ElO0y3SG3uOPN6ZXex2xjnV
	 SiubhblSusCrU48WLdZr1REiI5sCMdBbwhfLJ26ffWaosjvON+aqBJvZN7mTQBLrqDrzL
	 8R7CIhwnpXvBnhurwD6KPj+EbSVLiRWC3a/7oLE6v1n+/3T5lOLyapujZPLAmlI+YvpRH
	 zm8wW5Dc6/NaQQEQfA2rcrjtW0wk6OuTPj7vzgRmYeOGhWuFZeo4ZVvkJ+SW5fINsBh3g
	 S1YeipnmC0YR0+rJVADRWCvaEmGNGiVdUiXpxQVknhD1oBPNrMkSCB1KtwrPtL/uCYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259585;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SRS-Rewrite;
	bh=LoqxNlY5DcoxsPLsXyf6yS/lDB7fihB1AVbnm8YhFHw=;
	b=nN9IlvZZzxno8GuXv2jlqx4/i6vNyFLCuVBD0hTQy+4GZZqoZghPVXybgESH5BZ01Eir
	 KDiIaSvI5wRzZ6JP3avSyntxo8xLw1E4TJ1VTeFnfBs5LoHjuhHi3MLpruh7085zft3O6
	 SR21cNbJAcl2coZnDF5QJ2C50NFxi/8P0v53iXqwklo4JhS/l2NcTCsHI2MFibiSlc554
	 P6tV83rcJ47dBhgywUIZZjzoCpPUUeAQUo/hrscZh3YXsIMRBfA4aGZkW/ebiBGl1Bi/2
	 3V4Je4IrmnVIHTC4Zo8xsMTicS1M5oot1p3zHxwE6FmocMIg4tUEsd2dAKuiHPyJanw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rKz4I5cc;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6504606A327;
	Mon, 14 Dec 2026 14:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6504606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rKz4I5cc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=LoqxNlY5DcoxsPLsXyf6yS/lDB7fihB1AVbnm8YhFHw=; b=rKz4I5ccj/HnacEB/HEsP1qgTQ
	iODWGsWaBwGtGlobHhOsIlA6yJOdMWrQL8H0ju8FmVEl4AH0BT0le7exMuyHfz5wnWojJr0k9Bese
	cij3sAyIffEOw8afPExG/Uavhf5dJseyGbNr31+aWBu/a3Oim7kt/yHaJ8rbZZhRmK7eZloO9JAx+
	ZiLFw6jlo1t3ag8POmRU009P3+4uLFyL6sjpWHKcknZcVCN1DaqUp/qQ439TiujX99S9KoRNo8F6r
	DgUYK7sL71ptGVZru3n/FtGy4p1OSOBWc7Brs1MJMSRuJOyAx1Ysa1+WuiTfiptTFsXcUIfl9WNns
	4ItO8Q4Q==;
Received: from 2a02-8389-2301-9f00-31e8-efb6-e973-61ca.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:31e8:efb6:e973:61ca] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Jo-00000007sDU-0XHb;
	Mon, 14 Dec 2026 14:46:24 +0000
From: Christoph Hellwig <hch@lst.de>
To: Eric Biggers <ebiggers@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Cc: Al Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	"Theodore Ts'o" <tytso@mit.edu>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Subject: [PATCH 3/3] ext4: use fsverity_bio_complete_in_task for read fsverity processing
Date: Mon, 14 Dec 2026 15:45:42 +0100
Message-ID: <20261214144609.436320-4-hch@lst.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214144609.436320-1-hch@lst.de>
References: <20261214144609.436320-1-hch@lst.de>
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
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Use the new fsverity_bio_complete_in_task interface to directly queue up
the bio for fsverity processing instead of allocating a separate context
structure.

Signed-off-by: Christoph Hellwig <hch@lst.de>
---
 fs/ext4/ext4.h     |  2 --
 fs/ext4/readpage.c | 80 +++-------------------------------------------
 fs/ext4/super.c    |  9 +-----
 3 files changed, 6 insertions(+), 85 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a1..63127cc8e20c 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -4144,8 +4144,6 @@ static inline void ext4_set_de_type(struct super_block *sb,
 /* readpages.c */
 int ext4_read_folio(struct file *file, struct folio *folio);
 void ext4_readahead(struct readahead_control *rac);
-int __init ext4_init_verity_caches(void);
-void ext4_exit_verity_caches(void);
 
 /* symlink.c */
 extern const struct inode_operations ext4_encrypted_symlink_inode_operations;
diff --git a/fs/ext4/readpage.c b/fs/ext4/readpage.c
index c7b6cdb2e124..ca2f6746e975 100644
--- a/fs/ext4/readpage.c
+++ b/fs/ext4/readpage.c
@@ -47,44 +47,18 @@
 #include "ext4.h"
 #include <trace/events/ext4.h>
 
-#define NUM_VERITY_WORKS 128
-
-static struct kmem_cache *ext4_verity_work_cache;
-static mempool_t *ext4_verity_work_pool;
-
-struct ext4_verity_work {
-	struct bio *bio;
-	struct fsverity_info *vi;
-	struct work_struct work;
-};
-
 static void __read_end_io(struct bio *bio)
 {
 	struct folio_iter fi;
 
 	bio_for_each_folio_all(fi, bio)
 		folio_end_read(fi.folio, bio->bi_status == 0);
-	if (bio->bi_private)
-		mempool_free(bio->bi_private, ext4_verity_work_pool);
 	bio_put(bio);
 }
 
-static void verity_work(struct work_struct *work)
+static void ext4_verity_end_io(struct bio *bio)
 {
-	struct ext4_verity_work *ctx =
-		container_of(work, struct ext4_verity_work, work);
-	struct bio *bio = ctx->bio;
-	struct fsverity_info *vi = ctx->vi;
-
-	/*
-	 * Free the ext4_verity_work right away, since it's no longer needed.
-	 * This relieves the pressure on the mempool as much as possible.
-	 */
-	mempool_free(ctx, ext4_verity_work_pool);
-	bio->bi_private = NULL;
-
-	fsverity_verify_bio(vi, bio);
-
+	fsverity_verify_bio(bio->bi_private, bio);
 	__read_end_io(bio);
 }
 
@@ -104,28 +78,13 @@ static void mpage_end_io(struct bio *bio)
 {
 	if (IS_ENABLED(CONFIG_FS_VERITY) && bio->bi_private &&
 	    !bio->bi_status) {
-		struct ext4_verity_work *ctx = bio->bi_private;
-
-		INIT_WORK(&ctx->work, verity_work);
-		fsverity_enqueue_verify_work(&ctx->work);
+		bio->bi_end_io = ext4_verity_end_io;
+		fsverity_bio_complete_in_task(bio);
 		return;
 	}
 	__read_end_io(bio);
 }
 
-static void ext4_set_verity_work(struct bio *bio, struct fsverity_info *vi)
-{
-	if (vi) {
-		/* Due to the mempool, this never fails. */
-		struct ext4_verity_work *ctx =
-			mempool_alloc(ext4_verity_work_pool, GFP_NOFS);
-
-		ctx->bio = bio;
-		ctx->vi = vi;
-		bio->bi_private = ctx;
-	}
-}
-
 static inline loff_t ext4_readpage_limit(struct inode *inode)
 {
 	if (IS_ENABLED(CONFIG_FS_VERITY) && IS_VERITY(inode))
@@ -282,7 +241,7 @@ static int ext4_mpage_readpages(struct inode *inode, struct fsverity_info *vi,
 			bio = bio_alloc(bdev, bio_max_segs(nr_pages),
 					REQ_OP_READ, GFP_KERNEL);
 			fscrypt_set_bio_crypt_ctx(bio, inode, pos, GFP_KERNEL);
-			ext4_set_verity_work(bio, vi);
+			bio->bi_private = vi;
 			bio->bi_iter.bi_sector = first_block << (blkbits - 9);
 			bio->bi_end_io = mpage_end_io;
 			if (rac)
@@ -355,32 +314,3 @@ void ext4_readahead(struct readahead_control *rac)
 				   readahead_count(rac));
 	ext4_mpage_readpages(inode, vi, rac, NULL);
 }
-
-int __init ext4_init_verity_caches(void)
-{
-	if (!IS_ENABLED(CONFIG_FS_VERITY))
-		return 0;
-	ext4_verity_work_cache =
-		KMEM_CACHE(ext4_verity_work, SLAB_RECLAIM_ACCOUNT);
-
-	if (!ext4_verity_work_cache)
-		goto fail;
-	ext4_verity_work_pool = mempool_create_slab_pool(
-		NUM_VERITY_WORKS, ext4_verity_work_cache);
-	if (!ext4_verity_work_pool)
-		goto fail_free_cache;
-	return 0;
-
-fail_free_cache:
-	kmem_cache_destroy(ext4_verity_work_cache);
-fail:
-	return -ENOMEM;
-}
-
-void ext4_exit_verity_caches(void)
-{
-	if (!IS_ENABLED(CONFIG_FS_VERITY))
-		return;
-	mempool_destroy(ext4_verity_work_pool);
-	kmem_cache_destroy(ext4_verity_work_cache);
-}
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04..a8a384b8a622 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -7670,13 +7670,9 @@ static int __init ext4_init_fs(void)
 	if (err)
 		goto out7;
 
-	err = ext4_init_verity_caches();
-	if (err)
-		goto out6;
-
 	err = ext4_init_pageio();
 	if (err)
-		goto out5;
+		goto out6;
 
 	err = ext4_init_system_zone();
 	if (err)
@@ -7718,8 +7714,6 @@ static int __init ext4_init_fs(void)
 	ext4_exit_system_zone();
 out4:
 	ext4_exit_pageio();
-out5:
-	ext4_exit_verity_caches();
 out6:
 	ext4_exit_pending();
 out7:
@@ -7740,7 +7734,6 @@ static void __exit ext4_exit_fs(void)
 	ext4_exit_sysfs();
 	ext4_exit_system_zone();
 	ext4_exit_pageio();
-	ext4_exit_verity_caches();
 	ext4_exit_es();
 	ext4_exit_pending();
 }
-- 
2.53.0

