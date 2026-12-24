Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101841;
	b=sNszoaLth++kCIotGfQ6tlvTeLisI9hNcxsH4TuKlf1ocIEkseO3H7RhxYx/rOXrLkiI
	 tprO8gYERY6r7AOLV04GLyBrm4PSEhYmiTX8ZNunLhE1ZLWIqiuE69x0Ypv4jIPlz/Cxe
	 uPdCNJNxKO/+foVpe6y6SirTY2SJmhat0S/tlNlD8u7Bj0qGYrkR3njPJP7EB8lHP/YO4
	 2BBQTDqmdJXKp5+5+b3GxXreTsV2VAU7Rec0ZUTyeu447cvS92h8ZsK96tacrthQiDvJh
	 nI5Fn1SI2OY2NqmxJcrNVOZVSKYkyuYIh/kzpTo6yXtkIZSJiq9nFdLfrKHAv0TYH6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kxJEzWAuXaYymsenk4KWWsdxIR66zavXMmQB05OMCKE=;
	b=FIumVVNDGq+8ZBVTmji9+7/i7IprSwqhNOHiWOetyksuUADxThn9ic/yIas/rALFugA0
	 BELmxXorsd0QN3y87rH94lWuG+jvgDvuppPrKuISjtp3Z4/bQDJdIl8agRUMoY5v/S+NZ
	 j14FKQedSHXygkRx22khkeGO0dA/uPfRd6xjOmAdZRmIZdMK0l+0QV/GfAmIyH8KrYDyl
	 wBnjdJhAghMinX86e94V6cTnKjlCtMz8flRDRdyAePrnauUN2lhj7bwdJG/ZFyHnPBuBQ
	 Xn2TTiWcbNsXP3f5Hq5CiReidAMItex0Zssk8wHhE99kolOqmPTSUORGSv52hBX/iuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTcBdngd;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69D3606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 08:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B69D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTcBdngd
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso18925335ad.1
        for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 00:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101840; x=1798706640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kxJEzWAuXaYymsenk4KWWsdxIR66zavXMmQB05OMCKE=;
        b=tTcBdngd41xxY0BssI2vaBZbKvZQESqOC8ASOwiZeZd4dvUIsXvnD+Kb6TmH+1qpyy
         tYzDSndQ0sFubE81GHDIN93scygGJ4SdJxL3zXq/l0I96pAE8igMLLLRVKlaNKMY4PXW
         yhFVUJbeNCah7ZdabvB2NZy1f7FHcjFQLOM2NuZZGxelbRqLu/Ftbo7wfosBC986mZ7B
         Tc+3rMks+GtJhpXMM/okqq94zKoZ8nsA9HaqzvM5ujWBQPNba3xuYcSipUpKBPxcGmZZ
         cd5fVHvx1Ziiqfz+96PEOYObhaLQkW0fkFAMAPoONH+kO8B/BqavMz37HlrkYcUS9+Um
         kViw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101840; x=1798706640;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxJEzWAuXaYymsenk4KWWsdxIR66zavXMmQB05OMCKE=;
        b=HwQi8uZbpXGxpxYbhH4LFJyHtvHUrbLXnngJwxmT7mfosJsHzv3K5vMEeKqWzKxd+8
         ED/OotCm0L/tTTLR4MmEM65pRciXQOyVBWyJEJe22g1L0DKGgzSYLf4FjHviyFfwo+wn
         2fK1/a2UZDjfSI2l9ikC6KSbKk4+BVD7JBRVUJlFZYIoqdM4ziIS8AKlc+Jn6bIuZI7R
         LoF36BHa0guCvVplvwyDgHo1TK+HzXpfpk22kkWPfNIqsWWOM6oBHT0aL1yO52k9BAr+
         fuCrJiHcTYkUy2b1AIcGXNmQ17XnBHZR+Ome9cyrta4/g1ONYUxfGUpfG4dU8UlM2WRU
         Vm8w==
X-Forwarded-Encrypted: i=1; AL+hErFrth4V741bORARAr5wC/ALZoWZeOVmTMBReUym53TAiF3sFkgorHv1EqYJaKjJZx2Hez0I13Pdzy46@vger.kernel.org
X-Gm-Message-State: AB4q+uGqp9Z32TG4MdRxuqbUy7VOr1IxmJMwQ9aKioFWfhGGzTDTL4S4
	TvMDyZM7uDElZw6UADdk4BDxYsQNPN2RN4mLfQMLrg8LrTvoBs2ziOiG
X-Gm-Gg: AZFdTZcffdaVYqufC18AbXcfZhvBKQUxBXR7Ky4AGIgZoFyJs9FnBo+YurqjtrfnbK5
	VUiGZDMyOLwU99OmYvPRK+KK3YpVtORAjFg5Ni0+MK++ygQ6fU+8Vbu8rp4wEg+wSbAmaYy2nVD
	YuBz2J8Ne6PXZFreKTZtujSKDO+CeG2/Pw+6tQ4F3nsi8o1PUQ1H7EpZuaQpf1tGldSlhve4cFG
	jpMzLzC66eHRig2HsQPfvmsH7+hmB9wlHUKxDPaS7sqDnl+Zd7mbxKylwbiQvY9NplSBjcBib9e
	Y23BVS1OmrunhdfOohsX4MFk74tFuOII+2YbWEfXjXyNTXhE540neIRwIeLLD5CQ6quhpSg1jFa
	l7nwcaLMxEJ3zQMRbS0ef2To6AZTUH7mHfVF5zuSK2ZQ9HM6Xy6P7MlcAVO8yCWpyxXh8xLbiAs
	/thPB+DgurrSW9sUijaEWfiKGCpjFM45FvRc4Dajff1q/BrnKNCf2dNfWbDF2PRGw0gDt2HxK3X
	+DCTJZZu5AkUwAY7VMFrenquZadPk3+5pxVaGbE0L9xtVchI7C8rewCtkJG+BAHCSaLlDZQDC5I
	ee+9xQdz+2gVkvmlMwKQHBMw7Q0jHvSvmc3JrYrp+SN7Mz1Pj/8yvXAt8OcdWUKfIGLdr/2jfFv
	g/JPfN0sspJXwvz8=
X-Received: by 2002:a17:903:41d2:b0:2f5:837c:f95d with SMTP id d9443c01a7336-2f7722e7716mr71017195ad.13.1798101839689;
        Thu, 24 Dec 2026 00:43:59 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f715e8eae9sm97547975ad.58.2026.12.24.00.43.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 00:43:59 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8] ext4: keep disksize grow blocked on failed zeroed EOF writeback
Date: Thu, 24 Dec 2026 16:43:55 +0800
Message-ID: <20261224084355.2668-1-zhuruofan.zrf@alibaba-inc.com>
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
    EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO or clear FAILED.  Page-cache
    read/write/zero and direct I/O mapping paths reject ranges
    overlapping the failed block with -EIO so an evicted failed block
    cannot be reloaded from disk with stale tail bytes.
  - RECOVERING (1, 1): entered exclusively by
    ext4_iomap_recover_zeroed_eof() under exclusive i_rwsem after
    draining in-flight DIO and prior writeback on the failed block.
    RECOVERING is armed in .put_folio while holding the locked,
    writeback-free, dirty EOF folio so no sibling block in a
    multi-block folio can enter writeback without DISKSIZE_GROW_IO and
    deadlock the ioend worker on PENDING before PG_writeback clears.
    If metadata completion in ext4_iomap_finish_ioend() fails before
    i_disksize could be advanced (e.g., ext4_journal_start() or
    ext4_reserve_inode_write() error), FAILED is re-armed before
    iomap_finish_ioends() without ever shrinking an already-published
    i_disksize from rsv_conversion_wq.

When recovering, preserve any valid buffered data written above
i_disksize while PENDING was active by dirtying only the single failed
block in an already-cached uptodate folio via iomap_file_unshare() with
a cache-only get_folio hook; if the block is not cached/uptodate and
lies on a hole or unwritten extent, skip zeroing and update i_disksize
directly via ext4_reserve_inode_write() / ext4_mark_iloc_dirty() while
atomically clearing FAILED alongside advancing i_disksize under
i_data_sem.  Otherwise reload the evicted block with a custom
.read_folio_range hook that zeroes [i_disksize, block_end) before
__iomap_write_begin() marks the range uptodate so concurrent lockless
filemap_read() callers can never observe stale tail bytes.

All mutating operations that extend i_disksize, zero EOF, punch or zero
the failed block, or run O_SYNC/O_DSYNC writes recover FAILED while
already holding VFS write protection and exclusive i_rwsem.
ext4_setattr() runs recovery directly and returns data-recovery errors
without escalating them to ext4_std_error(); ext4_truncate_down()
restores FAILED on error for unaligned shrinks.  ext4_sync_file() never
acquires SB_FREEZE_WRITE or i_rwsem or dirties pages (avoiding swapon,
overlayfs, and async DIO freeze deadlocks); it returns -EIO before
file_write_and_wait_range() if FAILED is already set (preserving dirty
folios above blocked i_disksize) and re-checks FAILED afterward.
Extending direct I/O writes starting beyond an unaligned i_size also
zero and sync the old EOF tail so live inode eviction after a failed
unaligned truncate shrink cannot expose stale tail bytes.
ext4_evict_inode() clears FAILED after truncate_inode_pages_final()
drains writeback on both live and unlinked paths, and
ext4_destroy_inode() checks both PENDING and FAILED.

Healthy EXT4_STATE_DISKSIZE_GROW_PENDING retains its async behavior for
buffered writes, fallocate, truncate, and non-extending direct I/O
without taking i_data_sem on unrelated DIO mappings, calling
inode_dio_wait() on extending/same-size truncate, or failing racing
ioends spuriously.

Fixes: 53fe71a6bcad ("ext4: submit and wait for pending disksize-grow I/O on writeback")
Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or error")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
Changes since v7:
- Remove page dirtying, locking, and recovery from ext4_sync_file()
  (along with __ext4_sync_file(), ext4_write_sync(), IOMAP_DIO_NOSYNC,
  and iomap_dio_ops->write_sync) so swapon(), overlayfs copy-up, and
  async nfs_local_call_write() DIO completions can never deadlock on
  i_rwsem or SB_FREEZE_WRITE; ext4_sync_file() returns -EIO before and
  after file_write_and_wait_range() while FAILED is set, and buffered
  O_SYNC/O_DSYNC writes recover FAILED in ext4_write_checks().
- Run failed-EOF recovery directly in ext4_setattr() and return
  data-recovery errors without escalating them to ext4_std_error().
- Add ext4_iomap_zero_read_folio_range() (.read_folio_range) so
  reloading an evicted failed EOF block zeroes [i_disksize, block_end)
  before __iomap_write_begin() marks the range uptodate, preventing
  concurrent lockless filemap_read() from observing stale tail bytes.
- Arm EXT4_STATE_DISKSIZE_GROW_PENDING inside
  ext4_iomap_zero_eof_put_folio() while the zeroed EOF folio is still
  locked and writeback-free, eliminating the unlock/relock TOCTOU race
  against background writeback.
- Never shrink an already-published ei->i_disksize in
  ext4_iomap_finish_ioend() from rsv_conversion_wq, avoiding races with
  concurrent ext4_dio_write_end_io() -> ext4_handle_inode_extension().
- Clear EXT4_STATE_DISKSIZE_GROW_FAILED in ext4_evict_inode() after
  truncate_inode_pages_final() on both live and unlinked eviction
  paths, and check both PENDING and FAILED in ext4_destroy_inode().
 fs/ext4/ext4.h    |  30 +-
 fs/ext4/extents.c |   8 +
 fs/ext4/file.c    |  84 ++++-
 fs/ext4/fsync.c   |  18 +
 fs/ext4/inode.c   | 811 +++++++++++++++++++++++++++++++++++++++-------
 fs/ext4/ioctl.c   |   6 +
 fs/ext4/page-io.c | 188 ++++++++---
 fs/ext4/super.c   |   5 +-
 8 files changed, 975 insertions(+), 175 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181..d899bcc 100644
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
@@ -3312,11 +3314,16 @@ extern int ext4_chunk_trans_extent(struct inode *inode, int nrblocks);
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
@@ -3831,6 +3838,23 @@ do {								\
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
@@ -3846,7 +3870,7 @@ static inline void ext4_update_i_disksize(struct inode *inode, loff_t newsize)
 		     !inode_is_locked(inode));
 	down_write(&EXT4_I(inode)->i_data_sem);
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_state_disksize_grow_blocked(inode))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 	up_write(&EXT4_I(inode)->i_data_sem);
 }
@@ -3856,7 +3880,7 @@ static inline void __ext4_set_i_disksize(struct inode *inode, loff_t newsize)
 	WARN_ON_ONCE(!rwsem_is_locked(&EXT4_I(inode)->i_data_sem));
 
 	if (newsize < EXT4_I(inode)->i_disksize ||
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_state_disksize_grow_blocked(inode))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 }
 
@@ -3887,7 +3911,7 @@ static inline int ext4_update_inode_size(struct inode *inode, loff_t newsize)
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
index fbe5572..76f819b 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -311,6 +311,26 @@ static ssize_t ext4_write_checks(struct kiocb *iocb, struct iov_iter *from)
 	if (count <= 0)
 		return count;
 
+	if (ext4_state_disksize_failed(inode)) {
+		if (iocb_is_dsync(iocb)) {
+			ret = 1;
+		} else {
+			ret = ext4_iomap_failed_affects_range(inode,
+							      iocb->ki_pos,
+							      count,
+							      iocb->ki_flags & IOCB_NOWAIT);
+			if (ret < 0)
+				return ret;
+		}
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
@@ -524,10 +544,13 @@ static ssize_t ext4_dio_write_checks(struct kiocb *iocb, struct iov_iter *from,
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
@@ -536,8 +559,27 @@ restart:
 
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
@@ -552,7 +594,7 @@ restart:
 
 	/* Determine whether we need to upgrade to an exclusive lock. */
 	if (*ilock_shared &&
-	    (!IS_NOSEC(inode) || *extend || needs_zeroing)) {
+	    (!IS_NOSEC(inode) || *extend || needs_zeroing || blocked_eof)) {
 		if (iocb->ki_flags & IOCB_NOWAIT) {
 			ret = -EAGAIN;
 			goto out;
@@ -587,6 +629,44 @@ restart:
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
diff --git a/fs/ext4/fsync.c b/fs/ext4/fsync.c
index 2999c2c..999f732 100644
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
+	if (unlikely(ext4_inode_buffered_iomap(inode) &&
+		     ext4_state_disksize_failed(inode))) {
+		ret = -EIO;
+		goto out;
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
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b0..3294d26 100644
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
@@ -262,6 +472,13 @@ void ext4_evict_inode(struct inode *inode)
 			ext4_warning_inode(inode, "data will be lost");
 
 		truncate_inode_pages_final(&inode->i_data);
+		if (ext4_inode_buffered_iomap(inode) &&
+		    ext4_state_disksize_failed(inode)) {
+			if (!ext4_emergency_state(inode->i_sb))
+				ext4_warning_inode(inode,
+						   "evicting inode with failed zeroed EOF writeback");
+			ext4_iomap_clear_disksize_pending(inode);
+		}
 		goto no_delete;
 	}
 
@@ -274,6 +491,8 @@ void ext4_evict_inode(struct inode *inode)
 	if (ext4_inode_buffered_iomap(inode))
 		ext4_iomap_clear_disksize_pending(inode);
 	truncate_inode_pages_final(&inode->i_data);
+	if (ext4_inode_buffered_iomap(inode))
+		ext4_iomap_clear_disksize_pending(inode);
 
 	/*
 	 * For inodes with journalled data, transaction commit could have
@@ -4026,6 +4245,13 @@ int ext4_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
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
@@ -4181,6 +4407,8 @@ static int ext4_iomap_buffered_read_begin(struct inode *inode, loff_t offset,
 
 	if (unlikely(ext4_forced_shutdown(inode->i_sb)))
 		return -EIO;
+	if (ext4_iomap_failed_range_overlap(inode, offset, length))
+		return -EIO;
 
 	/* Inline data support is not yet available. */
 	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
@@ -4207,6 +4435,8 @@ static int ext4_iomap_buffered_do_write_begin(struct inode *inode,
 	ret = ext4_emergency_state(inode->i_sb);
 	if (unlikely(ret))
 		return ret;
+	if (ext4_iomap_failed_range_overlap(inode, offset, length))
+		return -EIO;
 
 	/* Inline data and non-extent are not supported. */
 	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
@@ -4294,9 +4524,10 @@ static int ext4_iomap_buffered_da_write_end(struct inode *inode, loff_t offset,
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
@@ -4307,6 +4538,9 @@ static int ext4_iomap_zero_begin(struct inode *inode,
 	ret = ext4_emergency_state(inode->i_sb);
 	if (unlikely(ret))
 		return ret;
+	if (!allow_failed &&
+	    ext4_iomap_failed_range_overlap(inode, offset, length))
+		return -EIO;
 
 	if (WARN_ON_ONCE(!(flags & IOMAP_ZERO)))
 		return -EINVAL;
@@ -4350,7 +4584,187 @@ again:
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
@@ -4453,12 +4867,13 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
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
@@ -4904,7 +5319,9 @@ static int ext4_block_iomap_zero_range(struct inode *inode, loff_t from,
 			!rwsem_is_locked(&inode->i_mapping->invalidate_lock));
 
 	ret = iomap_zero_range(inode, from, length, did_zero,
-			       ext4_iomap_zero_next, &ext4_iomap_write_ops,
+			       ext4_iomap_zero_next,
+			       zero_written ? &ext4_iomap_zero_eof_write_ops :
+					      &ext4_iomap_write_ops,
 			       NULL);
 	if (ret)
 		return ret;
@@ -4955,89 +5372,171 @@ static int ext4_block_zero_range(struct inode *inode,
 					zero_written);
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
 /*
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
+ * Recover from a failed zeroed EOF block writeback.  Must be called with
+ * exclusive i_rwsem held, outside an active journal handle, and after
+ * draining in-flight DIO.
  */
-static int ext4_iomap_mark_disksize_pending(struct inode *inode, loff_t from)
+int ext4_iomap_recover_zeroed_eof(struct inode *inode)
 {
-	struct folio *folio;
+	unsigned int blocksize = i_blocksize(inode);
+	loff_t pstart, block_start, block_end;
+	unsigned int plen;
+	bool did_zero = false, need_writeback = false;
+	bool is_hole_or_unwritten = false;
+	struct ext4_map_blocks map;
+	int ret;
 
-	folio = filemap_lock_folio(inode->i_mapping, from >> PAGE_SHIFT);
-	if (IS_ERR(folio))
-		/* Already in writeback and cleared? */
-		return PTR_ERR(folio) == -ENOENT ? 0 : PTR_ERR(folio);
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
 
 	/*
-	 * Ensure that in-flight writeback, possibly started after
-	 * iomap_zero_range() unlocked the folio, has completed. Without
-	 * this wait folio_test_dirty() below may miss the zeroed data
-	 * (writeback clears PG_dirty), causing us to skip the
-	 * disksize-grow-pending tracking and potentially expose stale
-	 * on-disk data.
+	 * Wait for any prior writeback on the failed block while PENDING is
+	 * clear so no sibling-block ioend can block waiting for PENDING.
 	 */
-	folio_wait_writeback(folio);
-	WARN_ON_ONCE(folio_test_writeback(folio));
+	filemap_fdatawait_range(inode->i_mapping, block_start, block_end - 1);
+	if (!ext4_state_disksize_failed(inode))
+		return 0;
 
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
 	}
-out:
-	folio_unlock(folio);
-	folio_put(folio);
-	return 0;
+
+	/*
+	 * No recovery writeback bio is needed for a hole or clean evicted
+	 * unwritten extent, and PENDING was never armed.
+	 */
+	if (is_hole_or_unwritten)
+		return ext4_iomap_clear_failed_and_update_disksize(inode);
+
+	return -EIO;
 }
 
 /*
@@ -5047,29 +5546,47 @@ out:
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
 
@@ -5117,19 +5634,16 @@ int ext4_block_zero_eof(struct inode *inode, loff_t from, loff_t end)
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
@@ -5244,6 +5758,11 @@ int ext4_update_disksize_before_punch(struct inode *inode, loff_t offset,
 
 	if (offset + len < size)
 		size = offset + len;
+	if (ext4_iomap_failed_affects_range(inode, offset, len, false) > 0) {
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			return ret;
+	}
 	if (EXT4_I(inode)->i_disksize >= size)
 		return 0;
 
@@ -7064,7 +7583,7 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
 {
 	ext4_lblk_t start_lblk;
 	handle_t *handle;
-	int ret;
+	int ret, err;
 
 	/* Do not change i_size. */
 	if (newsize == oldsize)
@@ -7092,7 +7611,7 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
 	 * Truncate the zeroed EOF block invalidates the pending disksize
 	 * update, so clear the disksize-grow-pending state.
 	 */
-	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	if (ext4_state_disksize_grow_blocked(inode) &&
 	    (newsize <= EXT4_I(inode)->i_disksize))
 		ext4_iomap_clear_disksize_pending(inode);
 
@@ -7101,9 +7620,11 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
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
@@ -7114,7 +7635,20 @@ truncate:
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
@@ -7215,6 +7749,7 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (attr->ia_valid & ATTR_SIZE) {
 		loff_t oldsize = inode->i_size;
 		int shrink = (attr->ia_size < inode->i_size);
+		bool dio_waited = false;
 
 		if (!(ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))) {
 			struct ext4_sb_info *sbi = EXT4_SB(inode->i_sb);
@@ -7249,13 +7784,18 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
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
@@ -7264,6 +7804,35 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 			goto err_out;
 		}
 
+		if (ext4_state_disksize_failed(inode)) {
+			bool need_recover = attr->ia_size >= oldsize;
+
+			if (!need_recover) {
+				down_read(&EXT4_I(inode)->i_data_sem);
+				need_recover = ext4_state_disksize_failed(inode) &&
+					       attr->ia_size >
+					       EXT4_I(inode)->i_disksize;
+				up_read(&EXT4_I(inode)->i_data_sem);
+			}
+			if (need_recover) {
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
 		if (attr->ia_size > oldsize)
 			error = ext4_truncate_up(inode, oldsize, attr->ia_size);
 		else {
@@ -7847,6 +8416,10 @@ int ext4_change_inode_journal_flag(struct inode *inode, int val)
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
index 059827b..2be53b3 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -565,59 +565,107 @@ void ext4_bio_write_folio(struct ext4_io_submit *io, struct folio *folio,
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
+	loff_t target_disksize, i_size;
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
@@ -632,16 +680,24 @@ static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
 	 * This is because the extent is only converted to written state
 	 * after the data has been persisted.
 	 */
-	new_disksize = is_disksize_grow ? i_size : min(end, i_size);
-	if (new_disksize > ei->i_disksize) {
+	target_disksize = is_disksize_grow ? i_size : min(end, i_size);
+	if (target_disksize > ei->i_disksize) {
 		trace_ext4_iomap_wb_update_disksize(inode, end, i_size,
-				ei->i_disksize, new_disksize, is_disksize_grow);
-		WRITE_ONCE(ei->i_disksize, new_disksize);
+				ei->i_disksize, target_disksize,
+				is_disksize_grow);
+		WRITE_ONCE(ei->i_disksize, target_disksize);
+		updated = true;
 	}
 	up_write(&ei->i_data_sem);
-	ret = ext4_mark_inode_dirty(handle, inode);
-	if (ret)
-		EXT4_ERROR_INODE_ERR(inode, -ret, "Failed to mark inode dirty");
+
+	if (updated) {
+		ret = ext4_mark_iloc_dirty(handle, inode, &iloc);
+		if (ret)
+			EXT4_ERROR_INODE_ERR(inode, -ret,
+					     "Failed to mark inode dirty");
+	} else {
+		brelse(iloc.bh);
+	}
 
 	return ret;
 }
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
@@ -711,6 +778,27 @@ out_err:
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
 	iomap_finish_ioends(ioend, ret);
 }
 
@@ -751,8 +839,12 @@ void ext4_iomap_end_bio(struct bio *bio)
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
index 880f664..d790e78 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -1551,10 +1551,9 @@ static void ext4_destroy_inode(struct inode *inode)
 
 	if (!(EXT4_SB(inode->i_sb)->s_mount_state & EXT4_ERROR_FS) &&
 	    !ext4_emergency_state(inode->i_sb) &&
-	    WARN_ON_ONCE(ext4_test_inode_state(inode,
-				EXT4_STATE_DISKSIZE_GROW_PENDING)))
+	    WARN_ON_ONCE(ext4_state_disksize_grow_blocked(inode)))
 		ext4_msg(inode->i_sb, KERN_ERR,
-			 "Inode %llu (%p): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!",
+			 "Inode %llu (%p): disksize grow state not cleared!",
 			 inode->i_ino, EXT4_I(inode));
 }
 
-- 
2.50.1 (Apple Git-155)

