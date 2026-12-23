Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048764;
	b=VnJDcVe/iSXM4gVTPLle3CY2PmKk1TYZi/xzao7/ddmGy+210u/XsFJJo/OuutCJS3S9
	 22eGrRvA4Y6cWt6f4t63ouphwFU6dXL2O6h0U0OMCf4BQj690My0vEqVGIqdFOTbL2HqU
	 0Zre8+Q2xWTrQsbIgwbJACO0qT4QTzCw5IiQ8JhdKQb831hP8VHTkMWy0h3RLNj1iG+Mh
	 vYaFyOVLMwBKvMtM2R4RXJBuSBS18n/EpXVRiXR/0kT9PMn5I5ac2L32Dks8eSnh4JCO/
	 14Z/dL9SMfR17t7MFCY0RkL9fBNgjJ22bq8WOrKYjSzJwQc34puDWIcp0/ycGyyN1fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5hrGmANOCZzKGQccthGiKpO2jcxtg2zRYbgh3kxEZfA=;
	b=BinI49I8j3ACCC99XpkRR13IcOjU0RdksDzeB6QqhFVlncyyi1Hzl1zf+obC/H+7sY/m
	 /h2pM4Vx3FdrZBeTqBKpf4P6r80WBEuK6ETVbXEp7wt7OWZ2AmJm+e5GTAMPutOForK/o
	 oeWSQnP5bx6iqwVXvx6HyL0ngS5X65rudWOuruP/obw/1L32xOfJIQdmkFQYlUN4mx5+j
	 bn+fgKssaKeF1KqWqRe0ULunc119a40tQp96SwaVC8KCwWV2UgYIoEwB0Gt6LBAx/YPx0
	 1mfR9Gk/lOzJ5gy06l20e+tGX5DbgVZng3eDmzcpdZou2Q8nvbuSgYAz+M4Vn7SYakw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="c/Cb4QEr";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D4F606A338
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 17:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D4F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c/Cb4QEr
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2852018c88.1
        for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 09:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048762; x=1798653562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5hrGmANOCZzKGQccthGiKpO2jcxtg2zRYbgh3kxEZfA=;
        b=c/Cb4QErGn2KNjAwt53UwArkpBFVZCx1Zw92MacwEQ5GFovxk8LjJd9M/CllhpKKTj
         A75t/WJHDS/UmIc7/iS6741vOC/asp4+ZahnQ/oTE+L8B6JpYEFlq+omogsM6jF89z9T
         Ng6EmvWmYrVMHec1X5Vjh5JU80wqZ8EHxo2fNhI9fqO0MI5snuukdiSgspWAzYBdgJO2
         KsB09oUF4/TK0PzNkICJO1wHKR/iYqh5Z5EbQBMrChH7N7Zr4MLWCL1+vLo4Gj09ido7
         kksTNlXyt9uDbkjxx5PEP+CqIy9DAvBijc5xmdmkg1c4gYrqp6VgtEDFk0XRxD/07Oj/
         8L6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048762; x=1798653562;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5hrGmANOCZzKGQccthGiKpO2jcxtg2zRYbgh3kxEZfA=;
        b=WgEQ1xhXlXoqF89oU3XogO1G4lx1cXRKk/ZJQTPkBqKYhO/1du2dWCs96+3FbuocHS
         cNBIqTkQ1VapEiAEc9PaBhz8ms4TJxFbSaBLMqSubw4epfTUuC+g39AK355Gcd6GoRaI
         4fSG7W1AEqeeJmbqkXWR093triwEkSSnsAlgd1jBahs3ZrU2sMKDOd6o7Ks7YHPQ8aGz
         strqTtUVjZnDOD9mYD5z5sqZMh42NkxLDs4A7ECQ+C0jBQcVmjzSbELo1xsEVk3xItLY
         vbMcRqeKvgE2vdT2IGHZymFSA2dIdOexQaHSocfEHz1p/8x7S0QHCWjWxmGqEZtxwbFJ
         mweg==
X-Forwarded-Encrypted: i=1; AL+hErFMpy6SOyE9ficPHYATQObtPtiq2jUSCXdTyaPKqXHLIl+nQy2U2/u3WUjwkxCR0OEO1MIPjBXESxQV@vger.kernel.org
X-Gm-Message-State: AB4q+uEyEXURHB0XNgPLYa9d3e2fHoi//SQf3gAa4mI8bp0aN/YT9ThJ
	Jzjm1WuzHN+AwrfjhGAEaubkIzq0UQk/92wSelHi/KqORxVNxCd7w8u5
X-Gm-Gg: AZFdTZd74tfVEuWCAnN4ZQvspBjpEida6C3Sd8JqUsy4MVCD5Y+xVbCdE2p5W/8dKSY
	bYRMc3YMzCkVDVRsmtVhTR+aniQpSS19F0fZNN1RTzK2G/Rsus8rWcBuAOE0853z8JHepRKrDzJ
	3q54ijfIE8Vjg7QEwpjRcTJQ6YYWVGRcviELt8ICFms3GlQGiLBaf/9SKUx2/X0F17rVJvTsizZ
	PeGSIUjLokjvdeHjgH5yJ42XtAWOs8pftgHCqueakHNpUvlAE+6XvhxCLXR/hrYGifUc0VF4CNV
	K9hqkDICIFRRpxJSv7VyA72AEUcI87GrOpgU21iKZqmsstMbwIFskct+a+G7h2zUCS395FU/jDV
	/26JTMl4DjnT2TNbx1CMD956J90vLOYOE9ze/tWFzIy7FzPy1V9gzu0M6uap080iRMsVrmNiU3z
	xj4JFAyjfcunYF48GU7+um6fQ1W3TOFHqU0yez24Ttaba3egBVZwIK1qdPzuHxBH9IiD019Gczo
	drIJlTYlENLMoL9Np/K5dxV69jT1lper2XxkUZc+1WPTECpiO/tdsnWqCOmDrixjcY8Yzd9mTug
	N3lWYAy/7x8oNASCM63RxTRinsCB6PsXXYPN2vffR/AI4DPiJ7F9c9SF2HLHIWzmLKnurSp3kP+
	dl6XjeyrhnN0mqfA=
X-Received: by 2002:a05:701a:cc05:10b0:1bc:def4:fde0 with SMTP id a92af1059eb24-1c9b98bd919mr5665751c88.24.1798048762208;
        Wed, 23 Dec 2026 09:59:22 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm43159179c88.1.2026.12.23.09.59.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:21 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ext4: keep disksize grow pending until zeroed EOF write succeeds
Date: Thu, 24 Dec 2026 01:59:19 +0800
Message-ID: <20261223175919.94167-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

ext4_iomap_end_bio() clears EXT4_STATE_DISKSIZE_GROW_PENDING before
checking the bio status, and ext4_iomap_discard_folio() clears it when
the zeroed folio is discarded.  If the write of the zeroed EOF block
fails, i_disksize can subsequently be extended and crash recovery
exposes the stale contents of the block.

Only clear the pending state when the write succeeds, and record a
persistent failure state when it fails or the folio is discarded.
Wake up waiters immediately so deferred ioends and the single-thread
rsv_conversion_wq cannot deadlock, while keeping all i_disksize growth
checks blocked until a later pending zeroed EOF write succeeds or the
pending range is truncated or evicted.

Fixes: 53fe71a6bcad ("ext4: submit and wait for pending disksize-grow I/O on writeback")
Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or error")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ext4/ext4.h    | 12 +++++++++---
 fs/ext4/inode.c   | 39 ++++++++++++++++++++++++++++++---------
 fs/ext4/page-io.c | 19 ++++++++++++++-----
 3 files changed, 53 insertions(+), 17 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181..5b6ff67 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2072,6 +2072,8 @@ enum {
 	EXT4_STATE_DISKSIZE_GROW_PENDING,
 					/* Has zeroed EOF block straddles
 					 * i_disksize awaiting writeback */
+	EXT4_STATE_DISKSIZE_GROW_FAILED,
+					/* Zeroed EOF block writeback failed */
 };
 
 #define EXT4_INODE_BIT_FNS(name, field, offset)				\
@@ -3312,6 +3314,7 @@ extern int ext4_chunk_trans_extent(struct inode *inode, int nrblocks);
 extern int ext4_meta_trans_blocks(struct inode *inode, int lblocks,
 				  int pextents, int alloc_extents);
 void ext4_iomap_clear_disksize_pending(struct inode *inode);
+void ext4_iomap_fail_disksize_pending(struct inode *inode);
 void ext4_iomap_wait_disksize_pending(struct inode *inode);
 unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 						   loff_t *start);
@@ -3846,7 +3849,8 @@ static inline void ext4_update_i_disksize(struct inode *inode, loff_t newsize)
 		     !inode_is_locked(inode));
 	down_write(&EXT4_I(inode)->i_data_sem);
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 	up_write(&EXT4_I(inode)->i_data_sem);
 }
@@ -3856,7 +3860,8 @@ static inline void __ext4_set_i_disksize(struct inode *inode, loff_t newsize)
 	WARN_ON_ONCE(!rwsem_is_locked(&EXT4_I(inode)->i_data_sem));
 
 	if (newsize < EXT4_I(inode)->i_disksize ||
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    (!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	     !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 }
 
@@ -3887,7 +3892,8 @@ static inline int ext4_update_inode_size(struct inode *inode, loff_t newsize)
 		changed = 1;
 	}
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING)) {
+	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 		changed |= 2;
 	}
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b0..998e623 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -128,12 +128,7 @@ void ext4_inode_csum_set(struct inode *inode, struct ext4_inode *raw,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_inode_csum_set);
 
-/*
- * Clear the disksize-grow-pending state and wake up all waiters.
- * Called when the pending zeroed EOF block which straddles i_disksize
- * has completed writeback or its folio is discarded.
- */
-void ext4_iomap_clear_disksize_pending(struct inode *inode)
+static void __ext4_iomap_clear_disksize_pending(struct inode *inode)
 {
 	if (!test_and_clear_wake_up_bit(
 		ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING),
@@ -143,6 +138,28 @@ void ext4_iomap_clear_disksize_pending(struct inode *inode)
 	trace_ext4_iomap_clear_disksize_pending(inode);
 }
 
+/*
+ * Clear the disksize-grow-pending state and wake up all waiters.
+ * Called when the pending zeroed EOF block which straddles i_disksize
+ * has completed writeback successfully or its range is discarded.
+ */
+void ext4_iomap_clear_disksize_pending(struct inode *inode)
+{
+	ext4_clear_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED);
+	__ext4_iomap_clear_disksize_pending(inode);
+}
+
+/*
+ * Record that the pending zeroed EOF block failed to persist and wake
+ * up waiters.  Keep the failed state until the block is zeroed and
+ * written again or the pending range is truncated/evicted.
+ */
+void ext4_iomap_fail_disksize_pending(struct inode *inode)
+{
+	ext4_set_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED);
+	__ext4_iomap_clear_disksize_pending(inode);
+}
+
 /*
  * Wait for the disksize-grow-pending zeroed EOF block which straddles
  * i_disksize to be written back or cleared.
@@ -4453,12 +4470,13 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
 	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
 
 	/*
-	 * Clear the disksize-grow-pending state if the zeroed EOF block
-	 * fails to write back and is discarded.
+	 * The zeroed EOF block failed to write back and was discarded:
+	 * keep disksize growth blocked until it is zeroed and written
+	 * again.
 	 */
 	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
 	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
-		ext4_iomap_clear_disksize_pending(inode);
+		ext4_iomap_fail_disksize_pending(inode);
 }
 
 static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
@@ -5053,6 +5071,9 @@ int ext4_iomap_sync_zeroed_eof(struct inode *inode, loff_t offset, loff_t end)
 	if (!ext4_inode_buffered_iomap(inode))
 		return 0;
 
+	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED))
+		return -EIO;
+
 	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
 	if (!plen || offset > pstart || end < pstart + plen)
 		return 0;
diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 059827b..b9a4e02 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -605,6 +605,10 @@ static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
 	 * i_data_sem.
 	 */
 	down_write(&ei->i_data_sem);
+	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
+		up_write(&ei->i_data_sem);
+		return -EIO;
+	}
 	i_size = i_size_read(inode);
 
 	/*
@@ -747,12 +751,17 @@ void ext4_iomap_end_bio(struct bio *bio)
 	unsigned long flags;
 
 	/*
-	 * This is a disksize-pending I/O: clear the disksize-pending
-	 * state set in ext4_block_zero_eof() and wake up all waiters
-	 * that will update the inode i_disksize.
+	 * This is a disksize-pending I/O.  On success, clear the
+	 * disksize-pending state and wake up all waiters; on failure,
+	 * remember the failure and keep i_disksize growth blocked until
+	 * the zeroed EOF block is written again.
 	 */
-	if (io_mode == EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO)
-		ext4_iomap_clear_disksize_pending(ioend->io_inode);
+	if (io_mode == EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO) {
+		if (ioend->io_bio.bi_status)
+			ext4_iomap_fail_disksize_pending(ioend->io_inode);
+		else
+			ext4_iomap_clear_disksize_pending(ioend->io_inode);
+	}
 
 	spin_lock_irqsave(&ei->i_completed_io_lock, flags);
 	if (list_empty(&ei->i_rsv_conversion_list))
-- 
2.50.1 (Apple Git-155)

