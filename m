Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023915;
	b=3wGYWD7E5MZJ36XaM9//dBxaUGw5Ao90ipskNxurszeVn/MEtXPyvt1UtdD3vXUP8Z3a
	 /XZkwvMobDBd4H81kZzp67X77Pwd4QFWEsn+1gCSvxt6rwxxFeFH4xVtM9eSdKzMKe4zz
	 VYPa6rghAyjMdP69S9g5hwA6cKfwrHCzkpOgxik5SX/wT623yQzMm/ye19Td98Zd5fVKf
	 TLQ52zCTMt3PzRGKZtEJRQ0YXC4D4Nj3+z/mXSKo9ZkwUaJjw+kyq/MPu+u70P1bGOwyu
	 /7p8t7AxsMi7bKmlyrONIWZgnDfHPMSHSHohSvWm50I+b+UuvnZmMWkOnGcAxoJHytw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n1cbDpJjiLWecY/aCtCZx2dVKwVuT5mYck5z3Y50Qz0=;
	b=dRcSIH/8n5GA2agqxSj5G2m7s0e7S03UXX+7UkKzM9kT5Rr6tnPhmDQ7y6hVXlhqdrPx
	 OtQQoyXS/B5K6sT5i+Y5xBjaII7tngw0MNb/slNVzNHzgrmK7ii2QyHLpOkgFGzmBsBiY
	 0HmJxxqdrdU+zMwcvzXacFy3CjmIzeY6E80XWpahOsp7lK2zlA763rVZoQGzAwub0aSVS
	 T8jsm8iMm7S6zBncpL07hlZQVP9q8Z0UDYM8m46wSSQglNESl7ozL+Bklz64oty2nEDfq
	 xr/6643O3iiuLcYOUrucPw9KL/Gn07khySzeiwrHO1YZ1zZ/SXlXXD0DcgynuVz/uNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hP+aDAm6;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E10606A31C
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 07:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E10606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hP+aDAm6
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f01f296937so74605335ad.3
        for <linux-ext4@vger.kernel.org>; Sun, 29 Nov 2026 23:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796023914; x=1796628714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n1cbDpJjiLWecY/aCtCZx2dVKwVuT5mYck5z3Y50Qz0=;
        b=hP+aDAm6PbnPxlv2+FcMyezNzHIALTFYu5N6OytS+r40ZDm96IK/VhNozscB4reyUE
         sbxXMgqr/DiGYuj0j7NQL13ap1Iw4lWE6W9xpd7EVThZzJQCMjxn333nahKYwPm6TmMM
         e1IgHN5e/FyQRJ9lv/7YY8Z6n/jxS2aQ6BLvof79T2jVQGzk/2q7xt23C4jlGN8cMht8
         2/TpUWgs1p/fZuvEVKEnxGrq0Q70TqfIRp3xoDXnplTC0XfBa7uWbSDDeqtAIq2UIsuC
         QgrpGOZ9wOdjbVxEczOvI83HFpO1WOCPS1njD1k2PY70p0RaRx22M3nXKpqiTd0ckxAK
         FfaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023914; x=1796628714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n1cbDpJjiLWecY/aCtCZx2dVKwVuT5mYck5z3Y50Qz0=;
        b=Ogq2ZDt4IngAu2BS2qRcpTApqh8XhZcg7Gzo4Z6alcFbuO5NtXqrUUW5hFvctvJFgJ
         NY5Huxnzm3aL0VmPAHJ9pCA1mBSBDyFhlAKlgepPsRLsPiHP9ry5dmKBba3OmyLg/H9I
         xJ7nSk4NNHYcP40lGlPC6FCpwTNAc6bYV6Nos7TZvZTq5QpVXxbWJE+UUj7ySi95okR1
         mAh19C+lXtg24WPWBA5f4vCUPVbP9LuHsGIcNflydvTUZoaIQl1kHqN8sEIiVfEMhYVs
         UU+FBphJSs7mMSH68cJVYer+3Z1qcO1C4Pqhckxa/MQG1YJR3PE3pwrFZRid1m4QuIth
         DTlQ==
X-Gm-Message-State: APuU4Z+hcrP2fdB6N5wxfIsTbeTI8RRLr/BETHAVkaakgxSJGd0opXtb
	zBuPKejaCkbXE3hU5L1xYeiD5PsrkD1OQm0Cm7RToTaeJ5w4VBetSO0J2EPsou+l52en7Kl8GdP
	R9knDpRU=
X-Gm-Gg: AZFdTZdFuvcCv4GKIlNCgwk5JpDPSKzHLqKJLrnQAsakI6lCGREk+zZNNUm93oPeAZX
	G0Rk82RDza7nscnPTMEDmWiPo+MLPHLHkWyrFu+mm/JJm/VwyQqoyiinrwqWrEWTm8MCdaQtuQ5
	EQLVOyKKwWCuGX30JqwojtPlalJ57K/B13iJTI7oy/Iy82DfWtPU9T2qRkXLi2IbeTVayp30bQ6
	EqhaeooSLxPo7F3UtedaloyHwVRys+afgga18o35FwmxjGMOJ5uoaGbr092gV1OJ2CdilTljxsc
	VFOxWGx1o2Bo9qWLk/5/acnzccpG+tWPdSjCVw6buQolgwZdoL+nGmJpBahGDsRhlzp1yqDrtHJ
	Qe81zhAG+/3gXsSd4kxz164mbom6+DJ241P8cEhZw+MnNciBrdikJ7jlF6YU56ZCfOMtlMJabCA
	yP0+MnK74Ox1Jy9hWU1i5JUfUDogcoQdun5BKVK9MHjgIbAJXcLNPefCqmycQt9HmIpVrt48/n9
	yMKwC//R7u/gQB/NZP+VH63j1nRltcGyuBhCMCmxY4tgZ9uQd0bagQBRJAiw5mtpBOZAjKXhI7n
	ihl+xAzVRXClv1BuOuMmaHT7lTeTvo4i8Q==
X-Received: by 2002:a17:902:f684:b0:2f0:56b8:e75f with SMTP id d9443c01a7336-2f056b8ea97mr317880555ad.29.1796023913910;
        Sun, 29 Nov 2026 23:31:53 -0800 (PST)
Received: from localhost ([116.132.239.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2ad2sm161040545ad.16.2026.11.29.23.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:31:53 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: yi.zhang@huawei.com,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	riteshh@linux.ibm.com
Subject: [PATCH v4 1/3] ext4: fix a race between partial writeback and truncation
Date: Mon, 30 Nov 2026 15:31:37 +0800
Message-Id: <20261130073139.4183184-2-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261130073139.4183184-1-sunjunchao@bytedance.com>
References: <20261130073139.4183184-1-sunjunchao@bytedance.com>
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

After a retryable mapping error, mpage_submit_partial_folio() submits the
mapped buffers, advances start_pos into the folio and unlocks it.
mpage_release_unused_pages() subsequently looks up the remaining range
and skips the partial folio by comparing its position with start_pos.

Once unlocked, the folio can be truncated and replaced by smaller folios.
A replacement at or beyond start_pos passes the position check even
though writeback does not own its lock. Cleanup can then hit the locked
folio assertion or unlock a folio held by another task.

The race was reproduced reliably using local code instrumentation to
widen the race window, triggering BUG_ON(!folio_test_locked(folio)) in
mpage_release_unused_pages().
The issue could no longer be reproduced after applying this patch.

On this retryable error path, cleanup only needs to unlock unused folios.
The partial folio has already been unlocked. Its buffers still needing
mapping remain dirty, and ext4_bio_write_folio() redirties the folio for a
later writeback attempt. The existing code therefore intends to leave
it alone. Any new folios inserted into the same range were not locked by
this writeback operation and must also be excluded. The following unused
folios still need their locks released.

Record the end of the partially submitted folio before unlocking it,
and start cleanup at that offset.

Fixes: ded2d726a304 ("ext4: fix stale data if it bail out of the extents mapping loop")
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/inode.c |   50 +++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 37 insertions(+), 13 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e3129353d4ed..407a60ac6b85 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -1824,23 +1824,34 @@
 	unsigned int journalled_more_data:1;
 };
 
 static void mpage_release_unused_pages(struct mpage_da_data *mpd,
-				       bool invalidate)
+				       bool invalidate,
+				       loff_t partial_folio_end)
 {
 	unsigned nr, i;
 	pgoff_t index, end;
 	struct folio_batch fbatch;
 	struct inode *inode = mpd->inode;
 	struct address_space *mapping = inode->i_mapping;
+	/*
+	 * Cleanup can race with truncation after mpage_submit_partial_folio()
+	 * unlocks the folio. Skip its entire range to avoid touching replacement
+	 * folios whose locks we do not own.
+	 */
+	loff_t release_start = max(mpd->start_pos, partial_folio_end);
 
 	/* This is necessary when next_pos == 0. */
 	if (mpd->start_pos >= mpd->next_pos)
 		return;
 
+	/* A partially submitted folio may need another writeback pass. */
 	mpd->scanned_until_end = 0;
+	if (release_start >= mpd->next_pos)
+		return;
+
 	if (invalidate) {
 		ext4_lblk_t start, last;
-		start = EXT4_B_TO_LBLK(inode, mpd->start_pos);
+		start = EXT4_B_TO_LBLK(inode, release_start);
 		last = mpd->next_pos >> inode->i_blkbits;
 
 		/*
@@ -1853,7 +1864,7 @@
 	}
 
 	folio_batch_init(&fbatch);
-	index = mpd->start_pos >> PAGE_SHIFT;
+	index = release_start >> PAGE_SHIFT;
 	end = mpd->next_pos >> PAGE_SHIFT;
 	while (index < end) {
 		nr = filemap_get_folios(mapping, &index, end - 1, &fbatch);
@@ -1862,7 +1873,7 @@
 		for (i = 0; i < nr; i++) {
 			struct folio *folio = fbatch.folios[i];
 
-			if (folio_pos(folio) < mpd->start_pos)
+			if (folio_pos(folio) < release_start)
 				continue;
 			if (folio_next_index(folio) > end)
 				continue;
@@ -2523,7 +2534,8 @@
  * This is used to submit mapped buffers in a single folio that is not fully
  * mapped for various reasons, such as insufficient space or journal credits.
  */
-static int mpage_submit_partial_folio(struct mpage_da_data *mpd)
+static int mpage_submit_partial_folio(struct mpage_da_data *mpd,
+				      loff_t *partial_folio_end)
 {
 	struct inode *inode = mpd->inode;
 	struct folio *folio;
@@ -2544,13 +2556,17 @@
 
 	mpage_submit_folio(mpd, folio);
 	/*
-	 * Update start_pos to prevent this folio from being released in
-	 * mpage_release_unused_pages(), it will be reset to the aligned folio
-	 * pos when this folio is written again in the next round. Additionally,
+	 * Update start_pos to the mapped boundary. It will be reset to the aligned
+	 * folio pos when this folio is written again in the next round. Additionally,
 	 * do not update wbc->nr_to_write here, as it will be updated once the
 	 * entire folio has finished processing.
+	 *
+	 * Once unlocked, the folio can be removed from the page cache and
+	 * replaced. Record partial_folio_end before unlocking it so that
+	 * mpage_release_unused_pages() skips its entire range.
 	 */
 	mpd->start_pos = pos;
+	*partial_folio_end = folio_next_pos(folio);
 	folio_unlock(folio);
 	folio_put(folio);
 	return 0;
@@ -2565,6 +2581,9 @@
  * @give_up_on_write - we set this to true iff there is a fatal error and there
  *                     is no hope of writing the data. The caller should discard
  *                     dirty pages to avoid infinite loops.
+ * @partial_folio_end - byte offset just past the submitted partial folio.
+ *                      The caller must initialize it to zero; it remains zero
+ *                      if no partial folio is submitted.
  *
  * The function maps extent starting at mpd->lblk of length mpd->len. If it is
  * delayed, blocks are allocated, if it is unwritten, we may need to convert
@@ -2578,7 +2597,8 @@
  */
 static int mpage_map_and_submit_extent(handle_t *handle,
 				       struct mpage_da_data *mpd,
-				       bool *give_up_on_write)
+				       bool *give_up_on_write,
+				       loff_t *partial_folio_end)
 {
 	struct inode *inode = mpd->inode;
 	struct ext4_map_blocks *map = &mpd->map;
@@ -2612,7 +2632,8 @@
 				 * corresponding data to prevent stale data.
 				 */
 				if (progress) {
-					if (mpage_submit_partial_folio(mpd))
+					if (mpage_submit_partial_folio(mpd,
+								       partial_folio_end))
 						goto invalidate_dirty_pages;
 					goto update_disksize;
 				}
@@ -3017,7 +3038,7 @@
 	}
 	ret = mpage_prepare_extent_to_map(mpd);
 	/* Unlock pages we didn't use */
-	mpage_release_unused_pages(mpd, false);
+	mpage_release_unused_pages(mpd, false, 0);
 	/* Submit prepared bio */
 	ext4_io_submit(&mpd->io_submit);
 	ext4_put_io_end_defer(mpd->io_submit.io_end);
@@ -3026,6 +3047,8 @@
 		goto unplug;
 
 	while (!mpd->scanned_until_end && wbc->nr_to_write > 0) {
+		loff_t partial_folio_end = 0;
+
 		/* For each extent of pages we use new io_end */
 		mpd->io_submit.io_end = ext4_init_io_end(inode, GFP_KERNEL);
 		if (!mpd->io_submit.io_end) {
@@ -3070,7 +3093,7 @@
 		ret = mpage_prepare_extent_to_map(mpd);
 		if (!ret && mpd->map.m_len)
 			ret = mpage_map_and_submit_extent(handle, mpd,
-					&give_up_on_write);
+					&give_up_on_write, &partial_folio_end);
 		/*
 		 * Caution: If the handle is synchronous,
 		 * ext4_journal_stop() can wait for transaction commit
@@ -3087,7 +3110,8 @@
 			mpd->do_map = 0;
 		}
 		/* Unlock pages we didn't use */
-		mpage_release_unused_pages(mpd, give_up_on_write);
+		mpage_release_unused_pages(mpd, give_up_on_write,
+					   partial_folio_end);
 		/* Submit prepared bio */
 		ext4_io_submit(&mpd->io_submit);
 
-- 
2.39.5
