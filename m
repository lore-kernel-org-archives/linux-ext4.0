Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092485;
	b=t1nCF3ADfVe2xm9J2ZD30IL42GvN76o06UvWbn4sdY2wu+OBfIzSUtVnVGV5vOS4Tdeb
	 b7YQd+3XmqvbFmKE99rIpPpIRGnAIKtCadKeKMO38JXLlETlpBLQepJ7SpAz+PKriupKf
	 uabtbySek3X15jYgsBIxRLmnGI8wx74vTDErSNWuFXuBHR9lqu+Pf0PfhWkcvhTtJES1q
	 3wDv3JYtGkrcs5XI6SMQMJnE6RT/RXOTbqWLbRvOVkzqos3oEXc5VYqydarergSa/fOoQ
	 1ueizgvo3L0WC8K3IOdWxFfWI0pmJN9dKzz8hdvSoIkdiABEL700KCFuQi1LFfddcDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ebIt0gkVS1rY/MvW0psGkHLz+3InSyfxd6Vd1msR9pw=;
	b=3GIzn/oZJbWNUkMg+HjZ+s6U36slOyjzLhu0uxrL5eVt6M6JqXCHjImkO7KUJ+x56kXf
	 uWKp/Mr2NeoHec8RSFX+EOHvAtA0MtL2manH+LEtqCWSaMexZAe7Q1QKJbfn1+vaL5bor
	 c9gt88NEasMqqc7c42Ybnh7YpuYVM5cezUw4zN7L/9M1FtrCSftcG+XWC9JeIc4rshc6Y
	 eogP/3P4r1y6mL/t48QUzv/jkz5AvOcPl6+8xhDC62NGJfOfe5Zv/ypaFrWDU/JW0z7iN
	 tcDAS0jYkYdF2qOdQfLAi9cOICZVc1xiPFBLB8E5aVRaJzO8tZSDss3tr86lg1uUiNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDz207JB;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD49D606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 06:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD49D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDz207JB
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a3a7cb097so4990725eec.0
        for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 22:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798092483; x=1798697283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ebIt0gkVS1rY/MvW0psGkHLz+3InSyfxd6Vd1msR9pw=;
        b=hDz207JBnqW72L0Rze73DDS5d7SkrvQhJ+QRzifIiCVAXJ+WqHpSiRcKBK3IT+aH2n
         lCRvT7NqtHxXdBG9gpojtGKrnvIY7oql8dqTFtBzxsIz1M4YfblsojJ0PmecM+s0nKgb
         ufeY6hGFtXiaEqW83+Wl65ziQHwZ08nNeEEszFX5wQ9IUdFwaZQvfGfUYhh7snKgu/Nh
         lTGv5OQWFcL9sZpfpasUSJbg11KKPdV+4xHmg5G9F+fZHs8LFplh5XNAbZOG6xFf4P8z
         J7Zi2JQsouxQK++tS8bUrNHBt9kJeWBZ5TqswgwouiqFMgeTE6wpDIUbG5dQdwFKgRiw
         A6jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092483; x=1798697283;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ebIt0gkVS1rY/MvW0psGkHLz+3InSyfxd6Vd1msR9pw=;
        b=JVilsEqGBVPkzhM02Yfvd9oHiDYqxEj5aYDHYB/wqQe8rLmqLDk3fDIidNaQOtdJXn
         4rTk1tiBRRmUGCaTb0zdC1/JfG7woGR8CP2Pi8WGgThbr8g5fTnuKuvGI1roZJVcJRPF
         F9V6h0K0xoaIyJzCw7Q2GPjJ/l5iMlGWJZAd7NBF3S/Kyargjq0FEpbOGfzDo9Uvh40x
         y5934VqXDIFIReXzDENIkezVVnjK34feRFARsN4s2qsjZi/UdTK+9s+/aQ8czOHP8pq4
         vZcqZ/8Uf9qP8gQNRRPkv6geGdlyCXkCgGNjI761dyFjNmR1Bgie8UlC410iYlYCeqv3
         da1g==
X-Forwarded-Encrypted: i=1; AL+hErFTNBOe3ZIWQM4uc3DR18CM7w8D/xRajdmDuy98SUqzAooAVj6RXTZkPbt/iA7Ln0HkacCXsvdrREPj@vger.kernel.org
X-Gm-Message-State: AB4q+uHXHJKsEYK1Mo8ha0TrpoN4SBOqEomH0bSk6ioG5uaxKhsmZGBo
	avQcEsN9wJ0GTUVsXrTV8RmeUNCmND1sFJ5lyZR0pachh7fwucb42O9f
X-Gm-Gg: AZFdTZejpLvVEAiLIZuig3IX/UCPFtLQ38Tu96m3pObA0TQpiVnU42L7AUiULgUN2g5
	N7Eh6zlxYC4VDIkDq07hP3ZiCotknP1xrxRJZl5P/zB1yt8CAzYHNGE3kl8kwUEVtviEiqLyT+4
	sYVRt2uEMZXX8+klT4ul8Dowi5FiuU5iOpY3jAbcDrk7nJxf8cfdRxhcehjH9Ewhir7xaCuLOgJ
	fkxpkcrIMMDi+fIuMaaCVIfygl6hbrh7J8paacB0xlHrDu8NvzhgZvSWZd2dD28A5J0Zx8QfX1x
	jqksgTQ5FrVuu+FBYkbhOaU2imUZ0vVCUarN97esp6IoQBKqkmiefiGyPwg4Ev2GRLdz1eaSC8c
	VWoFs6HZ3/mzDX1TX7k9YT+GVSkEtq3RWMlRZlcd0JIQODRgMXZfCYnnaE7JkJREsU9ZUVnZKnq
	FhBHFPavGDYc6mWCElQd34ictDhnif6Trz180wXkTJruFI9jWTXfxm1RxA9SSdRzTI7uMpUfmZT
	s0VQ5lapfsPifc4fN6M4Oy5GubDHr6/7UY0CgpZC7QHYNRzOMPVEwQPdv8exOzx9wc2hknDFvKT
	Z/gAoxiGHq976WHGhaozYsgs251MdH9sDrgvbC9rMp70fpeTnfev8y7QbbFfSIRIAI7HxhR2GHb
	tlEXJRjhdf3XrMnU=
X-Received: by 2002:a05:7300:6901:b0:38d:5a8:66eb with SMTP id 5a478bee46e88-38d05a86bb0mr8138762eec.27.1798092482462;
        Wed, 23 Dec 2026 22:08:02 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.133])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm3140296eec.12.2026.12.23.22.08.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 22:08:02 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6] ext4: keep disksize grow blocked on failed zeroed EOF writeback
Date: Thu, 24 Dec 2026 14:07:57 +0800
Message-ID: <20261224060757.87826-1-zhuruofan.zrf@alibaba-inc.com>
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
    Because FAILED stays set while PENDING is armed for the recovery
    writeback, concurrent paths remain blocked and only the recovery
    writeback can clear both bits on bio success or transition back to
    FAILED on error.  If metadata completion in ext4_iomap_finish_ioend()
    fails after a successful bio cleared PENDING/FAILED, i_disksize is
    rolled back on journal/dirty failure (without clobbering any newer
    PENDING state) and FAILED is re-armed before iomap_finish_ioends()
    ends folio writeback.

When recovering, preserve any valid buffered data written above
i_disksize while PENDING was active by dirtying only the single failed
block in an already-cached uptodate folio via iomap_file_unshare() with
a cache-only get_folio hook; only fall back to reloading and zeroing
[i_disksize, block_end) when the folio was evicted or is not uptodate.
When the blocked block is a hole or clean evicted unwritten extent with
no I/O needed, transition RECOVERING (1, 1) back to FAILED (0, 1) first
so concurrent writeback cannot be tagged DISKSIZE_GROW_IO, then update
and journal i_disksize across ext4_mark_inode_dirty() and
ext4_journal_stop(), rolling back i_disksize on error and clearing
FAILED only after both succeed.

All operations that extend i_disksize, zero EOF, punch or zero the
failed block, or fsync recover FAILED before modifying mappings or
zeroing a new EOF block.  ext4_sync_file() guards recovery with
sb_start_write_trylock(), mnt_get_write_access(), and inode_trylock()
so fsync never dirties or journals on a frozen or read-only-remounting
filesystem and never self-deadlocks when invoked via generic_write_sync()
from ext4_dio_write_iter().  Direct I/O paths check blocked ranges in
ext4_iomap_begin() after kiocb_write_and_wait(), respect IOCB_NOWAIT,
drain in-flight DIO before recovery, and sync a pending EOF block before
extending direct writes.  All range checks read the state word in a
single atomic load and sample i_disksize coherently under i_data_sem to
avoid two-load TOCTOU and 32-bit torn reads.

Healthy EXT4_STATE_DISKSIZE_GROW_PENDING retains its async behavior for
buffered writes, fallocate, truncate, and non-extending direct I/O.

Fixes: 53fe71a6bcad ("ext4: submit and wait for pending disksize-grow I/O on writeback")
Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or error")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ext4/ext4.h    |  30 ++-
 fs/ext4/extents.c |   8 +
 fs/ext4/file.c    |  48 +++-
 fs/ext4/fsync.c   |  35 +++
 fs/ext4/inode.c   | 592 +++++++++++++++++++++++++++++++++++++++++++---
 fs/ext4/ioctl.c   |   6 +
 fs/ext4/page-io.c | 130 +++++++---
 7 files changed, 777 insertions(+), 72 deletions(-)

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
index fbe5572..2b31d4f 100644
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
@@ -528,6 +543,8 @@ static ssize_t ext4_dio_write_checks(struct kiocb *iocb, struct iov_iter *from,
 	size_t count;
 	ssize_t ret;
 	bool needs_zeroing = false;
+	bool blocked_eof = false;
+	bool sync_eof = false;
 
 restart:
 	ret = ext4_generic_write_checks(iocb, from);
@@ -538,6 +555,21 @@ restart:
 	count = ret;
 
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
 
 	/*
 	 * For unaligned writes, check whether partial block zeroing will be
@@ -552,7 +584,7 @@ restart:
 
 	/* Determine whether we need to upgrade to an exclusive lock. */
 	if (*ilock_shared &&
-	    (!IS_NOSEC(inode) || *extend || needs_zeroing)) {
+	    (!IS_NOSEC(inode) || *extend || needs_zeroing || blocked_eof)) {
 		if (iocb->ki_flags & IOCB_NOWAIT) {
 			ret = -EAGAIN;
 			goto out;
@@ -587,6 +619,20 @@ restart:
 		*dio_flags = IOMAP_DIO_FORCE_WAIT;
 	}
 
+	if (blocked_eof || sync_eof) {
+		if (iocb->ki_flags & IOCB_NOWAIT) {
+			ret = -EAGAIN;
+			goto out;
+		}
+		inode_dio_wait(inode);
+		if (sync_eof)
+			ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		else
+			ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			goto out;
+	}
+
 	ret = kiocb_modified(iocb);
 	if (ret < 0)
 		goto out;
diff --git a/fs/ext4/fsync.c b/fs/ext4/fsync.c
index 2999c2c..20f36f6 100644
--- a/fs/ext4/fsync.c
+++ b/fs/ext4/fsync.c
@@ -25,6 +25,7 @@
 
 #include <linux/time.h>
 #include <linux/fs.h>
+#include <linux/mount.h>
 #include <linux/sched.h>
 #include <linux/writeback.h>
 #include <linux/blkdev.h>
@@ -145,6 +146,40 @@ int ext4_sync_file(struct file *file, loff_t start, loff_t end, int datasync)
 	ret = file_write_and_wait_range(file, start, end);
 	if (ret)
 		goto out;
+	if (ext4_inode_buffered_iomap(inode) &&
+	    ext4_state_disksize_failed(inode)) {
+		if (!file->f_path.mnt ||
+		    !sb_start_write_trylock(inode->i_sb)) {
+			ret = -EIO;
+			goto out;
+		}
+		if (mnt_get_write_access(file->f_path.mnt)) {
+			sb_end_write(inode->i_sb);
+			ret = -EIO;
+			goto out;
+		}
+		if (ext4_emergency_state(inode->i_sb) ||
+		    sb_rdonly(inode->i_sb) || !inode_trylock(inode)) {
+			mnt_put_write_access(file->f_path.mnt);
+			sb_end_write(inode->i_sb);
+			ret = -EIO;
+			goto out;
+		}
+		inode_dio_wait(inode);
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		inode_unlock(inode);
+		mnt_put_write_access(file->f_path.mnt);
+		sb_end_write(inode->i_sb);
+		if (ret)
+			goto out;
+		ret = file_write_and_wait_range(file, start, end);
+		if (ret)
+			goto out;
+		if (ext4_state_disksize_failed(inode)) {
+			ret = -EIO;
+			goto out;
+		}
+	}
 
 	if (!EXT4_SB(inode->i_sb)->s_journal) {
 		ret = ext4_fsync_nojournal(file, start, end, datasync,
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b0..f9d2dee 100644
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
@@ -192,6 +292,125 @@ unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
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
+	int pbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING);
+	int fbit = ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_FAILED);
+	unsigned long state;
+	loff_t disksize, start, end;
+	bool failed, pending;
+
+	if (!ext4_inode_buffered_iomap(inode) || length <= 0 ||
+	    !ext4_state_disksize_grow_blocked(inode))
+		return 0;
+
+	if (flags & IOMAP_NOWAIT) {
+		if (!down_read_trylock(&EXT4_I(inode)->i_data_sem))
+			return -EAGAIN;
+	} else {
+		down_read(&EXT4_I(inode)->i_data_sem);
+	}
+
+	state = READ_ONCE(*ext4_inode_state_wait_word(inode));
+	disksize = EXT4_I(inode)->i_disksize;
+	up_read(&EXT4_I(inode)->i_data_sem);
+
+	failed = state & (1UL << fbit);
+	pending = state & (1UL << pbit);
+	if (!failed && !pending)
+		return 0;
+	if (WARN_ON_ONCE(IS_ALIGNED(disksize, blocksize)))
+		return 0;
+
+	start = round_down(disksize, blocksize);
+	end = start + blocksize;
+	if (offset >= end || (offset < start && length <= start - offset))
+		return 0;
+
+	if (failed)
+		return -EIO;
+	return (flags & IOMAP_NOWAIT) ? -EAGAIN : -EIO;
+}
+
 static inline int ext4_begin_ordered_truncate(struct inode *inode,
 					      loff_t new_size)
 {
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
@@ -4350,7 +4584,81 @@ again:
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
+static const struct iomap_write_ops ext4_iomap_recover_write_ops = {
+	.get_folio = ext4_iomap_recover_get_folio,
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
@@ -4453,12 +4761,13 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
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
@@ -5028,11 +5337,9 @@ static int ext4_iomap_mark_disksize_pending(struct inode *inode, loff_t from)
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
@@ -5040,6 +5347,160 @@ out:
 	return 0;
 }
 
+static int ext4_iomap_clear_failed_and_update_disksize(struct inode *inode)
+{
+	struct ext4_inode_info *ei = EXT4_I(inode);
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
+	 * Keep FAILED (0, 1) set (with PENDING already cleared by the caller)
+	 * across ext4_mark_inode_dirty() and ext4_journal_stop() so no
+	 * concurrent bio can be tagged DISKSIZE_GROW_IO and a journal failure
+	 * can roll back i_disksize while leaving FAILED armed.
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
+			ret = ext4_mark_inode_dirty(handle, inode);
+			if (ret) {
+				WRITE_ONCE(ei->i_disksize, old_disksize);
+				updated = false;
+			}
+		}
+	}
+	up_write(&ei->i_data_sem);
+
+	if (ret)
+		EXT4_ERROR_INODE_ERR(inode, -ret, "Failed to mark inode dirty");
+	err = ext4_journal_stop(handle);
+	if (!ret)
+		ret = err;
+	if (ret) {
+		if (updated) {
+			down_write(&ei->i_data_sem);
+			if (ei->i_disksize == new_disksize)
+				WRITE_ONCE(ei->i_disksize, old_disksize);
+			up_write(&ei->i_data_sem);
+		}
+		return ret;
+	}
+
+	down_write(&ei->i_data_sem);
+	if (ext4_state_disksize_failed(inode))
+		ext4_iomap_clear_disksize_pending(inode);
+	up_write(&ei->i_data_sem);
+	return 0;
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
+	 * Wait for any prior writeback on the failed block before
+	 * entering the recovering state so only our writeback can clear
+	 * the failed state.
+	 */
+	filemap_fdatawait_range(inode->i_mapping, block_start, block_end - 1);
+
+	if (!ext4_iomap_start_disksize_recovery(inode))
+		return ext4_state_disksize_failed(inode) ? -EIO : 0;
+
+	/*
+	 * If the failed block is still cached and uptodate, dirty only
+	 * that block without re-zeroing [i_disksize, block_end), so valid
+	 * user data written above i_disksize while PENDING was active is
+	 * preserved.  If the folio was evicted, reload and zero the stale
+	 * [pstart, block_end) tail.
+	 */
+	ret = iomap_file_unshare(inode, block_start, blocksize,
+				 ext4_iomap_recover_unshare_next,
+				 &ext4_iomap_recover_write_ops);
+	if (ret == 0) {
+		need_writeback = true;
+	} else if (ret == -ENOENT) {
+		ret = iomap_zero_range(inode, pstart, plen, &did_zero,
+				       ext4_iomap_recover_zero_next,
+				       &ext4_iomap_write_ops, NULL);
+		need_writeback = did_zero;
+	} else if (ret == -ENODATA) {
+		ret = 0;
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
+	 * No recovery writeback bio will be submitted for a hole or clean
+	 * evicted unwritten extent.  Clear PENDING back to FAILED (0, 1)
+	 * first so concurrent writeback of another block cannot be tagged
+	 * EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO while we update i_disksize.
+	 */
+	ext4_iomap_fail_disksize_pending(inode);
+
+	map.m_lblk = block_start >> inode->i_blkbits;
+	map.m_len = 1;
+	ret = ext4_map_blocks(NULL, inode, &map, 0);
+	if (ret < 0)
+		return ret;
+	if (ret == 0 || (map.m_flags & EXT4_MAP_UNWRITTEN))
+		return ext4_iomap_clear_failed_and_update_disksize(inode);
+
+	return -EIO;
+}
+
 /*
  * Submit and wait for the pending zeroed EOF block range to complete
  * if the given range [@offset, @end) fully covers it.  Must be called
@@ -5047,29 +5508,47 @@ out:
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
 
@@ -5244,6 +5723,11 @@ int ext4_update_disksize_before_punch(struct inode *inode, loff_t offset,
 
 	if (offset + len < size)
 		size = offset + len;
+	if (ext4_iomap_failed_affects_range(inode, offset, len, false) > 0) {
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			return ret;
+	}
 	if (EXT4_I(inode)->i_disksize >= size)
 		return 0;
 
@@ -7023,6 +7507,12 @@ static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize)
 	handle_t *handle;
 	int ret;
 
+	if (ext4_state_disksize_failed(inode)) {
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			return ret;
+	}
+
 	if (!IS_ALIGNED(oldsize | newsize, i_blocksize(inode))) {
 		ret = ext4_inode_attach_jinode(inode);
 		if (ret)
@@ -7066,9 +7556,30 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
 	handle_t *handle;
 	int ret;
 
+	if (ext4_state_disksize_failed(inode)) {
+		loff_t disksize;
+
+		down_read(&EXT4_I(inode)->i_data_sem);
+		disksize = EXT4_I(inode)->i_disksize;
+		up_read(&EXT4_I(inode)->i_data_sem);
+		if (newsize > disksize) {
+			ret = ext4_iomap_recover_zeroed_eof(inode);
+			if (ret)
+				return ret;
+		}
+	}
+
 	/* Do not change i_size. */
-	if (newsize == oldsize)
+	if (newsize == oldsize) {
+		if (ext4_state_disksize_failed(inode)) {
+			down_write(&EXT4_I(inode)->i_data_sem);
+			if (ext4_state_disksize_failed(inode) &&
+			    newsize <= EXT4_I(inode)->i_disksize)
+				ext4_iomap_clear_disksize_pending(inode);
+			up_write(&EXT4_I(inode)->i_data_sem);
+		}
 		goto truncate;
+	}
 
 	/* Shrink. */
 	handle = ext4_journal_start(inode, EXT4_HT_INODE, 3);
@@ -7092,7 +7603,7 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
 	 * Truncate the zeroed EOF block invalidates the pending disksize
 	 * update, so clear the disksize-grow-pending state.
 	 */
-	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	if (ext4_state_disksize_grow_blocked(inode) &&
 	    (newsize <= EXT4_I(inode)->i_disksize))
 		ext4_iomap_clear_disksize_pending(inode);
 
@@ -7249,9 +7760,12 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 				if (error)
 					goto err_out;
 			}
+		}
+		if (shrink || ext4_state_disksize_grow_blocked(inode)) {
 			/*
-			 * Blocks are going to be removed from the inode. Wait
-			 * for dio in flight.
+			 * Blocks are going to be removed from the inode, or
+			 * a blocked zeroed EOF block may need recovery. Wait
+			 * for dio in flight before taking invalidate_lock.
 			 */
 			inode_dio_wait(inode);
 		}
@@ -7847,6 +8361,10 @@ int ext4_change_inode_journal_flag(struct inode *inode, int val)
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
index 059827b..7474067 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -573,8 +573,8 @@ void ext4_bio_write_folio(struct ext4_io_submit *io, struct folio *folio,
 static void ext4_iomap_wb_disksize_pending_wait(struct inode *inode,
 						loff_t pos, size_t size)
 {
-	loff_t disksize = READ_ONCE(EXT4_I(inode)->i_disksize);
-	loff_t pstart, plen;
+	loff_t pstart;
+	unsigned int plen;
 
 	/*
 	 * Overwrite I/Os and I/Os covering the EOF block do not need to
@@ -582,9 +582,6 @@ static void ext4_iomap_wb_disksize_pending_wait(struct inode *inode,
 	 * boundary, and the latter are the pending I/O itself (cleared in
 	 * the bio completion path).
 	 */
-	if (pos < round_up(disksize, i_blocksize(inode)))
-		return;
-
 	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
 	if (!plen || pos < pstart + plen)
 		return;
@@ -593,10 +590,24 @@ static void ext4_iomap_wb_disksize_pending_wait(struct inode *inode,
 	ext4_iomap_wait_disksize_pending(inode);
 }
 
+static bool ext4_iomap_ioend_past_disksize(struct inode *inode, loff_t end)
+{
+	struct ext4_inode_info *ei = EXT4_I(inode);
+	bool beyond;
+
+	down_read(&ei->i_data_sem);
+	beyond = ext4_state_disksize_grow_blocked(inode) &&
+		 end > ei->i_disksize;
+	up_read(&ei->i_data_sem);
+	return beyond;
+}
+
 static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
-					 loff_t end, bool is_disksize_grow)
+					 loff_t end, bool is_disksize_grow,
+					 loff_t *old_disksize,
+					 loff_t *new_disksize)
 {
-	loff_t new_disksize, i_size;
+	loff_t target_disksize, i_size;
 	struct ext4_inode_info *ei = EXT4_I(inode);
 	int ret;
 
@@ -605,19 +616,17 @@ static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
 	 * i_data_sem.
 	 */
 	down_write(&ei->i_data_sem);
-	i_size = i_size_read(inode);
+	if (ext4_state_disksize_grow_blocked(inode)) {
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
+		/*
+		 * Do not advance i_disksize or allow unwritten extent
+		 * conversion past a blocked i_disksize boundary.
+		 */
+		return beyond_disksize ? -EIO : 0;
+	}
+	i_size = i_size_read(inode);
 
 	/*
 	 * Update i_disksize to i_size when EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO
@@ -632,14 +641,22 @@ static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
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
-	up_write(&ei->i_data_sem);
 	ret = ext4_mark_inode_dirty(handle, inode);
+	if (ret && *new_disksize > *old_disksize) {
+		WRITE_ONCE(ei->i_disksize, *old_disksize);
+		*new_disksize = *old_disksize;
+	}
+	up_write(&ei->i_data_sem);
 	if (ret)
 		EXT4_ERROR_INODE_ERR(inode, -ret, "Failed to mark inode dirty");
 
@@ -653,6 +670,7 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 	loff_t pos = ioend->io_offset;
 	size_t size = ioend->io_size;
 	loff_t end = pos + size;
+	loff_t old_disksize = 0, new_disksize = 0;
 	unsigned long io_mode = (unsigned long)ioend->io_private;
 	bool is_disksize_grow = (io_mode == EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO);
 	handle_t *handle;
@@ -669,13 +687,28 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 		goto out;
 	}
 
-	if (!(ioend->io_flags & IOMAP_IOEND_UNWRITTEN) &&
-	    end <= READ_ONCE(EXT4_I(inode)->i_disksize) && !is_disksize_grow)
-		goto out;
+	if (!(ioend->io_flags & IOMAP_IOEND_UNWRITTEN) && !is_disksize_grow) {
+		bool within_disksize;
+
+		if (!ext4_state_disksize_grow_blocked(inode) &&
+		    end <= READ_ONCE(EXT4_I(inode)->i_disksize))
+			goto out;
+		down_read(&EXT4_I(inode)->i_data_sem);
+		within_disksize = end <= EXT4_I(inode)->i_disksize;
+		up_read(&EXT4_I(inode)->i_data_sem);
+		if (within_disksize)
+			goto out;
+	}
 
 	/* Wait for disksize-pending zeroed data to be written out. */
 	ext4_iomap_wb_disksize_pending_wait(inode, pos, size);
 
+	if (unlikely(ext4_state_disksize_grow_blocked(inode) &&
+		     ext4_iomap_ioend_past_disksize(inode, end))) {
+		ret = -EIO;
+		goto out;
+	}
+
 	/*
 	 * We may need to convert one extent, update the i_disksize and
 	 * dirty the inode.
@@ -689,9 +722,12 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 	}
 
 	/* Update on-disk size after I/O is completed. */
-	if (end > READ_ONCE(EXT4_I(inode)->i_disksize) || is_disksize_grow) {
+	if (end > READ_ONCE(EXT4_I(inode)->i_disksize) || is_disksize_grow ||
+	    ext4_state_disksize_grow_blocked(inode)) {
 		ret = ext4_iomap_wb_update_disksize(handle, inode, end,
-						    is_disksize_grow);
+						    is_disksize_grow,
+						    &old_disksize,
+						    &new_disksize);
 		if (ret)
 			goto out_journal;
 	}
@@ -702,6 +738,13 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 
 out_journal:
 	err = ext4_journal_stop(handle);
+	if (err < 0 && new_disksize > old_disksize) {
+		down_write(&EXT4_I(inode)->i_data_sem);
+		if (EXT4_I(inode)->i_disksize == new_disksize &&
+		    !ext4_state_disksize_grow_blocked(inode))
+			WRITE_ONCE(EXT4_I(inode)->i_disksize, old_disksize);
+		up_write(&EXT4_I(inode)->i_data_sem);
+	}
 	if (!ret)
 		ret = err;
 out_err:
@@ -711,6 +754,27 @@ out_err:
 			 inode->i_ino, ret);
 	}
 out:
+	/*
+	 * ext4_iomap_end_bio() cleared PENDING/FAILED on a successful data
+	 * bio to avoid workqueue deadlocks.  If metadata completion then
+	 * failed while i_disksize remained unaligned inside this ioend's
+	 * block, re-arm FAILED before ending folio writeback so subsequent
+	 * operations retry instead of observing a stale on-disk size.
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
+		    (ei->i_disksize < i_size_read(inode) ||
+		     (ioend->io_flags & IOMAP_IOEND_UNWRITTEN)))
+			ext4_iomap_mark_disksize_failed(inode);
+		up_read(&ei->i_data_sem);
+	}
 	iomap_finish_ioends(ioend, ret);
 }
 
@@ -751,8 +815,12 @@ void ext4_iomap_end_bio(struct bio *bio)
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
-- 
2.50.1 (Apple Git-155)

