Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938151;
	b=AzJSK2HaPKGsd2inwReaEJCErOHKjqFLbrLSTF0IHbsTIMWZ/Tg8a7lA5EWa8RryKtNL
	 1hsobblbH/WytCJTYERp8YNaPepcqLJi62mdTdCQoi9aU7N/I6OBB5zE089sstxNwh7mg
	 1q6WCaVi4DJCvTZaBt1lBmAvWBX6I5QnxpuupmA3Q7+bg5r20zYsT80QceXZe/Xm1LXUN
	 ULwvdz1SqO9O/TA89v2d2jSpqUjt74ka4Q5hk2hsUsUqscLZa8oUQZlFQggED/5XPuIQE
	 o7rIiuZWcAtOgNvHjCDf9C122Oej0VAuZnPWFaeqcnplHXEtxFbSqweL3yEqPS1MW0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938151;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=paVUUQwE3SlOapypCMRVAXqSBY0gTahnGjumQWyliZU=;
	b=TTprRieSDYgR9gEHzyXoBMKMWYjKMYTUBosVrpA9N/txiRWG5gbc/4vDuBRatcUIT51M
	 /wB2vWsNhLL4QbbncX5dCeKAZ0o2YXhkXK/z+sFiEtUPW4L1QV24fNbjUCcLlTX5k9W+Y
	 rb72oS7cOMeyTIX+PqWdyAdToKSKCx/c2VSLPSDwVxScuqmbIZnRqnxOdgZoi8U30Hian
	 Z29yqtTPBUfZDyGyZf8R1Cuhfqy+DU3WNuYLLKGBilb7ds1p0cyFXJZUrYrOXN2BwXj8O
	 hmQvsZfSEb1an8kEBRZzj0XRSqRInWCUNtirDKmraWdMdvXSTlHI4DDrtY/lGUwDHyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TI9Q79Zx;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14895606A333;
	Tue, 22 Dec 2026 11:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14895606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TI9Q79Zx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=pa
	VUUQwE3SlOapypCMRVAXqSBY0gTahnGjumQWyliZU=; b=TI9Q79Zx5TMe/lxqd2
	dgKFwMp//UmtT1jU8QEOY967HnJRwZglmcs8udlZ4OI6pgWVW/wwIXPTtsPakYH1
	rjSbbpo4xed56HeALGspioi/DYxXq8szQceYjCFP3geHVFM+oges/wf4VzdfCleE
	nyZy6wIBRuCEBrxh381AlwraY=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnr4S2WyprXtQWQw--.36138S3;
	Tue, 22 Dec 2026 19:15:03 +0800 (CST)
From: shaos <shawnq1@163.com>
To: linux-fsdevel@vger.kernel.org
Cc: Shawn Shao <shawnq1@163.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Eric Biggers <ebiggers@kernel.org>,
	fsverity@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	Theodore Ts'o <tytso@mit.edu>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] fs: verify holes in block_read_full_folio
Date: Tue, 22 Dec 2026 11:15:01 +0000
Message-Id: <20261222111501.216609-2-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222111501.216609-1-shawnq1@163.com>
References: <20261222111501.216609-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wDnr4S2WyprXtQWQw--.36138S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF43ArWfWF47XFy8WFWrAFb_yoWrZrWxpF
	ZxKFZ8tr4kWw4Sgr1ftw13AF1rtas5WrWUCayfAw13XFy5Jrsag34Utr1DXF4ktrnxGryv
	qF1UWFyfGF1UArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pug4ptUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hdpd2sqW7dKZgAA36

From: Shawn Shao <shawnq1@163.com>

block_read_full_folio() zero-fills unmapped buffers and marks them
uptodate without fs-verity verification. A later read of a hole can
therefore return data that does not match the file's Merkle tree.

This affects ext4 folios containing multiple filesystem blocks. That
occurs when the filesystem block size is smaller than PAGE_SIZE (supported
since v6.3), or when large folios are enabled (new in v6.19).

Verify each contiguous run of hole buffers before completing the folio.
Keep the hole buffers locked and marked for asynchronous completion while
verification runs, so mapped-buffer I/O cannot unlock the folio first.

Fixes: 4fa512ce7051 ("fs/buffer.c: support fsverity in block_read_full_folio()")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Keep the folio locked across synchronous hole verification and finish
  the last hole buffer only after all hole runs have been checked.

Tested: Five-image x86_64 QEMU run with 1 KiB ext4 blocks. A tampered
interior-hole read returned EIO; clean and valid sparse controls succeeded.

 fs/buffer.c |   74 +++++++++++++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 64 insertions(+), 10 deletions(-)

diff --git a/fs/buffer.c b/fs/buffer.c
index 185b076f7fd76..da61d12356bde 100644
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
+	bool verify_holes = false;
 	loff_t limit = i_size_read(inode);
 
-	/* This is needed for ext4. */
-	if (IS_ENABLED(CONFIG_FS_VERITY) && IS_VERITY(inode))
+	if (IS_ENABLED(CONFIG_FS_VERITY) && IS_VERITY(inode)) {
+		if (folio_pos(folio) < limit)
+			vi = fsverity_get_info(inode);
+		/* This is needed for ext4. */
 		limit = inode->i_sb->s_maxbytes;
+	}
 
 	head = folio_create_buffers(folio, inode, 0);
 	blocksize = head->b_size;
@@ -2325,8 +2330,14 @@ int block_read_full_folio(struct folio *folio, get_block_t *get_block)
 			if (!buffer_mapped(bh)) {
 				folio_zero_range(folio, bh_offset(bh),
 						blocksize);
-				if (!err)
+				if (!err && vi) {
+					/* Keep the folio locked until this hole is verified. */
+					lock_buffer(bh);
+					set_buffer_async_read(bh);
+					verify_holes = true;
+				} else if (!err) {
 					set_buffer_uptodate(bh);
+				}
 				continue;
 			}
 			/*
@@ -2376,16 +2387,59 @@ int block_read_full_folio(struct folio *folio, get_block_t *get_block)
 	if (fully_mapped)
 		folio_set_mappedtodisk(folio);
 
-	/*
-	 * All buffers are uptodate or get_block() returned an error
-	 * when trying to map them - we must finish the read because
-	 * end_buffer_async_read() will never be called on any buffer
-	 * in this folio.
-	 */
+	/* Submit the last buffer; async completions finish the folio. */
 	if (prev)
 		bh_submit(prev, REQ_OP_READ, bh_end_async_read);
-	else
+	if (verify_holes) {
+		struct buffer_head *last_hole = NULL;
+		unsigned int nr_buffers = folio_size(folio) / blocksize;
+		unsigned int i;
+
+		/*
+		 * Hole buffers are marked async above so that mapped buffer I/O
+		 * cannot complete and unlock the folio before hole verification.
+		 */
+		for (i = 0, bh = head; i < nr_buffers;) {
+			struct buffer_head *first;
+			unsigned int nr_holes = 0, j;
+			size_t len = 0;
+			bool valid;
+
+			if (!buffer_async_read(bh) || buffer_mapped(bh)) {
+				bh = bh->b_this_page;
+				i++;
+				continue;
+			}
+
+			first = bh;
+			do {
+				len += bh->b_size;
+				nr_holes++;
+				i++;
+				bh = bh->b_this_page;
+			} while (i < nr_buffers && buffer_async_read(bh) &&
+				 !buffer_mapped(bh));
+
+			valid = fsverity_verify_blocks(vi, folio, len,
+						       bh_offset(first));
+			for (j = 0; j < nr_holes; j++) {
+				last_hole = first;
+				if (valid)
+					set_buffer_uptodate(first);
+				first = first->b_this_page;
+			}
+		}
+
+		/* Complete holes only after every run has been verified. */
+		for (i = 0, bh = head; i < nr_buffers; i++, bh = bh->b_this_page) {
+			if (bh != last_hole && buffer_async_read(bh) &&
+			    !buffer_mapped(bh))
+				end_buffer_async_read(bh, buffer_uptodate(bh));
+		}
+		end_buffer_async_read(last_hole, buffer_uptodate(last_hole));
+	} else if (!prev) {
 		folio_end_read(folio, !page_error);
+	}
 
 	return 0;
 }

