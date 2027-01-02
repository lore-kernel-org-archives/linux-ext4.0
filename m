Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906521;
	b=kc23olCz262bIo2e9lp09sf4HX3J3fjI8hSh/S3BnTfs6sNCSNEBlOV7BQNHGCurzve+
	 IdL52EWMRWShRrSKPNa9z9Eb1HrgI6F49WBR5k9VwzIkRCZ8TH+and84fNYZY6tlcDMe9
	 WBvidl9ILoujYFDxl+U17NK704tzLYEVMS01SbRcG/Yo2XahIfoXtwVyMZvKcYUuWklcr
	 fP00ODKxyaboulef0isVrejwMzwP4tM6VaQRPmVF9TzfpedeWZ5DEj2M3G0Qn0dQ8GEIO
	 6GXep/zkzhI9NwnisXQ5bUduk2vrbSiiwjiPKB5vXSxdVQans9cVNWA5oGNfA1QY8XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906521;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=OiAtbppMi2vPp2EuajHbUkqEl+pA1FHjwRTMGm2mGrM=;
	b=f6wxboN5pbq7ll2I72OOTFDlh4P90hlmDxTLTGG6+ryVu6C4fvltX2WtG6DRdEBbDhUq
	 k06KbgvCpxwhGqBkmfbVRSjOFHTNttK22TqheGR5pb2nWyCg1mJ+WOtq6V/B1eBcdALUi
	 pOTX11zwaikp8lbRgh0mQSZHRdNfxOP7FuXlYVA9QdFyFkn4j4nGUOgp7qgRVa5BQSMcx
	 aIh+c2KfE0rH9dLdEitBbOS7/yxuLzoXTplou8fo46MSg65P5Egc2FL1aSArxunUTfILn
	 wMC4agyIuUt9uuqtVjGncqRnJJFuPAwWQPlEC1Xs784LH01ijLoxcQAT0rmcBF4I71Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vd1BQqi+;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7406B606A68E;
	Sat,  2 Jan 2027 16:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7406B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vd1BQqi+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=OiAtbppMi2vPp2EuajHbUkqEl+pA1FHjwRTMGm2mGrM=;
	b=Vd1BQqi+x9hEmSM8elBv4G8VbOJFrAML3nGUnWqAv9Pv3M7toZ6R1XkkZuRBk0
	zw1dzXnynJYvpOnWG/HVpJjajPud8qz9EKMDcuRJLDtHgmEtfgg0AgyHtTnUDum/
	vQwqJ6hk2LgymTgkSMAPtma5NXqlZ/iFSuUA1wnqbTUMs=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3_7d_Ijlrrkz+Sg--.17364S2;
	Sun, 03 Jan 2027 00:14:55 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: ebiggers@kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	stable@vger.kernel.org
Subject: [PATCH v5 1/2] fs/buffer.c: verify holes in block_read_full_folio
Date: Sat,  2 Jan 2027 16:14:55 +0000
Message-Id: <20261231052805.3f4e1fc52c6c4c1c@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231052805.d7c04929a7ec42ef@163.com>
References: <20261231052805.d7c04929a7ec42ef@163.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3_7d_Ijlrrkz+Sg--.17364S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCFWUWF18AFWDKry7WrW7Jwb_yoW5ArW7pF
	9aka9Yyws5WFy2gr1IqF1fZw1rtas3Zr4UGFWxGw13X3Z8JFnIgryUta1DXFWvqr9xX3yv
	qFn5Ka4rWF1UXF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jOPEfUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R-Q3ms5In9f3gAA3u

block_read_full_folio() zeroes unmapped buffers and marks them uptodate
without checking the zeroes against an fs-verity Merkle tree. Reads can
therefore return in-file hole data that does not match the authenticated
file contents.

For an fs-verity folio that begins before EOF, obtain the verity info and
verify each in-file hole buffer after zeroing it. Leave holes beyond EOF
unverified and preserve the existing handling for block-mapping errors.

Fixes: 4fa512ce7051 ("fs/buffer.c: support fsverity in block_read_full_folio()")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v5:
- Use the fs/buffer.c subject prefix.
- Keep the ext4 comment at its original location and update the completion
comment to include verification errors.

Tested: xfstests generic/574 passed on ext4 in x86_64 QEMU with the fs-verity
hole-verification patches applied.

 fs/buffer.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/fs/buffer.c b/fs/buffer.c
index 185b076f7fd76..b74c737a2d2cb 100644
--- a/fs/buffer.c
+++ b/fs/buffer.c
@@ -2292,14 +2292,19 @@ int block_read_full_folio(struct folio *folio, get_block_t *get_block)
 	struct inode *inode = folio->mapping->host;
 	sector_t iblock, lblock;
 	struct buffer_head *bh, *head, *prev = NULL;
+	struct fsverity_info *vi = NULL;
 	size_t blocksize;
 	int fully_mapped = 1;
 	bool page_error = false;
-	loff_t limit = i_size_read(inode);
+	loff_t i_size = i_size_read(inode);
+	loff_t limit = i_size;
 
 	/* This is needed for ext4. */
-	if (IS_ENABLED(CONFIG_FS_VERITY) && IS_VERITY(inode))
+	if (IS_ENABLED(CONFIG_FS_VERITY) && IS_VERITY(inode)) {
+		if (folio_pos(folio) < i_size)
+			vi = fsverity_get_info(inode);
 		limit = inode->i_sb->s_maxbytes;
+	}
 
 	head = folio_create_buffers(folio, inode, 0);
 	blocksize = head->b_size;
@@ -2325,7 +2330,12 @@ int block_read_full_folio(struct folio *folio, get_block_t *get_block)
 			if (!buffer_mapped(bh)) {
 				folio_zero_range(folio, bh_offset(bh),
 						blocksize);
-				if (!err)
+				if (!err && vi &&
+				    bh_offset(bh) < i_size - folio_pos(folio) &&
+				    !fsverity_verify_blocks(vi, folio, blocksize,
+							    bh_offset(bh)))
+					page_error = true;
+				else if (!err)
 					set_buffer_uptodate(bh);
 				continue;
 			}
@@ -2377,10 +2387,9 @@ int block_read_full_folio(struct folio *folio, get_block_t *get_block)
 		folio_set_mappedtodisk(folio);
 
 	/*
-	 * All buffers are uptodate or get_block() returned an error
-	 * when trying to map them - we must finish the read because
-	 * end_buffer_async_read() will never be called on any buffer
-	 * in this folio.
+	 * All buffers are uptodate, or an error occurred while mapping a buffer
+	 * or verifying a hole.  We must finish the read because
+	 * end_buffer_async_read() will never be called on any buffer in this folio.
 	 */
 	if (prev)
 		bh_submit(prev, REQ_OP_READ, bh_end_async_read);

