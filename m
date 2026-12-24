Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109641;
	b=oNDzpNdSXKE+Zu4mCqXodS7dA13AsWXIEsbAYKkOJZfr+BdtEuLTiuj3ohPA1cQt8DI8
	 hR3M0uQNaaddOJMfyP/HBuUvOC6iBWp/NMrrmssTB/exLK8b4pIA4beuSqT2uD6SJh4Ny
	 mo6lqQ9oyilWEd4OmSCfWOjhn75mOVW6c0xFT+UNwENiGIx3pgiXyhLJgChesXxUKi6dX
	 iJ4dwhWSS0iPBVGRSZ5SZrtR0+cKvvHtRTpTufmRK46fbPpqtIwyf0CAdTwC4vDhkolT/
	 /OyiV0HZC2WMXw4keuxN0hkPi5r7CedjMPbSoqsh3ZF42wDgoLk1XxMidakZ7MOiiMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=80atZ2Vv3X95iOXxo3U+rVAtimeUiOMIL5a/go0M/vk=;
	b=eLtnLI919Mt+/ZazuXc5XqJTv3LCLDzHURV1H6Lhkg8HyFG6t6wJpOXxuQyX7yEBxJ0C
	 9v1a8hFUNvpM2Oq/AKsjI0OjEmSQRC4w9vHzEIePRN/xlH5K/7HUaETRsRexQnkXPcBAV
	 MCz2FqbE9KJ/jgQMxIGOEtckJZgkdvIfdr34rtAAuzDvPigpr8/aGll8QUojde0TD1YFf
	 FxlDBzfVQCpp3SMRCDrv2QAAKBuT9LxyYVkFst3DmNi09IaDdBXb/53+Ydi6rBap1gUiH
	 Wh+bpN1/GCogMOlVBC8ObviV7lWQ8hrijx9gsgSQCe4WHk8jffVLaC4QmiNpNGQGDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omFgaNUq;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9C1606A320
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 10:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A9C1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omFgaNUq
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so3255092eec.1
        for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 02:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109639; x=1798714439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=80atZ2Vv3X95iOXxo3U+rVAtimeUiOMIL5a/go0M/vk=;
        b=omFgaNUqjgYlMt2p4WO0RgerkvIc2Zer6VJL3m8z/HbmOZ3vir49QHZ9FEiHxF5vQH
         e6b9cF/7UcOsh3yVxt3z971sw5nMm3fk/EejpMeBMiauE8kve0eqD2iDu9YSmvmxeUub
         hkNoNrbOdGzO+G3h6Dt/8Uq1Jc2pc4CDpO5XRtWGpS8Vqp+2ap/e9PZDOO7IWUAXSkg9
         pUE3nrnw97mdyUUEj7Fe8PxDiY83SJj0Uk01E8fmHJ2u+9kpdQ9BNcIGoj8VqxoZoFzs
         dlmrDdVCUBDycXwWG/10rqOEkDQnYK2w5+1hwwzUiuV1NAo73FtrQFfBzVROSU2CioEP
         xxfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109639; x=1798714439;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80atZ2Vv3X95iOXxo3U+rVAtimeUiOMIL5a/go0M/vk=;
        b=W1wy0c3VYrpiYKmM4gdNViHuI50J5Ny88Vb3m5lorlmh/QcGB3fKsOs1Wi05vzTa9X
         wNfMSy2JlAn8ol50J9t0uLV0ypXZVdOErMVlMQ8JnQCUWMrqyNy5gvrffWACsc37Lzv4
         omNtYlFaOuPCKt22i5q0ONYIqFSo/RcZjbEraXzIrBlJ9jkBnIjyk7o4d/PWzWg82GZd
         OEAcexvFxuCpfM0Gh+iSa6GviVwUhUtdryN20tSZJ8P6mUNgV16+myfPDVh/VIbFw6os
         QghBJRhYFEMYaqvc0vrhBjhKln2AwmdbfHrmdxJotUKeQ7E4Oeeo4lId9mT3zY3eVFDJ
         Svgw==
X-Forwarded-Encrypted: i=1; AL+hErEheh/PAqg66u7J2h3IEfEYmUls8MJmh97N0iv3bGRmu06A6wjgQF7IEHb8faPWujXy5mVSnoIs77sp@vger.kernel.org
X-Gm-Message-State: AB4q+uH+fXXMmg6pz6SZY/VksjpnP5LgTw8caKYYyh52D6CKS9XHWOXY
	TXFo/9/Oag/s0V/V0tw2uJfDZgdeUO7mCEW8MQWii9lpZOzEV8LsV6fP
X-Gm-Gg: AZFdTZd344Kd5pjlB/u/eYPtEyMkM+wixKWzSoRzdgw87S7RRyBC39mVvjouiRjJ1uI
	FjGsM3h4l5q/ZgB7lWo1kExV7E+sfcF3dRCXdaXFKhwGEie8e0V3spdKqcZRkbfyfPJRCoLmXdU
	qfwI4zK1qqBalvRDdSPhT45AU0+CQU14i1At9dJFctGUcbj6grvxvyeR7BNECroDddt+JpDrjT3
	U24KdW+pWX3+V51ehHqfNWZa1U14PaLa0vVFwwuIS5THJbXUQzGlzZq2dBW8C36/gzjMsg3yyLi
	FC47E53D9W70aH/nXp5FQGy9VxmUWm8riW8Vm78xcrTFK3wAJH1jXsSN22EeOUKUbHCacbEEIKM
	5de8Gw2K7xDGSZwf13zRC6UtgsJucSGr0JmcdoE2wX/wiEiZx8jr5TUwW3yN7Sc9G++t3TZrC6q
	4hB6W4yKNTT43OEJI0SGBQe40cm0Vmx0NVYlRMYNH5blwg/gRiaKkC/cq147MQTxCJKWBZ+taNm
	HR0T/Qvd8ZDc03h5Z0q082Ml+OZhfymoWbZC0GHVsgIXXNtWtVYHhjEFG50iRXL1Sr3PpFgAU5U
	o+BRYrDhYle2AFzesBGvgZkCGH3JbUgvI3V3eevsi2WiESTFYNNEAPGvWAE3RrzFyLL45wgjtyj
	qYV7NK2gMf+L+QTY=
X-Received: by 2002:a05:693c:2211:10b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38b2790ab01mr8230756eec.20.1798109638506;
        Thu, 24 Dec 2026 02:53:58 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm50529666eec.18.2026.12.24.02.53.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 02:53:58 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v10] ext4: keep disksize grow blocked on failed zeroed EOF writeback
Date: Thu, 24 Dec 2026 18:53:54 +0800
Message-ID: <20261224105354.33877-1-zhuruofan.zrf@alibaba-inc.com>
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
the zeroed folio is discarded.  If writeback of the zeroed EOF block
fails, i_disksize can subsequently advance and crash recovery exposes
stale on-disk contents in the old EOF block tail.

Add EXT4_STATE_DISKSIZE_GROW_FAILED in the same inode state word as
EXT4_STATE_DISKSIZE_GROW_PENDING to form a three-state atomic state
machine (PENDING and FAILED are mutually exclusive):

  - IDLE (0, 0): normal inode; i_disksize advances normally.
  - PENDING (1, 0): healthy async zeroed EOF writeback pending, armed
    inside ext4_iomap_zero_eof_put_folio() while holding the locked,
    writeback-free, dirty EOF folio so concurrent writeback cannot
    submit and fail an untagged bio in an unlock/relock gap.  On bio
    completion, ext4_iomap_complete_disksize_pending() and
    ext4_iomap_fail_disksize_pending() both require PENDING to be set
    so a stale pre-truncate bio can never clear a newly installed
    FAILED state.
  - FAILED (0, 1): zeroed EOF writeback failed; i_disksize growth and
    unwritten extent conversion beyond i_disksize are blocked, and
    arbitrary writeback of the blocked block does not tag
    EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO or clear FAILED.
    ext4_iomap_writepages() rejects writeback while FAILED is set and
    calls mapping_set_error() so periodic writeback, sync(2),
    syncfs(2), and RO remount cannot clear PG_dirty, leave unwritten
    extents unconverted, or silently lose errors.  Page-cache
    write/zero/mkwrite and direct I/O write paths reject ranges at or
    above the failed block, and read paths reject ranges overlapping
    the failed block, so stale tail bytes cannot be exposed and new
    folios cannot be dirtied above the blocked boundary.

Track in-flight DISKSIZE_GROW_IO ioends via ei->i_disksize_grow_io
(incremented with smp_mb__after_atomic() at submission and decremented
in ext4_iomap_finish_ioend() only after metadata updates or FAILED
re-arm complete) and bracket lockless active-state checks with
smp_rmb() and atomic_read_acquire() so ext4_iomap_sync_zeroed_eof(),
ext4_block_iomap_zero_range(), and callers never miss either the
PENDING->0 (with io=1) or io->0 (after FAILED=1) transition.  Hold
i_data_sem across ext4_mark_iloc_dirty() only on is_disksize_grow and
recovery updates (keeping normal healthy extending completions off
exclusive i_data_sem during inode dirtying).

When recovering in ext4_iomap_recover_zeroed_eof(), check the single
failed block on disk: if it is a hole or unwritten extent, update
i_disksize and clear FAILED directly via ext4_reserve_inode_write() /
ext4_mark_iloc_dirty() under i_data_sem without touching page-cache
dirty state.  Otherwise allocate a private block-sized folio, copy the
failed block from page cache if cached and uptodate (preserving valid
user data written above i_disksize while PENDING was active, and
zeroing any tail beyond i_size) or read and zero [i_disksize,
block_end) into the private folio if evicted, write only that single
block synchronously via submit_bio_wait(), and then advance i_disksize
and clear FAILED.  This never clears PG_dirty on sibling blocks of a
multi-block folio, never allocates unwritten extents while FAILED is
set, and never inserts stale tail bytes into the page cache.

All mutating operations (buffered and direct writes, fallocate, hole
punch, zero/collapse/insert range, truncate, journal-flag switch, boot
loader swap, and setting EXT4_IMMUTABLE_FL or EXT4_DAX_FL)
synchronize/recover while already holding VFS write protection and
exclusive i_rwsem before flushing dirty pages.  ext4_setattr() syncs
active zeroed EOF blocks below a shrink target before
ext4_truncate_down() adds an orphan entry, retries or returns
EOF-zeroing errors directly on extending/same-size truncate without
escalating them to ext4_std_error(), and ext4_truncate_down() marks
FAILED only on shrink errors before EOF zeroing completes.
ext4_sync_file() never acquires SB_FREEZE_WRITE or i_rwsem or dirties
pages; it returns -EIO before and after file_write_and_wait_range()
while FAILED is set.  To preserve failed state across live inode
eviction without penalizing healthy sparse extending direct I/O or
allocating during memory reclaim, pre-reserve the inode's slot in
sbi->s_disksize_failed_inodes under EXT4_STATE_DISKSIZE_ZEROING before
arming PENDING or shrinking to an unaligned size, release unused
reservations immediately on healthy grow ioend completion or
unreserve, store xa_mk_value(1) zero-allocation on live non-bad blocked
eviction (isolating read-mostly sbi->s_disksize_failed_count on its own
cacheline), refuse disabling buffered_iomap on remount while failed or
active EOF zeroing exists, and preserve buffered_iomap + FAILED on
__ext4_iget() reload until recovered.

Healthy EXT4_STATE_DISKSIZE_GROW_PENDING retains its async behavior for
buffered writes, fallocate, truncate, and non-extending direct I/O, and
healthy sparse extending direct I/O incurs no extra EOF zeroing or
page-cache I/O.

Fixes: 53fe71a6bcad ("ext4: submit and wait for pending disksize-grow I/O on writeback")
Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or error")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
Changes since v9:
- Sync/recover blocked EOF blocks in ext4_ioctl_setflags() before
  enabling EXT4_DAX_FL, reject clearing EXT4_MOUNT2_BUFFERED_IOMAP on
  remount while failed, reserved, or active EOF zeroing exists, and
  preserve buffered_iomap + FAILED (clearing S_DAX until recovered)
  across __ext4_iget() reloads until aligned or recovered.
- Replace page-cache recovery writeback (RECOVERING state) in
  ext4_iomap_recover_zeroed_eof() with direct single-block synchronous
  submit_bio_wait() via a private folio (copying cached uptodate block
  data and zeroing any post-i_size tail on the private copy, or
  reading/zeroing evicted blocks) so recovery never clears PG_dirty on
  unconverted sibling blocks of a multi-block folio.
- Guard s_disksize_failed_inodes cleanup in ext4_evict_inode() with
  !is_bad_inode(inode) so a failed __ext4_iget() cannot erase persisted
  failure records.
- Add EXT4_STATE_DISKSIZE_ZEROING serialized under xa_lock so unused
  XA_ZERO_ENTRY reservations are released immediately on healthy
  DISKSIZE_GROW_IO completion in ext4_iomap_finish_ioend() and on
  iomap_zero_range()/truncate errors, and place
  s_disksize_failed_inodes and s_disksize_failed_count on separate
  cachelines (____cacheline_aligned_in_smp) to prevent false sharing.
- Call mapping_set_error(mapping, -EIO) before early FAILED returns in
  ext4_iomap_writepages() so syncfs(2) and RO remount observe failures.
- Drain in-flight i_disksize_grow_io before zeroing in
  ext4_block_iomap_zero_range(), reject FAILED after
  folio_wait_writeback() in ext4_iomap_zero_wait_get_folio(), and
  surface -EIO if FAILED is armed during EOF zeroing.
- Require EXT4_STATE_DISKSIZE_GROW_PENDING to be set in
  ext4_iomap_complete_disksize_pending() (called by ext4_iomap_end_bio)
  so a stale pre-truncate bio cannot clear a newly installed FAILED
  state.
- Release exclusive i_data_sem before ext4_mark_iloc_dirty() on normal
  healthy !is_disksize_grow extending ioend completions in
  ext4_iomap_wb_update_disksize().
 fs/ext4/ext4.h    |   57 ++-
 fs/ext4/extents.c |    7 +
 fs/ext4/file.c    |   35 +-
 fs/ext4/fsync.c   |   18 +
 fs/ext4/inode.c   | 1125 +++++++++++++++++++++++++++++++++++++++------
 fs/ext4/ioctl.c   |   44 +-
 fs/ext4/page-io.c |  203 ++++++--
 fs/ext4/super.c   |   44 +-
 8 files changed, 1330 insertions(+), 203 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181..74e84e4 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -1227,6 +1227,7 @@ struct ext4_inode_info {
 	 */
 	struct list_head i_rsv_conversion_list;
 	struct work_struct i_rsv_conversion_work;
+	atomic_t i_disksize_grow_io;
 
 	/*
 	 * Transactions that contain inode's metadata needed to complete
@@ -1794,6 +1795,10 @@ struct ext4_sb_info {
 	struct llist_head s_ea_inode_to_free;
 	struct delayed_work s_ea_inode_work;
 
+	/* Inode numbers evicted while disksize grow remained blocked */
+	struct xarray s_disksize_failed_inodes ____cacheline_aligned_in_smp;
+	atomic_t s_disksize_failed_count ____cacheline_aligned_in_smp;
+
 	spinlock_t s_es_lock ____cacheline_aligned_in_smp;
 
 	/* Journal triggers for checksum computation */
@@ -2072,6 +2077,9 @@ enum {
 	EXT4_STATE_DISKSIZE_GROW_PENDING,
 					/* Has zeroed EOF block straddles
 					 * i_disksize awaiting writeback */
+	EXT4_STATE_DISKSIZE_GROW_FAILED,
+					/* Zeroed EOF block writeback failed */
+	EXT4_STATE_DISKSIZE_ZEROING,	/* Holding failed-EOF reservation */
 };
 
 #define EXT4_INODE_BIT_FNS(name, field, offset)				\
@@ -3312,11 +3320,16 @@ extern int ext4_chunk_trans_extent(struct inode *inode, int nrblocks);
 extern int ext4_meta_trans_blocks(struct inode *inode, int lblocks,
 				  int pextents, int alloc_extents);
 void ext4_iomap_clear_disksize_pending(struct inode *inode);
+void ext4_iomap_complete_disksize_pending(struct inode *inode);
+void ext4_iomap_fail_disksize_pending(struct inode *inode);
+void ext4_iomap_mark_disksize_failed(struct inode *inode);
+void ext4_disksize_failed_try_release(struct inode *inode);
 void ext4_iomap_wait_disksize_pending(struct inode *inode);
 unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 						   loff_t *start);
 extern int ext4_iomap_sync_zeroed_eof(struct inode *inode,
 				      loff_t offset, loff_t end);
+int ext4_iomap_recover_zeroed_eof(struct inode *inode);
 extern int ext4_block_zero_eof(struct inode *inode, loff_t from, loff_t end);
 
 #define EXT4_PARTIAL_ZERO_START	0x1
@@ -3831,6 +3844,44 @@ do {								\
 #define EXT4_FREECLUSTERS_WATERMARK 0
 #endif
 
+static inline bool ext4_inode_iomap_disksize_tracking(struct inode *inode)
+{
+	return ext4_inode_buffered_iomap(inode) && !IS_DAX(inode);
+}
+
+static inline bool ext4_state_disksize_grow_blocked(struct inode *inode)
+{
+	unsigned long *word = ext4_inode_state_wait_word(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+
+	return READ_ONCE(*word) & ((1UL << pbit) | (1UL << fbit));
+}
+
+static inline bool ext4_state_disksize_failed(struct inode *inode)
+{
+	unsigned long *word = ext4_inode_state_wait_word(inode);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+
+	return READ_ONCE(*word) & (1UL << fbit);
+}
+
+static inline bool ext4_state_disksize_grow_active(struct inode *inode)
+{
+	if (ext4_state_disksize_grow_blocked(inode))
+		return true;
+	/*
+	 * Order the first state check before reading i_disksize_grow_io
+	 * (paired with io++ before PENDING->0), and order reading
+	 * i_disksize_grow_io before the second state check (paired with
+	 * FAILED=1 before io->0).
+	 */
+	smp_rmb();
+	if (atomic_read_acquire(&EXT4_I(inode)->i_disksize_grow_io) > 0)
+		return true;
+	return ext4_state_disksize_grow_blocked(inode);
+}
+
 /*
  * Update i_disksize. Requires i_rwsem to avoid races with truncate.
  *
@@ -3846,7 +3897,7 @@ static inline void ext4_update_i_disksize(struct inode *inode, loff_t newsize)
 		     !inode_is_locked(inode));
 	down_write(&EXT4_I(inode)->i_data_sem);
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_state_disksize_grow_blocked(inode))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 	up_write(&EXT4_I(inode)->i_data_sem);
 }
@@ -3856,7 +3907,7 @@ static inline void __ext4_set_i_disksize(struct inode *inode, loff_t newsize)
 	WARN_ON_ONCE(!rwsem_is_locked(&EXT4_I(inode)->i_data_sem));
 
 	if (newsize < EXT4_I(inode)->i_disksize ||
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_state_disksize_grow_blocked(inode))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 }
 
@@ -3887,7 +3938,7 @@ static inline int ext4_update_inode_size(struct inode *inode, loff_t newsize)
 		changed = 1;
 	}
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING)) {
+	    !ext4_state_disksize_grow_blocked(inode)) {
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 		changed |= 2;
 	}
diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b026..7f029d7 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4671,6 +4671,13 @@ static int ext4_alloc_file_blocks(struct file *file, loff_t offset, loff_t len,
 	credits = ext4_chunk_trans_blocks(inode, len_lblk);
 	depth = ext_depth(inode);
 
+	if (ext4_inode_iomap_disksize_tracking(inode) &&
+	    ext4_state_disksize_failed(inode)) {
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			return ret;
+	}
+
 	/*
 	 * Zero to the end of the block containing i_size.
 	 * Loading the eof block back before it is converted to unwritten
diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index fbe5572..87b2c38 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -311,6 +311,15 @@ static ssize_t ext4_write_checks(struct kiocb *iocb, struct iov_iter *from)
 	if (count <= 0)
 		return count;
 
+	if (ext4_inode_iomap_disksize_tracking(inode) &&
+	    ext4_state_disksize_failed(inode)) {
+		if (iocb->ki_flags & IOCB_NOWAIT)
+			return -EAGAIN;
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			return ret;
+	}
+
 	ret = kiocb_modified(iocb);
 	if (ret)
 		return ret;
@@ -528,6 +537,8 @@ static ssize_t ext4_dio_write_checks(struct kiocb *iocb, struct iov_iter *from,
 	size_t count;
 	ssize_t ret;
 	bool needs_zeroing = false;
+	bool blocked_eof = false;
+	bool sync_eof = false;
 
 restart:
 	ret = ext4_generic_write_checks(iocb, from);
@@ -538,6 +549,10 @@ restart:
 	count = ret;
 
 	*extend = ext4_extending_io(inode, offset, count);
+	blocked_eof = ext4_inode_iomap_disksize_tracking(inode) &&
+		      ext4_state_disksize_failed(inode);
+	sync_eof = *extend && ext4_inode_iomap_disksize_tracking(inode) &&
+		   ext4_state_disksize_grow_active(inode);
 
 	/*
 	 * For unaligned writes, check whether partial block zeroing will be
@@ -552,7 +567,7 @@ restart:
 
 	/* Determine whether we need to upgrade to an exclusive lock. */
 	if (*ilock_shared &&
-	    (!IS_NOSEC(inode) || *extend || needs_zeroing)) {
+	    (!IS_NOSEC(inode) || *extend || needs_zeroing || blocked_eof)) {
 		if (iocb->ki_flags & IOCB_NOWAIT) {
 			ret = -EAGAIN;
 			goto out;
@@ -587,6 +602,24 @@ restart:
 		*dio_flags = IOMAP_DIO_FORCE_WAIT;
 	}
 
+	if (blocked_eof || sync_eof) {
+		if (iocb->ki_flags & IOCB_NOWAIT) {
+			ret = -EAGAIN;
+			goto out;
+		}
+		if (!needs_zeroing)
+			inode_dio_wait(inode);
+		if (sync_eof) {
+			ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+			if (ret)
+				goto out;
+		} else if (blocked_eof) {
+			ret = ext4_iomap_recover_zeroed_eof(inode);
+			if (ret)
+				goto out;
+		}
+	}
+
 	ret = kiocb_modified(iocb);
 	if (ret < 0)
 		goto out;
diff --git a/fs/ext4/fsync.c b/fs/ext4/fsync.c
index 2999c2c..0fcfad3 100644
--- a/fs/ext4/fsync.c
+++ b/fs/ext4/fsync.c
@@ -142,9 +142,27 @@ int ext4_sync_file(struct file *file, loff_t start, loff_t end, int datasync)
 	if (sb_rdonly(inode->i_sb))
 		goto out;
 
+	/*
+	 * Do not flush dirty folios above a blocked i_disksize while the
+	 * zeroed EOF block is in the failed state; doing so would fail their
+	 * ioends with -EIO and leave their unwritten extents unconverted.
+	 * Recovery runs only in mutating paths that already hold VFS write
+	 * protection and i_rwsem.
+	 */
+	if (unlikely(ext4_inode_iomap_disksize_tracking(inode) &&
+		     ext4_state_disksize_failed(inode))) {
+		ret = -EIO;
+		goto out;
+	}
+
 	ret = file_write_and_wait_range(file, start, end);
 	if (ret)
 		goto out;
+	if (unlikely(ext4_inode_iomap_disksize_tracking(inode) &&
+		     ext4_state_disksize_failed(inode))) {
+		ret = -EIO;
+		goto out;
+	}
 
 	if (!EXT4_SB(inode->i_sb)->s_journal) {
 		ret = ext4_fsync_nojournal(file, start, end, datasync,
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b0..096b418 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -128,21 +128,122 @@ void ext4_inode_csum_set(struct inode *inode, struct ext4_inode *raw,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_inode_csum_set);
 
+static inline unsigned long ext4_iomap_disksize_state_mask(void)
+{
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+
+	return (1UL << pbit) | (1UL << fbit);
+}
+
+static bool ext4_iomap_set_disksize_pending(struct inode *inode)
+{
+	unsigned long *word = ext4_inode_state_wait_word(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	unsigned long mask = ext4_iomap_disksize_state_mask();
+	unsigned long old, new;
+
+	do {
+		old = READ_ONCE(*word);
+		if (old & mask)
+			return false;
+		new = old | (1UL << pbit);
+	} while (cmpxchg(word, old, new) != old);
+
+	return true;
+}
+
 /*
- * Clear the disksize-grow-pending state and wake up all waiters.
- * Called when the pending zeroed EOF block which straddles i_disksize
- * has completed writeback or its folio is discarded.
+ * Clear the disksize-grow-pending and disksize-grow-failed states and
+ * wake up waiters.  Called when the pending/failed range is invalidated
+ * under exclusive i_rwsem or during inode eviction.
  */
 void ext4_iomap_clear_disksize_pending(struct inode *inode)
 {
-	if (!test_and_clear_wake_up_bit(
-		ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING),
-		ext4_inode_state_wait_word(inode)))
-		return;
+	unsigned long *word = ext4_inode_state_wait_word(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	unsigned long mask = ext4_iomap_disksize_state_mask();
+	unsigned long old;
+
+	for (;;) {
+		old = READ_ONCE(*word);
+		if (!(old & mask))
+			return;
+		if (cmpxchg(word, old, old & ~mask) == old)
+			break;
+	}
+
+	if (old & (1UL << pbit)) {
+		wake_up_bit(word, pbit);
+		trace_ext4_iomap_clear_disksize_pending(inode);
+	}
+}
+
+/*
+ * Clear EXT4_STATE_DISKSIZE_GROW_PENDING on successful DISKSIZE_GROW_IO bio
+ * completion and wake up waiters.  Requires PENDING to be set so a stale
+ * pre-truncate bio cannot clear a newly installed FAILED state.
+ */
+void ext4_iomap_complete_disksize_pending(struct inode *inode)
+{
+	unsigned long *word = ext4_inode_state_wait_word(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	unsigned long old;
+
+	do {
+		old = READ_ONCE(*word);
+		if (!(old & (1UL << pbit)))
+			return;
+	} while (cmpxchg(word, old, old & ~(1UL << pbit)) != old);
+
+	wake_up_bit(word, pbit);
+	trace_ext4_iomap_clear_disksize_pending(inode);
+}
+
+/*
+ * Atomically transition the pending state to the failed state and wake up
+ * waiters.  If the pending state was already cleared, for example by a
+ * concurrent truncate, do not mark the inode as failed.
+ */
+void ext4_iomap_fail_disksize_pending(struct inode *inode)
+{
+	unsigned long *word = ext4_inode_state_wait_word(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+	unsigned long old, new;
+
+	do {
+		old = READ_ONCE(*word);
+		if (!(old & (1UL << pbit)))
+			return;
+		new = (old & ~(1UL << pbit)) | (1UL << fbit);
+	} while (cmpxchg(word, old, new) != old);
 
+	wake_up_bit(word, pbit);
 	trace_ext4_iomap_clear_disksize_pending(inode);
 }
 
+/*
+ * Mark the inode as disksize-grow-failed if neither PENDING nor FAILED is
+ * currently set (never clobbering a newer PENDING state).  Used when a
+ * DISKSIZE_GROW_IO bio completed successfully (clearing PENDING/FAILED)
+ * but metadata completion in ext4_iomap_finish_ioend() subsequently failed.
+ */
+void ext4_iomap_mark_disksize_failed(struct inode *inode)
+{
+	unsigned long *word = ext4_inode_state_wait_word(inode);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+	unsigned long mask = ext4_iomap_disksize_state_mask();
+	unsigned long old, new;
+
+	do {
+		old = READ_ONCE(*word);
+		if (old & mask)
+			return;
+		new = old | (1UL << fbit);
+	} while (cmpxchg(word, old, new) != old);
+}
+
 /*
  * Wait for the disksize-grow-pending zeroed EOF block which straddles
  * i_disksize to be written back or cleared.
@@ -169,6 +270,8 @@ unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 						   loff_t *start)
 {
 	unsigned int blocksize = i_blocksize(inode);
+	unsigned long state;
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
 	loff_t disksize;
 
 	if (!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
@@ -180,8 +283,9 @@ unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 	 * and the bit must be cleared when i_disksize is shrunk.
 	 */
 	down_read(&EXT4_I(inode)->i_data_sem);
-	disksize = READ_ONCE(EXT4_I(inode)->i_disksize);
-	if (!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) ||
+	state = READ_ONCE(*ext4_inode_state_wait_word(inode));
+	disksize = EXT4_I(inode)->i_disksize;
+	if (!(state & (1UL << pbit)) ||
 	    WARN_ON_ONCE(IS_ALIGNED(disksize, blocksize))) {
 		up_read(&EXT4_I(inode)->i_data_sem);
 		return 0;
@@ -192,6 +296,208 @@ unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 	return blocksize - (disksize & (blocksize - 1));
 }
 
+static unsigned int ext4_iomap_get_disksize_failed_range(struct inode *inode,
+							 loff_t *start)
+{
+	unsigned int blocksize = i_blocksize(inode);
+	unsigned long state;
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+	loff_t disksize;
+
+	if (!ext4_state_disksize_failed(inode))
+		return 0;
+
+	down_read(&EXT4_I(inode)->i_data_sem);
+	state = READ_ONCE(*ext4_inode_state_wait_word(inode));
+	disksize = EXT4_I(inode)->i_disksize;
+	if (!(state & (1UL << fbit)) || IS_ALIGNED(disksize, blocksize)) {
+		up_read(&EXT4_I(inode)->i_data_sem);
+		return 0;
+	}
+	up_read(&EXT4_I(inode)->i_data_sem);
+	*start = disksize;
+	return blocksize - (disksize & (blocksize - 1));
+}
+
+static bool ext4_iomap_failed_range_overlap(struct inode *inode,
+					    loff_t offset, loff_t len)
+{
+	unsigned int blocksize = i_blocksize(inode);
+	loff_t pstart, start, end;
+	unsigned int plen;
+
+	if (!ext4_state_disksize_failed(inode) || len <= 0)
+		return false;
+
+	plen = ext4_iomap_get_disksize_failed_range(inode, &pstart);
+	if (!plen)
+		return false;
+
+	start = round_down(pstart, blocksize);
+	end = pstart + plen;
+	if (offset >= end)
+		return false;
+	if (offset >= start)
+		return true;
+	return len > start - offset;
+}
+
+static bool ext4_iomap_failed_affects_range(struct inode *inode,
+					    loff_t offset, loff_t len)
+{
+	unsigned int blocksize = i_blocksize(inode);
+	loff_t disksize, start;
+	bool failed;
+
+	if (!ext4_inode_iomap_disksize_tracking(inode) || len <= 0 ||
+	    !ext4_state_disksize_failed(inode))
+		return false;
+
+	down_read(&EXT4_I(inode)->i_data_sem);
+	failed = ext4_state_disksize_failed(inode);
+	disksize = EXT4_I(inode)->i_disksize;
+	up_read(&EXT4_I(inode)->i_data_sem);
+
+	if (!failed || WARN_ON_ONCE(IS_ALIGNED(disksize, blocksize)))
+		return false;
+
+	start = round_down(disksize, blocksize);
+	return offset >= start || len > start - offset;
+}
+
+static int ext4_disksize_failed_reserve(struct inode *inode, bool *owned)
+{
+	struct ext4_sb_info *sbi = EXT4_SB(inode->i_sb);
+	int ret;
+
+	*owned = false;
+	if (!ext4_inode_iomap_disksize_tracking(inode))
+		return 0;
+	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_ZEROING))
+		return 0;
+
+	/*
+	 * Set EXT4_STATE_DISKSIZE_ZEROING under xa_lock before reserving so a
+	 * concurrent ext4_iomap_finish_ioend() cannot release the slot before
+	 * PENDING or FAILED is armed.
+	 */
+	xa_lock(&sbi->s_disksize_failed_inodes);
+	ext4_set_inode_state(inode, EXT4_STATE_DISKSIZE_ZEROING);
+	xa_unlock(&sbi->s_disksize_failed_inodes);
+
+	ret = xa_reserve(&sbi->s_disksize_failed_inodes, inode->i_ino,
+			 GFP_NOFS);
+	if (ret) {
+		xa_lock(&sbi->s_disksize_failed_inodes);
+		ext4_clear_inode_state(inode, EXT4_STATE_DISKSIZE_ZEROING);
+		xa_unlock(&sbi->s_disksize_failed_inodes);
+		return ret;
+	}
+	*owned = true;
+	return 0;
+}
+
+static void ext4_disksize_failed_unreserve(struct inode *inode, bool owned)
+{
+	struct ext4_sb_info *sbi = EXT4_SB(inode->i_sb);
+	void *old;
+
+	if (!owned)
+		return;
+
+	xa_lock(&sbi->s_disksize_failed_inodes);
+	ext4_clear_inode_state(inode, EXT4_STATE_DISKSIZE_ZEROING);
+	if (!ext4_state_disksize_grow_active(inode)) {
+		old = __xa_erase(&sbi->s_disksize_failed_inodes, inode->i_ino);
+		if (old)
+			atomic_dec(&sbi->s_disksize_failed_count);
+	}
+	xa_unlock(&sbi->s_disksize_failed_inodes);
+}
+
+void ext4_disksize_failed_try_release(struct inode *inode)
+{
+	struct ext4_sb_info *sbi = EXT4_SB(inode->i_sb);
+	void *old;
+
+	if (likely(xa_empty(&sbi->s_disksize_failed_inodes)))
+		return;
+
+	xa_lock(&sbi->s_disksize_failed_inodes);
+	if (!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_ZEROING) &&
+	    !ext4_state_disksize_grow_active(inode)) {
+		old = __xa_erase(&sbi->s_disksize_failed_inodes, inode->i_ino);
+		if (old)
+			atomic_dec(&sbi->s_disksize_failed_count);
+	}
+	xa_unlock(&sbi->s_disksize_failed_inodes);
+}
+
+static void ext4_disksize_failed_record(struct inode *inode)
+{
+	struct ext4_sb_info *sbi = EXT4_SB(inode->i_sb);
+	void *old;
+
+	/*
+	 * The slot was pre-reserved via ext4_disksize_failed_reserve() before
+	 * arming PENDING or modifying i_disksize on an unaligned shrink (or
+	 * already holds xa_mk_value(1) from an earlier eviction), so storing
+	 * xa_mk_value(1) here requires no memory allocation.
+	 */
+	old = xa_store(&sbi->s_disksize_failed_inodes, inode->i_ino,
+		       xa_mk_value(1), GFP_ATOMIC);
+	if (WARN_ON_ONCE(xa_is_err(old)))
+		return;
+	if (!old)
+		atomic_inc(&sbi->s_disksize_failed_count);
+}
+
+static void ext4_disksize_failed_clear(struct inode *inode)
+{
+	struct ext4_sb_info *sbi = EXT4_SB(inode->i_sb);
+	void *old;
+
+	if (likely(xa_empty(&sbi->s_disksize_failed_inodes)))
+		return;
+	old = xa_erase(&sbi->s_disksize_failed_inodes, inode->i_ino);
+	if (old)
+		atomic_dec(&sbi->s_disksize_failed_count);
+}
+
+static int ext4_iomap_check_dio_blocked(struct inode *inode, loff_t offset,
+					loff_t length, unsigned int flags)
+{
+	unsigned int blocksize = i_blocksize(inode);
+	loff_t disksize, start;
+	bool failed;
+
+	if (!ext4_inode_iomap_disksize_tracking(inode) || length <= 0 ||
+	    !ext4_state_disksize_failed(inode))
+		return 0;
+
+	if (flags & IOMAP_NOWAIT) {
+		if (!down_read_trylock(&EXT4_I(inode)->i_data_sem))
+			return -EAGAIN;
+	} else {
+		down_read(&EXT4_I(inode)->i_data_sem);
+	}
+
+	failed = ext4_state_disksize_failed(inode);
+	disksize = EXT4_I(inode)->i_disksize;
+	up_read(&EXT4_I(inode)->i_data_sem);
+
+	if (!failed || WARN_ON_ONCE(IS_ALIGNED(disksize, blocksize)))
+		return 0;
+
+	start = round_down(disksize, blocksize);
+	if (offset < start && length <= start - offset)
+		return 0;
+	if (!(flags & IOMAP_WRITE) && offset >= start + blocksize)
+		return 0;
+
+	return -EIO;
+}
+
 static inline int ext4_begin_ordered_truncate(struct inode *inode,
 					      loff_t new_size)
 {
@@ -262,6 +568,21 @@ void ext4_evict_inode(struct inode *inode)
 			ext4_warning_inode(inode, "data will be lost");
 
 		truncate_inode_pages_final(&inode->i_data);
+		if (!is_bad_inode(inode)) {
+			if (ext4_inode_iomap_disksize_tracking(inode) &&
+			    ext4_state_disksize_grow_blocked(inode)) {
+				if (!ext4_emergency_state(inode->i_sb)) {
+					ext4_warning_inode(inode,
+							   "evicting inode with failed zeroed EOF writeback");
+					ext4_disksize_failed_record(inode);
+				} else {
+					ext4_disksize_failed_clear(inode);
+				}
+				ext4_iomap_clear_disksize_pending(inode);
+			} else {
+				ext4_disksize_failed_clear(inode);
+			}
+		}
 		goto no_delete;
 	}
 
@@ -274,6 +595,9 @@ void ext4_evict_inode(struct inode *inode)
 	if (ext4_inode_buffered_iomap(inode))
 		ext4_iomap_clear_disksize_pending(inode);
 	truncate_inode_pages_final(&inode->i_data);
+	if (ext4_inode_buffered_iomap(inode))
+		ext4_iomap_clear_disksize_pending(inode);
+	ext4_disksize_failed_clear(inode);
 
 	/*
 	 * For inodes with journalled data, transaction commit could have
@@ -4026,6 +4350,13 @@ int ext4_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
 		return -ERANGE;
 
+	if (flags & IOMAP_DIRECT) {
+		ret = ext4_iomap_check_dio_blocked(inode, offset, length,
+						   flags);
+		if (ret)
+			return ret;
+	}
+
 	/*
 	 * Calculate the first and last logical blocks respectively.
 	 */
@@ -4181,6 +4512,8 @@ static int ext4_iomap_buffered_read_begin(struct inode *inode, loff_t offset,
 
 	if (unlikely(ext4_forced_shutdown(inode->i_sb)))
 		return -EIO;
+	if (ext4_iomap_failed_range_overlap(inode, offset, length))
+		return -EIO;
 
 	/* Inline data support is not yet available. */
 	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
@@ -4207,6 +4540,8 @@ static int ext4_iomap_buffered_do_write_begin(struct inode *inode,
 	ret = ext4_emergency_state(inode->i_sb);
 	if (unlikely(ret))
 		return ret;
+	if (ext4_iomap_failed_affects_range(inode, offset, length))
+		return -EIO;
 
 	/* Inline data and non-extent are not supported. */
 	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
@@ -4294,9 +4629,9 @@ static int ext4_iomap_buffered_da_write_end(struct inode *inode, loff_t offset,
 	return 0;
 }
 
-static int ext4_iomap_zero_begin(struct inode *inode,
-		loff_t offset, loff_t length, unsigned int flags,
-		struct iomap *iomap, struct iomap *srcmap)
+static int ext4_iomap_zero_begin(struct inode *inode, loff_t offset,
+				 loff_t length, unsigned int flags,
+				 struct iomap *iomap, struct iomap *srcmap)
 {
 	struct iomap_iter *iter = container_of(iomap, struct iomap_iter, iomap);
 	struct ext4_map_blocks map;
@@ -4307,6 +4642,8 @@ static int ext4_iomap_zero_begin(struct inode *inode,
 	ret = ext4_emergency_state(inode->i_sb);
 	if (unlikely(ret))
 		return ret;
+	if (ext4_iomap_failed_affects_range(inode, offset, length))
+		return -EIO;
 
 	if (WARN_ON_ONCE(!(flags & IOMAP_ZERO)))
 		return -EINVAL;
@@ -4352,6 +4689,91 @@ again:
 
 static DEFINE_IOMAP_ITER_NEXT(ext4_iomap_zero_next, ext4_iomap_zero_begin);
 
+static struct folio *ext4_iomap_zero_wait_get_folio(struct iomap_iter *iter,
+						    loff_t pos,
+						    unsigned int len)
+{
+	struct folio *folio;
+
+	folio = iomap_get_folio(iter, pos, len);
+	if (IS_ERR(folio))
+		return folio;
+
+	folio_wait_writeback(folio);
+	if (ext4_inode_iomap_disksize_tracking(iter->inode) &&
+	    ext4_state_disksize_failed(iter->inode)) {
+		folio_unlock(folio);
+		folio_put(folio);
+		return ERR_PTR(-EIO);
+	}
+	return folio;
+}
+
+static int ext4_iomap_zero_read_folio_range(const struct iomap_iter *iter,
+					    struct folio *folio, loff_t pos,
+					    size_t len)
+{
+	const struct iomap *srcmap = iomap_iter_srcmap(iter);
+	loff_t zero_start = max(pos, iter->pos);
+	loff_t zero_end = min_t(loff_t, pos + len, iter->pos + iter->len);
+	struct bio_vec bvec;
+	struct bio bio;
+	int error;
+
+	bio_init(&bio, srcmap->bdev, &bvec, 1, REQ_OP_READ);
+	bio.bi_iter.bi_sector = iomap_sector(srcmap, pos);
+	bio_add_folio_nofail(&bio, folio, len, offset_in_folio(folio, pos));
+	error = submit_bio_wait(&bio);
+	bio_uninit(&bio);
+	if (error)
+		return error;
+
+	/*
+	 * Zero the target tail before __iomap_write_begin() marks the range
+	 * uptodate so concurrent lockless filemap_read() callers can never
+	 * observe stale on-disk tail bytes.
+	 */
+	if (zero_start < zero_end)
+		folio_zero_range(folio, offset_in_folio(folio, zero_start),
+				 zero_end - zero_start);
+	return 0;
+}
+
+static void ext4_iomap_zero_eof_put_folio(struct inode *inode, loff_t pos,
+					  unsigned int copied,
+					  struct folio *folio)
+{
+	/*
+	 * Arm EXT4_STATE_DISKSIZE_GROW_PENDING while holding the locked,
+	 * writeback-free, dirty EOF folio so concurrent writeback cannot
+	 * submit and fail an untagged bio in an unlock/relock gap and leave
+	 * the inode IDLE instead of FAILED.
+	 */
+	if (copied > 0 && folio_test_dirty(folio)) {
+		unsigned int blocksize = i_blocksize(inode);
+		loff_t disksize;
+
+		folio_wait_writeback(folio);
+		down_read(&EXT4_I(inode)->i_data_sem);
+		disksize = EXT4_I(inode)->i_disksize;
+		if (pos < round_up(disksize, blocksize) &&
+		    !IS_ALIGNED(disksize, blocksize)) {
+			if (ext4_iomap_set_disksize_pending(inode))
+				trace_ext4_iomap_mark_disksize_pending(inode);
+		}
+		up_read(&EXT4_I(inode)->i_data_sem);
+	}
+	folio_unlock(folio);
+	folio_put(folio);
+}
+
+static const struct iomap_write_ops ext4_iomap_zero_eof_write_ops = {
+	.get_folio = ext4_iomap_zero_wait_get_folio,
+	.put_folio = ext4_iomap_zero_eof_put_folio,
+	.iomap_valid = ext4_iomap_valid,
+	.read_folio_range = ext4_iomap_zero_read_folio_range,
+};
+
 /*
  * Since we always allocate unwritten extents, there is no need for
  * iomap_end to clean up allocated blocks on a short write.
@@ -4453,12 +4875,13 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
 	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
 
 	/*
-	 * Clear the disksize-grow-pending state if the zeroed EOF block
-	 * fails to write back and is discarded.
+	 * The zeroed EOF block failed to write back and was discarded:
+	 * keep disksize growth blocked until the range is recovered or
+	 * truncated.
 	 */
 	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
 	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
-		ext4_iomap_clear_disksize_pending(inode);
+		ext4_iomap_fail_disksize_pending(inode);
 }
 
 static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
@@ -4510,6 +4933,9 @@ static int ext4_iomap_writeback_submit(struct iomap_writepage_ctx *wpc,
 				ioend->io_offset, ioend->io_size);
 		ioend->io_bio.bi_end_io = ext4_iomap_end_bio;
 		ioend->io_private = (void *)EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO;
+		atomic_inc(&ei->i_disksize_grow_io);
+		/* Pair with smp_rmb() in ext4_state_disksize_grow_active(). */
+		smp_mb__after_atomic();
 	}
 
 	/*
@@ -4578,6 +5004,18 @@ static int ext4_iomap_writepages(struct address_space *mapping,
 	if (unlikely(ret))
 		return ret;
 
+	/*
+	 * While EXT4_STATE_DISKSIZE_GROW_FAILED is set, do not flush dirty
+	 * folios so periodic writeback or sync(2) cannot clear PG_dirty and
+	 * leave unwritten extents unconverted above the blocked i_disksize.
+	 * Record the error on the mapping so syncfs(2) and RO remount observe
+	 * the failure.
+	 */
+	if (unlikely(ext4_state_disksize_failed(inode))) {
+		mapping_set_error(mapping, -EIO);
+		return -EIO;
+	}
+
 	/*
 	 * Submit the pending zeroed EOF block range if the entire
 	 * writeback range lies beyond it.
@@ -4594,6 +5032,12 @@ static int ext4_iomap_writepages(struct address_space *mapping,
 		return 0;
 	}
 
+	if (unlikely(ext4_state_disksize_failed(inode))) {
+		ext4_writepages_up_read(sb, alloc_ctx);
+		mapping_set_error(mapping, -EIO);
+		return -EIO;
+	}
+
 	trace_ext4_writepages(inode, wbc);
 	ret = iomap_writepages(&wpc);
 	trace_ext4_writepages_result(inode, wbc, ret, nr - wbc->nr_to_write);
@@ -4883,6 +5327,7 @@ static int ext4_block_iomap_zero_range(struct inode *inode, loff_t from,
 				       loff_t length, bool *did_zero,
 				       bool *zero_written)
 {
+	bool owned_zeroing = false;
 	int ret;
 
 	/*
@@ -4903,9 +5348,39 @@ static int ext4_block_iomap_zero_range(struct inode *inode, loff_t from,
 		WARN_ON_ONCE(!inode_is_locked(inode) &&
 			!rwsem_is_locked(&inode->i_mapping->invalidate_lock));
 
+	if (zero_written && ext4_inode_iomap_disksize_tracking(inode)) {
+		struct ext4_inode_info *ei = EXT4_I(inode);
+
+		/*
+		 * If a prior DISKSIZE_GROW_IO bio already cleared PENDING and
+		 * is finishing metadata in rsv_conversion_wq, drain it before
+		 * zeroing so a metadata failure re-arming FAILED is never
+		 * missed.
+		 */
+		if (!ext4_state_disksize_grow_blocked(inode)) {
+			/* Pair with smp_mb__after_atomic() in submit. */
+			smp_rmb();
+			if (atomic_read_acquire(&ei->i_disksize_grow_io) > 0)
+				wait_var_event(&ei->i_disksize_grow_io,
+					       !atomic_read_acquire(&ei->i_disksize_grow_io));
+		}
+		if (ext4_state_disksize_failed(inode))
+			return -EIO;
+
+		ret = ext4_disksize_failed_reserve(inode, &owned_zeroing);
+		if (ret)
+			return ret;
+	}
+
 	ret = iomap_zero_range(inode, from, length, did_zero,
-			       ext4_iomap_zero_next, &ext4_iomap_write_ops,
+			       ext4_iomap_zero_next,
+			       zero_written ? &ext4_iomap_zero_eof_write_ops :
+					      &ext4_iomap_write_ops,
 			       NULL);
+	if (!ret && zero_written && ext4_inode_iomap_disksize_tracking(inode) &&
+	    ext4_state_disksize_failed(inode))
+		ret = -EIO;
+	ext4_disksize_failed_unreserve(inode, owned_zeroing);
 	if (ret)
 		return ret;
 
@@ -4955,122 +5430,337 @@ static int ext4_block_zero_range(struct inode *inode,
 					zero_written);
 }
 
-/*
- * Inodes using the iomap buffered I/O path do not use data=ordered mode.
- * Therefore, we mark the inode as disksize-grow-pending after zeroing the
- * EOF block. The zeroed block will be submitted before any subsequent
- * data.
- *
- * In the I/O completion path, ext4_iomap_wb_disksize_pending_wait() will
- * wait for I/O completion before advancing i_disksize if the write
- * extends beyond the zeroed boundary.
- *
- * When zeroed I/O is in progress, operations that extend i_disksize are
- * handled as follows:
- *
- *  - Truncate up, append fallocate and zero_range:
- *    Defer the update. The file size will be updated to i_size by the
- *    end_io handler once the ongoing pending I/O completes.
- *
- *  - Insert range and collapse range operations:
- *    Wait synchronously for the relevant I/O to complete before updating
- *    i_disksize.
- */
-static int ext4_iomap_mark_disksize_pending(struct inode *inode, loff_t from)
+static int ext4_iomap_clear_failed_and_update_disksize(struct inode *inode)
 {
-	struct folio *folio;
+	struct ext4_inode_info *ei = EXT4_I(inode);
+	struct ext4_iloc iloc;
+	handle_t *handle;
+	loff_t old_disksize;
+	int ret = 0, err;
 
-	folio = filemap_lock_folio(inode->i_mapping, from >> PAGE_SHIFT);
-	if (IS_ERR(folio))
-		/* Already in writeback and cleared? */
-		return PTR_ERR(folio) == -ENOENT ? 0 : PTR_ERR(folio);
+	handle = ext4_journal_start(inode, EXT4_HT_MISC, 2);
+	if (IS_ERR(handle))
+		return PTR_ERR(handle);
 
 	/*
-	 * Ensure that in-flight writeback, possibly started after
-	 * iomap_zero_range() unlocked the folio, has completed. Without
-	 * this wait folio_test_dirty() below may miss the zeroed data
-	 * (writeback clears PG_dirty), causing us to skip the
-	 * disksize-grow-pending tracking and potentially expose stale
-	 * on-disk data.
+	 * Reserve the inode buffer before touching i_disksize or FAILED so an
+	 * inode-table read or journal write-access failure leaves both state
+	 * and i_disksize unchanged without holding i_data_sem across I/O.
 	 */
-	folio_wait_writeback(folio);
-	WARN_ON_ONCE(folio_test_writeback(folio));
+	ret = ext4_reserve_inode_write(handle, inode, &iloc);
+	if (ret) {
+		ext4_journal_stop(handle);
+		return ret;
+	}
 
 	/*
-	 * If the zeroed range does not overlap the existing on-disk tail
-	 * block, the zeroed data lies beyond the currently on-disk data
-	 * and will be written back before i_disksize is advanced past it,
-	 * so no stale data can be exposed.
-	 *
-	 * Checking i_disksize here (after folio_wait_writeback()) is
-	 * necessary and safe. If a delalloc writeback of this folio was
-	 * in-flight, it could be raced by a concurrent mmap write which
-	 * corrupts the tail block beyond i_size but the i_disksize is not
-	 * advanced. folio_wait_writeback() has waited for its completion
-	 * and the ioend has advanced i_disksize accordingly. If writeback
-	 * had not started, we don't need to mark any pending state because
-	 * any future writeback will carry the pagecache content that now
-	 * includes the zeroed data, so no stale data can appear on disk
-	 * even without the pending tracking.
-	 */
-	if (from >= round_up(READ_ONCE(EXT4_I(inode)->i_disksize),
-			     i_blocksize(inode)))
-		goto out;
+	 * Keep i_data_sem held across ext4_mark_iloc_dirty() so concurrent
+	 * ioends cannot convert unwritten extents beyond old_disksize before
+	 * any rollback on failure.  Clear FAILED only after
+	 * ext4_mark_iloc_dirty() succeeds, and never roll i_disksize back on
+	 * ext4_journal_stop() errors once iloc.bh already holds the new size.
+	 */
+	down_write(&ei->i_data_sem);
+	if (ext4_state_disksize_failed(inode)) {
+		loff_t isize = i_size_read(inode);
 
-	/*
-	 * Mark the inode as disksize-grow-pending. The zeroed block will
-	 * be written out by the generic writepages cycle or any other
-	 * syncing operation.
-	 *
-	 * Multiple overlapping unaligned EOF writes should not happen,
-	 * because we only mark the pending state after zeroing the on-disk
-	 * EOF block, and i_disksize can only be updated after the previous
-	 * zeroed pending block has been written back or the dirty folio
-	 * has been discarded.
-	 */
-	if (likely(folio_test_dirty(folio) &&
-		   !ext4_test_inode_state(inode,
-					  EXT4_STATE_DISKSIZE_GROW_PENDING))) {
-		trace_ext4_iomap_mark_disksize_pending(inode);
-		ext4_set_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING);
+		if (isize > ei->i_disksize) {
+			old_disksize = ei->i_disksize;
+			WRITE_ONCE(ei->i_disksize, isize);
+			ret = ext4_mark_iloc_dirty(handle, inode, &iloc);
+			if (ret)
+				WRITE_ONCE(ei->i_disksize, old_disksize);
+			else
+				ext4_iomap_clear_disksize_pending(inode);
+		} else {
+			ext4_iomap_clear_disksize_pending(inode);
+			brelse(iloc.bh);
+		}
+	} else {
+		brelse(iloc.bh);
 	}
-out:
-	folio_unlock(folio);
-	folio_put(folio);
-	return 0;
+	up_write(&ei->i_data_sem);
+
+	if (ret)
+		EXT4_ERROR_INODE_ERR(inode, -ret,
+				     "Failed to mark inode dirty");
+
+	err = ext4_journal_stop(handle);
+	if (!ret)
+		ret = err;
+	return ret;
+}
+
+static void ext4_copy_folio_block(struct folio *dst, struct folio *src,
+				  size_t src_off, size_t len)
+{
+	size_t copied = 0;
+
+	while (copied < len) {
+		size_t chunk = min_t(size_t, len - copied,
+				     PAGE_SIZE - offset_in_page(src_off + copied));
+		void *s, *d;
+
+		chunk = min_t(size_t, chunk,
+			      PAGE_SIZE - offset_in_page(copied));
+		s = kmap_local_folio(src, src_off + copied);
+		d = kmap_local_folio(dst, copied);
+		memcpy(d, s, chunk);
+		kunmap_local(d);
+		kunmap_local(s);
+		copied += chunk;
+	}
+}
+
+static int ext4_iomap_recover_bio(struct inode *inode, ext4_fsblk_t pblk,
+				  struct folio *folio, unsigned int blocksize,
+				  blk_opf_t opf)
+{
+	struct bio_vec bvec;
+	struct bio bio;
+	int ret;
+
+	bio_init(&bio, inode->i_sb->s_bdev, &bvec, 1, opf);
+	bio.bi_iter.bi_sector = (sector_t)pblk <<
+				(inode->i_blkbits - SECTOR_SHIFT);
+	bio_add_folio_nofail(&bio, folio, blocksize, 0);
+	ret = submit_bio_wait(&bio);
+	bio_uninit(&bio);
+	return ret;
 }
 
 /*
- * Submit and wait for the pending zeroed EOF block range to complete
- * if the given range [@offset, @end) fully covers it.  Must be called
- * outside the context of an active journal handle and hold the i_rwsem.
+ * Recover from a failed zeroed EOF block writeback.  Must be called with
+ * exclusive i_rwsem held, outside an active journal handle, and after
+ * draining in-flight DIO.
+ *
+ * Write only the single failed EOF block directly via a private folio so
+ * recovery never clears PG_dirty on sibling blocks of a multi-block folio,
+ * never allocates unwritten extents while FAILED is set, and never inserts
+ * stale tail bytes into the page cache.
  */
-int ext4_iomap_sync_zeroed_eof(struct inode *inode, loff_t offset, loff_t end)
+int ext4_iomap_recover_zeroed_eof(struct inode *inode)
 {
-	loff_t pstart, plen;
+	struct ext4_inode_info *ei = EXT4_I(inode);
+	struct super_block *sb = inode->i_sb;
+	unsigned int blocksize = i_blocksize(inode);
+	loff_t pstart, block_start, block_end;
+	unsigned int plen;
+	struct ext4_map_blocks map;
+	struct folio *tmp_folio, *folio;
+	bool cached = false;
 	int ret;
 
-	if (!ext4_inode_buffered_iomap(inode))
+	if (!ext4_inode_iomap_disksize_tracking(inode) ||
+	    !ext4_state_disksize_failed(inode))
 		return 0;
+	if (WARN_ON_ONCE(!inode_is_locked(inode)))
+		return -EINVAL;
+	if (WARN_ON_ONCE(ext4_handle_valid(journal_current_handle())))
+		return -EINVAL;
 
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
-	if (!plen || offset > pstart || end < pstart + plen)
+	ret = ext4_emergency_state(sb);
+	if (unlikely(ret))
+		return ret;
+
+	plen = ext4_iomap_get_disksize_failed_range(inode, &pstart);
+	if (!plen)
 		return 0;
 
-	ret = filemap_write_and_wait_range(inode->i_mapping, pstart,
-					   pstart + plen - 1);
-	if (ret)
+	block_start = round_down(pstart, blocksize);
+	block_end = pstart + plen;
+
+	/*
+	 * Wait for any prior writeback and in-flight DISKSIZE_GROW_IO
+	 * completion on the failed block before inspecting on-disk state.
+	 */
+	filemap_fdatawait_range(inode->i_mapping, block_start, block_end - 1);
+	if (atomic_read_acquire(&ei->i_disksize_grow_io))
+		wait_var_event(&ei->i_disksize_grow_io,
+			       !atomic_read_acquire(&ei->i_disksize_grow_io));
+	if (!ext4_state_disksize_failed(inode)) {
+		ext4_disksize_failed_try_release(inode);
+		return 0;
+	}
+
+	map.m_lblk = block_start >> inode->i_blkbits;
+	map.m_len = 1;
+	ret = ext4_map_blocks(NULL, inode, &map, 0);
+	if (ret < 0)
 		return ret;
 
 	/*
-	 * The pending bit should have been cleared by the ioend worker,
-	 * which runs before the folio writeback flag is cleared.  The
-	 * caller holds i_rwsem, so no concurrent ext4_block_zero_eof()
-	 * can re-set it.
+	 * Holes and unwritten extents carry no stale tail bytes on disk, so
+	 * i_disksize can advance immediately while preserving any dirty
+	 * page-cache folios for subsequent writeback.
 	 */
-	WARN_ON_ONCE(ext4_test_inode_state(inode,
-				EXT4_STATE_DISKSIZE_GROW_PENDING));
-	return 0;
+	if (ret == 0 || (map.m_flags & EXT4_MAP_UNWRITTEN)) {
+		ret = ext4_iomap_clear_failed_and_update_disksize(inode);
+		if (!ret)
+			ext4_disksize_failed_try_release(inode);
+		return ret;
+	}
+
+	tmp_folio = folio_alloc(GFP_NOFS, get_order(blocksize));
+	if (!tmp_folio)
+		return -ENOMEM;
+
+	/*
+	 * If the failed block is cached and uptodate, copy its current
+	 * contents so valid user data written above i_disksize while PENDING
+	 * was active is preserved.  Zero any bytes beyond i_size in both the
+	 * cached folio and the private copy (for example after a failed
+	 * unaligned shrink before truncate_pagecache() ran).
+	 */
+	folio = filemap_lock_folio(inode->i_mapping, block_start >> PAGE_SHIFT);
+	if (!IS_ERR(folio)) {
+		folio_wait_writeback(folio);
+		if (folio_test_uptodate(folio) ||
+		    iomap_is_partially_uptodate(folio,
+						offset_in_folio(folio,
+								block_start),
+						blocksize)) {
+			loff_t isize = i_size_read(inode);
+
+			if (isize < block_end) {
+				loff_t zero_from = max(pstart, isize);
+
+				folio_zero_range(folio,
+						 offset_in_folio(folio,
+								 zero_from),
+						 block_end - zero_from);
+			}
+			ext4_copy_folio_block(tmp_folio, folio,
+					      offset_in_folio(folio,
+							      block_start),
+					      blocksize);
+			if (isize < block_end) {
+				loff_t zero_from = max(pstart, isize);
+
+				folio_zero_range(tmp_folio,
+						 zero_from - block_start,
+						 block_end - zero_from);
+			}
+			cached = true;
+		}
+		folio_unlock(folio);
+		folio_put(folio);
+	}
+
+	if (!cached) {
+		ret = ext4_iomap_recover_bio(inode, map.m_pblk, tmp_folio,
+					     blocksize, REQ_OP_READ);
+		if (ret) {
+			folio_put(tmp_folio);
+			return ret;
+		}
+		folio_zero_range(tmp_folio, pstart - block_start, plen);
+	}
+
+	ret = ext4_iomap_recover_bio(inode, map.m_pblk, tmp_folio, blocksize,
+				     REQ_OP_WRITE | REQ_SYNC);
+	folio_put(tmp_folio);
+	if (ret) {
+		if (test_opt(sb, DATA_ERR_ABORT) && !ext4_emergency_state(sb) &&
+		    EXT4_SB(sb)->s_journal)
+			jbd2_journal_abort(EXT4_SB(sb)->s_journal, ret);
+		return ret;
+	}
+
+	ret = ext4_iomap_clear_failed_and_update_disksize(inode);
+	if (!ret)
+		ext4_disksize_failed_try_release(inode);
+	return ret;
+}
+
+/*
+ * Submit and wait for the pending zeroed EOF block range (and its ioend
+ * metadata completion) if the given range [@offset, @end) fully covers it.
+ * Must be called outside the context of an active journal handle and hold
+ * exclusive i_rwsem.
+ */
+int ext4_iomap_sync_zeroed_eof(struct inode *inode, loff_t offset, loff_t end)
+{
+	struct ext4_inode_info *ei = EXT4_I(inode);
+	unsigned int blocksize = i_blocksize(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+	unsigned long state;
+	loff_t pstart, block_start, block_end;
+	unsigned int plen;
+	bool failed, pending;
+	int ret, err;
+
+	if (!ext4_inode_iomap_disksize_tracking(inode) ||
+	    !ext4_state_disksize_grow_active(inode))
+		return 0;
+
+	for (;;) {
+		down_read(&ei->i_data_sem);
+		state = READ_ONCE(*ext4_inode_state_wait_word(inode));
+		pstart = ei->i_disksize;
+		up_read(&ei->i_data_sem);
+
+		failed = state & (1UL << fbit);
+		pending = state & (1UL << pbit);
+		if (!failed && !pending) {
+			/*
+			 * Pair with smp_mb__after_atomic() in
+			 * ext4_iomap_writeback_submit().
+			 */
+			smp_rmb();
+			if (!atomic_read_acquire(&ei->i_disksize_grow_io)) {
+				if (ext4_state_disksize_grow_blocked(inode))
+					continue;
+				ext4_disksize_failed_try_release(inode);
+				return 0;
+			}
+			/*
+			 * ext4_iomap_end_bio() cleared PENDING before
+			 * ext4_iomap_finish_ioend() ran on rsv_conversion_wq.
+			 * Wait for metadata completion and re-check FAILED.
+			 */
+			wait_var_event(&ei->i_disksize_grow_io,
+				       !atomic_read_acquire(&ei->i_disksize_grow_io));
+			continue;
+		}
+		if (WARN_ON_ONCE(IS_ALIGNED(pstart, blocksize)))
+			return 0;
+
+		block_start = round_down(pstart, blocksize);
+		plen = blocksize - (pstart & (blocksize - 1));
+		block_end = pstart + plen;
+		if (offset > pstart || end < block_end)
+			return 0;
+
+		if (failed)
+			return ext4_iomap_recover_zeroed_eof(inode);
+
+		ret = filemap_fdatawrite_range(inode->i_mapping,
+					       block_start, block_end - 1);
+		err = filemap_fdatawait_range(inode->i_mapping,
+					      block_start, block_end - 1);
+		if (!ret)
+			ret = err;
+		if (ret)
+			return ret;
+
+		if (ext4_test_inode_state(inode,
+					  EXT4_STATE_DISKSIZE_GROW_PENDING))
+			return -EIO;
+		/* Pair with smp_mb__after_atomic() in writeback_submit(). */
+		smp_rmb();
+		if (atomic_read_acquire(&ei->i_disksize_grow_io))
+			wait_var_event(&ei->i_disksize_grow_io,
+				       !atomic_read_acquire(&ei->i_disksize_grow_io));
+		state = READ_ONCE(*ext4_inode_state_wait_word(inode));
+		if (state & (1UL << fbit))
+			return ext4_iomap_recover_zeroed_eof(inode);
+		if (state & (1UL << pbit))
+			return -EIO;
+		ext4_disksize_failed_try_release(inode);
+		return 0;
+	}
 }
 
 /*
@@ -5117,19 +5807,16 @@ int ext4_block_zero_eof(struct inode *inode, loff_t from, loff_t end)
 	 * exposing stale on-disk data which may caused by concurrent post-EOF
 	 * mmap write during folio writeback.
 	 */
-	if (did_zero && zero_written && !IS_DAX(inode)) {
-		if (ext4_should_order_data(inode)) {
-			handle_t *handle;
+	if (did_zero && zero_written && !IS_DAX(inode) &&
+	    ext4_should_order_data(inode)) {
+		handle_t *handle;
 
-			handle = ext4_journal_start(inode, EXT4_HT_MISC, 1);
-			if (IS_ERR(handle))
-				return PTR_ERR(handle);
+		handle = ext4_journal_start(inode, EXT4_HT_MISC, 1);
+		if (IS_ERR(handle))
+			return PTR_ERR(handle);
 
-			err = ext4_jbd2_inode_add_write(handle, inode, from,
-							length);
-			ext4_journal_stop(handle);
-		} else if (ext4_inode_buffered_iomap(inode))
-			err = ext4_iomap_mark_disksize_pending(inode, from);
+		err = ext4_jbd2_inode_add_write(handle, inode, from, length);
+		ext4_journal_stop(handle);
 		if (err)
 			return err;
 	}
@@ -5244,6 +5931,12 @@ int ext4_update_disksize_before_punch(struct inode *inode, loff_t offset,
 
 	if (offset + len < size)
 		size = offset + len;
+	if (ext4_inode_iomap_disksize_tracking(inode) &&
+	    ext4_state_disksize_failed(inode)) {
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			return ret;
+	}
 	if (EXT4_I(inode)->i_disksize >= size)
 		return 0;
 
@@ -5524,15 +6217,14 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_inode_attach_jinode);
  * that's fine - as long as they are linked from the inode, the post-crash
  * ext4_truncate() run will find them and release them.
  */
-int ext4_truncate(struct inode *inode)
+static int __ext4_truncate(struct inode *inode, bool *eof_zero_err,
+			   bool *eof_zero_done)
 {
 	struct ext4_inode_info *ei = EXT4_I(inode);
 	unsigned int credits;
 	int err = 0, err2;
 	handle_t *handle;
 
-	KUNIT_STATIC_STUB_REDIRECT(ext4_truncate, inode);
-
 	/*
 	 * There is a possibility that we're either freeing the inode
 	 * or it's a completely new inode. In those cases we might not
@@ -5564,9 +6256,16 @@ int ext4_truncate(struct inode *inode)
 
 		/* Zero to the end of the block containing i_size */
 		err = ext4_block_zero_eof(inode, inode->i_size, LLONG_MAX);
-		if (err)
+		if (err) {
+			if (eof_zero_err &&
+			    ext4_inode_iomap_disksize_tracking(inode) &&
+			    ext4_state_disksize_failed(inode))
+				*eof_zero_err = true;
 			goto out_trace;
+		}
 	}
+	if (eof_zero_done)
+		*eof_zero_done = true;
 
 	if (ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
 		credits = ext4_chunk_trans_extent(inode, 1);
@@ -5631,6 +6330,13 @@ out_trace:
 	trace_ext4_truncate_exit(inode);
 	return err;
 }
+
+int ext4_truncate(struct inode *inode)
+{
+	KUNIT_STATIC_STUB_REDIRECT(ext4_truncate, inode);
+
+	return __ext4_truncate(inode, NULL, NULL);
+}
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_truncate);
 
 static inline u64 ext4_inode_peek_iversion(const struct inode *inode)
@@ -6233,11 +6939,11 @@ error:
  * of I/O path is deferred as well, it will be available after the inode
  * is re-initialized.
  */
-void ext4_enable_buffered_iomap(struct inode *inode)
+static void __ext4_enable_buffered_iomap(struct inode *inode, bool force)
 {
 	struct super_block *sb = inode->i_sb;
 
-	if (!test_opt2(sb, BUFFERED_IOMAP))
+	if (!force && !test_opt2(sb, BUFFERED_IOMAP))
 		return;
 	if (!S_ISREG(inode->i_mode))
 		return;
@@ -6269,6 +6975,11 @@ void ext4_enable_buffered_iomap(struct inode *inode)
 	INIT_WORK(&EXT4_I(inode)->i_rsv_conversion_work, ext4_iomap_end_io);
 }
 
+void ext4_enable_buffered_iomap(struct inode *inode)
+{
+	__ext4_enable_buffered_iomap(inode, false);
+}
+
 static void ext4_disable_buffered_iomap(struct inode *inode)
 {
 	ext4_clear_inode_state(inode, EXT4_STATE_BUFFERED_IOMAP);
@@ -6326,6 +7037,7 @@ struct inode *__ext4_iget(struct super_block *sb, unsigned long ino,
 	struct ext4_super_block *es = EXT4_SB(sb)->s_es;
 	struct inode *inode;
 	journal_t *journal = EXT4_SB(sb)->s_journal;
+	bool disksize_failed = false;
 	long ret;
 	loff_t size;
 	int block;
@@ -6598,7 +7310,16 @@ struct inode *__ext4_iget(struct super_block *sb, unsigned long ino,
 	if (ret)
 		goto bad_inode;
 
-	ext4_enable_buffered_iomap(inode);
+	if (unlikely(atomic_read(&EXT4_SB(sb)->s_disksize_failed_count) > 0) &&
+	    xa_load(&EXT4_SB(sb)->s_disksize_failed_inodes, inode->i_ino))
+		disksize_failed = true;
+
+	__ext4_enable_buffered_iomap(inode, disksize_failed &&
+				     !IS_ALIGNED(ei->i_disksize,
+						 i_blocksize(inode)));
+	if (unlikely(disksize_failed && ext4_inode_buffered_iomap(inode) &&
+		     !IS_ALIGNED(ei->i_disksize, i_blocksize(inode))))
+		inode->i_flags &= ~S_DAX;
 
 	if (S_ISREG(inode->i_mode)) {
 		inode->i_op = &ext4_file_inode_operations;
@@ -6702,6 +7423,13 @@ struct inode *__ext4_iget(struct super_block *sb, unsigned long ino,
 	/* Initialize the "no ACL's" state for the simple cases */
 	if (!ext4_test_inode_state(inode, EXT4_STATE_XATTR) && !ei->i_file_acl)
 		cache_no_acl(inode);
+	if (unlikely(disksize_failed)) {
+		if (ext4_inode_iomap_disksize_tracking(inode) &&
+		    !IS_ALIGNED(ei->i_disksize, i_blocksize(inode)))
+			ext4_iomap_mark_disksize_failed(inode);
+		else if (IS_ALIGNED(ei->i_disksize, i_blocksize(inode)))
+			ext4_disksize_failed_clear(inode);
+	}
 	unlock_new_inode(inode);
 	return inode;
 
@@ -7017,7 +7745,8 @@ static inline void ext4_set_inode_size(struct inode *inode, loff_t newsize)
 	up_write(&EXT4_I(inode)->i_data_sem);
 }
 
-static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize)
+static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize,
+			    bool *eof_zero_err)
 {
 	ext4_lblk_t old_lblk, new_lblk;
 	handle_t *handle;
@@ -7032,8 +7761,13 @@ static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize)
 	inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
 	if (!IS_ALIGNED(oldsize, i_blocksize(inode))) {
 		ret = ext4_block_zero_eof(inode, oldsize, LLONG_MAX);
-		if (ret)
+		if (ret) {
+			if (eof_zero_err &&
+			    ext4_inode_iomap_disksize_tracking(inode) &&
+			    ext4_state_disksize_failed(inode))
+				*eof_zero_err = true;
 			return ret;
+		}
 	}
 
 	handle = ext4_journal_start(inode, EXT4_HT_INODE, 3);
@@ -7060,26 +7794,39 @@ static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize)
 }
 
 static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
-			      loff_t newsize, int *orphan)
+			      loff_t newsize, int *orphan,
+			      bool *eof_zero_err)
 {
 	ext4_lblk_t start_lblk;
 	handle_t *handle;
-	int ret;
+	bool owned_zeroing = false;
+	bool eof_zero_done = false;
+	int ret, err;
 
 	/* Do not change i_size. */
 	if (newsize == oldsize)
 		goto truncate;
 
+	if (ext4_inode_iomap_disksize_tracking(inode) &&
+	    !IS_ALIGNED(newsize, i_blocksize(inode))) {
+		ret = ext4_disksize_failed_reserve(inode, &owned_zeroing);
+		if (ret)
+			return ret;
+	}
+
 	/* Shrink. */
 	handle = ext4_journal_start(inode, EXT4_HT_INODE, 3);
-	if (IS_ERR(handle))
+	if (IS_ERR(handle)) {
+		ext4_disksize_failed_unreserve(inode, owned_zeroing);
 		return PTR_ERR(handle);
+	}
 
 	if (ext4_handle_valid(handle)) {
 		ret = ext4_orphan_add(handle, inode);
 		*orphan = 1;
 		if (ret) {
 			ext4_journal_stop(handle);
+			ext4_disksize_failed_unreserve(inode, owned_zeroing);
 			return ret;
 		}
 	}
@@ -7092,7 +7839,7 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
 	 * Truncate the zeroed EOF block invalidates the pending disksize
 	 * update, so clear the disksize-grow-pending state.
 	 */
-	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	if (ext4_state_disksize_grow_blocked(inode) &&
 	    (newsize <= EXT4_I(inode)->i_disksize))
 		ext4_iomap_clear_disksize_pending(inode);
 
@@ -7101,9 +7848,11 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
 	up_write(&EXT4_I(inode)->i_data_sem);
 
 	ret = ext4_mark_inode_dirty(handle, inode);
-	ext4_journal_stop(handle);
+	err = ext4_journal_stop(handle);
+	if (!ret)
+		ret = err;
 	if (ret)
-		return ret;
+		goto err_restore_failed;
 
 	if (ext4_should_journal_data(inode))
 		ext4_wait_for_tail_page_commit(inode);
@@ -7114,7 +7863,29 @@ truncate:
 	 * i_size didn't change to truncate possible preallocated blocks.
 	 */
 	truncate_pagecache(inode, newsize);
-	return ext4_truncate(inode);
+	ret = __ext4_truncate(inode, eof_zero_err, &eof_zero_done);
+	if (ret) {
+		if (newsize != oldsize && !eof_zero_done)
+			goto err_restore_failed;
+		ext4_disksize_failed_unreserve(inode, owned_zeroing);
+		ext4_disksize_failed_try_release(inode);
+		return ret;
+	}
+	ext4_disksize_failed_unreserve(inode, owned_zeroing);
+	ext4_disksize_failed_try_release(inode);
+	return 0;
+
+err_restore_failed:
+	if (ext4_inode_iomap_disksize_tracking(inode) &&
+	    !IS_ALIGNED(newsize, i_blocksize(inode))) {
+		down_write(&EXT4_I(inode)->i_data_sem);
+		if (!IS_ALIGNED(EXT4_I(inode)->i_disksize, i_blocksize(inode)))
+			ext4_iomap_mark_disksize_failed(inode);
+		up_write(&EXT4_I(inode)->i_data_sem);
+	}
+	ext4_disksize_failed_unreserve(inode, owned_zeroing);
+	ext4_disksize_failed_try_release(inode);
+	return ret;
 }
 
 /*
@@ -7215,6 +7986,9 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (attr->ia_valid & ATTR_SIZE) {
 		loff_t oldsize = inode->i_size;
 		int shrink = (attr->ia_size < inode->i_size);
+		bool dio_waited = false;
+		bool retried_failed = false;
+		bool eof_zero_err;
 
 		if (!(ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))) {
 			struct ext4_sb_info *sbi = EXT4_SB(inode->i_sb);
@@ -7249,13 +8023,18 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 				if (error)
 					goto err_out;
 			}
+		}
+		if (shrink || ext4_state_disksize_failed(inode)) {
 			/*
-			 * Blocks are going to be removed from the inode. Wait
-			 * for dio in flight.
+			 * Blocks are going to be removed from the inode, or
+			 * a failed zeroed EOF block needs recovery. Wait for
+			 * dio in flight before taking invalidate_lock.
 			 */
 			inode_dio_wait(inode);
+			dio_waited = true;
 		}
 
+retry_truncate:
 		filemap_invalidate_lock(inode->i_mapping);
 
 		rc = ext4_break_layouts(inode);
@@ -7264,15 +8043,75 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 			goto err_out;
 		}
 
+		if (ext4_inode_iomap_disksize_tracking(inode)) {
+			if (shrink && ext4_state_disksize_grow_active(inode)) {
+				bool need_sync;
+
+				down_read(&EXT4_I(inode)->i_data_sem);
+				need_sync = ext4_state_disksize_grow_active(inode) &&
+					    attr->ia_size >
+					    EXT4_I(inode)->i_disksize;
+				up_read(&EXT4_I(inode)->i_data_sem);
+				if (need_sync) {
+					/*
+					 * Finish or recover any active zeroed
+					 * EOF block below the shrink target
+					 * before ext4_truncate_down() adds an
+					 * orphan entry, returning data errors
+					 * directly instead of escalating to
+					 * ext4_std_error().
+					 */
+					error = ext4_iomap_sync_zeroed_eof(inode, 0,
+									   LLONG_MAX);
+					if (error) {
+						filemap_invalidate_unlock(inode->i_mapping);
+						return error;
+					}
+				}
+			} else if (!shrink && ext4_state_disksize_failed(inode)) {
+				if (!dio_waited) {
+					filemap_invalidate_unlock(inode->i_mapping);
+					inode_dio_wait(inode);
+					dio_waited = true;
+					goto retry_truncate;
+				}
+				/*
+				 * Return data-recovery errors directly instead
+				 * of escalating them to ext4_std_error().
+				 */
+				error = ext4_iomap_recover_zeroed_eof(inode);
+				if (error) {
+					filemap_invalidate_unlock(inode->i_mapping);
+					return error;
+				}
+			}
+		}
+
+		eof_zero_err = false;
 		if (attr->ia_size > oldsize)
-			error = ext4_truncate_up(inode, oldsize, attr->ia_size);
+			error = ext4_truncate_up(inode, oldsize, attr->ia_size,
+						 &eof_zero_err);
 		else {
 			/* Shrink or do not change i_size. */
 			error = ext4_truncate_down(inode, oldsize,
-						   attr->ia_size, &orphan);
+						   attr->ia_size, &orphan,
+						   &eof_zero_err);
 		}
 
 		filemap_invalidate_unlock(inode->i_mapping);
+
+		if (error && eof_zero_err && !orphan) {
+			if (!retried_failed &&
+			    ext4_state_disksize_failed(inode)) {
+				retried_failed = true;
+				if (!dio_waited) {
+					inode_dio_wait(inode);
+					dio_waited = true;
+				}
+				goto retry_truncate;
+			}
+			return error;
+		}
 	}
 
 	if (!error) {
@@ -7833,6 +8672,10 @@ int ext4_change_inode_journal_flag(struct inode *inode, int val)
 	/* Wait for all existing dio workers */
 	inode_dio_wait(inode);
 
+	err = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+	if (err)
+		return err;
+
 	/*
 	 * Before flushing the journal and switching inode's aops, we have
 	 * to flush all dirty data the inode has. There can be outstanding
@@ -7847,6 +8690,10 @@ int ext4_change_inode_journal_flag(struct inode *inode, int val)
 		filemap_invalidate_unlock(inode->i_mapping);
 		return err;
 	}
+	if (ext4_state_disksize_grow_active(inode)) {
+		filemap_invalidate_unlock(inode->i_mapping);
+		return -EIO;
+	}
 	/* Before switch the inode journalling mode evict all the page cache. */
 	truncate_pagecache(inode, 0);
 
diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd..62c44e5 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -418,6 +418,17 @@ static long swap_inode_boot_loader(struct super_block *sb,
 		goto journal_err_out;
 	}
 
+	/* Wait for all existing dio workers before syncing/recovering EOF */
+	inode_dio_wait(inode);
+	inode_dio_wait(inode_bl);
+
+	err = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+	if (err)
+		goto journal_err_out;
+	err = ext4_iomap_sync_zeroed_eof(inode_bl, 0, LLONG_MAX);
+	if (err)
+		goto journal_err_out;
+
 	filemap_invalidate_lock(inode->i_mapping);
 	err = filemap_write_and_wait(inode->i_mapping);
 	if (err)
@@ -427,9 +438,11 @@ static long swap_inode_boot_loader(struct super_block *sb,
 	if (err)
 		goto err_out;
 
-	/* Wait for all existing dio workers */
-	inode_dio_wait(inode);
-	inode_dio_wait(inode_bl);
+	if (ext4_state_disksize_grow_active(inode) ||
+	    ext4_state_disksize_grow_active(inode_bl)) {
+		err = -EIO;
+		goto err_out;
+	}
 
 	truncate_inode_pages(&inode->i_data, 0);
 	truncate_inode_pages(&inode_bl->i_data, 0);
@@ -646,17 +659,28 @@ static int ext4_ioctl_setflags(struct inode *inode,
 	}
 
 	/*
-	 * Wait for all pending directio and then flush all the dirty pages
-	 * for this file.  The flush marks all the pages readonly, so any
-	 * subsequent attempt to write to the file (particularly mmap pages)
-	 * will come through the filesystem and fail.
+	 * Wait for all pending directio and synchronize/recover any blocked
+	 * zeroed EOF block before marking the file immutable or enabling
+	 * EXT4_DAX_FL (which switches off buffered_iomap on reload).  For
+	 * immutable files, also flush all dirty pages so subsequent writes
+	 * come through the filesystem and fail.
 	 */
-	if (S_ISREG(inode->i_mode) && !IS_IMMUTABLE(inode) &&
-	    (flags & EXT4_IMMUTABLE_FL)) {
+	if (S_ISREG(inode->i_mode) &&
+	    ((!IS_IMMUTABLE(inode) && (flags & EXT4_IMMUTABLE_FL)) ||
+	     (!(oldflags & EXT4_DAX_FL) && (flags & EXT4_DAX_FL)))) {
 		inode_dio_wait(inode);
-		err = filemap_write_and_wait(inode->i_mapping);
+		err = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
 		if (err)
 			goto flags_out;
+		if (!IS_IMMUTABLE(inode) && (flags & EXT4_IMMUTABLE_FL)) {
+			err = filemap_write_and_wait(inode->i_mapping);
+			if (err)
+				goto flags_out;
+		}
+		if (ext4_state_disksize_grow_active(inode)) {
+			err = -EIO;
+			goto flags_out;
+		}
 	}
 
 	handle = ext4_journal_start(inode, EXT4_HT_INODE, 1);
diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 059827b..f5dbdfc 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -565,59 +565,110 @@ void ext4_bio_write_folio(struct ext4_io_submit *io, struct folio *folio,
 }
 
 /*
- * If the current writeback range starts beyond the zeroed EOF pending
- * range that straddles i_disksize, wait for the zeroed data from
- * ext4_block_zero_eof() to be written out first. Otherwise, extending
- * i_disksize may expose stale data in the old EOF block.
+ * If the current writeback range extends beyond a pending or failed zeroed
+ * EOF block straddling i_disksize, wait for any pending writeback to finish
+ * and reject further metadata updates if the inode remains failed.
  */
-static void ext4_iomap_wb_disksize_pending_wait(struct inode *inode,
+static int ext4_iomap_wb_check_disksize_blocked(struct inode *inode,
 						loff_t pos, size_t size)
 {
-	loff_t disksize = READ_ONCE(EXT4_I(inode)->i_disksize);
-	loff_t pstart, plen;
-
-	/*
-	 * Overwrite I/Os and I/Os covering the EOF block do not need to
-	 * wait: the former do not advance i_disksize past the pending
-	 * boundary, and the latter are the pending I/O itself (cleared in
-	 * the bio completion path).
-	 */
-	if (pos < round_up(disksize, i_blocksize(inode)))
-		return;
-
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
-	if (!plen || pos < pstart + plen)
-		return;
-
-	trace_ext4_iomap_wb_disksize_pending_wait(inode, pos, size);
-	ext4_iomap_wait_disksize_pending(inode);
+	unsigned int blocksize = i_blocksize(inode);
+	struct ext4_inode_info *ei = EXT4_I(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+	loff_t end = pos + size;
+	unsigned long state;
+	loff_t disksize;
+
+	for (;;) {
+		if (!ext4_state_disksize_grow_blocked(inode))
+			return 0;
+
+		down_read(&ei->i_data_sem);
+		state = READ_ONCE(*ext4_inode_state_wait_word(inode));
+		disksize = ei->i_disksize;
+		up_read(&ei->i_data_sem);
+
+		if (!(state & ((1UL << pbit) | (1UL << fbit))))
+			return 0;
+		if (end <= disksize)
+			return 0;
+		if (state & (1UL << fbit))
+			return -EIO;
+		if (pos < round_up(disksize, blocksize))
+			return 0;
+
+		trace_ext4_iomap_wb_disksize_pending_wait(inode, pos, size);
+		ext4_iomap_wait_disksize_pending(inode);
+	}
 }
 
 static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
-					 loff_t end, bool is_disksize_grow)
+					 loff_t pos, loff_t end,
+					 bool is_disksize_grow)
 {
-	loff_t new_disksize, i_size;
+	unsigned int blocksize = i_blocksize(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+	loff_t old_disksize, target_disksize, i_size;
 	struct ext4_inode_info *ei = EXT4_I(inode);
+	struct ext4_iloc iloc;
+	unsigned long state;
+	bool updated = false;
 	int ret;
 
+	ret = ext4_reserve_inode_write(handle, inode, &iloc);
+	if (ret) {
+		EXT4_ERROR_INODE_ERR(inode, -ret, "Failed to mark inode dirty");
+		return ret;
+	}
+
 	/*
 	 * Races with truncate are avoided by checking i_size under
-	 * i_data_sem.
+	 * i_data_sem.  Hold i_data_sem across ext4_mark_iloc_dirty() only
+	 * for is_disksize_grow completions so a failure rolls back
+	 * i_disksize atomically before re-arming FAILED, while keeping normal
+	 * extending completions off exclusive i_data_sem during inode dirtying.
 	 */
 	down_write(&ei->i_data_sem);
-	i_size = i_size_read(inode);
+	state = READ_ONCE(*ext4_inode_state_wait_word(inode));
+	if (state & (1UL << fbit)) {
+		bool beyond_disksize = end > ei->i_disksize;
 
-	/*
-	 * EXT4_STATE_DISKSIZE_GROW_PENDING is cleared when the pending
-	 * I/O completes. However, another thread may have re-set the bit
-	 * between that point and here, meaning i_disksize has already
-	 * been advanced and a new EOF zeroing has been initiated. In that
-	 * case, do not advance i_disksize to i_size; leave it to the
-	 * next pending grow ioend.
-	 */
-	if (is_disksize_grow &&
-	    ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
-		is_disksize_grow = false;
+		up_write(&ei->i_data_sem);
+		brelse(iloc.bh);
+		/*
+		 * Do not advance i_disksize or allow unwritten extent
+		 * conversion past a failed i_disksize boundary.
+		 */
+		return beyond_disksize ? -EIO : 0;
+	}
+	if (state & (1UL << pbit)) {
+		if (end <= ei->i_disksize) {
+			up_write(&ei->i_data_sem);
+			brelse(iloc.bh);
+			return 0;
+		}
+		if (pos >= round_up(ei->i_disksize, blocksize)) {
+			/*
+			 * A healthy PENDING started after our pre-handle wait;
+			 * stop the handle, wait for it to finish, and retry.
+			 */
+			up_write(&ei->i_data_sem);
+			brelse(iloc.bh);
+			return -EAGAIN;
+		}
+		/*
+		 * Another thread already advanced i_disksize and started a
+		 * newer healthy PENDING on the block covering pos: leave
+		 * i_disksize to that pending grow ioend without failing this
+		 * ioend spuriously.
+		 */
+		up_write(&ei->i_data_sem);
+		brelse(iloc.bh);
+		return 0;
+	}
+	i_size = i_size_read(inode);
 
 	/*
 	 * Update i_disksize to i_size when EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO
@@ -632,14 +683,27 @@ static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
 	 * This is because the extent is only converted to written state
 	 * after the data has been persisted.
 	 */
-	new_disksize = is_disksize_grow ? i_size : min(end, i_size);
-	if (new_disksize > ei->i_disksize) {
+	target_disksize = is_disksize_grow ? i_size : min(end, i_size);
+	if (target_disksize > ei->i_disksize) {
+		old_disksize = ei->i_disksize;
 		trace_ext4_iomap_wb_update_disksize(inode, end, i_size,
-				ei->i_disksize, new_disksize, is_disksize_grow);
-		WRITE_ONCE(ei->i_disksize, new_disksize);
+				old_disksize, target_disksize,
+				is_disksize_grow);
+		WRITE_ONCE(ei->i_disksize, target_disksize);
+		if (is_disksize_grow) {
+			ret = ext4_mark_iloc_dirty(handle, inode, &iloc);
+			if (ret)
+				WRITE_ONCE(ei->i_disksize, old_disksize);
+		} else {
+			updated = true;
+		}
+	} else {
+		brelse(iloc.bh);
 	}
 	up_write(&ei->i_data_sem);
-	ret = ext4_mark_inode_dirty(handle, inode);
+
+	if (updated)
+		ret = ext4_mark_iloc_dirty(handle, inode, &iloc);
 	if (ret)
 		EXT4_ERROR_INODE_ERR(inode, -ret, "Failed to mark inode dirty");
 
@@ -673,8 +737,11 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 	    end <= READ_ONCE(EXT4_I(inode)->i_disksize) && !is_disksize_grow)
 		goto out;
 
+retry:
 	/* Wait for disksize-pending zeroed data to be written out. */
-	ext4_iomap_wb_disksize_pending_wait(inode, pos, size);
+	ret = ext4_iomap_wb_check_disksize_blocked(inode, pos, size);
+	if (unlikely(ret))
+		goto out;
 
 	/*
 	 * We may need to convert one extent, update the i_disksize and
@@ -690,8 +757,16 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 
 	/* Update on-disk size after I/O is completed. */
 	if (end > READ_ONCE(EXT4_I(inode)->i_disksize) || is_disksize_grow) {
-		ret = ext4_iomap_wb_update_disksize(handle, inode, end,
+		ret = ext4_iomap_wb_update_disksize(handle, inode, pos, end,
 						    is_disksize_grow);
+		if (ret == -EAGAIN) {
+			err = ext4_journal_stop(handle);
+			if (err) {
+				ret = err;
+				goto out_err;
+			}
+			goto retry;
+		}
 		if (ret)
 			goto out_journal;
 	}
@@ -711,6 +786,36 @@ out_err:
 			 inode->i_ino, ret);
 	}
 out:
+	/*
+	 * ext4_iomap_end_bio() cleared PENDING/FAILED on a successful data
+	 * bio to avoid workqueue deadlocks.  If metadata completion failed
+	 * before i_disksize could be advanced (e.g. ext4_journal_start() or
+	 * ext4_reserve_inode_write() error), re-arm FAILED before ending folio
+	 * writeback.  Never shrink an already-published i_disksize here, since
+	 * this worker does not hold i_rwsem or drain concurrent DIO.
+	 */
+	if (unlikely(!ioend->io_bio.bi_status && is_disksize_grow &&
+		     ret < 0)) {
+		struct ext4_inode_info *ei = EXT4_I(inode);
+		unsigned int blocksize = i_blocksize(inode);
+
+		down_read(&ei->i_data_sem);
+		if (!IS_ALIGNED(ei->i_disksize, blocksize) &&
+		    round_down(pos, blocksize) <= ei->i_disksize &&
+		    ei->i_disksize < round_up(end, blocksize) &&
+		    ei->i_disksize < i_size_read(inode))
+			ext4_iomap_mark_disksize_failed(inode);
+		up_read(&ei->i_data_sem);
+	}
+	if (is_disksize_grow) {
+		struct ext4_inode_info *ei = EXT4_I(inode);
+		unsigned int nr = 1 + list_count_nodes(&ioend->io_list);
+
+		if (atomic_sub_and_test(nr, &ei->i_disksize_grow_io)) {
+			ext4_disksize_failed_try_release(inode);
+			wake_up_var(&ei->i_disksize_grow_io);
+		}
+	}
 	iomap_finish_ioends(ioend, ret);
 }
 
@@ -751,8 +856,12 @@ void ext4_iomap_end_bio(struct bio *bio)
 	 * state set in ext4_block_zero_eof() and wake up all waiters
 	 * that will update the inode i_disksize.
 	 */
-	if (io_mode == EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO)
-		ext4_iomap_clear_disksize_pending(ioend->io_inode);
+	if (io_mode == EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO) {
+		if (ioend->io_bio.bi_status)
+			ext4_iomap_fail_disksize_pending(ioend->io_inode);
+		else
+			ext4_iomap_complete_disksize_pending(ioend->io_inode);
+	}
 
 	spin_lock_irqsave(&ei->i_completed_io_lock, flags);
 	if (list_empty(&ei->i_rsv_conversion_list))
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664..86b9dc3 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -1432,6 +1432,7 @@ static void ext4_put_super(struct super_block *sb)
 
 	ext4_xattr_destroy_cache(sbi->s_ea_block_cache);
 	sbi->s_ea_block_cache = NULL;
+	xa_destroy(&sbi->s_disksize_failed_inodes);
 
 	ext4_stop_mmpd(sbi);
 
@@ -1496,6 +1497,7 @@ static struct inode *ext4_alloc_inode(struct super_block *sb)
 	init_rwsem(&ei->xattr_sem);
 	INIT_LIST_HEAD(&ei->i_rsv_conversion_list);
 	spin_lock_init(&ei->i_completed_io_lock);
+	atomic_set(&ei->i_disksize_grow_io, 0);
 	ei->i_sync_tid = 0;
 	ei->i_datasync_tid = 0;
 	INIT_WORK(&ei->i_rsv_conversion_work, ext4_end_io_rsv_work);
@@ -1551,10 +1553,11 @@ static void ext4_destroy_inode(struct inode *inode)
 
 	if (!(EXT4_SB(inode->i_sb)->s_mount_state & EXT4_ERROR_FS) &&
 	    !ext4_emergency_state(inode->i_sb) &&
-	    WARN_ON_ONCE(ext4_test_inode_state(inode,
-				EXT4_STATE_DISKSIZE_GROW_PENDING)))
+	    WARN_ON_ONCE(ext4_state_disksize_grow_active(inode) ||
+			 ext4_test_inode_state(inode,
+					       EXT4_STATE_DISKSIZE_ZEROING)))
 		ext4_msg(inode->i_sb, KERN_ERR,
-			 "Inode %llu (%p): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!",
+			 "Inode %llu (%p): disksize grow state not cleared!",
 			 inode->i_ino, EXT4_I(inode));
 }
 
@@ -4463,6 +4466,7 @@ static void ext4_free_sbi(struct ext4_sb_info *sbi)
 	if (!sbi)
 		return;
 
+	xa_destroy(&sbi->s_disksize_failed_inodes);
 	kfree(sbi->s_blockgroup_lock);
 	fs_put_dax(sbi->s_daxdev, NULL);
 	kfree(sbi);
@@ -4476,6 +4480,9 @@ static struct ext4_sb_info *ext4_alloc_sbi(struct super_block *sb)
 	if (!sbi)
 		return NULL;
 
+	xa_init(&sbi->s_disksize_failed_inodes);
+	atomic_set(&sbi->s_disksize_failed_count, 0);
+
 	sbi->s_daxdev = fs_dax_get_by_bdev(sb->s_bdev, &sbi->s_dax_part_off,
 					   NULL, NULL);
 
@@ -6701,6 +6708,28 @@ struct ext4_mount_options {
 #endif
 };
 
+static bool ext4_has_disksize_failed_inodes(struct super_block *sb)
+{
+	struct ext4_sb_info *sbi = EXT4_SB(sb);
+	struct inode *inode;
+	bool busy = false;
+
+	if (atomic_read(&sbi->s_disksize_failed_count) > 0 ||
+	    !xa_empty(&sbi->s_disksize_failed_inodes))
+		return true;
+
+	spin_lock(&sb->s_inode_list_lock);
+	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
+		if (ext4_inode_iomap_disksize_tracking(inode) &&
+		    ext4_state_disksize_grow_active(inode)) {
+			busy = true;
+			break;
+		}
+	}
+	spin_unlock(&sb->s_inode_list_lock);
+	return busy;
+}
+
 static int __ext4_remount(struct fs_context *fc, struct super_block *sb)
 {
 	struct ext4_fs_context *ctx = fc->fs_private;
@@ -6806,6 +6835,15 @@ static int __ext4_remount(struct fs_context *fc, struct super_block *sb)
 		goto restore_opts;
 	}
 
+	if ((old_opts.s_mount_opt2 & EXT4_MOUNT2_BUFFERED_IOMAP) &&
+	    !test_opt2(sb, BUFFERED_IOMAP) &&
+	    ext4_has_disksize_failed_inodes(sb)) {
+		ext4_msg(sb, KERN_ERR,
+			 "can't disable buffered_iomap with active or failed EOF zeroing");
+		err = -EBUSY;
+		goto restore_opts;
+	}
+
 	sb->s_flags = (sb->s_flags & ~SB_POSIXACL) |
 		(test_opt(sb, POSIX_ACL) ? SB_POSIXACL : 0);
 
-- 
2.50.1 (Apple Git-155)

