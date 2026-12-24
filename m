Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084014;
	b=cL2vWazkJa8r0D7MoQLXU3ihP4y1fMcoM0Mk3HtvdPvB2FHvID9FYhwfyOEWw4nVTYZM
	 ObeVZ6FC6C1Sfl9VlS9SL0dM+ehiWhNiZrcxtjPWLdF87FUQ4Dcl6oAIZ9maVdbuSvpGe
	 KSSi7tbxK04YcAu282EJXrce0y86KBtWgkDjdEu1caGXXM+bu+umX13HZxpYvnbsAspas
	 YCUAvTfSwPL7xE7bvFrOHwTIwNlbAg1Ram0A/r2PB92rXcXeXO57HVJIfyKkhqES0wZUX
	 ebK//useZd4+LU1v2jQ5WtWm3KZCx/Du88ypf7AweyczKWfhfV6/b8G+djvXFFXiUIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rAS0JO+uOQN7KkdtSDH/8ft6Ws7qTFO9RUgWoEmxp4s=;
	b=j4bZpsAZ7u8VC9uA//i//0suWBDyPyhzgo9UYgUvYxd4zqrFoDR3dAzOS+cvAKXXGJir
	 lCkFtBFtFEbqkyulgA1MJR5ZunGtl703AGTIeO5Rs88dtnn4SIEEiwvXz4FWx5bxfoWxd
	 MSuo/kuKn1mkaGk/hngHVrR4ciW9J5NXzFr/6lqdYMQtJvJ4REU/4Rjxz+P8spGoYx1Ni
	 TAWMyyrOzILrvEbfpMF6keF7ZaRzwrBz/lJ5R9OyVAmoMKwDpcEqytZwRzA/n4AZJ56Dw
	 rdvPAmwdCegzwbmqFl7/6WZIkJXEwGPxQIPKqpIxoKs5BxY5RjiRO12/CfpOfBH3ToQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d4cZcaMT;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D2E606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 03:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D2E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d4cZcaMT
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d60183f9so2395051c88.1
        for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 19:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798084012; x=1798688812; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rAS0JO+uOQN7KkdtSDH/8ft6Ws7qTFO9RUgWoEmxp4s=;
        b=d4cZcaMThcC+lDVbEQM7BsIl3waRGXYsM2DDbcuFoD77vHTcJbKpRvkFxILUOoDyL5
         HScQcHPjbU9LIL5ut3poffcH4rR4Ut7o6Y3P/q3ZRiaje8fB5+3zNvA49nIbhaFMCpL9
         DDmpxYZsKz78SKf4gwIkymQN1FkeRT+uQPjPrcFReUdObeARepdP1JN4i5ULsivYZjrW
         nzmqUB65GVYhiN4sqCUc87y4HtrIDKX0/311QJGpLmPD1pQBuM991dSXllf0i/b593cB
         H0mWAQOnMgNlnip8GCSCA0o/fdZLl55M/KTgJEXXINRHsk2Zwm0WTR1h3GK3RMXnfadH
         D04w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084012; x=1798688812;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rAS0JO+uOQN7KkdtSDH/8ft6Ws7qTFO9RUgWoEmxp4s=;
        b=YK08znMdccAq0w3kXe0ppuLwIveXxkCyfNEf14dx0ipYSkdVkzJeItj/zuLlVnfGuV
         tuPnNbQR+mi5M/0Cgsv7jmaEa1sAP1FGfwMu3EOEYuR7DOKFpS9etegFIYLubjmq97O9
         sBNKyxXa0hEdeJO6tGiYUe41SILMPVl2/97+Q6WYxciDkpOyQohWp+MCAsUtLWLVa8hn
         KpAWZlBocPQpkh70lZMKz/XOvv07fnm3MgbGvnldKLEekND1FXYlkaT2QlaSI5qooJeQ
         QgAubuX5+k1Ys6rDoYmVZCywCFztetBe8IrN6N/q5eqlZaqtK1NV6EaZ06PSjtjKui2E
         vUrA==
X-Forwarded-Encrypted: i=1; AL+hErFrsYmLHfO3DpW+75iHffX2PxyVlAXNHlnJRjg5eZKwajEPHtBzBH7txRPDvw/uVpFpX6e6fULLosfU@vger.kernel.org
X-Gm-Message-State: AB4q+uGnEu2TAEZb9waWlMJhVwzah1kdIDeEmtivsaquqRWlUoDfQRfx
	HqOaU5KINTyEsnMAQ6l0A0pY/4N0HNYxyA1qaAjNV5aOmgk3DVmdOhyu
X-Gm-Gg: AZFdTZdvmg+MoDVPBvhq7citK2C3G2lk2lIKCjCzoDYAsAYFmp+Re8CgSHDa2WFilMr
	EKUYA9sOgw8VoPXgsvbbio+UJl8TJC6GTIPWE+ZfX02JhnM4d7BpOTl8mFOQ8Nw2TswCk7JY5gY
	VJ7npiEiExtRwf8MK0uXZ7S19B6S8YRPt50GusSOAxy+mfRatbxPqlSZMpLwl2GzP1F6EvMZlaz
	2JpPug5T9iXwk+9jGAVSLtvVmJV+cYSD+hHcJOOo87+EPczp8wffTkSetFJBfgD1qiuCwEeEBoX
	IFowqCZdP6loxrSZfKbaHP1itomoLrYufyiQNslQFSHHNt4UMQ+6TtTkv2HiOZVCCJ7q5YVToPQ
	q/erMWvmJe0XZpK7otza469W0PNwMsUG2T7kG80kTXgCX03xgmQ6aISnRYKCbNTiLdcLPCTx0/n
	/jr4DQGdZC7I8x7cHtng/SpZlFl+zmyrWAuu2wkUPecaQzt3SXdvLgrUZtaye+lFYIcJE8GJJOd
	AK8m8HbN9ujnFnG34dvbRjcZYQufwaFN+QwwJ+naO0sYrkz0IUrtZ+BkDhpB6kN3tyX0CZm7qpF
	r3ARLNpa4ImNqurMuBWyhxu1CwCU7Lujmj8Cg3brVHLOmo9BTjv0jrwFvdyXigfpppB8uCJXWGO
	Ok+NiWdkKv3SjW5o=
X-Received: by 2002:a05:701b:2410:b0:1b7:8093:dd49 with SMTP id a92af1059eb24-1c9b8c277bbmr6814568c88.22.1798084011833;
        Wed, 23 Dec 2026 19:46:51 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.133])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm44750200c88.15.2026.12.23.19.46.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 19:46:51 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5] ext4: keep disksize grow blocked on failed zeroed EOF writeback
Date: Thu, 24 Dec 2026 11:46:46 +0800
Message-ID: <20261224034646.98522-1-zhuruofan.zrf@alibaba-inc.com>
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

Keep disksize growth blocked after a failed zeroed EOF writeback and
wake up pending waiters by atomically moving the inode from the pending
state to a failed state.  Do not redirty the folio from the ioend
worker: instead, operations that need to advance i_disksize, punch or
zero the EOF block, or fsync re-zero the EOF tail and write it back
through the normal page cache path while holding i_rwsem.  Reads and
direct I/O that touch the failed block fail with -EIO until the range
is recovered, and successful writeback of the blocked range clears both
states so recovery is driven by normal writeback without holding
i_rwsem, locking folios in the ioend worker, or adding another
synchronous wait.

Healthy EXT4_STATE_DISKSIZE_GROW_PENDING retains the async deferral
behavior: new write, fallocate and DIO paths only force recovery for
the failed state.  Unwritten extent conversion always runs, and the
failed state is cleared when the EOF block maps to a hole or unwritten
extent or is truncated away.

Fixes: 53fe71a6bcad ("ext4: submit and wait for pending disksize-grow I/O on writeback")
Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or error")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ext4/ext4.h    |  45 +++++++++-
 fs/ext4/extents.c |   7 ++
 fs/ext4/file.c    |  26 +++++-
 fs/ext4/fsync.c   |  11 +++
 fs/ext4/inode.c   | 206 +++++++++++++++++++++++++++++++++++++++-------
 fs/ext4/ioctl.c   |   6 ++
 fs/ext4/page-io.c |  12 ++-
 7 files changed, 275 insertions(+), 38 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181..9f44c2c 100644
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
@@ -3312,11 +3314,13 @@ extern int ext4_chunk_trans_extent(struct inode *inode, int nrblocks);
 extern int ext4_meta_trans_blocks(struct inode *inode, int lblocks,
 				  int pextents, int alloc_extents);
 void ext4_iomap_clear_disksize_pending(struct inode *inode);
+void ext4_iomap_fail_disksize_pending(struct inode *inode);
 void ext4_iomap_wait_disksize_pending(struct inode *inode);
 unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 						   loff_t *start);
 extern int ext4_iomap_sync_zeroed_eof(struct inode *inode,
 				      loff_t offset, loff_t end);
+extern int ext4_iomap_recover_zeroed_eof(struct inode *inode);
 extern int ext4_block_zero_eof(struct inode *inode, loff_t from, loff_t end);
 
 #define EXT4_PARTIAL_ZERO_START	0x1
@@ -3831,6 +3835,41 @@ do {								\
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
+static inline bool ext4_iomap_blocked_range_overlap(struct inode *inode,
+						    loff_t offset, loff_t len)
+{
+	unsigned int blocksize = i_blocksize(inode);
+	loff_t disksize, start, end;
+
+	if (!ext4_state_disksize_failed(inode) || len <= 0)
+		return false;
+	disksize = READ_ONCE(EXT4_I(inode)->i_disksize);
+	start = round_down(disksize, blocksize);
+	end = start + blocksize;
+	if (offset >= end)
+		return false;
+	if (offset >= start)
+		return true;
+	return len > start - offset;
+}
+
 /*
  * Update i_disksize. Requires i_rwsem to avoid races with truncate.
  *
@@ -3846,7 +3885,7 @@ static inline void ext4_update_i_disksize(struct inode *inode, loff_t newsize)
 		     !inode_is_locked(inode));
 	down_write(&EXT4_I(inode)->i_data_sem);
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_state_disksize_grow_blocked(inode))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 	up_write(&EXT4_I(inode)->i_data_sem);
 }
@@ -3856,7 +3895,7 @@ static inline void __ext4_set_i_disksize(struct inode *inode, loff_t newsize)
 	WARN_ON_ONCE(!rwsem_is_locked(&EXT4_I(inode)->i_data_sem));
 
 	if (newsize < EXT4_I(inode)->i_disksize ||
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_state_disksize_grow_blocked(inode))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 }
 
@@ -3887,7 +3926,7 @@ static inline int ext4_update_inode_size(struct inode *inode, loff_t newsize)
 		changed = 1;
 	}
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING)) {
+	    !ext4_state_disksize_grow_blocked(inode)) {
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 		changed |= 2;
 	}
diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b026..30fbea7 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4684,6 +4684,13 @@ static int ext4_alloc_file_blocks(struct file *file, loff_t offset, loff_t len,
 		if (ret)
 			return ret;
 	}
+	if (ext4_state_disksize_failed(inode) &&
+	    (new_size ||
+	     ext4_iomap_blocked_range_overlap(inode, offset, len))) {
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			return ret;
+	}
 
 retry:
 	while (len_lblk) {
diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index fbe5572..77600fb 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -79,6 +79,12 @@ static ssize_t ext4_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
 		inode_lock_shared(inode);
 	}
 
+	if (ext4_iomap_blocked_range_overlap(inode, iocb->ki_pos,
+					     iov_iter_count(to))) {
+		inode_unlock_shared(inode);
+		return -EIO;
+	}
+
 	if (!ext4_should_use_dio(iocb, to)) {
 		inode_unlock_shared(inode);
 		/*
@@ -311,6 +317,14 @@ static ssize_t ext4_write_checks(struct kiocb *iocb, struct iov_iter *from)
 	if (count <= 0)
 		return count;
 
+	if (ext4_state_disksize_failed(inode) &&
+	    (iocb->ki_pos + count > READ_ONCE(EXT4_I(inode)->i_disksize) ||
+	     ext4_iomap_blocked_range_overlap(inode, iocb->ki_pos, count))) {
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			return ret;
+	}
+
 	ret = kiocb_modified(iocb);
 	if (ret)
 		return ret;
@@ -528,6 +542,7 @@ static ssize_t ext4_dio_write_checks(struct kiocb *iocb, struct iov_iter *from,
 	size_t count;
 	ssize_t ret;
 	bool needs_zeroing = false;
+	bool blocked;
 
 restart:
 	ret = ext4_generic_write_checks(iocb, from);
@@ -538,6 +553,9 @@ restart:
 	count = ret;
 
 	*extend = ext4_extending_io(inode, offset, count);
+	blocked = ext4_state_disksize_failed(inode) &&
+		  (*extend ||
+		   ext4_iomap_blocked_range_overlap(inode, offset, count));
 
 	/*
 	 * For unaligned writes, check whether partial block zeroing will be
@@ -552,7 +570,7 @@ restart:
 
 	/* Determine whether we need to upgrade to an exclusive lock. */
 	if (*ilock_shared &&
-	    (!IS_NOSEC(inode) || *extend || needs_zeroing)) {
+	    (!IS_NOSEC(inode) || *extend || needs_zeroing || blocked)) {
 		if (iocb->ki_flags & IOCB_NOWAIT) {
 			ret = -EAGAIN;
 			goto out;
@@ -587,6 +605,12 @@ restart:
 		*dio_flags = IOMAP_DIO_FORCE_WAIT;
 	}
 
+	if (blocked) {
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			goto out;
+	}
+
 	ret = kiocb_modified(iocb);
 	if (ret < 0)
 		goto out;
diff --git a/fs/ext4/fsync.c b/fs/ext4/fsync.c
index 2999c2c..6326577 100644
--- a/fs/ext4/fsync.c
+++ b/fs/ext4/fsync.c
@@ -145,6 +145,17 @@ int ext4_sync_file(struct file *file, loff_t start, loff_t end, int datasync)
 	ret = file_write_and_wait_range(file, start, end);
 	if (ret)
 		goto out;
+	if (ext4_inode_buffered_iomap(inode) &&
+	    ext4_state_disksize_failed(inode)) {
+		inode_lock(inode);
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		inode_unlock(inode);
+		if (ret)
+			goto out;
+		ret = file_write_and_wait_range(file, start, end);
+		if (ret)
+			goto out;
+	}
 
 	if (!EXT4_SB(inode->i_sb)->s_journal) {
 		ret = ext4_fsync_nojournal(file, start, end, datasync,
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b0..1e9b07b 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -128,18 +128,77 @@ void ext4_inode_csum_set(struct inode *inode, struct ext4_inode *raw,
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
 
+	do {
+		old = READ_ONCE(*word);
+		if (!(old & (1UL << pbit)) || (old & (1UL << fbit)))
+			return;
+		new = (old & ~(1UL << pbit)) | (1UL << fbit);
+	} while (cmpxchg(word, old, new) != old);
+
+	wake_up_bit(word, pbit);
 	trace_ext4_iomap_clear_disksize_pending(inode);
 }
 
@@ -192,6 +251,27 @@ unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 	return blocksize - (disksize & (blocksize - 1));
 }
 
+static unsigned int ext4_iomap_get_disksize_blocked_range(struct inode *inode,
+							  loff_t *start)
+{
+	unsigned int blocksize = i_blocksize(inode);
+	loff_t disksize;
+
+	if (!ext4_state_disksize_grow_blocked(inode))
+		return 0;
+
+	down_read(&EXT4_I(inode)->i_data_sem);
+	disksize = READ_ONCE(EXT4_I(inode)->i_disksize);
+	if (!ext4_state_disksize_grow_blocked(inode) ||
+	    WARN_ON_ONCE(IS_ALIGNED(disksize, blocksize))) {
+		up_read(&EXT4_I(inode)->i_data_sem);
+		return 0;
+	}
+	up_read(&EXT4_I(inode)->i_data_sem);
+	*start = disksize;
+	return blocksize - (disksize & (blocksize - 1));
+}
+
 static inline int ext4_begin_ordered_truncate(struct inode *inode,
 					      loff_t new_size)
 {
@@ -4181,6 +4261,8 @@ static int ext4_iomap_buffered_read_begin(struct inode *inode, loff_t offset,
 
 	if (unlikely(ext4_forced_shutdown(inode->i_sb)))
 		return -EIO;
+	if (ext4_iomap_blocked_range_overlap(inode, offset, length))
+		return -EIO;
 
 	/* Inline data support is not yet available. */
 	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
@@ -4207,6 +4289,8 @@ static int ext4_iomap_buffered_do_write_begin(struct inode *inode,
 	ret = ext4_emergency_state(inode->i_sb);
 	if (unlikely(ret))
 		return ret;
+	if (ext4_iomap_blocked_range_overlap(inode, offset, length))
+		return -EIO;
 
 	/* Inline data and non-extent are not supported. */
 	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
@@ -4453,12 +4537,13 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
 	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
 
 	/*
-	 * Clear the disksize-grow-pending state if the zeroed EOF block
-	 * fails to write back and is discarded.
+	 * The zeroed EOF block failed to write back and was discarded:
+	 * keep disksize growth blocked until the range is re-zeroed and
+	 * written back, or truncated.
 	 */
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
+	plen = ext4_iomap_get_disksize_blocked_range(inode, &pstart);
 	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
-		ext4_iomap_clear_disksize_pending(inode);
+		ext4_iomap_fail_disksize_pending(inode);
 }
 
 static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
@@ -4497,11 +4582,12 @@ static int ext4_iomap_writeback_submit(struct iomap_writepage_ctx *wpc,
 
 	/*
 	 * Mark the I/O as DISKSIZE_GROW_IO by setting io_private to
-	 * EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO if it covers the pending range.
-	 * Such I/O will allow or trigger i_disksize advancement in the
-	 * ioend worker.
+	 * EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO if it covers the pending or
+	 * failed range.  A successful I/O of a failed block recovers the
+	 * inode; such I/O will also allow or trigger i_disksize advancement
+	 * in the ioend worker.
 	 */
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
+	plen = ext4_iomap_get_disksize_blocked_range(inode, &pstart);
 	if (plen &&
 	    round_down(ioend->io_offset, blocksize) <= pstart &&
 	    round_up(ioend->io_offset + ioend->io_size, blocksize) >=
@@ -4547,7 +4633,7 @@ static void ext4_iomap_wb_submit_zeroed_eof(struct inode *inode,
 	else
 		range_start = wbc->range_start;
 
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
+	plen = ext4_iomap_get_disksize_blocked_range(inode, &pstart);
 	if (!plen)
 		return;
 	if (round_down(range_start, mapping_min_folio_nrbytes(mapping)) <
@@ -5028,11 +5114,9 @@ static int ext4_iomap_mark_disksize_pending(struct inode *inode, loff_t from)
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
@@ -5040,6 +5124,47 @@ out:
 	return 0;
 }
 
+int ext4_iomap_recover_zeroed_eof(struct inode *inode)
+{
+	loff_t pstart;
+	unsigned int plen;
+	bool did_zero = false, zero_written = false;
+	struct ext4_map_blocks map;
+	int ret;
+
+	if (!ext4_inode_buffered_iomap(inode) ||
+	    !ext4_state_disksize_failed(inode))
+		return 0;
+	plen = ext4_iomap_get_disksize_blocked_range(inode, &pstart);
+	if (!plen)
+		return 0;
+	if (WARN_ON_ONCE(!inode_is_locked(inode)))
+		return -EINVAL;
+
+	ret = ext4_block_zero_range(inode, pstart, plen, &did_zero,
+				    &zero_written);
+	if (ret)
+		return ret;
+
+	ret = filemap_write_and_wait_range(inode->i_mapping, pstart,
+					   pstart + plen - 1);
+	if (!ext4_state_disksize_failed(inode))
+		return 0;
+	if (ret)
+		return ret;
+
+	map.m_lblk = pstart >> inode->i_blkbits;
+	map.m_len = 1;
+	ret = ext4_map_blocks(NULL, inode, &map, 0);
+	if (ret < 0)
+		return ret;
+	if (ret == 0 || (map.m_flags & EXT4_MAP_UNWRITTEN)) {
+		ext4_iomap_clear_disksize_pending(inode);
+		return 0;
+	}
+	return -EIO;
+}
+
 /*
  * Submit and wait for the pending zeroed EOF block range to complete
  * if the given range [@offset, @end) fully covers it.  Must be called
@@ -5053,23 +5178,18 @@ int ext4_iomap_sync_zeroed_eof(struct inode *inode, loff_t offset, loff_t end)
 	if (!ext4_inode_buffered_iomap(inode))
 		return 0;
 
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
+	plen = ext4_iomap_get_disksize_blocked_range(inode, &pstart);
 	if (!plen || offset > pstart || end < pstart + plen)
 		return 0;
+	if (ext4_state_disksize_failed(inode))
+		return ext4_iomap_recover_zeroed_eof(inode);
 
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
+	if (ext4_state_disksize_grow_blocked(inode))
+		return -EIO;
 	return 0;
 }
 
@@ -5246,6 +5366,11 @@ int ext4_update_disksize_before_punch(struct inode *inode, loff_t offset,
 		size = offset + len;
 	if (EXT4_I(inode)->i_disksize >= size)
 		return 0;
+	if (ext4_state_disksize_failed(inode)) {
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			return ret;
+	}
 
 	handle = ext4_journal_start(inode, EXT4_HT_MISC, 1);
 	if (IS_ERR(handle))
@@ -7023,6 +7148,12 @@ static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize)
 	handle_t *handle;
 	int ret;
 
+	if (ext4_state_disksize_failed(inode)) {
+		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		if (ret)
+			return ret;
+	}
+
 	if (!IS_ALIGNED(oldsize | newsize, i_blocksize(inode))) {
 		ret = ext4_inode_attach_jinode(inode);
 		if (ret)
@@ -7070,6 +7201,13 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
 	if (newsize == oldsize)
 		goto truncate;
 
+	if (ext4_state_disksize_failed(inode) &&
+	    newsize > READ_ONCE(EXT4_I(inode)->i_disksize)) {
+		ret = ext4_iomap_recover_zeroed_eof(inode);
+		if (ret)
+			return ret;
+	}
+
 	/* Shrink. */
 	handle = ext4_journal_start(inode, EXT4_HT_INODE, 3);
 	if (IS_ERR(handle))
@@ -7092,7 +7230,7 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
 	 * Truncate the zeroed EOF block invalidates the pending disksize
 	 * update, so clear the disksize-grow-pending state.
 	 */
-	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	if (ext4_state_disksize_grow_blocked(inode) &&
 	    (newsize <= EXT4_I(inode)->i_disksize))
 		ext4_iomap_clear_disksize_pending(inode);
 
@@ -7847,6 +7985,10 @@ int ext4_change_inode_journal_flag(struct inode *inode, int val)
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
index 059827b..e77fbf9 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -605,6 +605,10 @@ static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
 	 * i_data_sem.
 	 */
 	down_write(&ei->i_data_sem);
+	if (ext4_state_disksize_grow_blocked(inode)) {
+		up_write(&ei->i_data_sem);
+		return 0;
+	}
 	i_size = i_size_read(inode);
 
 	/*
@@ -751,8 +755,12 @@ void ext4_iomap_end_bio(struct bio *bio)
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

