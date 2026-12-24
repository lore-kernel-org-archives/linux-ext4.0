Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098846;
	b=OhgUVv+xNcwFR6JoesX8lVKq1iYeZbSR/xCTVYFX47g09mwQ1PtmHY2McZl9nis3S0sI
	 a09ZzySvW8+G5LGNL7H7tsdk4jVj4j7xTaGM/JeDBjpzADd5oIKuexHyT4ElNHeqK4Dr2
	 WLu3zJf8CpRmOQf56fTbZTWmRNttegdPa73aQTAmekfy8Zc9zXHYLE9xuMkb6PweVhr2K
	 xIUYk4lvk3vPR33MZNlfcXKeGMvur3AKxKVlVbQXBlKPWh0xBWKwuG6E/aVn3uR4BgmLB
	 5o2YfK5izytWc+kXXss1wbc8k2RwA4Wn0iLQQQIJVbTJVtA2pLlaqu5pOxz36fVJQcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qhe/4us+djAtLGMXFvfjmXbrow7lWCp2t2TBfMY+1C0=;
	b=pe72JMYukN5Vdw/ACJh+5s1IChdNoh6+iATuEDMMOLPrVnG42dmglSwkOqDbanF80U9/
	 s1y+xggTQCQgR8kjnpdobmxU9e1aAgkL5JDX6aqLEcOy05nnk3Nao+HmhCig5IaUe2WpS
	 rGwgLaP2N5R5XWT9vXs0bteuIHeSNy7Ld1pmGap4zOSeuHpOGKlFi3V47m+gAAMDuda15
	 FMfOzNDyfpAdJ27s8h2f95tZo6m7464C3nhKuBuTUIsFsVQcyOEl4iSv2vPbShpsbp9cE
	 EqCNUq4Z4G/8tR2rTQUE0lm5eD+W7Qi4BEuZPlPBvBsu5ETnSmBlVKw+ArFQGMMWDrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfrVHuKY;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E550606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 07:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E550606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfrVHuKY
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so1070081b3a.0
        for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 23:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798098844; x=1798703644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qhe/4us+djAtLGMXFvfjmXbrow7lWCp2t2TBfMY+1C0=;
        b=zfrVHuKYsm2JOmEBmPk/NYKTZlvQuliU+S2J1zD80XUN7lj1ItYEseNmj3Ey3Fh8Fm
         2zwvtneO/pnfX8/FkOXts5YdyGrgFvMk9v5AsaT9hAUMfR6rgjLNdy1HeqEmSxM2WTEa
         11/6u+cB41mgF9unFEVYvtPzGcTD/Pxqs8v8cJehrkijuEb0Z0rXCJShBeecOJCbNcEc
         KhxpORpKr5lKzXZRjgh3VBXbbTWEaQ8vP50TtapgfaUn7NTIRlQOjRidZl/8sgIke+SY
         Pr/HEFhfxK6SbXkjttpMg2LP9a/c7cq0/TzfE4qb2ZSQWqBRb5ksp/9aab1R/wIz0Cbb
         LSnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098844; x=1798703644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qhe/4us+djAtLGMXFvfjmXbrow7lWCp2t2TBfMY+1C0=;
        b=adpXJpL0887B+RPUYAU2rnCfr0H04S/XaNCPOT1pQkMQWi39/XU90hfPFj5myq8SAG
         uVnoo5m1BGQqLCzvSTHSSAyL7nbioQjnefyXxtGKyDdT3XlzwlIeo9KBQYlc6cBnJCm1
         sM15j4rgdOzyZQwhOB/gQmLMFcdWPMAcaZgEliFWYpW7xGC62GXdkrcT8+6hFvMviUJK
         3JZUKZFFiscZxXbP87x+73dFYva8OqGoB6N955BsSgYjTLF1/ThOBE1cRk1N4M2IYtxA
         dgPAqzB87+sdydEhqsDdJ9ULUwLPGu9AeDZ7LPrIcwkplZ1X8oZgSEZvW1TVZsN5eEye
         3yqg==
X-Forwarded-Encrypted: i=1; AL+hErErwVXlPnNYAfZbNPNj4U5VC3s0YfLU297OXrjuxOduXG9pRI9VT+71oop8yZ1W25ie93t3uf2AddO6@vger.kernel.org
X-Gm-Message-State: AB4q+uH2VT/S5aWtwnkYd1qKWOh1IDnhm6eu2NVDAp5VXrfUwGnO5MmV
	0awDKLjvGNUAVI9VKJYe8ZX614C5SvkGzMXFTUWDOyH52eGsR9bDAVJG
X-Gm-Gg: AZFdTZfe9zXQpFjj0oBbRcA0SCIKdldWScBOwEtHek3q8c+BfRhBpze5WATpEJdaFNf
	Z53dgCv6UHFp6XcbUeYoKbks82BVUtWtj7WH+iNTgiqWonDU7Vu2vCqhqKFEMVtyFRkUHoAtZJH
	DsRRuw8vA7IZAUYwlhfneDNXbRTkUBgsFYa1ijbwyBWT1YFleFv5wMnaVUkLvOro7zCc2l3aQIb
	yy5muJMzM8inZqmoaAS4TxW9rwLDNFhA0e+9txN23CKBsTSq3VPExErYjntN980g43lqm/U4B5V
	ZeOaJxi70QkK1BWohrABe17OD3dAuSVjhXqdGvFo//imGBPhR2t1ZZ67MSAywUEOtgTPLHfczOY
	dDG7SGHvh1GlDXS8ZanDvyETahO4ePId6yCk7GWr7gvVwOT64+MmcxT7aI3e2RmseZKxr7hxkH3
	ftvpT+14Nwb89zSa9P9g2RZCFuRlmJ5HQ3k1q4i54haZwXM6IetuVOi6ADdDMad9M6WNxPAovVw
	JI8cTQcs86AX6AR8Jd0soAguiYLMwPRQ9O1VTihCK9DqHeQkDUxI6Ue1azk3MWIKue/m48xbknK
	NmUvCkKiaYIAjPfY1BpG53RT3ppOcmzRaI9CC0cXX6r1ZrbVwRfaDp8mkH9ddybRYDpr9IOh2ce
	pZCDiZ9YLx5PxOiA=
X-Received: by 2002:a05:6a00:1704:b0:8e4:dc51:fbe6 with SMTP id d2e1a72fcca58-8f274e081f5mr6482862b3a.37.1798098843984;
        Wed, 23 Dec 2026 23:54:03 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbd3sm12417814b3a.54.2026.12.23.23.54.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 23:54:03 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7] ext4: keep disksize grow blocked on failed zeroed EOF writeback
Date: Thu, 24 Dec 2026 15:53:59 +0800
Message-ID: <20261224075359.57122-1-zhuruofan.zrf@alibaba-inc.com>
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
  - PENDING (1, 0): healthy async zeroed EOF writeback pending.
  - FAILED (0, 1): zeroed EOF writeback failed; i_disksize growth and
    unwritten extent conversion beyond i_disksize are blocked, and
    arbitrary writeback of the blocked block does not tag
    EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO or clear FAILED.  Page-cache
    read/write/zero and direct I/O mapping paths reject ranges
    overlapping the failed block with -EIO so an evicted failed block
    cannot be reloaded from disk with stale tail bytes.
  - RECOVERING (1, 1): entered exclusively by
    ext4_iomap_recover_zeroed_eof() under exclusive i_rwsem after
    draining in-flight DIO and prior writeback on the failed block.
    RECOVERING is armed in the .put_folio callback while holding the
    locked, writeback-free, dirty EOF folio so no sibling block in a
    multi-block folio can enter writeback without DISKSIZE_GROW_IO and
    deadlock the ioend worker on PENDING before PG_writeback clears.
    If metadata completion in ext4_iomap_finish_ioend() fails after a
    successful bio cleared PENDING/FAILED, rollback of any uncommitted
    i_disksize advance and re-arming FAILED (only when i_disksize stays
    unaligned below i_size inside the ioend block) happen atomically
    under a single i_data_sem write lock before iomap_finish_ioends().

When recovering, preserve any valid buffered data written above
i_disksize while PENDING was active by dirtying only the single failed
block in an already-cached uptodate folio via iomap_file_unshare() with
a cache-only get_folio hook; if the block is not cached/uptodate and
lies on a hole or unwritten extent, skip zeroing and update i_disksize
directly via ext4_reserve_inode_write() / ext4_mark_iloc_dirty() while
atomically clearing FAILED alongside advancing i_disksize under
i_data_sem.  Otherwise reload and zero [i_disksize, block_end).

All operations that extend i_disksize, zero EOF, punch or zero the
failed block, or fsync recover FAILED before modifying mappings,
flushing dirty data above i_disksize, or zeroing a new EOF block.  Add
IOMAP_DIO_NOSYNC and an optional iomap_dio_ops->write_sync hook so
ext4_dio_write_iter() always releases i_rwsem before write-path sync
(including on IS_SYNC inodes) while preserving IOMAP_DIO_WRITE_THROUGH
FUA on non-extending O_DSYNC writes, and split ext4_sync_file() into
__ext4_sync_file(..., sb_write_held) / ext4_write_sync() so external
fsync acquires mnt_want_write_file() (SB_FREEZE_WRITE) before
inode_lock() while VFS/async write paths that already hold
SB_FREEZE_WRITE skip recursive freeze protection.  Extending direct I/O
writes starting beyond an unaligned i_size also zero and sync the old
EOF tail so live inode eviction after a failed unaligned truncate
shrink cannot expose stale tail bytes.  ext4_truncate_down() recovers
FAILED on same-size truncate and restores FAILED on error for unaligned
shrinks.

Healthy EXT4_STATE_DISKSIZE_GROW_PENDING retains its async behavior for
buffered writes, fallocate, truncate, and non-extending direct I/O
without taking i_data_sem on unrelated DIO mappings, calling
inode_dio_wait() on extending/same-size truncate, or failing racing
ioends spuriously.

Fixes: 53fe71a6bcad ("ext4: submit and wait for pending disksize-grow I/O on writeback")
Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or error")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
Changes since v6:
- Recover FAILED in ext4_sync_file() before the initial
  file_write_and_wait_range() so dirty blocks above i_disksize are not
  flushed to -EIO and left with unconverted unwritten extents.
- Add IOMAP_DIO_NOSYNC and iomap_dio_ops->write_sync, release i_rwsem
  before iomap_dio_complete() / ext4_write_sync() in
  ext4_dio_write_iter() (covering O_SYNC/O_DSYNC and IS_SYNC inodes),
  and replace trylocks in ext4_sync_file() with mnt_want_write_file()
  before inode_lock() (skipped via ext4_write_sync() when VFS/async I/O
  already holds SB_FREEZE_WRITE).
- Avoid multi-block folio AB-BA deadlock in
  ext4_iomap_recover_zeroed_eof() by arming RECOVERING (PENDING +
  FAILED) inside .put_folio while holding the locked, writeback-free,
  dirty EOF folio, and skipping iomap_zero_range() when an evicted
  failed block is a hole or unwritten extent.
- Restore FAILED on error in ext4_truncate_down() for unaligned shrinks
  and recover FAILED instead of clearing it on same-size truncate.
- Reserve the inode buffer before touching i_data_sem in
  ext4_iomap_clear_failed_and_update_disksize() and
  ext4_iomap_wb_update_disksize(), clearing FAILED atomically with
  advancing i_disksize and avoiding holding i_data_sem across
  ext4_mark_inode_dirty() I/O.
- Combine i_disksize rollback and FAILED re-arming under one i_data_sem
  write lock in ext4_iomap_finish_ioend(), drop the IOMAP_IOEND_UNWRITTEN
  re-arm condition that raced with concurrent ext4_truncate_down(),
  distinguish healthy PENDING from FAILED/RECOVERING (retrying after
  journal stop on racing healthy PENDING instead of failing with -EIO),
  and consolidate blocked/pending checks to eliminate redundant
  i_data_sem acquisitions.
- Check only EXT4_STATE_DISKSIZE_GROW_FAILED in
  ext4_iomap_check_dio_blocked() so healthy PENDING preserves the
  lockless extent status fast path for unrelated DIO.
- Zero and sync unaligned old EOF tails on sparse extending direct I/O
  writes in ext4_dio_write_checks() and warn/clear FAILED on live inode
  eviction in ext4_evict_inode().
- Avoid calling inode_dio_wait() in ext4_setattr() during healthy
  PENDING, retrying outside invalidate_lock if PENDING transitions to
  FAILED before truncate runs.
 fs/ext4/ext4.h        |  31 +-
 fs/ext4/extents.c     |   8 +
 fs/ext4/file.c        | 115 ++++++-
 fs/ext4/fsync.c       |  96 +++++-
 fs/ext4/inode.c       | 680 +++++++++++++++++++++++++++++++++++++++---
 fs/ext4/ioctl.c       |   6 +
 fs/ext4/page-io.c     | 208 +++++++++----
 fs/iomap/direct-io.c  |  10 +-
 include/linux/iomap.h |   7 +
 9 files changed, 1043 insertions(+), 118 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181..29bb095 100644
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
@@ -3081,6 +3083,7 @@ extern loff_t ext4_get_htree_eof_test(struct file *filp);
 
 /* fsync.c */
 extern int ext4_sync_file(struct file *, loff_t, loff_t, int);
+ssize_t ext4_write_sync(struct kiocb *iocb, ssize_t count);
 
 /* hash.c */
 extern int ext4fs_dirhash(const struct inode *dir, const char *name, int len,
@@ -3312,11 +3315,16 @@ extern int ext4_chunk_trans_extent(struct inode *inode, int nrblocks);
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
+int ext4_iomap_failed_affects_range(struct inode *inode, loff_t offset,
+				    loff_t len, bool nowait);
 extern int ext4_block_zero_eof(struct inode *inode, loff_t from, loff_t end);
 
 #define EXT4_PARTIAL_ZERO_START	0x1
@@ -3831,6 +3839,23 @@ do {								\
 #define EXT4_FREECLUSTERS_WATERMARK 0
 #endif
 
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
 /*
  * Update i_disksize. Requires i_rwsem to avoid races with truncate.
  *
@@ -3846,7 +3871,7 @@ static inline void ext4_update_i_disksize(struct inode *inode, loff_t newsize)
 		     !inode_is_locked(inode));
 	down_write(&EXT4_I(inode)->i_data_sem);
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_state_disksize_grow_blocked(inode))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 	up_write(&EXT4_I(inode)->i_data_sem);
 }
@@ -3856,7 +3881,7 @@ static inline void __ext4_set_i_disksize(struct inode *inode, loff_t newsize)
 	WARN_ON_ONCE(!rwsem_is_locked(&EXT4_I(inode)->i_data_sem));
 
 	if (newsize < EXT4_I(inode)->i_disksize ||
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_state_disksize_grow_blocked(inode))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 }
 
@@ -3887,7 +3912,7 @@ static inline int ext4_update_inode_size(struct inode *inode, loff_t newsize)
 		changed = 1;
 	}
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING)) {
+	    !ext4_state_disksize_grow_blocked(inode)) {
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 		changed |= 2;
 	}
diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b026..0127170 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4671,6 +4671,14 @@ static int ext4_alloc_file_blocks(struct file *file, loff_t offset, loff_t len,
 	credits = ext4_chunk_trans_blocks(inode, len_lblk);
 	depth = ext_depth(inode);
 
+	if (ext4_state_disksize_failed(inode) &&
+	    (new_size ||
+	     ext4_iomap_failed_affects_range(inode, offset, len, false) > 0)) {
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			return ret;
+	}
+
 	/*
 	 * Zero to the end of the block containing i_size.
 	 * Loading the eof block back before it is converted to unwritten
diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index fbe5572..ebbd95b 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -311,6 +311,21 @@ static ssize_t ext4_write_checks(struct kiocb *iocb, struct iov_iter *from)
 	if (count <= 0)
 		return count;
 
+	if (ext4_state_disksize_failed(inode)) {
+		ret = ext4_iomap_failed_affects_range(inode, iocb->ki_pos,
+						      count,
+						      iocb->ki_flags & IOCB_NOWAIT);
+		if (ret < 0)
+			return ret;
+		if (ret > 0) {
+			if (iocb->ki_flags & IOCB_NOWAIT)
+				return -EAGAIN;
+			ret = ext4_iomap_recover_zeroed_eof(inode);
+			if (ret)
+				return ret;
+		}
+	}
+
 	ret = kiocb_modified(iocb);
 	if (ret)
 		return ret;
@@ -385,7 +400,7 @@ out:
 	inode_unlock(inode);
 	if (unlikely(ret <= 0))
 		return ret;
-	return generic_write_sync(iocb, ret);
+	return ext4_write_sync(iocb, ret);
 }
 
 static ssize_t ext4_handle_inode_extension(struct inode *inode, loff_t offset,
@@ -488,6 +503,7 @@ static int ext4_dio_write_end_io(struct kiocb *iocb, ssize_t size,
 
 static const struct iomap_dio_ops ext4_dio_write_ops = {
 	.end_io = ext4_dio_write_end_io,
+	.write_sync = ext4_write_sync,
 };
 
 /*
@@ -524,10 +540,13 @@ static ssize_t ext4_dio_write_checks(struct kiocb *iocb, struct iov_iter *from,
 {
 	struct file *file = iocb->ki_filp;
 	struct inode *inode = file_inode(file);
-	loff_t offset;
+	loff_t offset, old_size;
 	size_t count;
 	ssize_t ret;
 	bool needs_zeroing = false;
+	bool blocked_eof = false;
+	bool sync_eof = false;
+	bool zero_eof = false;
 
 restart:
 	ret = ext4_generic_write_checks(iocb, from);
@@ -536,8 +555,27 @@ restart:
 
 	offset = iocb->ki_pos;
 	count = ret;
+	old_size = i_size_read(inode);
 
 	*extend = ext4_extending_io(inode, offset, count);
+	if (ext4_state_disksize_failed(inode)) {
+		if (*extend || iocb_is_dsync(iocb)) {
+			blocked_eof = true;
+		} else {
+			ret = ext4_iomap_failed_affects_range(inode, offset,
+							      count,
+							      iocb->ki_flags & IOCB_NOWAIT);
+			if (ret < 0)
+				goto out;
+			blocked_eof = ret > 0;
+		}
+	} else {
+		blocked_eof = false;
+	}
+	sync_eof = *extend && ext4_state_disksize_grow_blocked(inode);
+	zero_eof = *extend && ext4_inode_buffered_iomap(inode) &&
+		   !ext4_verity_in_progress(inode) && offset > old_size &&
+		   !IS_ALIGNED(old_size, i_blocksize(inode));
 
 	/*
 	 * For unaligned writes, check whether partial block zeroing will be
@@ -552,7 +590,7 @@ restart:
 
 	/* Determine whether we need to upgrade to an exclusive lock. */
 	if (*ilock_shared &&
-	    (!IS_NOSEC(inode) || *extend || needs_zeroing)) {
+	    (!IS_NOSEC(inode) || *extend || needs_zeroing || blocked_eof)) {
 		if (iocb->ki_flags & IOCB_NOWAIT) {
 			ret = -EAGAIN;
 			goto out;
@@ -587,6 +625,44 @@ restart:
 		*dio_flags = IOMAP_DIO_FORCE_WAIT;
 	}
 
+	if (blocked_eof || sync_eof || zero_eof) {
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
+		if (zero_eof) {
+			unsigned int blocksize = i_blocksize(inode);
+
+			ret = ext4_block_zero_eof(inode, old_size, offset);
+			if (ret)
+				goto out;
+			if (ext4_state_disksize_grow_blocked(inode)) {
+				ret = ext4_iomap_sync_zeroed_eof(inode, 0,
+								 LLONG_MAX);
+			} else {
+				loff_t bstart = round_down(old_size, blocksize);
+				loff_t bend = bstart + blocksize - 1;
+
+				ret = filemap_write_and_wait_range(inode->i_mapping,
+								   bstart,
+								   bend);
+			}
+			if (ret)
+				goto out;
+		}
+	}
+
 	ret = kiocb_modified(iocb);
 	if (ret < 0)
 		goto out;
@@ -602,6 +678,7 @@ out:
 
 static ssize_t ext4_dio_write_iter(struct kiocb *iocb, struct iov_iter *from)
 {
+	struct iomap_dio *dio = NULL;
 	ssize_t ret;
 	handle_t *handle;
 	struct inode *inode = file_inode(iocb->ki_filp);
@@ -673,8 +750,26 @@ static ssize_t ext4_dio_write_iter(struct kiocb *iocb, struct iov_iter *from)
 			goto out;
 	}
 
-	ret = iomap_dio_rw(iocb, from, ext4_iomap_next, &ext4_dio_write_ops,
-			   dio_flags, NULL, 0);
+	if (extend) {
+		/*
+		 * Defer O_SYNC/O_DSYNC/IS_SYNC synchronization until after
+		 * i_rwsem is dropped so ext4_sync_file() can take i_rwsem
+		 * without self-deadlocking.
+		 */
+		dio_flags |= IOMAP_DIO_NOSYNC;
+	}
+
+	dio = __iomap_dio_rw(iocb, from, ext4_iomap_next, &ext4_dio_write_ops,
+			     dio_flags, NULL, 0);
+	if (IS_ERR_OR_NULL(dio)) {
+		ret = PTR_ERR_OR_ZERO(dio);
+		dio = NULL;
+	} else if (extend) {
+		ret = iomap_dio_complete(dio);
+		dio = NULL;
+	} else {
+		ret = 0;
+	}
 	if (ret == -ENOTBLK)
 		ret = 0;
 	if (extend) {
@@ -693,6 +788,14 @@ out:
 		inode_unlock_shared(inode);
 	else
 		inode_unlock(inode);
+	if (extend) {
+		if (ret > 0)
+			ret = ext4_write_sync(iocb, ret);
+	} else if (dio) {
+		ret = iomap_dio_complete(dio);
+		if (ret == -ENOTBLK)
+			ret = 0;
+	}
 
 	if (ret >= 0 && iov_iter_count(from)) {
 		ssize_t err;
@@ -787,7 +890,7 @@ ext4_dax_write_iter(struct kiocb *iocb, struct iov_iter *from)
 out:
 	inode_unlock(inode);
 	if (ret > 0)
-		ret = generic_write_sync(iocb, ret);
+		ret = ext4_write_sync(iocb, ret);
 	return ret;
 }
 #endif
diff --git a/fs/ext4/fsync.c b/fs/ext4/fsync.c
index 2999c2c..2230390 100644
--- a/fs/ext4/fsync.c
+++ b/fs/ext4/fsync.c
@@ -25,6 +25,7 @@
 
 #include <linux/time.h>
 #include <linux/fs.h>
+#include <linux/mount.h>
 #include <linux/sched.h>
 #include <linux/writeback.h>
 #include <linux/blkdev.h>
@@ -114,18 +115,35 @@ static int ext4_fsync_journal(struct inode *inode, bool datasync,
 	return ext4_fc_commit(journal, commit_tid);
 }
 
-/*
- * akpm: A new design for ext4_sync_file().
- *
- * This is only called from sys_fsync(), sys_fdatasync() and sys_msync().
- * There cannot be a transaction open by this task.
- * Another task could have dirtied this inode.  Its data can be in any
- * state in the journalling system.
- *
- * What we do is just kick off a commit and wait on it.  This will snapshot the
- * inode to disk.
- */
-int ext4_sync_file(struct file *file, loff_t start, loff_t end, int datasync)
+static int ext4_sync_recover_zeroed_eof(struct file *file, struct inode *inode,
+					bool sb_write_held)
+{
+	int ret;
+
+	if (!sb_write_held) {
+		if (!file->f_path.mnt || mnt_want_write_file(file))
+			return -EIO;
+	}
+
+	inode_lock(inode);
+	if (!ext4_state_disksize_failed(inode)) {
+		ret = 0;
+	} else if (ext4_emergency_state(inode->i_sb) ||
+		   sb_rdonly(inode->i_sb)) {
+		ret = -EIO;
+	} else {
+		inode_dio_wait(inode);
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+	}
+	inode_unlock(inode);
+
+	if (!sb_write_held)
+		mnt_drop_write_file(file);
+	return ret;
+}
+
+static int __ext4_sync_file(struct file *file, loff_t start, loff_t end,
+			    int datasync, bool sb_write_held)
 {
 	int ret = 0, err;
 	bool needs_barrier = false;
@@ -142,9 +160,21 @@ int ext4_sync_file(struct file *file, loff_t start, loff_t end, int datasync)
 	if (sb_rdonly(inode->i_sb))
 		goto out;
 
+	if (ext4_inode_buffered_iomap(inode) &&
+	    ext4_state_disksize_failed(inode)) {
+		ret = ext4_sync_recover_zeroed_eof(file, inode, sb_write_held);
+		if (ret)
+			goto out;
+	}
+
 	ret = file_write_and_wait_range(file, start, end);
 	if (ret)
 		goto out;
+	if (unlikely(ext4_inode_buffered_iomap(inode) &&
+		     ext4_state_disksize_failed(inode))) {
+		ret = -EIO;
+		goto out;
+	}
 
 	if (!EXT4_SB(inode->i_sb)->s_journal) {
 		ret = ext4_fsync_nojournal(file, start, end, datasync,
@@ -174,3 +204,45 @@ out:
 	trace_ext4_sync_file_exit(inode, ret);
 	return ret;
 }
+
+/*
+ * akpm: A new design for ext4_sync_file().
+ *
+ * This is only called from sys_fsync(), sys_fdatasync() and sys_msync().
+ * There cannot be a transaction open by this task.
+ * Another task could have dirtied this inode.  Its data can be in any
+ * state in the journalling system.
+ *
+ * What we do is just kick off a commit and wait on it.  This will snapshot the
+ * inode to disk.
+ */
+int ext4_sync_file(struct file *file, loff_t start, loff_t end, int datasync)
+{
+	return __ext4_sync_file(file, start, end, datasync, false);
+}
+
+/*
+ * Write-path O_SYNC/O_DSYNC synchronization helper used when VFS or async I/O
+ * already holds SB_FREEZE_WRITE (file_start_write() / kiocb_start_write()),
+ * avoiding recursive SB_FREEZE_WRITE acquisition on recovery.
+ */
+ssize_t ext4_write_sync(struct kiocb *iocb, ssize_t count)
+{
+	if (iocb_is_dsync(iocb)) {
+		struct file *file = iocb->ki_filp;
+		struct inode *inode = file->f_mapping->host;
+		int datasync = (iocb->ki_flags & IOCB_SYNC) ? 0 : 1;
+		int ret;
+
+		if (!datasync && (inode_state_read_once(inode) & I_DIRTY_TIME))
+			mark_inode_dirty_sync(inode);
+		ret = __ext4_sync_file(file, iocb->ki_pos - count,
+				       iocb->ki_pos - 1, datasync, true);
+		if (ret)
+			return ret;
+	} else if (iocb->ki_flags & IOCB_DONTCACHE) {
+		filemap_dontcache_kick_writeback(iocb->ki_filp->f_mapping);
+	}
+
+	return count;
+}
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b0..7b8568f 100644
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
+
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
@@ -192,6 +292,116 @@ unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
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
+int ext4_iomap_failed_affects_range(struct inode *inode,
+				    loff_t offset, loff_t len, bool nowait)
+{
+	unsigned int blocksize = i_blocksize(inode);
+	loff_t disksize, start;
+	bool failed;
+
+	if (!ext4_inode_buffered_iomap(inode) || len <= 0 ||
+	    !ext4_state_disksize_failed(inode))
+		return 0;
+
+	if (nowait) {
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
+	if (offset >= start || len > start - offset)
+		return 1;
+	return 0;
+}
+
+static int ext4_iomap_check_dio_blocked(struct inode *inode, loff_t offset,
+					loff_t length, unsigned int flags)
+{
+	unsigned int blocksize = i_blocksize(inode);
+	loff_t disksize, start, end;
+	bool failed;
+
+	if (!ext4_inode_buffered_iomap(inode) || length <= 0 ||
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
+	end = start + blocksize;
+	if (offset >= end || (offset < start && length <= start - offset))
+		return 0;
+
+	return -EIO;
+}
+
 static inline int ext4_begin_ordered_truncate(struct inode *inode,
 					      loff_t new_size)
 {
@@ -260,6 +470,13 @@ void ext4_evict_inode(struct inode *inode)
 		if (unlikely(!ext4_emergency_state(inode->i_sb) &&
 		    mapping_tagged(&inode->i_data, PAGECACHE_TAG_DIRTY)))
 			ext4_warning_inode(inode, "data will be lost");
+		if (ext4_inode_buffered_iomap(inode) &&
+		    ext4_state_disksize_failed(inode)) {
+			if (!ext4_emergency_state(inode->i_sb))
+				ext4_warning_inode(inode,
+						   "evicting inode with failed zeroed EOF writeback");
+			ext4_iomap_clear_disksize_pending(inode);
+		}
 
 		truncate_inode_pages_final(&inode->i_data);
 		goto no_delete;
@@ -4026,6 +4243,13 @@ int ext4_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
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
@@ -4181,6 +4405,8 @@ static int ext4_iomap_buffered_read_begin(struct inode *inode, loff_t offset,
 
 	if (unlikely(ext4_forced_shutdown(inode->i_sb)))
 		return -EIO;
+	if (ext4_iomap_failed_range_overlap(inode, offset, length))
+		return -EIO;
 
 	/* Inline data support is not yet available. */
 	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
@@ -4207,6 +4433,8 @@ static int ext4_iomap_buffered_do_write_begin(struct inode *inode,
 	ret = ext4_emergency_state(inode->i_sb);
 	if (unlikely(ret))
 		return ret;
+	if (ext4_iomap_failed_range_overlap(inode, offset, length))
+		return -EIO;
 
 	/* Inline data and non-extent are not supported. */
 	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
@@ -4294,9 +4522,10 @@ static int ext4_iomap_buffered_da_write_end(struct inode *inode, loff_t offset,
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
@@ -4307,6 +4536,9 @@ static int ext4_iomap_zero_begin(struct inode *inode,
 	ret = ext4_emergency_state(inode->i_sb);
 	if (unlikely(ret))
 		return ret;
+	if (!allow_failed &&
+	    ext4_iomap_failed_range_overlap(inode, offset, length))
+		return -EIO;
 
 	if (WARN_ON_ONCE(!(flags & IOMAP_ZERO)))
 		return -EINVAL;
@@ -4350,7 +4582,121 @@ again:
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
+static struct folio *ext4_iomap_recover_zero_get_folio(struct iomap_iter *iter,
+						       loff_t pos,
+						       unsigned int len)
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
+static const struct iomap_write_ops ext4_iomap_recover_write_ops = {
+	.get_folio = ext4_iomap_recover_get_folio,
+	.put_folio = ext4_iomap_recover_put_folio,
+	.iomap_valid = ext4_iomap_valid,
+};
+
+static const struct iomap_write_ops ext4_iomap_recover_zero_write_ops = {
+	.get_folio = ext4_iomap_recover_zero_get_folio,
+	.put_folio = ext4_iomap_recover_put_folio,
+	.iomap_valid = ext4_iomap_valid,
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
@@ -4453,12 +4799,13 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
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
@@ -5028,11 +5375,9 @@ static int ext4_iomap_mark_disksize_pending(struct inode *inode, loff_t from)
 	 * zeroed pending block has been written back or the dirty folio
 	 * has been discarded.
 	 */
-	if (likely(folio_test_dirty(folio) &&
-		   !ext4_test_inode_state(inode,
-					  EXT4_STATE_DISKSIZE_GROW_PENDING))) {
-		trace_ext4_iomap_mark_disksize_pending(inode);
-		ext4_set_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING);
+	if (likely(folio_test_dirty(folio))) {
+		if (ext4_iomap_set_disksize_pending(inode))
+			trace_ext4_iomap_mark_disksize_pending(inode);
 	}
 out:
 	folio_unlock(folio);
@@ -5040,6 +5385,173 @@ out:
 	return 0;
 }
 
+static int ext4_iomap_clear_failed_and_update_disksize(struct inode *inode)
+{
+	struct ext4_inode_info *ei = EXT4_I(inode);
+	struct ext4_iloc iloc;
+	handle_t *handle;
+	loff_t old_disksize = 0, new_disksize = 0;
+	bool updated = false;
+	int ret = 0, err;
+
+	handle = ext4_journal_start(inode, EXT4_HT_MISC, 1);
+	if (IS_ERR(handle))
+		return PTR_ERR(handle);
+
+	/*
+	 * Reserve the inode buffer before touching i_disksize or FAILED so an
+	 * inode-table read or journal write-access failure leaves both state
+	 * and i_disksize unchanged without holding i_data_sem across I/O.
+	 */
+	ret = ext4_reserve_inode_write(handle, inode, &iloc);
+	if (ret) {
+		ext4_journal_stop(handle);
+		return ret;
+	}
+
+	/*
+	 * Clear FAILED atomically with advancing i_disksize under i_data_sem
+	 * so concurrent readers and page faults never observe FAILED paired
+	 * with the advanced i_disksize.
+	 */
+	down_write(&ei->i_data_sem);
+	if (ext4_state_disksize_failed(inode)) {
+		loff_t isize = i_size_read(inode);
+
+		if (isize > ei->i_disksize) {
+			old_disksize = ei->i_disksize;
+			new_disksize = isize;
+			WRITE_ONCE(ei->i_disksize, new_disksize);
+			updated = true;
+		}
+		ext4_iomap_clear_disksize_pending(inode);
+	}
+	up_write(&ei->i_data_sem);
+
+	if (updated) {
+		ret = ext4_mark_iloc_dirty(handle, inode, &iloc);
+		if (ret)
+			EXT4_ERROR_INODE_ERR(inode, -ret,
+					     "Failed to mark inode dirty");
+	} else {
+		brelse(iloc.bh);
+	}
+
+	err = ext4_journal_stop(handle);
+	if (!ret)
+		ret = err;
+	if (ret && updated) {
+		down_write(&ei->i_data_sem);
+		if (ei->i_disksize == new_disksize &&
+		    !ext4_state_disksize_grow_blocked(inode)) {
+			WRITE_ONCE(ei->i_disksize, old_disksize);
+			ext4_iomap_mark_disksize_failed(inode);
+		}
+		up_write(&ei->i_data_sem);
+	}
+	return ret;
+}
+
+/*
+ * Recover from a failed zeroed EOF block writeback.  Must be called with
+ * exclusive i_rwsem held, outside an active journal handle, and after
+ * draining in-flight DIO.
+ */
+int ext4_iomap_recover_zeroed_eof(struct inode *inode)
+{
+	unsigned int blocksize = i_blocksize(inode);
+	loff_t pstart, block_start, block_end;
+	unsigned int plen;
+	bool did_zero = false, need_writeback = false;
+	bool is_hole_or_unwritten = false;
+	struct ext4_map_blocks map;
+	int ret;
+
+	if (!ext4_inode_buffered_iomap(inode) ||
+	    !ext4_state_disksize_failed(inode))
+		return 0;
+	if (WARN_ON_ONCE(!inode_is_locked(inode)))
+		return -EINVAL;
+	if (WARN_ON_ONCE(ext4_handle_valid(journal_current_handle())))
+		return -EINVAL;
+
+	plen = ext4_iomap_get_disksize_failed_range(inode, &pstart);
+	if (!plen)
+		return 0;
+
+	block_start = round_down(pstart, blocksize);
+	block_end = pstart + plen;
+
+	/*
+	 * Wait for any prior writeback on the failed block while PENDING is
+	 * clear so no sibling-block ioend can block waiting for PENDING.
+	 */
+	filemap_fdatawait_range(inode->i_mapping, block_start, block_end - 1);
+	if (!ext4_state_disksize_failed(inode))
+		return 0;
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
+		return ret;
+	}
+
+	if (need_writeback) {
+		ret = filemap_write_and_wait_range(inode->i_mapping,
+						   block_start, block_end - 1);
+		if (ret) {
+			ext4_iomap_fail_disksize_pending(inode);
+			return ret;
+		}
+		if (!ext4_state_disksize_failed(inode))
+			return 0;
+		ext4_iomap_fail_disksize_pending(inode);
+		return -EIO;
+	}
+
+	/*
+	 * No recovery writeback bio is needed for a hole or clean evicted
+	 * unwritten extent, and PENDING was never armed.
+	 */
+	if (is_hole_or_unwritten)
+		return ext4_iomap_clear_failed_and_update_disksize(inode);
+
+	return -EIO;
+}
+
 /*
  * Submit and wait for the pending zeroed EOF block range to complete
  * if the given range [@offset, @end) fully covers it.  Must be called
@@ -5047,29 +5559,47 @@ out:
  */
 int ext4_iomap_sync_zeroed_eof(struct inode *inode, loff_t offset, loff_t end)
 {
-	loff_t pstart, plen;
+	unsigned int blocksize = i_blocksize(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+	unsigned long state;
+	loff_t pstart;
+	unsigned int plen;
+	bool failed, pending;
 	int ret;
 
-	if (!ext4_inode_buffered_iomap(inode))
+	if (!ext4_inode_buffered_iomap(inode) ||
+	    !ext4_state_disksize_grow_blocked(inode))
 		return 0;
 
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
-	if (!plen || offset > pstart || end < pstart + plen)
+	down_read(&EXT4_I(inode)->i_data_sem);
+	state = READ_ONCE(*ext4_inode_state_wait_word(inode));
+	pstart = EXT4_I(inode)->i_disksize;
+	up_read(&EXT4_I(inode)->i_data_sem);
+
+	failed = state & (1UL << fbit);
+	pending = state & (1UL << pbit);
+	if (!failed && !pending)
+		return 0;
+	if (WARN_ON_ONCE(IS_ALIGNED(pstart, blocksize)))
 		return 0;
 
+	plen = blocksize - (pstart & (blocksize - 1));
+	if (offset > pstart || end < pstart + plen)
+		return 0;
+
+	if (failed)
+		return ext4_iomap_recover_zeroed_eof(inode);
+
 	ret = filemap_write_and_wait_range(inode->i_mapping, pstart,
 					   pstart + plen - 1);
 	if (ret)
 		return ret;
-
-	/*
-	 * The pending bit should have been cleared by the ioend worker,
-	 * which runs before the folio writeback flag is cleared.  The
-	 * caller holds i_rwsem, so no concurrent ext4_block_zero_eof()
-	 * can re-set it.
-	 */
-	WARN_ON_ONCE(ext4_test_inode_state(inode,
-				EXT4_STATE_DISKSIZE_GROW_PENDING));
+	state = READ_ONCE(*ext4_inode_state_wait_word(inode));
+	if (state & (1UL << fbit))
+		return ext4_iomap_recover_zeroed_eof(inode);
+	if (state & (1UL << pbit))
+		return -EIO;
 	return 0;
 }
 
@@ -5244,6 +5774,11 @@ int ext4_update_disksize_before_punch(struct inode *inode, loff_t offset,
 
 	if (offset + len < size)
 		size = offset + len;
+	if (ext4_iomap_failed_affects_range(inode, offset, len, false) > 0) {
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			return ret;
+	}
 	if (EXT4_I(inode)->i_disksize >= size)
 		return 0;
 
@@ -7017,12 +7552,21 @@ static inline void ext4_set_inode_size(struct inode *inode, loff_t newsize)
 	up_write(&EXT4_I(inode)->i_data_sem);
 }
 
-static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize)
+static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize,
+			    bool dio_waited)
 {
 	ext4_lblk_t old_lblk, new_lblk;
 	handle_t *handle;
 	int ret;
 
+	if (ext4_state_disksize_failed(inode)) {
+		if (!dio_waited)
+			return -EAGAIN;
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			return ret;
+	}
+
 	if (!IS_ALIGNED(oldsize | newsize, i_blocksize(inode))) {
 		ret = ext4_inode_attach_jinode(inode);
 		if (ret)
@@ -7060,11 +7604,26 @@ static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize)
 }
 
 static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
-			      loff_t newsize, int *orphan)
+			      loff_t newsize, int *orphan, bool dio_waited)
 {
 	ext4_lblk_t start_lblk;
 	handle_t *handle;
-	int ret;
+	int ret, err;
+
+	if (ext4_state_disksize_failed(inode)) {
+		loff_t disksize;
+
+		down_read(&EXT4_I(inode)->i_data_sem);
+		disksize = EXT4_I(inode)->i_disksize;
+		up_read(&EXT4_I(inode)->i_data_sem);
+		if (newsize == oldsize || newsize > disksize) {
+			if (!dio_waited)
+				return -EAGAIN;
+			ret = ext4_iomap_recover_zeroed_eof(inode);
+			if (ret)
+				return ret;
+		}
+	}
 
 	/* Do not change i_size. */
 	if (newsize == oldsize)
@@ -7092,7 +7651,7 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
 	 * Truncate the zeroed EOF block invalidates the pending disksize
 	 * update, so clear the disksize-grow-pending state.
 	 */
-	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	if (ext4_state_disksize_grow_blocked(inode) &&
 	    (newsize <= EXT4_I(inode)->i_disksize))
 		ext4_iomap_clear_disksize_pending(inode);
 
@@ -7101,9 +7660,11 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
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
@@ -7114,7 +7675,20 @@ truncate:
 	 * i_size didn't change to truncate possible preallocated blocks.
 	 */
 	truncate_pagecache(inode, newsize);
-	return ext4_truncate(inode);
+	ret = ext4_truncate(inode);
+	if (ret)
+		goto err_restore_failed;
+	return 0;
+
+err_restore_failed:
+	if (ext4_inode_buffered_iomap(inode) &&
+	    !IS_ALIGNED(newsize, i_blocksize(inode))) {
+		down_write(&EXT4_I(inode)->i_data_sem);
+		if (!IS_ALIGNED(EXT4_I(inode)->i_disksize, i_blocksize(inode)))
+			ext4_iomap_mark_disksize_failed(inode);
+		up_write(&EXT4_I(inode)->i_data_sem);
+	}
+	return ret;
 }
 
 /*
@@ -7242,6 +7816,8 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 				return error;
 		}
 
+		bool dio_waited = false;
+
 		if (shrink) {
 			if (ext4_should_order_data(inode)) {
 				error = ext4_begin_ordered_truncate(inode,
@@ -7249,13 +7825,18 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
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
@@ -7265,14 +7846,21 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		}
 
 		if (attr->ia_size > oldsize)
-			error = ext4_truncate_up(inode, oldsize, attr->ia_size);
+			error = ext4_truncate_up(inode, oldsize, attr->ia_size,
+						 dio_waited);
 		else {
 			/* Shrink or do not change i_size. */
 			error = ext4_truncate_down(inode, oldsize,
-						   attr->ia_size, &orphan);
+						   attr->ia_size, &orphan,
+						   dio_waited);
 		}
 
 		filemap_invalidate_unlock(inode->i_mapping);
+		if (!dio_waited && error == -EAGAIN) {
+			inode_dio_wait(inode);
+			dio_waited = true;
+			goto retry_truncate;
+		}
 	}
 
 	if (!error) {
@@ -7847,6 +8435,10 @@ int ext4_change_inode_journal_flag(struct inode *inode, int val)
 		filemap_invalidate_unlock(inode->i_mapping);
 		return err;
 	}
+	if (ext4_state_disksize_grow_blocked(inode)) {
+		filemap_invalidate_unlock(inode->i_mapping);
+		return -EIO;
+	}
 	/* Before switch the inode journalling mode evict all the page cache. */
 	truncate_pagecache(inode, 0);
 
diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd..8d34424 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -431,6 +431,12 @@ static long swap_inode_boot_loader(struct super_block *sb,
 	inode_dio_wait(inode);
 	inode_dio_wait(inode_bl);
 
+	if (ext4_state_disksize_grow_blocked(inode) ||
+	    ext4_state_disksize_grow_blocked(inode_bl)) {
+		err = -EIO;
+		goto err_out;
+	}
+
 	truncate_inode_pages(&inode->i_data, 0);
 	truncate_inode_pages(&inode_bl->i_data, 0);
 
diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 059827b..030f8c3 100644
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
+					 bool is_disksize_grow,
+					 loff_t *old_disksize,
+					 loff_t *new_disksize)
 {
-	loff_t new_disksize, i_size;
+	unsigned int blocksize = i_blocksize(inode);
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+	loff_t target_disksize, i_size;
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
 	 * i_data_sem.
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
@@ -632,16 +681,26 @@ static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
 	 * This is because the extent is only converted to written state
 	 * after the data has been persisted.
 	 */
-	new_disksize = is_disksize_grow ? i_size : min(end, i_size);
-	if (new_disksize > ei->i_disksize) {
+	*old_disksize = ei->i_disksize;
+	*new_disksize = ei->i_disksize;
+	target_disksize = is_disksize_grow ? i_size : min(end, i_size);
+	if (target_disksize > ei->i_disksize) {
 		trace_ext4_iomap_wb_update_disksize(inode, end, i_size,
-				ei->i_disksize, new_disksize, is_disksize_grow);
-		WRITE_ONCE(ei->i_disksize, new_disksize);
+				ei->i_disksize, target_disksize,
+				is_disksize_grow);
+		WRITE_ONCE(ei->i_disksize, target_disksize);
+		*new_disksize = target_disksize;
 	}
 	up_write(&ei->i_data_sem);
-	ret = ext4_mark_inode_dirty(handle, inode);
-	if (ret)
-		EXT4_ERROR_INODE_ERR(inode, -ret, "Failed to mark inode dirty");
+
+	if (*new_disksize > *old_disksize) {
+		ret = ext4_mark_iloc_dirty(handle, inode, &iloc);
+		if (ret)
+			EXT4_ERROR_INODE_ERR(inode, -ret,
+					     "Failed to mark inode dirty");
+	} else {
+		brelse(iloc.bh);
+	}
 
 	return ret;
 }
@@ -653,8 +712,10 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 	loff_t pos = ioend->io_offset;
 	size_t size = ioend->io_size;
 	loff_t end = pos + size;
+	loff_t old_disksize = 0, new_disksize = 0;
 	unsigned long io_mode = (unsigned long)ioend->io_private;
 	bool is_disksize_grow = (io_mode == EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO);
+	bool rollback_disksize = false;
 	handle_t *handle;
 	int credits;
 	int ret, err;
@@ -673,8 +734,11 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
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
@@ -690,10 +754,22 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 
 	/* Update on-disk size after I/O is completed. */
 	if (end > READ_ONCE(EXT4_I(inode)->i_disksize) || is_disksize_grow) {
-		ret = ext4_iomap_wb_update_disksize(handle, inode, end,
-						    is_disksize_grow);
-		if (ret)
+		ret = ext4_iomap_wb_update_disksize(handle, inode, pos, end,
+						    is_disksize_grow,
+						    &old_disksize,
+						    &new_disksize);
+		if (ret == -EAGAIN) {
+			err = ext4_journal_stop(handle);
+			if (err) {
+				ret = err;
+				goto out_err;
+			}
+			goto retry;
+		}
+		if (ret) {
+			rollback_disksize = new_disksize > old_disksize;
 			goto out_journal;
+		}
 	}
 
 	if (ioend->io_flags & IOMAP_IOEND_UNWRITTEN)
@@ -702,6 +778,8 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 
 out_journal:
 	err = ext4_journal_stop(handle);
+	if (err < 0 && new_disksize > old_disksize)
+		rollback_disksize = true;
 	if (!ret)
 		ret = err;
 out_err:
@@ -711,6 +789,32 @@ out_err:
 			 inode->i_ino, ret);
 	}
 out:
+	/*
+	 * ext4_iomap_end_bio() cleared PENDING/FAILED on a successful data
+	 * bio to avoid workqueue deadlocks.  If metadata completion then
+	 * failed, atomically roll back any uncommitted i_disksize advance and
+	 * re-arm FAILED under i_data_sem before ending folio writeback if
+	 * i_disksize remained unaligned below i_size inside this ioend's
+	 * block.
+	 */
+	if (unlikely(rollback_disksize ||
+		     (!ioend->io_bio.bi_status && is_disksize_grow &&
+		      ret < 0))) {
+		struct ext4_inode_info *ei = EXT4_I(inode);
+		unsigned int blocksize = i_blocksize(inode);
+
+		down_write(&ei->i_data_sem);
+		if (rollback_disksize && ei->i_disksize == new_disksize &&
+		    !ext4_state_disksize_grow_blocked(inode))
+			WRITE_ONCE(ei->i_disksize, old_disksize);
+		if (!ioend->io_bio.bi_status && is_disksize_grow && ret < 0 &&
+		    !IS_ALIGNED(ei->i_disksize, blocksize) &&
+		    round_down(pos, blocksize) <= ei->i_disksize &&
+		    ei->i_disksize < round_up(end, blocksize) &&
+		    ei->i_disksize < i_size_read(inode))
+			ext4_iomap_mark_disksize_failed(inode);
+		up_write(&ei->i_data_sem);
+	}
 	iomap_finish_ioends(ioend, ret);
 }
 
@@ -751,8 +855,12 @@ void ext4_iomap_end_bio(struct bio *bio)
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
diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 1326cb0..3f71c12 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -158,8 +158,12 @@ ssize_t iomap_dio_complete(struct iomap_dio *dio)
 		 * If this is a DSYNC write, make sure we push it to stable
 		 * storage now that we've written data.
 		 */
-		if (dio->flags & IOMAP_DIO_NEED_SYNC)
-			ret = generic_write_sync(iocb, ret);
+		if (dio->flags & IOMAP_DIO_NEED_SYNC) {
+			if (dops && dops->write_sync)
+				ret = dops->write_sync(iocb, ret);
+			else
+				ret = generic_write_sync(iocb, ret);
+		}
 		if (ret > 0)
 			ret += dio->done_before;
 	}
@@ -765,7 +769,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 			iomi.flags |= IOMAP_ATOMIC;
 
 		/* for data sync or sync, we need sync completion processing */
-		if (iocb_is_dsync(iocb)) {
+		if (iocb_is_dsync(iocb) && !(dio_flags & IOMAP_DIO_NOSYNC)) {
 			dio->flags |= IOMAP_DIO_NEED_SYNC;
 
 		       /*
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 78a1b76..d1ac366 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -662,6 +662,7 @@ struct iomap_dio_ops {
 		      unsigned flags);
 	void (*submit_io)(const struct iomap_iter *iter, struct bio *bio,
 		          loff_t file_offset);
+	ssize_t (*write_sync)(struct kiocb *iocb, ssize_t ret);
 
 	/*
 	 * Filesystems wishing to attach private information to a direct io bio
@@ -712,6 +713,12 @@ struct iomap_dio_ops {
  */
 #define IOMAP_DIO_BOUNCE		(1 << 4)
 
+/*
+ * Do not invoke generic_write_sync() from iomap_dio_complete(); the caller
+ * handles O_SYNC/O_DSYNC synchronization after dropping its own locks.
+ */
+#define IOMAP_DIO_NOSYNC		BIT(5)
+
 ssize_t iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 		iomap_iter_next_fn next, const struct iomap_dio_ops *dops,
 		unsigned int dio_flags, void *private, size_t done_before);
-- 
2.50.1 (Apple Git-155)

