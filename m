Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589451;
	b=YhxzeRfDSlDAfVOoPTKnrYmG2CW6c7oHDsE2pSytaczfUfC1AgnIT0lw1KJ6s6PpDBlt
	 BONHlr4RhZdnjxvaFiH9u6fGlfDqkjBGpfgp1+l4heEGnUn96TUJ7t0GgURnwe2PPhVXc
	 i8aUrrHNuUPL+wujDTkBv8hrvjs3tpSTscKHs8UYmRaXsQSgXdYUXsPKif9H6VhFzbXTW
	 kxGoSR7NI793ZyOkhYGjVD63ZcXX8D+bpMDD9QqQMDGp0jNC1vdk+kb2KgaOmNXTBq6ub
	 IAYFjqLBAmDuon/X2mJPKODnD0gtNCfU+cG6sQBnayp4xjshXaRzuFsh5P2xfZfsBUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+AvpYpmz3uec5qLxhYGvTF7NVMWERytWBR08tPwqVqI=;
	b=jej8Kzn0ymV+T6B33iEPLQhxKq+TMQbMUVGNtq/pIbv3yB2aaQo0ZILq8ua9g/v6hfH5
	 L6mHDMbLfo2osCE6PX0Dder6EhJHO75R6AhyRJqytf4TDM0Udkkaa9N8lML7o2pML+4kG
	 suYDD6cx80Tjt+Qgax5zhEAEz2Qg9eDgdoGejHwIAAulNp4mHoFTsh+X/c3ZvWmdd7/NQ
	 RvFzMYywa6D9DeMSEg0v4KHKYIfE7WpahKJUVzhhoEh7JcBk3MSqWO9uKrr3NMZWaGjoQ
	 Blc23LZkETipGFXu6NLwexMiRKvZMg9+eHxdajwILcnHS234tPar8Epa3yTMQd/8Cxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XNfQM6PB;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31E6606A682
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A31E6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XNfQM6PB
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so770966b3a.2
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797589450; x=1798194250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+AvpYpmz3uec5qLxhYGvTF7NVMWERytWBR08tPwqVqI=;
        b=XNfQM6PBa7I8xkvwcumf8CvOT5I55QsMgvmI+xwYcw5fAs94G76sxozQrssTQuVy/z
         yqMQmYKZG+hXeRFTSu+BCtt3bMHlHJdS/z0R9+0iSFtyfU4xoHrl2oSFN5dCsgQI5+/H
         p3E/EaOB3ZY4qit0RHVMnirAx9eMO4QW+9D6evcCPn9ez4RN1jnD41nq5Z9KePKxTAh2
         Pm/IzqJBXDvw5q37JTpo/yLKgtwCMrUTk5/YemYosB/1WmvLiHUE1rp1QjZDvlPNussM
         QzmWfbI5hJ5OQLICp2xRvfoytcquK2j/9ULHV2rEWb8CxnJFAdShLX9Fn5IrA5dpQ/Wb
         j2MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589450; x=1798194250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+AvpYpmz3uec5qLxhYGvTF7NVMWERytWBR08tPwqVqI=;
        b=n6qhG5SR4h6H5HXh7hAXX7wglAxAzc3JC+rAdqFuSrMuLog5m5AbBRdcWRfDmbXLh/
         5svXCztI3cf+JwqdNEKMsLLEsxt+RallsI9J2qi8+oh7Fa+eIfQ07pUOpkpjLJ8AkAq+
         2IZTaNjg/D4A/lP3S6ig4O/CiUy9xSBREhSEM395N5n0jcObg09RiKzo2qlTpkVUWMHi
         5ix6FRM2THV84wJalIBq53TS46sM3SBhy5woTlkLb9OUw4Z8JCwo7pb6YhHvItZupSQd
         Qzgd8rB16iyRpwDCma3a/F6tSUa3HPK4/hlO/WBW23FMSjcEmPlnSN/1b8ZYJ1fsg++W
         1Wog==
X-Gm-Message-State: AB4q+uGN0isqZ/R9OwEY0pOogPW3X1LxvLWv6ZaVN2Tlgm2zKZUIZX/g
	2OJYo6V4QylMUFmUI/BRaBuDGkLUJrWGEbWiGY8iFT8hFpY+cVMu9DiuKkDYgSR+FLr71fz7Yac
	48ndJYZM=
X-Gm-Gg: AZFdTZeKWTwmKmNWCf4P1l1oOP6KcyVR+FhJsIDJ15aMpNGfyA9wTtESstkxO5lTR6n
	ZOFERz+gyIO0rRLOxTWPSsvg9SBOFQ9OFcZ5XxFSGj93rwq1XqRGPeMQFkAd2E5JXnM6hOMLXvQ
	ccoPxLk1nrsodFaUfyOSn+T9QPBEur9F6dfRO2reAytYQ3bxcda5KEa4/OvZ8zmN7gMV5bePB3X
	xE9DcDT+Pjyg6RddkkXVPgRVQ08LyDMIjYpDeP279JCS+tWUHy7uESqmkguhAC/d7tfoRSLRCGF
	P/uM5Ner0cRqCfp7NyXYiiuFAo/aql8K6nv+aeJgWXOx/lO+g5+Dci1m2nrtnNU5a/h+ZGYi15S
	oW/bUYzpQknu698+/V37FamAFLWGe237AhENrZvzICQDRzwrf+fYHaxTpn0xcEOTXvZduSlgu0m
	0CVz/TbPlpPsICGTAPUqJEF1Vzo1gUtdu8nuFEc6xOv0fEWBm3+SwBMIBGH9dB/24O/GwQ/ClEJ
	EyD59l18XHXPNKPrlOHGDSjuPySMm8hH7OZOcSavn7lkY946LPk9GLStqXmksOSRq8KjHzoWEGt
	vdZu7Q5BX7ndtnG3Sj/vIKR7kVhTNnZeYddxFH5zz18BVE2oHrkxWQ==
X-Received: by 2002:a05:6a00:1490:b0:8e0:b503:ad9b with SMTP id d2e1a72fcca58-8f22c0398c6mr1402377b3a.3.1797589449916;
        Fri, 18 Dec 2026 02:24:09 -0800 (PST)
Received: from localhost ([116.132.239.0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a2b180dsm10565727b3a.43.2026.12.18.02.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:09 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	jack@suse.cz,
	yi.zhang@huawei.com,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 2/3] ext4: clear dirty folios in ext4_writepages() on shutdown
Date: Fri, 18 Dec 2026 18:23:52 +0800
Message-Id: <20261218102353.2641547-3-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218102353.2641547-1-sunjunchao@bytedance.com>
References: <20261218102353.2641547-1-sunjunchao@bytedance.com>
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

When an ext4 filesystem is shut down (EXT4_FLAGS_SHUTDOWN), read entry
points already return -EIO, so pre-existing dirty folios can neither be
written back nor read out for backup. Currently ext4_writepages()
returns -EIO immediately without clearing dirty state, leaving those
folios pinned and unreclaimable until all open file descriptors are
closed and the inodes are evicted, which can trigger memory pressure or
OOM for other workloads.

On forced shutdown, discard dirty folios in ext4_writepages() under
s_writepages_rwsem before returning -EIO, clearing folio/buffer dirty
state and delayed allocation reservations so the folios can be
reclaimed cleanly. Handling this in ext4_writepages() rather than
ext4_do_writepages() keeps the normal writeback path and the jbd2
commit path (ext4_normal_submit_inode_data_buffers()) untouched.

EXT4_FLAGS_EMERGENCY_RO is intentionally left unchanged so users can
still read and back up dirty pagecache without kswapd reclaiming it.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/inode.c | 77 +++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 75 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 0069592f75c4..c1928102a492 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -3227,6 +3227,64 @@ static int ext4_do_writepages(struct mpage_da_data *mpd)
 	return ret;
 }
 
+/*
+ * Discard dirty folios on forced shutdown so they become reclaimable.
+ * Called from ext4_writepages() with s_writepages_rwsem held.
+ */
+static void ext4_shutdown_writepages(struct address_space *mapping,
+				     struct writeback_control *wbc)
+{
+	struct inode *inode = mapping->host;
+	struct folio *folio = NULL;
+	int iter_err = 0;
+
+	while ((folio = writeback_iter(mapping, wbc, folio, &iter_err))) {
+		struct buffer_head *head = folio_buffers(folio);
+		bool has_delalloc = false;
+
+		/* Clear data=journal flag so ext4_release_folio() can free it. */
+		if (folio_test_checked(folio))
+			folio_clear_checked(folio);
+
+		if (head) {
+			struct buffer_head *bh = head;
+
+			do {
+				clear_buffer_dirty(bh);
+				if (buffer_delay(bh)) {
+					clear_buffer_delay(bh);
+					clear_buffer_mapped(bh);
+					has_delalloc = true;
+				}
+				bh = bh->b_this_page;
+			} while (bh != head);
+		}
+
+		if (has_delalloc) {
+			ext4_lblk_t lblk = folio_pos(folio) >> inode->i_blkbits;
+			ext4_lblk_t len = folio_size(folio) >> inode->i_blkbits;
+
+			/*
+			 * Drop non-shrinkable EXT4_ES_DELAYED extents and
+			 * release delayed space reservations while the fd
+			 * remains open.
+			 */
+			down_write(&EXT4_I(inode)->i_data_sem);
+			ext4_es_remove_extent(inode, lblk, len);
+			up_write(&EXT4_I(inode)->i_data_sem);
+		}
+
+		/*
+		 * Record -EIO before ending writeback so concurrent waiters
+		 * see the error; cycle writeback state to clear xarray tags.
+		 */
+		mapping_set_error(mapping, -EIO);
+		__folio_start_writeback(folio, false);
+		folio_end_writeback(folio);
+		folio_unlock(folio);
+	}
+}
+
 static int ext4_writepages(struct address_space *mapping,
 			   struct writeback_control *wbc)
 {
@@ -3239,9 +3297,24 @@ static int ext4_writepages(struct address_space *mapping,
 	int ret;
 	int alloc_ctx;
 
+	/*
+	 * On forced shutdown, reads already return -EIO so dirty folios cannot
+	 * be read out for backup; proceed to discard them so they can be
+	 * reclaimed. Under EMERGENCY_RO, keep them pinned for user recovery.
+	 */
 	ret = ext4_emergency_state(sb);
-	if (unlikely(ret))
-		return ret;
+	if (unlikely(ret)) {
+		if (!ext4_forced_shutdown(sb) ||
+		    !mapping->nrpages ||
+		    !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
+			return ret;
+
+		alloc_ctx = ext4_writepages_down_read(sb);
+		if (!ext4_inode_buffered_iomap(mapping->host))
+			ext4_shutdown_writepages(mapping, wbc);
+		ext4_writepages_up_read(sb, alloc_ctx);
+		return -EIO;
+	}
 
 	alloc_ctx = ext4_writepages_down_read(sb);
 	ret = ext4_do_writepages(&mpd);
-- 
2.39.5

