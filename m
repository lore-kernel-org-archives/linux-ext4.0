Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654208;
	b=1puwTd/GwgFNojX0dKo1irLnQidSJ8qHxfRKUfkMJ/X18tfUA1EU+bLu3n2Hti9yYZ0j
	 2QKq2SolRJQUknBETAMYoX2wPi4drqGBNofpHqGV61MBfAuMbs2BJRCeO1rRg4ayS0g96
	 +alFkk/G/1KXltQE44exVZhbillIybb43LNZud1aAdiJNeuPSxQ1m4mNDmZkw91AZ/i9G
	 U6k01XC2RXSXGsQeePMmj1rZ4Dib7N7oPWITNs2a8vE/R+f9X8Y2tFYG69AzE3i/FiabP
	 TaoJh1UpVTSkER2cqC9rqhe9kpCqo0WBGAdYU9QAO95I5wzYWkjzDmKLN0+2VN0Lb5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TbOZYcRg1tGehuujdK6isB17ZsLV2qdfzm0o9u02xHI=;
	b=uODN1Q4rDEIulZU8iYDTvrAnUDcyDCMmdMi9vPsX78Px4GUGGZrjfkzeGR4kTFlnYgEb
	 Z5t2QUgQRae4WUPaN/t65s/uAiuQ8dCOvM1H4e+6oIr0Mf+9Ug5AJAgKorrzHZ9YEptEz
	 IVlFkIS9u+0t6ixpHncVB6W9UXdujBZNY7RY0N+8sErLqUVXA2FL7A+EPsANh3wgD5Nrr
	 smZGlZz3MwHUuIDVNmsdTiim2QReZ87SG8dNadjRlEGvJfwhrXpZXiMcEqIUfhQ3WAUht
	 X6Ssm7fAgcfa/06mZqpAeHoAN8DN6kC4ZZrJHhWWLU0klQtq34Y9LuKr015/SJrXpqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=D9JkvpCV;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F6E606A32D
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 04:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F6E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=D9JkvpCV
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2efe591a1f6so10323755ad.2
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 20:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797654208; x=1798259008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TbOZYcRg1tGehuujdK6isB17ZsLV2qdfzm0o9u02xHI=;
        b=D9JkvpCVamv0ZD/F5NwHtrgqWNqWjpL7ADdYf4se2AcQ9+JD2GxllGuV9DqBYCFGeA
         6Dun1JAByJwggxjkRJlB1wR4Qnp2OTRjvNUcOLTX8mJ09B+GX0ALXHoSZdEa8mDOGZ9i
         h7wHqSGYPeR4fbBZAA080k7XXWjYBuDIyxz6Q4AooiGdIRwXC4FzuULqmYbS1ySWpD+o
         UiG2dHNze0oxaUUiDRChn0ndfrpsdBGmd7oYzZXp+L49rZbZ7ztFstlKXPooghe3EBmp
         ojze5f+bRLvFXztnNbET/gt9ipAktoN1o409r2azogkPzmZwHRxRUzJH7bfhKxVBUllU
         sm5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654208; x=1798259008;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TbOZYcRg1tGehuujdK6isB17ZsLV2qdfzm0o9u02xHI=;
        b=s/LWA49NsvfdQ74NTA4APUzjoOmw5n9/SHOwM541T4u7+HxyYdw0NwkDRyTDlIdL5O
         g2SQMDnCvopvHCum4kcqlz19KOplcUKTDlpXsiw3FjyxfA7FuL8a1cGhdo6s+FFSDnNg
         /6mBxdN5FwedAd5dVSf2Ix354TJvli3rLo0GE586r0zf/u77Uiw7fvHID4QJOXIAOJXu
         fHaktUQngZ2PPNqoGM/kOARiHMV+phrvZXzTKGdbxHReJRbocMPEa2MBzLvbjLDvOAyp
         OyznlHnmoHbEUSr/S933xpydwCCG3Ycc42k69h4ZJpI3YJsH9C2CANqm2kJfAhE+9yF2
         Xi9Q==
X-Gm-Message-State: AB4q+uGsfFWTD0U6l760qZ8SRfRhAB2rXFwAg3MSM1s/Q3ggxnbo4vz8
	H6AHUZX78/9+grHqX2W5ciHHY+aS3jmzxVGV8FUIuq/Tomm9ulWstSs7uIiIq1gaYWeNM4oUeKz
	XWaQlbQVjmw==
X-Gm-Gg: AZFdTZeL6KejdpzuFZBMw0ah8jdRcVFOPzu24pRMCTbXA0GZA3pc2C07W3pJJc4X7WD
	63pJA9oQFCOVdvFt7fwbDfunVPaI9bledQt3aHacpinUpBY6+0SBAbj1Z6sVohZPrTrfDGKgxEy
	rA/XbA4GO2zCbgunHRC+5CTZzg+k3bhWrUO6zhzUFDHO0F+ENplMhQVR3+OoGyLCg4vme23f8BQ
	JKa9rEa8ldU2LWEwPgKDAbOZ59WvQZxV75oSs+6YFOaS4Q6/wUydrWOoQFf5aB475Aqb5n7WLrX
	tT4jI1NNahtpR0B9Q4bFzVPfjkLeUgWFRB5ykTvsoDx7Lk30BABeThgBVpY5VN1Pwdhr+fuFEn6
	GVtdE1qOT855UBxb7OCkMeXo6810YLyI44CCq0wgi47ntbJO8UH0Ib1uA86IP3EZacDb0UqGGwW
	X3Pt3093Vp8hRJoT7cKLrWSK9t5WOb7sFOL2fwHVEBQ/wzGj7ERF+Hb4Y47hnBa4DZdlvz4sDBf
	cnT2UBJZPs5d5CU08/268Gy7VWmFg4h8sk4CNzZl6qehfiXZR7XXjb1SdgeJ2Seeo8fFB6MgUhc
	Hf3UtLxbMFt4le7g0Eb/pJpCiqC/yCbOqbWmToKc/0Ls4vFukt97+A==
X-Received: by 2002:a17:903:22c6:b0:2e9:5ed2:c3a3 with SMTP id d9443c01a7336-2f58ccbced6mr4809835ad.37.1797654207703;
        Fri, 18 Dec 2026 20:23:27 -0800 (PST)
Received: from localhost ([180.164.34.93])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f58a52a056sm3134235ad.69.2026.12.18.20.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:23:27 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: yi.zhang@huawei.com,
	ritesh.list@gmail.com,
	ojaswin@linux.ibm.com,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	adilger.kernel@dilger.ca,
	tytso@mit.edu,
	Julian Sun <sunjunchao@bytedance.com>
Subject: [PATCH v2 2/3] ext4: clear dirty folios in ext4_writepages() on shutdown
Date: Sat, 19 Dec 2026 12:23:07 +0800
Message-ID: <20261219042308.106000-3-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219042308.106000-1-sunjunchao@bytedance.com>
References: <20261219042308.106000-1-sunjunchao@bytedance.com>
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
Changes in v2:
- Call folio_unlock() before folio_end_writeback() in
  ext4_shutdown_writepages() (Jan Kara).

 fs/ext4/inode.c | 77 +++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 75 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..d4fa1e12a8ca 100644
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
+		folio_unlock(folio);
+		folio_end_writeback(folio);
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
2.47.3

