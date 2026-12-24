Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106557;
	b=CwDJrB/IEf2GHtsJ+ZaelfdvhM5FmLUTNKP3be2LRy6vtS+jb2GCJzdmdtW4Z++TN0Z6
	 r5zq87qpkAG+rh872Lqqc73wdbki+oS4wV5f6V0brmb4mIpcH71q8xwb79Xiv7sjhjzE0
	 Bi0LSX95rjc51FsSHkvNIEx1/YXj4HYDNJZszRblSBijwBQFOHx0s275WSkUvGnz6zSJ9
	 OJR6GjBrG3Io0X2Z5z2bMbw/cueObfLugW5kKo+olt6zIsgUaMwkMI8Q/tzvXzqUwVffe
	 s4mqaZXMW9+V9Eh3CU6QBp4wTVQWpynexFOknjcKFaI00+9wSxCad8nvmJGXRZi6rCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+t25um6qEV3jY7cNgu2vIcEWSFl0ZKChVqWUqobgfLU=;
	b=jRQAZeFwd7cwNBh/u/OO6U/LbPuSUJzdBz0jz8uriMN7/YN3Mvki3+vJoTdMX1KriSOq
	 sbabe6/bCa6rTX458WM8Zf6EnlVIT/4Sv6o2/jssB3KuBRIK/PZhs6eAYbdzhm9NITqIR
	 iq8ywdFqTk8JtJSxJq4ziLPsZ1xvwpPNZtp/ddwxmNRjr8Apz4aEcFphnV4V3eVEKEVSs
	 1P+R5qBoKfIpKZO9RfUEdAnyktM+V9JPcAJxWT9dhEcCYFQdWGwQvw7Mje1Wn9yDFpq78
	 QKcDegwz64ZKL0NXOsOSLLT5rp2G9jio89a1MFqB/GKroGDjJZnMwAhLpDkvSA8zKtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zefEFqx6;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5FD606A333
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 10:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D5FD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zefEFqx6
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so2023177eec.0
        for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 02:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106556; x=1798711356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+t25um6qEV3jY7cNgu2vIcEWSFl0ZKChVqWUqobgfLU=;
        b=zefEFqx6XeAzwt5V1b5Ji6xGWRSBWtTRF1Bwd8U1BYGM8tV6T5XRBZh2V/J2ZPrASd
         S6ikrIkowxUmLZQ2+2vAzYRA/ZvA+BS9fomeAYU2DAsvFKsfdJl6ANijJhujgMv8Dn3E
         RSRhrbd4keJ5g5GeBgAMNrm6owTodzD8zEX2FGlb4Jtx7VBsn4HW7BjL1OnD/WS6f/0a
         RbWUx5aLJ611k9Axhv8kYFqDfNK8TxRN2GqYUN1P7qHzjBsh/FRwP9No6GDm4P8V6wxF
         GRl2k+QesiSpguLVgIyUvjbK0XfVhy13J3oEmWF1HSxUQIa60dvJEWMturouR8z1xIwC
         X41g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106556; x=1798711356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+t25um6qEV3jY7cNgu2vIcEWSFl0ZKChVqWUqobgfLU=;
        b=oNkl/zFmwm9+3xs/uMXoIdTqtUbpKHQUSJx2lYb01g+NiKvvyn9EaRr8J/A/ICkVqU
         OM05BLmFGV/O30yFx/yXKLYKntPTwMQTBzqttgXixl8hxN4e548z+Bq5/Gt6RKo5i+Ol
         Vct8BsktB1XdAmHMK6WZsWKp6F5WdFgCYBzxpEVWGPtM3QiQCCl7dBNSA3dPvT8GjfHE
         kR7QLDnQlpsnw8HU+yNWUAThz/aMrzCKO9wLmLaI0Sg84PvlzdfqajT3S6D0Q+nr4w7A
         cZ/Td1ct4VxFlPR17FvE6ghw2RUKvvtNltQ5/wd12pOHAQ097ZzWAuOI0TYry52R1JRZ
         dy7w==
X-Forwarded-Encrypted: i=1; AL+hErFmb77FSkWokJushhu1nkg0CeOEVzJdLgZkBpYkSk1aTeGxs1vIbLHv24d/L2+fTfDH/gAmEKpfzHA1@vger.kernel.org
X-Gm-Message-State: AB4q+uEe0ix8odGJNKjmPTwEMuWZu84SiCYwqxpcG2vZu2GvrOiC80SR
	9fnm8mOKduO/rQEVdU0AUoFiwPevtDMxFXRxKIbYAFkHdzwRlvJ42yN4
X-Gm-Gg: AZFdTZdJmAChxLKYFIfiv9wshrSU32v5ut4fwx75ACMBtgWNsO9ocCAtg2gGABQub2I
	oFiwo5BlcomzLUK9lsNjpAY7yCHKekxXr43aOb0dVUBZ7Buh65yL3MF3tubGcpLeZ0erOkjvyxm
	Oaka2trUj7LCYBDZVh6eB9hA7el/fD9aB3XYnP29lWpjxvvUkdECdaedpq9sUNX1ADnhoFkWUvD
	/C83K99VWU+7QyCQ4BeFJ987XTmEGje49FPLkGWmSUjeq66QmqURy2ix3c/wVj7eVQyKe6Gsh7A
	vlVVL8x1ZPvOVBf4DQzidYcfEuMkBEG0h9iSeUF5gY+/v7GR9NchlEX55955fLcm11o36bIthJX
	5s20DTvmvrE1hqPw08xE5DzzaHOwj9iRkcvuPACiMKHFzwn2+YTUJQeriDw+4b5fc/OVsAwOgsr
	iaXIzdySgU/rgWtMswzP+9R3+gkHIlOQXRduLtUg8gHhfftvA2195BEz4AZTluzwjHQcRQ6dOXO
	14ykrQ3FRRj4Sqglm5YhnViKgAWsu7jy9uaJkbiJzPXJ+xMZCS/u9Eh9306OSZZm+gwDKHyfDaf
	VMcGYmK/o3mnofsl65WjRYja2ys/+LdNEwLnBXynFajm5FJ7PcRKDP3szRQimWNTI8J80pfonEe
	xvEo0+ESkrz8Y5Ys=
X-Received: by 2002:a05:7300:d505:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38b27967c3dmr12143889eec.20.1798106554867;
        Thu, 24 Dec 2026 02:02:34 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm14921971eec.23.2026.12.24.02.02.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 02:02:34 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9] ext4: keep disksize grow blocked on failed zeroed EOF writeback
Date: Thu, 24 Dec 2026 18:02:29 +0800
Message-ID: <20261224100229.79923-1-zhuruofan.zrf@alibaba-inc.com>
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
EXT4_STATE_DISKSIZE_GROW_PENDING to form a four-state atomic state
machine:

  - IDLE (0, 0): normal inode; i_disksize advances normally.
  - PENDING (1, 0): healthy async zeroed EOF writeback pending, armed
    inside ext4_iomap_zero_eof_put_folio() while holding the locked,
    writeback-free, dirty EOF folio so concurrent writeback cannot
    submit and fail an untagged bio in an unlock/relock gap.
  - FAILED (0, 1): zeroed EOF writeback failed; i_disksize growth and
    unwritten extent conversion beyond i_disksize are blocked, and
    arbitrary writeback of the blocked block does not tag
    EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO or clear FAILED.
    ext4_iomap_writepages() rejects non-recovery writeback while FAILED
    is set so periodic writeback or sync(2) cannot clear PG_dirty and
    leave unwritten extents unconverted.  Page-cache write/zero/mkwrite
    and direct I/O write paths reject ranges at or above the failed
    block, and read paths reject ranges overlapping the failed block, so
    stale tail bytes cannot be exposed and new folios cannot be dirtied
    above the blocked boundary.
  - RECOVERING (1, 1): entered exclusively by
    ext4_iomap_recover_zeroed_eof() under exclusive i_rwsem after
    draining in-flight DIO and prior writeback on the failed block.
    RECOVERING is armed in .put_folio while holding the locked,
    writeback-free, dirty EOF folio so no sibling block in a
    multi-block folio can enter writeback without DISKSIZE_GROW_IO and
    deadlock the ioend worker on PENDING before PG_writeback clears.
    Recovery waits unconditionally with filemap_fdatawait_range() even
    if filemap_fdatawrite_range() returns an error after submitting the
    DISKSIZE_GROW_IO bio, before clearing PENDING.  If metadata
    completion in ext4_iomap_finish_ioend() fails before i_disksize
    could be advanced, FAILED is re-armed before decrementing
    i_disksize_grow_io and calling iomap_finish_ioends().

Track in-flight DISKSIZE_GROW_IO ioends via ei->i_disksize_grow_io
(incremented with a memory barrier at submission and decremented in
ext4_iomap_finish_ioend() only after metadata updates or FAILED re-arm
complete) and bracket lockless active-state checks with smp_rmb() and
atomic_read_acquire() so ext4_iomap_sync_zeroed_eof() and callers never
miss either the PENDING->0 (with io=1) or io->0 (after FAILED=1)
transition.

When recovering, preserve any valid buffered data written above
i_disksize while PENDING was active by dirtying only the single failed
block in an already-cached uptodate folio via iomap_file_unshare() with
a cache-only get_folio hook; if the block is not cached/uptodate and
lies on a hole or unwritten extent, skip zeroing and update i_disksize
directly via ext4_reserve_inode_write() / ext4_mark_iloc_dirty() while
holding i_data_sem across ext4_mark_iloc_dirty() (rolling back only
under i_data_sem if ext4_mark_iloc_dirty() fails, never after it
succeeds).  Otherwise reload the evicted block with a custom
.read_folio_range hook that zeroes [i_disksize, block_end) before
__iomap_write_begin() marks the range uptodate so concurrent lockless
filemap_read() callers can never observe stale tail bytes.

All mutating operations (buffered and direct writes, fallocate, hole
punch, zero/collapse/insert range, truncate, journal-flag switch, boot
loader swap, and setting EXT4_IMMUTABLE_FL) synchronize/recover while
already holding VFS write protection and exclusive i_rwsem before
flushing dirty pages.  ext4_setattr() syncs active zeroed EOF blocks
below a shrink target before ext4_truncate_down() adds an orphan entry,
retries or returns EOF-zeroing errors directly on extending/same-size
truncate without escalating them to ext4_std_error(), and
ext4_truncate_down() marks FAILED only on shrink errors before EOF
zeroing completes.  ext4_sync_file() never acquires SB_FREEZE_WRITE or
i_rwsem or dirties pages; it returns -EIO before and after
file_write_and_wait_range() while FAILED is set.  To preserve failed
state across live inode eviction without penalizing healthy sparse
extending direct I/O or allocating during memory reclaim, pre-reserve
the inode's slot in sbi->s_disksize_failed_inodes (GFP_NOFS) before
arming PENDING or shrinking to an unaligned size, store xa_mk_value(1)
zero-allocation on live blocked eviction (tracking count via
sbi->s_disksize_failed_count for a lockless __ext4_iget() fast path),
keep the entry across __ext4_iget() reloads, and clear it only when
unblocked under exclusive i_rwsem or on unblocked/unlinked eviction.

Healthy EXT4_STATE_DISKSIZE_GROW_PENDING retains its async behavior for
buffered writes, fallocate, truncate, and non-extending direct I/O, and
healthy sparse extending direct I/O incurs no extra EOF zeroing or
page-cache I/O.

Fixes: 53fe71a6bcad ("ext4: submit and wait for pending disksize-grow I/O on writeback")
Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or error")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
Changes since v8:
- Guard ext4_iomap_writepages() against pure FAILED and non-recovery
  writeback during RECOVERING so periodic writeback and sync(2) cannot
  clear PG_dirty and leave unwritten extents unconverted; reject
  writes/faults/zeroing at or above the failed block in
  ext4_iomap_buffered_do_write_begin(), __ext4_iomap_zero_begin(), and
  ext4_iomap_check_dio_blocked(); recover FAILED unconditionally in
  mutating paths (buffered/DIO writes, fallocate, punch/zero range);
  sync/recover before filemap_write_and_wait() in
  ext4_change_inode_journal_flag(), swap_inode_boot_loader(), and
  ext4_ioctl_setflags() (EXT4_IMMUTABLE_FL).
- Synchronize active zeroed EOF blocks below the target size before
  ext4_truncate_down() adds an orphan record on shrink, detect
  PENDING->FAILED EOF-zeroing errors in ext4_truncate_up() /
  same-size ext4_truncate_down() so ext4_setattr() retries recovery or
  returns -EIO directly without triggering ext4_std_error(), and limit
  err_restore_failed in ext4_truncate_down() to shrink errors before
  EOF zeroing completes (excluding IS_DAX(inode) via
  ext4_inode_iomap_disksize_tracking()).
- Hold i_data_sem across ext4_mark_iloc_dirty() in
  ext4_iomap_clear_failed_and_update_disksize() and
  ext4_iomap_wb_update_disksize(), clearing FAILED only after
  ext4_mark_iloc_dirty() succeeds and never rolling back i_disksize on
  ext4_journal_stop() errors.
- Wait unconditionally with filemap_fdatawait_range() after
  filemap_fdatawrite_range() in ext4_iomap_recover_zeroed_eof() and
  ext4_iomap_sync_zeroed_eof() before clearing PENDING.
- Remove unconditional synchronous zero_eof from ext4_dio_write_checks()
  and instead preserve blocked EOF state across live inode eviction via
  pre-reserved slots in sbi->s_disksize_failed_inodes (with
  sbi->s_disksize_failed_count for a lockless __ext4_iget() fast path),
  eliminating reclaim-time allocations and clearing slots on recovery,
  unblocked truncate/sync, or unblocked/unlinked eviction.
- Add ei->i_disksize_grow_io counter (incremented with
  smp_mb__after_atomic() at DISKSIZE_GROW_IO submission and decremented
  in ext4_iomap_finish_ioend() after metadata completion or FAILED
  re-arm) with paired smp_rmb()/atomic_read_acquire() ordering in
  ext4_state_disksize_grow_active(), ext4_iomap_sync_zeroed_eof(), and
  ext4_iomap_recover_zeroed_eof(), closing the TOCTOU window between
  ext4_iomap_end_bio() and ext4_iomap_finish_ioend().
 fs/ext4/ext4.h    |   54 ++-
 fs/ext4/extents.c |    7 +
 fs/ext4/file.c    |   35 +-
 fs/ext4/fsync.c   |   18 +
 fs/ext4/inode.c   | 1110 +++++++++++++++++++++++++++++++++++++++------
 fs/ext4/ioctl.c   |   26 +-
 fs/ext4/page-io.c |  193 ++++++--
 fs/ext4/super.c   |   11 +-
 8 files changed, 1261 insertions(+), 193 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181..69c85bc 100644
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
+	struct xarray s_disksize_failed_inodes;
+	atomic_t s_disksize_failed_count;
+
 	spinlock_t s_es_lock ____cacheline_aligned_in_smp;
 
 	/* Journal triggers for checksum computation */
@@ -2072,6 +2077,8 @@ enum {
 	EXT4_STATE_DISKSIZE_GROW_PENDING,
 					/* Has zeroed EOF block straddles
 					 * i_disksize awaiting writeback */
+	EXT4_STATE_DISKSIZE_GROW_FAILED,
+					/* Zeroed EOF block writeback failed */
 };
 
 #define EXT4_INODE_BIT_FNS(name, field, offset)				\
@@ -3312,11 +3319,14 @@ extern int ext4_chunk_trans_extent(struct inode *inode, int nrblocks);
 extern int ext4_meta_trans_blocks(struct inode *inode, int lblocks,
 				  int pextents, int alloc_extents);
 void ext4_iomap_clear_disksize_pending(struct inode *inode);
+void ext4_iomap_fail_disksize_pending(struct inode *inode);
+void ext4_iomap_mark_disksize_failed(struct inode *inode);
 void ext4_iomap_wait_disksize_pending(struct inode *inode);
 unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 						   loff_t *start);
 extern int ext4_iomap_sync_zeroed_eof(struct inode *inode,
 				      loff_t offset, loff_t end);
+int ext4_iomap_recover_zeroed_eof(struct inode *inode);
 extern int ext4_block_zero_eof(struct inode *inode, loff_t from, loff_t end);
 
 #define EXT4_PARTIAL_ZERO_START	0x1
@@ -3831,6 +3841,44 @@ do {								\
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
@@ -3846,7 +3894,7 @@ static inline void ext4_update_i_disksize(struct inode *inode, loff_t newsize)
 		     !inode_is_locked(inode));
 	down_write(&EXT4_I(inode)->i_data_sem);
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_state_disksize_grow_blocked(inode))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 	up_write(&EXT4_I(inode)->i_data_sem);
 }
@@ -3856,7 +3904,7 @@ static inline void __ext4_set_i_disksize(struct inode *inode, loff_t newsize)
 	WARN_ON_ONCE(!rwsem_is_locked(&EXT4_I(inode)->i_data_sem));
 
 	if (newsize < EXT4_I(inode)->i_disksize ||
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_state_disksize_grow_blocked(inode))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 }
 
@@ -3887,7 +3935,7 @@ static inline int ext4_update_inode_size(struct inode *inode, loff_t newsize)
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
index e15b4b0..2359628 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -128,21 +128,118 @@ void ext4_inode_csum_set(struct inode *inode, struct ext4_inode *raw,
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
+static bool ext4_iomap_start_disksize_recovery(struct inode *inode)
+{
+	unsigned long *word = ext4_inode_state_wait_word(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+	unsigned long old, new;
+
+	do {
+		old = READ_ONCE(*word);
+		if (!(old & (1UL << fbit)) || (old & (1UL << pbit)))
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
+ * wake up waiters.  Called after the pending zeroed EOF block has been
+ * written back successfully or its pending range was invalidated.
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
+ * Atomically transition the pending (or recovering) state to the failed
+ * state and wake up waiters.  If the pending state was already cleared,
+ * for example by a concurrent truncate, do not mark the inode as failed.
+ */
+void ext4_iomap_fail_disksize_pending(struct inode *inode)
+{
+	unsigned long *word = ext4_inode_state_wait_word(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+	unsigned long old, new;
 
+	do {
+		old = READ_ONCE(*word);
+		if (!(old & (1UL << pbit)))
+			return;
+		new = (old & ~(1UL << pbit)) | (1UL << fbit);
+	} while (cmpxchg(word, old, new) != old);
+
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
@@ -169,6 +266,8 @@ unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 						   loff_t *start)
 {
 	unsigned int blocksize = i_blocksize(inode);
+	unsigned long state;
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
 	loff_t disksize;
 
 	if (!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
@@ -180,8 +279,9 @@ unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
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
@@ -192,6 +292,150 @@ unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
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
+static int ext4_disksize_failed_reserve(struct inode *inode)
+{
+	struct ext4_sb_info *sbi = EXT4_SB(inode->i_sb);
+
+	if (!ext4_inode_iomap_disksize_tracking(inode))
+		return 0;
+	return xa_reserve(&sbi->s_disksize_failed_inodes, inode->i_ino,
+			  GFP_NOFS);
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
@@ -262,6 +506,19 @@ void ext4_evict_inode(struct inode *inode)
 			ext4_warning_inode(inode, "data will be lost");
 
 		truncate_inode_pages_final(&inode->i_data);
+		if (ext4_inode_iomap_disksize_tracking(inode) &&
+		    ext4_state_disksize_grow_blocked(inode)) {
+			if (!ext4_emergency_state(inode->i_sb)) {
+				ext4_warning_inode(inode,
+						   "evicting inode with failed zeroed EOF writeback");
+				ext4_disksize_failed_record(inode);
+			} else {
+				ext4_disksize_failed_clear(inode);
+			}
+			ext4_iomap_clear_disksize_pending(inode);
+		} else {
+			ext4_disksize_failed_clear(inode);
+		}
 		goto no_delete;
 	}
 
@@ -274,6 +531,9 @@ void ext4_evict_inode(struct inode *inode)
 	if (ext4_inode_buffered_iomap(inode))
 		ext4_iomap_clear_disksize_pending(inode);
 	truncate_inode_pages_final(&inode->i_data);
+	if (ext4_inode_buffered_iomap(inode))
+		ext4_iomap_clear_disksize_pending(inode);
+	ext4_disksize_failed_clear(inode);
 
 	/*
 	 * For inodes with journalled data, transaction commit could have
@@ -4026,6 +4286,13 @@ int ext4_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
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
@@ -4181,6 +4448,8 @@ static int ext4_iomap_buffered_read_begin(struct inode *inode, loff_t offset,
 
 	if (unlikely(ext4_forced_shutdown(inode->i_sb)))
 		return -EIO;
+	if (ext4_iomap_failed_range_overlap(inode, offset, length))
+		return -EIO;
 
 	/* Inline data support is not yet available. */
 	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
@@ -4207,6 +4476,8 @@ static int ext4_iomap_buffered_do_write_begin(struct inode *inode,
 	ret = ext4_emergency_state(inode->i_sb);
 	if (unlikely(ret))
 		return ret;
+	if (ext4_iomap_failed_affects_range(inode, offset, length))
+		return -EIO;
 
 	/* Inline data and non-extent are not supported. */
 	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
@@ -4294,9 +4565,10 @@ static int ext4_iomap_buffered_da_write_end(struct inode *inode, loff_t offset,
 	return 0;
 }
 
-static int ext4_iomap_zero_begin(struct inode *inode,
-		loff_t offset, loff_t length, unsigned int flags,
-		struct iomap *iomap, struct iomap *srcmap)
+static int __ext4_iomap_zero_begin(struct inode *inode, loff_t offset,
+				   loff_t length, unsigned int flags,
+				   struct iomap *iomap, struct iomap *srcmap,
+				   bool allow_failed)
 {
 	struct iomap_iter *iter = container_of(iomap, struct iomap_iter, iomap);
 	struct ext4_map_blocks map;
@@ -4307,6 +4579,9 @@ static int ext4_iomap_zero_begin(struct inode *inode,
 	ret = ext4_emergency_state(inode->i_sb);
 	if (unlikely(ret))
 		return ret;
+	if (!allow_failed &&
+	    ext4_iomap_failed_affects_range(inode, offset, length))
+		return -EIO;
 
 	if (WARN_ON_ONCE(!(flags & IOMAP_ZERO)))
 		return -EINVAL;
@@ -4350,7 +4625,187 @@ again:
 	return 0;
 }
 
+static int ext4_iomap_zero_begin(struct inode *inode, loff_t offset,
+				 loff_t length, unsigned int flags,
+				 struct iomap *iomap, struct iomap *srcmap)
+{
+	return __ext4_iomap_zero_begin(inode, offset, length, flags, iomap,
+				       srcmap, false);
+}
+
+static int ext4_iomap_recover_zero_begin(struct inode *inode, loff_t offset,
+					 loff_t length, unsigned int flags,
+					 struct iomap *iomap,
+					 struct iomap *srcmap)
+{
+	return __ext4_iomap_zero_begin(inode, offset, length, flags, iomap,
+				       srcmap, true);
+}
+
 static DEFINE_IOMAP_ITER_NEXT(ext4_iomap_zero_next, ext4_iomap_zero_begin);
+static DEFINE_IOMAP_ITER_NEXT(ext4_iomap_recover_zero_next,
+			      ext4_iomap_recover_zero_begin);
+
+static struct folio *ext4_iomap_recover_get_folio(struct iomap_iter *iter,
+						  loff_t pos, unsigned int len)
+{
+	struct inode *inode = iter->inode;
+	unsigned int blocksize = i_blocksize(inode);
+	struct folio *folio;
+
+	folio = filemap_lock_folio(inode->i_mapping, pos >> PAGE_SHIFT);
+	if (IS_ERR(folio))
+		return folio;
+
+	folio_wait_writeback(folio);
+	if (!folio_test_uptodate(folio) &&
+	    !iomap_is_partially_uptodate(folio, offset_in_folio(folio, pos),
+					 blocksize)) {
+		folio_unlock(folio);
+		folio_put(folio);
+		return ERR_PTR(-ENOENT);
+	}
+	return folio;
+}
+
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
+static void ext4_iomap_recover_put_folio(struct inode *inode, loff_t pos,
+					 unsigned int copied,
+					 struct folio *folio)
+{
+	/*
+	 * Arm RECOVERING (PENDING + FAILED) only while holding the folio lock
+	 * after any prior writeback has drained and the failed block itself is
+	 * dirty.  This prevents a sibling block in a multi-block folio from
+	 * entering writeback without DISKSIZE_GROW_IO and blocking the ioend
+	 * worker on PENDING before PG_writeback can clear.
+	 */
+	if (copied > 0 && folio_test_dirty(folio)) {
+		WARN_ON_ONCE(folio_test_writeback(folio));
+		ext4_iomap_start_disksize_recovery(inode);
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
+static const struct iomap_write_ops ext4_iomap_recover_write_ops = {
+	.get_folio = ext4_iomap_recover_get_folio,
+	.put_folio = ext4_iomap_recover_put_folio,
+	.iomap_valid = ext4_iomap_valid,
+};
+
+static const struct iomap_write_ops ext4_iomap_recover_zero_write_ops = {
+	.get_folio = ext4_iomap_zero_wait_get_folio,
+	.put_folio = ext4_iomap_recover_put_folio,
+	.iomap_valid = ext4_iomap_valid,
+	.read_folio_range = ext4_iomap_zero_read_folio_range,
+};
+
+static int ext4_iomap_recover_unshare_begin(struct inode *inode, loff_t offset,
+					    loff_t length, unsigned int flags,
+					    struct iomap *iomap,
+					    struct iomap *srcmap)
+{
+	struct ext4_map_blocks map;
+	int ret;
+
+	ret = ext4_emergency_state(inode->i_sb);
+	if (unlikely(ret))
+		return ret;
+
+	ret = ext4_iomap_map_blocks(inode, offset, length, &map, 0);
+	if (ret < 0)
+		return ret;
+
+	ext4_set_iomap(inode, iomap, &map, offset, length, flags);
+	if (iomap->type == IOMAP_HOLE)
+		return -ENODATA;
+	iomap->type = IOMAP_MAPPED;
+	iomap->flags |= IOMAP_F_SHARED;
+	*srcmap = *iomap;
+	return 0;
+}
+
+static DEFINE_IOMAP_ITER_NEXT(ext4_iomap_recover_unshare_next,
+			      ext4_iomap_recover_unshare_begin);
 
 /*
  * Since we always allocate unwritten extents, there is no need for
@@ -4453,12 +4908,13 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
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
@@ -4510,6 +4966,9 @@ static int ext4_iomap_writeback_submit(struct iomap_writepage_ctx *wpc,
 				ioend->io_offset, ioend->io_size);
 		ioend->io_bio.bi_end_io = ext4_iomap_end_bio;
 		ioend->io_private = (void *)EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO;
+		atomic_inc(&ei->i_disksize_grow_io);
+		/* Pair with smp_rmb() in ext4_state_disksize_grow_active(). */
+		smp_mb__after_atomic();
 	}
 
 	/*
@@ -4561,6 +5020,39 @@ static void ext4_iomap_wb_submit_zeroed_eof(struct inode *inode,
 		filemap_flush_range(mapping, pstart, pstart + plen - 1);
 }
 
+static int ext4_iomap_writepages_check_failed(struct inode *inode,
+					      struct writeback_control *wbc)
+{
+	unsigned int blocksize = i_blocksize(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+	unsigned long state;
+	loff_t disksize, block_start, block_end;
+
+	if (likely(!ext4_state_disksize_failed(inode)))
+		return 0;
+
+	down_read(&EXT4_I(inode)->i_data_sem);
+	state = READ_ONCE(*ext4_inode_state_wait_word(inode));
+	disksize = EXT4_I(inode)->i_disksize;
+	up_read(&EXT4_I(inode)->i_data_sem);
+
+	if (!(state & (1UL << fbit)))
+		return 0;
+	if (!(state & (1UL << pbit)))
+		return -EIO;
+	if (WARN_ON_ONCE(IS_ALIGNED(disksize, blocksize)))
+		return 0;
+
+	block_start = round_down(disksize, blocksize);
+	block_end = block_start + blocksize;
+	if (wbc->range_cyclic || wbc->range_start != block_start ||
+	    wbc->range_end != block_end - 1)
+		return -EIO;
+
+	return 0;
+}
+
 static int ext4_iomap_writepages(struct address_space *mapping,
 				 struct writeback_control *wbc)
 {
@@ -4578,6 +5070,16 @@ static int ext4_iomap_writepages(struct address_space *mapping,
 	if (unlikely(ret))
 		return ret;
 
+	/*
+	 * While EXT4_STATE_DISKSIZE_GROW_FAILED is set, reject writeback
+	 * outside recovery of the failed EOF block itself so periodic
+	 * writeback or sync(2) cannot clear PG_dirty and leave unwritten
+	 * extents unconverted above the blocked i_disksize.
+	 */
+	ret = ext4_iomap_writepages_check_failed(inode, wbc);
+	if (unlikely(ret))
+		return ret;
+
 	/*
 	 * Submit the pending zeroed EOF block range if the entire
 	 * writeback range lies beyond it.
@@ -4594,6 +5096,12 @@ static int ext4_iomap_writepages(struct address_space *mapping,
 		return 0;
 	}
 
+	ret = ext4_iomap_writepages_check_failed(inode, wbc);
+	if (unlikely(ret)) {
+		ext4_writepages_up_read(sb, alloc_ctx);
+		return ret;
+	}
+
 	trace_ext4_writepages(inode, wbc);
 	ret = iomap_writepages(&wpc);
 	trace_ext4_writepages_result(inode, wbc, ret, nr - wbc->nr_to_write);
@@ -4903,12 +5411,23 @@ static int ext4_block_iomap_zero_range(struct inode *inode, loff_t from,
 		WARN_ON_ONCE(!inode_is_locked(inode) &&
 			!rwsem_is_locked(&inode->i_mapping->invalidate_lock));
 
+	if (zero_written) {
+		ret = ext4_disksize_failed_reserve(inode);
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
 	if (ret)
 		return ret;
 
+	if (zero_written && !ext4_state_disksize_grow_active(inode))
+		ext4_disksize_failed_clear(inode);
+
 	/*
 	 * TODO: The iomap does not distinguish between different types
 	 * of zeroing operations. So we always set zero_written whenever
@@ -4955,122 +5474,296 @@ static int ext4_block_zero_range(struct inode *inode,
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
 }
 
 /*
- * Submit and wait for the pending zeroed EOF block range to complete
- * if the given range [@offset, @end) fully covers it.  Must be called
- * outside the context of an active journal handle and hold the i_rwsem.
+ * Recover from a failed zeroed EOF block writeback.  Must be called with
+ * exclusive i_rwsem held, outside an active journal handle, and after
+ * draining in-flight DIO.
  */
-int ext4_iomap_sync_zeroed_eof(struct inode *inode, loff_t offset, loff_t end)
+int ext4_iomap_recover_zeroed_eof(struct inode *inode)
 {
-	loff_t pstart, plen;
+	struct ext4_inode_info *ei = EXT4_I(inode);
+	unsigned int blocksize = i_blocksize(inode);
+	loff_t pstart, block_start, block_end;
+	unsigned int plen;
+	bool did_zero = false, need_writeback = false;
+	bool is_hole_or_unwritten = false;
+	struct ext4_map_blocks map;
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
+	 * completion on the failed block while PENDING is clear so no
+	 * sibling-block ioend can block waiting for PENDING.
+	 */
+	filemap_fdatawait_range(inode->i_mapping, block_start, block_end - 1);
+	if (atomic_read_acquire(&ei->i_disksize_grow_io))
+		wait_var_event(&ei->i_disksize_grow_io,
+			       !atomic_read_acquire(&ei->i_disksize_grow_io));
+	if (!ext4_state_disksize_failed(inode)) {
+		if (!ext4_state_disksize_grow_active(inode))
+			ext4_disksize_failed_clear(inode);
+		return 0;
+	}
+
+	/*
+	 * If the failed block is still cached and uptodate, dirty only
+	 * that block without re-zeroing [i_disksize, block_end), so valid
+	 * user data written above i_disksize while PENDING was active is
+	 * preserved.  If the block is not cached/uptodate and is a hole or
+	 * unwritten extent on disk, no I/O is needed; otherwise reload and
+	 * zero the stale [pstart, block_end) tail.  ext4_iomap_recover_put_folio()
+	 * arms RECOVERING (PENDING + FAILED) before unlocking the dirty folio.
+	 */
+	ret = iomap_file_unshare(inode, block_start, blocksize,
+				 ext4_iomap_recover_unshare_next,
+				 &ext4_iomap_recover_write_ops);
+	if (ret == 0) {
+		need_writeback = true;
+	} else if (ret == -ENOENT) {
+		map.m_lblk = block_start >> inode->i_blkbits;
+		map.m_len = 1;
+		ret = ext4_map_blocks(NULL, inode, &map, 0);
+		if (ret < 0)
+			return ret;
+		if (ret == 0 || (map.m_flags & EXT4_MAP_UNWRITTEN)) {
+			ret = 0;
+			is_hole_or_unwritten = true;
+		} else {
+			ret = iomap_zero_range(inode, pstart, plen, &did_zero,
+					       ext4_iomap_recover_zero_next,
+					       &ext4_iomap_recover_zero_write_ops,
+					       NULL);
+			need_writeback = did_zero;
+		}
+	} else if (ret == -ENODATA) {
+		ret = 0;
+		is_hole_or_unwritten = true;
+	}
+	if (ret) {
+		ext4_iomap_fail_disksize_pending(inode);
 		return ret;
+	}
+
+	if (need_writeback) {
+		int err;
+
+		/*
+		 * Always wait for writeback on the failed block even if
+		 * filemap_fdatawrite_range() returns an error after
+		 * submitting the DISKSIZE_GROW_IO bio (e.g. a sibling block
+		 * error in a multi-block folio), before clearing PENDING.
+		 */
+		ret = filemap_fdatawrite_range(inode->i_mapping,
+					       block_start, block_end - 1);
+		err = filemap_fdatawait_range(inode->i_mapping,
+					      block_start, block_end - 1);
+		if (!ret)
+			ret = err;
+		if (ret) {
+			ext4_iomap_fail_disksize_pending(inode);
+			if (atomic_read_acquire(&ei->i_disksize_grow_io))
+				wait_var_event(&ei->i_disksize_grow_io,
+					       !atomic_read_acquire(&ei->i_disksize_grow_io));
+			return ret;
+		}
+		if (ext4_test_inode_state(inode,
+					  EXT4_STATE_DISKSIZE_GROW_PENDING)) {
+			ext4_iomap_fail_disksize_pending(inode);
+			return -EIO;
+		}
+		/* Pair with smp_mb__after_atomic() in writeback_submit(). */
+		smp_rmb();
+		if (atomic_read_acquire(&ei->i_disksize_grow_io))
+			wait_var_event(&ei->i_disksize_grow_io,
+				       !atomic_read_acquire(&ei->i_disksize_grow_io));
+		if (!ext4_state_disksize_failed(inode)) {
+			if (!ext4_state_disksize_grow_active(inode))
+				ext4_disksize_failed_clear(inode);
+			return 0;
+		}
+		ext4_iomap_fail_disksize_pending(inode);
+		return -EIO;
+	}
 
 	/*
-	 * The pending bit should have been cleared by the ioend worker,
-	 * which runs before the folio writeback flag is cleared.  The
-	 * caller holds i_rwsem, so no concurrent ext4_block_zero_eof()
-	 * can re-set it.
+	 * No recovery writeback bio is needed for a hole or clean evicted
+	 * unwritten extent, and PENDING was never armed.
 	 */
-	WARN_ON_ONCE(ext4_test_inode_state(inode,
-				EXT4_STATE_DISKSIZE_GROW_PENDING));
-	return 0;
+	if (is_hole_or_unwritten) {
+		ret = ext4_iomap_clear_failed_and_update_disksize(inode);
+		if (!ret && !ext4_state_disksize_grow_active(inode))
+			ext4_disksize_failed_clear(inode);
+		return ret;
+	}
+
+	return -EIO;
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
+				ext4_disksize_failed_clear(inode);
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
+		if (!ext4_state_disksize_grow_active(inode))
+			ext4_disksize_failed_clear(inode);
+		return 0;
+	}
 }
 
 /*
@@ -5117,19 +5810,16 @@ int ext4_block_zero_eof(struct inode *inode, loff_t from, loff_t end)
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
@@ -5244,6 +5934,12 @@ int ext4_update_disksize_before_punch(struct inode *inode, loff_t offset,
 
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
 
@@ -5524,15 +6220,14 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_inode_attach_jinode);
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
@@ -5564,9 +6259,16 @@ int ext4_truncate(struct inode *inode)
 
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
@@ -5631,6 +6333,13 @@ out_trace:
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
@@ -6702,6 +7411,17 @@ struct inode *__ext4_iget(struct super_block *sb, unsigned long ino,
 	/* Initialize the "no ACL's" state for the simple cases */
 	if (!ext4_test_inode_state(inode, EXT4_STATE_XATTR) && !ei->i_file_acl)
 		cache_no_acl(inode);
+	if (unlikely(atomic_read(&EXT4_SB(sb)->s_disksize_failed_count) > 0)) {
+		struct ext4_sb_info *sbi = EXT4_SB(sb);
+
+		if (xa_load(&sbi->s_disksize_failed_inodes, inode->i_ino)) {
+			if (ext4_inode_iomap_disksize_tracking(inode) &&
+			    !IS_ALIGNED(ei->i_disksize, i_blocksize(inode)))
+				ext4_iomap_mark_disksize_failed(inode);
+			else
+				ext4_disksize_failed_clear(inode);
+		}
+	}
 	unlock_new_inode(inode);
 	return inode;
 
@@ -7017,7 +7737,8 @@ static inline void ext4_set_inode_size(struct inode *inode, loff_t newsize)
 	up_write(&EXT4_I(inode)->i_data_sem);
 }
 
-static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize)
+static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize,
+			    bool *eof_zero_err)
 {
 	ext4_lblk_t old_lblk, new_lblk;
 	handle_t *handle;
@@ -7032,8 +7753,13 @@ static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize)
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
@@ -7060,26 +7786,40 @@ static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize)
 }
 
 static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
-			      loff_t newsize, int *orphan)
+			      loff_t newsize, int *orphan,
+			      bool *eof_zero_err)
 {
 	ext4_lblk_t start_lblk;
 	handle_t *handle;
-	int ret;
+	bool eof_zero_done = false;
+	int ret, err;
 
 	/* Do not change i_size. */
 	if (newsize == oldsize)
 		goto truncate;
 
+	if (ext4_inode_iomap_disksize_tracking(inode) &&
+	    !IS_ALIGNED(newsize, i_blocksize(inode))) {
+		ret = ext4_disksize_failed_reserve(inode);
+		if (ret)
+			return ret;
+	}
+
 	/* Shrink. */
 	handle = ext4_journal_start(inode, EXT4_HT_INODE, 3);
-	if (IS_ERR(handle))
+	if (IS_ERR(handle)) {
+		if (!ext4_state_disksize_grow_active(inode))
+			ext4_disksize_failed_clear(inode);
 		return PTR_ERR(handle);
+	}
 
 	if (ext4_handle_valid(handle)) {
 		ret = ext4_orphan_add(handle, inode);
 		*orphan = 1;
 		if (ret) {
 			ext4_journal_stop(handle);
+			if (!ext4_state_disksize_grow_active(inode))
+				ext4_disksize_failed_clear(inode);
 			return ret;
 		}
 	}
@@ -7092,7 +7832,7 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
 	 * Truncate the zeroed EOF block invalidates the pending disksize
 	 * update, so clear the disksize-grow-pending state.
 	 */
-	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	if (ext4_state_disksize_grow_blocked(inode) &&
 	    (newsize <= EXT4_I(inode)->i_disksize))
 		ext4_iomap_clear_disksize_pending(inode);
 
@@ -7101,9 +7841,11 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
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
@@ -7114,7 +7856,27 @@ truncate:
 	 * i_size didn't change to truncate possible preallocated blocks.
 	 */
 	truncate_pagecache(inode, newsize);
-	return ext4_truncate(inode);
+	ret = __ext4_truncate(inode, eof_zero_err, &eof_zero_done);
+	if (ret) {
+		if (newsize != oldsize && !eof_zero_done)
+			goto err_restore_failed;
+		return ret;
+	}
+	if (!ext4_state_disksize_grow_active(inode))
+		ext4_disksize_failed_clear(inode);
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
+	if (!ext4_state_disksize_grow_active(inode))
+		ext4_disksize_failed_clear(inode);
+	return ret;
 }
 
 /*
@@ -7215,6 +7977,9 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (attr->ia_valid & ATTR_SIZE) {
 		loff_t oldsize = inode->i_size;
 		int shrink = (attr->ia_size < inode->i_size);
+		bool dio_waited = false;
+		bool retried_failed = false;
+		bool eof_zero_err;
 
 		if (!(ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))) {
 			struct ext4_sb_info *sbi = EXT4_SB(inode->i_sb);
@@ -7249,13 +8014,18 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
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
@@ -7264,15 +8034,75 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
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
@@ -7833,6 +8663,10 @@ int ext4_change_inode_journal_flag(struct inode *inode, int val)
 	/* Wait for all existing dio workers */
 	inode_dio_wait(inode);
 
+	err = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+	if (err)
+		return err;
+
 	/*
 	 * Before flushing the journal and switching inode's aops, we have
 	 * to flush all dirty data the inode has. There can be outstanding
@@ -7847,6 +8681,10 @@ int ext4_change_inode_journal_flag(struct inode *inode, int val)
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
index 83630cd..c6f2ca5 100644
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
@@ -654,9 +667,16 @@ static int ext4_ioctl_setflags(struct inode *inode,
 	if (S_ISREG(inode->i_mode) && !IS_IMMUTABLE(inode) &&
 	    (flags & EXT4_IMMUTABLE_FL)) {
 		inode_dio_wait(inode);
+		err = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		if (err)
+			goto flags_out;
 		err = filemap_write_and_wait(inode->i_mapping);
 		if (err)
 			goto flags_out;
+		if (ext4_state_disksize_grow_active(inode)) {
+			err = -EIO;
+			goto flags_out;
+		}
 	}
 
 	handle = ext4_journal_start(inode, EXT4_HT_INODE, 1);
diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 059827b..ebe07b0 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -565,59 +565,108 @@ void ext4_bio_write_folio(struct ext4_io_submit *io, struct folio *folio,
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
+		if (!(state & (1UL << pbit)))
+			return -EIO;
+		if (pos < round_up(disksize, blocksize))
+			return (state & (1UL << fbit)) ? -EIO : 0;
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
+	 * i_data_sem.  Keep i_data_sem held across ext4_mark_iloc_dirty() so
+	 * a failure rolls back i_disksize before any concurrent reader or
+	 * ioend can observe the advanced value.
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
+		 * conversion past a failed/recovering i_disksize boundary.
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
@@ -632,14 +681,21 @@ static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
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
+		ret = ext4_mark_iloc_dirty(handle, inode, &iloc);
+		if (ret)
+			WRITE_ONCE(ei->i_disksize, old_disksize);
+	} else {
+		brelse(iloc.bh);
 	}
 	up_write(&ei->i_data_sem);
-	ret = ext4_mark_inode_dirty(handle, inode);
+
 	if (ret)
 		EXT4_ERROR_INODE_ERR(inode, -ret, "Failed to mark inode dirty");
 
@@ -673,8 +729,11 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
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
@@ -690,8 +749,16 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 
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
@@ -711,6 +778,34 @@ out_err:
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
+		if (atomic_sub_and_test(nr, &ei->i_disksize_grow_io))
+			wake_up_var(&ei->i_disksize_grow_io);
+	}
 	iomap_finish_ioends(ioend, ret);
 }
 
@@ -751,8 +846,12 @@ void ext4_iomap_end_bio(struct bio *bio)
 	 * state set in ext4_block_zero_eof() and wake up all waiters
 	 * that will update the inode i_disksize.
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
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664..2292582 100644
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
@@ -1551,10 +1553,9 @@ static void ext4_destroy_inode(struct inode *inode)
 
 	if (!(EXT4_SB(inode->i_sb)->s_mount_state & EXT4_ERROR_FS) &&
 	    !ext4_emergency_state(inode->i_sb) &&
-	    WARN_ON_ONCE(ext4_test_inode_state(inode,
-				EXT4_STATE_DISKSIZE_GROW_PENDING)))
+	    WARN_ON_ONCE(ext4_state_disksize_grow_active(inode)))
 		ext4_msg(inode->i_sb, KERN_ERR,
-			 "Inode %llu (%p): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!",
+			 "Inode %llu (%p): disksize grow state not cleared!",
 			 inode->i_ino, EXT4_I(inode));
 }
 
@@ -4463,6 +4464,7 @@ static void ext4_free_sbi(struct ext4_sb_info *sbi)
 	if (!sbi)
 		return;
 
+	xa_destroy(&sbi->s_disksize_failed_inodes);
 	kfree(sbi->s_blockgroup_lock);
 	fs_put_dax(sbi->s_daxdev, NULL);
 	kfree(sbi);
@@ -4476,6 +4478,9 @@ static struct ext4_sb_info *ext4_alloc_sbi(struct super_block *sb)
 	if (!sbi)
 		return NULL;
 
+	xa_init(&sbi->s_disksize_failed_inodes);
+	atomic_set(&sbi->s_disksize_failed_count, 0);
+
 	sbi->s_daxdev = fs_dax_get_by_bdev(sb->s_bdev, &sbi->s_dax_part_off,
 					   NULL, NULL);
 
-- 
2.50.1 (Apple Git-155)

