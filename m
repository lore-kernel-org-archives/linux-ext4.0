Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259581;
	b=Kk4yobbY2BJe/esPcqBC93VLVfYjUrzWUN1Eumza2+HjPqd8qJLDw1FNx0hKCH3aZXKi
	 uufFAEMn3jkkACJ3SrpcbndnkZkq/3Z5becUWsrD3EUTfZDTz4iP/hPljBcQV46lrTZsL
	 UtvwMaHHr55sDsrq49yq3cOGGh2dWneLm18tWk3H8Scfud0LKvPGnH5j36Pa50laEneFR
	 aqhTmt13CK+VBzlOvtjad6wn/V9ITpyyxRzmWguWroe0M+f2+g7D2WE0vfRE9auEQNob9
	 JXYR2PTt80qEM4Ib4vuowSVNuJqNE/RG1/T3Ea21BMZeqWRD6lmBgPsHq1+4rfkNYvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259581;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SRS-Rewrite;
	bh=gbME8lDvDSqL/8nd5aVAzyxFGMmRK8RMEpCOhMqYvqg=;
	b=Yd+pMwpwL1S+33BL69567zKfOhkuQZ+JKMyibTci+aXuyWsmx5XQIjYzyMpaFYiccvEW
	 rj4hq+4ab1I+1qFU5nvehbejETMEWLcQRnY+FL7ySGAaZ3E2sB7Y3KaQ//3k/xuXJJj3r
	 XB9aX18Uep8Tx2um0qDzCJMNhQUauCWWynb6ecb0Tpq+ikMF3nVEdPhSeitBBzg2XTm10
	 pa2QAhw50+IUYM4JGwh/PNtVj02HP7CZgjfPhEOIDDLf4k2w/Jz8VcxNmap9ieOFNEBLm
	 zKYvSo9PShcQLXIkIh+mLMVwAgIF5uNk/pXDQWYqSdOBd68kBmYJOtSZGIK/VUTU/DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jxVu1gQx;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274CC606A327;
	Mon, 14 Dec 2026 14:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274CC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jxVu1gQx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=gbME8lDvDSqL/8nd5aVAzyxFGMmRK8RMEpCOhMqYvqg=; b=jxVu1gQx7tR3owE8vzm93ov+f8
	meQHi8dhExm8X3vV0jiLLTsGoV17oVlI9BlgWMaTbcGVkwir1dHoSFVlg4a7Dnlb8YysrxKLr7W70
	RHoQBOsOYDFxYjv0BYab0YK/IOWgYr4s++jtdMIBiVkLv6gtslaf4tuFB3VAsycDGMp1VR2fn3lvT
	T1hLFK2KLaW4f2zRC2Wv90m29SAd5kfN/4GQmYPLsDs8zHGneIsoGO6tCPmNQFHHthQ3A4im7NobR
	30rM92zPhgWkQgmYZPPVUNEiVVLiTK3MMltTfFCKtorv1Nxx/O+bUQlLUpvAp36wd7JbYdGUktjvF
	uz00CKKQ==;
Received: from 2a02-8389-2301-9f00-31e8-efb6-e973-61ca.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:31e8:efb6:e973:61ca] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Jk-00000007sCN-1YPr;
	Mon, 14 Dec 2026 14:46:20 +0000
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
Subject: [PATCH 2/3] fs: use fsverity_bio_complete_in_task for buffer_head fsverity processing
Date: Mon, 14 Dec 2026 15:45:41 +0100
Message-ID: <20261214144609.436320-3-hch@lst.de>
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
the bio for fsverity processing instead of allocating a separate context,
which can fail under memory pressure and skip the verity metadata
verification.

Fixes: 31fb992ce675 ("fs/buffer.c: support fscrypt in block_read_full_page()")
Signed-off-by: Christoph Hellwig <hch@lst.de>
---
 fs/buffer.c | 53 +++++++++++++++++++----------------------------------
 1 file changed, 19 insertions(+), 34 deletions(-)

diff --git a/fs/buffer.c b/fs/buffer.c
index f951559e7d32..91ca3262f500 100644
--- a/fs/buffer.c
+++ b/fs/buffer.c
@@ -335,23 +335,17 @@ static void end_buffer_async_read(struct buffer_head *bh, int uptodate)
 	spin_unlock_irqrestore(&first->b_uptodate_lock, flags);
 }
 
-struct verify_bh_ctx {
-	struct work_struct work;
-	struct buffer_head *bh;
-	struct fsverity_info *vi;
-};
-
-static void verify_bh(struct work_struct *work)
+static void bh_verity_end_io(struct bio *bio)
 {
-	struct verify_bh_ctx *ctx =
-		container_of(work, struct verify_bh_ctx, work);
-	struct buffer_head *bh = ctx->bh;
-	bool valid;
+	struct buffer_head *bh;
+	bool uptodate = bio_endio_bh(bio, &bh);
+	struct folio *folio = bh->b_folio;
+	struct fsverity_info *vi = fsverity_get_info(folio->mapping->host);
 
-	valid = fsverity_verify_blocks(ctx->vi, bh->b_folio, bh->b_size,
-				       bh_offset(bh));
-	end_buffer_async_read(bh, valid);
-	kfree(ctx);
+	if (uptodate && vi &&
+	    !fsverity_verify_blocks(vi, folio, bh->b_size, bh_offset(bh)))
+		uptodate = false;
+	end_buffer_async_read(bh, uptodate);
 }
 
 /*
@@ -360,28 +354,19 @@ static void verify_bh(struct work_struct *work)
  */
 static void bh_end_async_read(struct bio *bio)
 {
-	struct buffer_head *bh;
-	bool uptodate = bio_endio_bh(bio, &bh);
+	struct buffer_head *bh = bio->bi_private;
 	struct inode *inode = bh->b_folio->mapping->host;
-	struct fsverity_info *vi = NULL;
-
-	/* needed by ext4 */
-	if (bh->b_folio->index < DIV_ROUND_UP(inode->i_size, PAGE_SIZE))
-		vi = fsverity_get_info(inode);
+	bool uptodate;
 
-	/* Verify (with fsverity) if needed. */
-	if (vi && uptodate) {
-		struct verify_bh_ctx *ctx = kmalloc_obj(*ctx, GFP_ATOMIC);
-
-		if (ctx) {
-			ctx->bh = bh;
-			ctx->vi = vi;
-			INIT_WORK(&ctx->work, verify_bh);
-			fsverity_enqueue_verify_work(&ctx->work);
-			return;
-		}
-		uptodate = false;
+	/* Verify (with fsverity) if needed - needed by ext4. */
+	if (!bio->bi_status && fsverity_active(inode) &&
+	    bh->b_folio->index < DIV_ROUND_UP(inode->i_size, PAGE_SIZE)) {
+		bio->bi_end_io = bh_verity_end_io;
+		fsverity_bio_complete_in_task(bio);
+		return;
 	}
+
+	uptodate = bio_endio_bh(bio, &bh);
 	end_buffer_async_read(bh, uptodate);
 }
 
-- 
2.53.0

