Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078416;
	b=OvQn3YHa0MurY993cnzgS/IpOx6BrxckB+i5U/47v6mSoHZcFzBog2XHZaTqwuN+SwR+
	 tIXanXuxOaINmP9licqOz9501JYcT8IoYJgqqJC3+Orf42yH3Ary/Zz8E16QqxyrbiuIv
	 9NL9uWJ4ldx4gpStH4dMnz7IUxKyMCKISgpOIYcWkKCRzR2H0cF30ciMxBUWMpzt8tD+O
	 5QZRbyvcHXFji6nC+iz9wb9cDchzWVD54N0aDTXFbS0bWS3bBUEjWLPksqE66APpXlH/9
	 83KqWNDcCUWkZBb8xZefXcrCw4XDQYNvJSh9L6zn9WBZBXrgOn+xHYfBhUwPQftwM2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ffBaSexbb4tyoKPI5CVebbUZrvdFgdLYUbPPQy+Rj2o=;
	b=shYRzyshpsX2o6EOmZ+J0Rvar/Ey23CkQ8vX2WkQLo2+PSYc/rDrZ1FhtfXaVpRUV469
	 DoZT2qJgS8d5Hb0JBB5iBcTVdWRg5acQRsw5C+r1oewtiMkdHxDYaWbqJaKDM/ygrPPsK
	 NNh3LMxKzvzh1IvtBpeuevrSdIVTqyBH6gcB2WumUPUZJUJcKM00FDRsTxD29O+fobzDj
	 wbRWnwtgDnNkLqytoOERag/2hrqKxUl2nT4tltoeoiqm6didYIK5tNwCkdXw4Ru4Rx+rG
	 pMt8ZsSmuTVI2jJRjxL+gLlBtXFEGxxihsvOBmmUI6k0RSY0JBfAg7nmvpQtakUKBYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAoeSLm5;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB48606A337
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 02:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB48606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAoeSLm5
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so3371246eec.1
        for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 18:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078415; x=1798683215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ffBaSexbb4tyoKPI5CVebbUZrvdFgdLYUbPPQy+Rj2o=;
        b=wAoeSLm50XotsfOAIc10UeCv06tfxZY0CCCHsdmPzmx9yabBD2/ZS2JB30/3hyt0wF
         MFRtyOi7c9QvGrpu273N2bZ3sYCd+Yh8MsYY8lddpDIeMV6m1uUOfm3Y4sEL3SZry6Sf
         yQwbqk2HviY7av3uEs1jR2vQz5bT35799mYW1L+il+Wh/BKvqOqrVbCUM/Y6Li6g5JPr
         g/z2b3MeFZRvPA0J2S+34h5cwO+YlRWpKhNlBWiSsfeBbzfIgmFsDFPkwhMQKwgGiMyu
         1+q9I05rqiQpas1iFn5W/HL/ItgSHlkVcJy2yCPPEdJPBQ8MPCjUvLryLYxNFDXVCyHS
         R+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078415; x=1798683215;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ffBaSexbb4tyoKPI5CVebbUZrvdFgdLYUbPPQy+Rj2o=;
        b=YnHbjc2hHEYa5cYMEx4tUIluVPBxHFYjohqVx8tsLGzGaOJx9PliiG6/3eMaO404hR
         MucP5W5p96qZhYGfGnnwnsDa8d22msn0djQ9Ps3Olvo54yCLuL9NkSMcxeJD7zNqPUQJ
         /EBoas5VI9a3f6NgtZ0ErtmOh32efVJKK3ToSv/VAQx/+4FHCRYihoOAcDXtYhMNfrhp
         hGML9ubFZuTOEMIn4vvSLkhlP+bLzaJGOY/LxS0irTa1UK44+GfT6pqXiczSq+UZYO0V
         FdccxqCn1HT6/ldVcRUj1fZ3tQfWpVK6nkl1LnljX06KXPEwZSrfqo6b0Zt9E/b8zgMR
         UqlA==
X-Forwarded-Encrypted: i=1; AL+hErGVDoGrnWa5Ny+rkUXFWHi9/AYkqsQ5rhBRJGBF4JIMOLApRgHHq5j/yTI+81EhIPlC2Dgdar73QQGD@vger.kernel.org
X-Gm-Message-State: AB4q+uFA96R8gvq78xzGFFz6F7fEghSzLfoI68vdD0yK9453IYQHwv4e
	YsXUrIlenlw2fw8hMJgbJSIdRoaK2j7mwLWDj+GHS7gWQOUp4i8mFnsT
X-Gm-Gg: AZFdTZdhMeIfncEkxtTnRFNkSaeX/y76IR5tAcDgH10ysQN9UdsQlj8CUfGZtlnxESs
	uIEpVmkynwirLv3/1dqzt9U+HD4yktGsPhTDfBWNxxWXDQTjNSX5UCMOzVZnZabmOPKhU37mQnL
	ZMd89+sQqcVhkyD2cosKQT3QVI7S1+JbBJSGqh6i1j9MyXRVPREsX7mhvE/Y0PHiUHB16B7NbXB
	5WfXMVEJrYs5XulgagidmDyQELKLfZADu0Iq+bccuA/YSTZd8K9ma+VDLGOvj0vywM429npftsP
	WdC90PsUwNAtTpPSrR9cKc7DkJw1hu8DsRJZLVgcft/zIbBBYeLtlQ2s0LqsqyQauM43kKxZw0a
	ruGmh52aC8OwIT8Z6JZoGLUX/bC9ZDGyB4cr2BYsa6+FMxn3q70ELe4aPovu4IVgFov31AzuYx7
	NluHU0uJTMrx3uCVYKI9ljbQXrziDZ0rpprTRN1upq4tcxB0Vp1vInGfqrmkuJkS/4IdHKajmKa
	+9xUqKd0h1EjEahyirSxcbER5MuV1as6djMB6NE2Fe2zI1uYiRRQnEfCvGulET4heQ1KxIriNf2
	1+KJOSFjKNTiQyKpxqiq7/eFpN+KD4jSZckGfaaaieWzKUwVjIgGYGsiU09Cfcwxbr2RLedX31o
	Om1MWb4bzPSG/WZ8=
X-Received: by 2002:a05:693c:a8d2:10b0:38d:5c0:9b1b with SMTP id 5a478bee46e88-38d05c09cefmr5240455eec.29.1798078414962;
        Wed, 23 Dec 2026 18:13:34 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.133])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm1821671eec.20.2026.12.23.18.13.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 18:13:34 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] ext4: keep disksize grow pending until zeroed EOF write succeeds
Date: Thu, 24 Dec 2026 10:13:30 +0800
Message-ID: <20261224021330.57902-1-zhuruofan.zrf@alibaba-inc.com>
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

Only clear the pending state when the write succeeds, and atomically
record a persistent failed state when the pending write fails or its
folio is discarded.  Wake up waiters immediately so deferred ioends
and the single-thread rsv_conversion_wq cannot deadlock, while keeping
all i_disksize growth checks blocked until the pending zeroed EOF range
is completely zeroed and successfully written back again.

Keep the failed state recoverable: preserve the pending range tracking
for both states, zero the full pending range when re-zeroing a failed
block, retry or fail extending operations before they can drop the
orphan list, leave unwritten extent conversion running when the size
update is skipped, and clear both states on truncate below the pending
EOF or eviction.  Reject changing the journal data flag or swapping the
bootloader inode while either state is set.

Fixes: 53fe71a6bcad ("ext4: submit and wait for pending disksize-grow I/O on writeback")
Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or error")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ext4/ext4.h    |  12 +++--
 fs/ext4/extents.c |   6 +++
 fs/ext4/file.c    |  17 ++++++-
 fs/ext4/inode.c   | 119 ++++++++++++++++++++++++++++++++++++----------
 fs/ext4/ioctl.c   |   8 ++++
 fs/ext4/page-io.c |  20 ++++++--
 6 files changed, 149 insertions(+), 33 deletions(-)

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
diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b026..2d7e3fa 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4644,6 +4644,12 @@ static int ext4_alloc_file_blocks(struct file *file, loff_t offset, loff_t len,
 	bool orphan = false;
 
 	BUG_ON(!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
+	if (unlikely(ext4_test_inode_state(inode,
+					   EXT4_STATE_DISKSIZE_GROW_FAILED))) {
+		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		if (ret)
+			return ret;
+	}
 	map.m_lblk = offset >> blkbits;
 	map.m_len = len_lblk = EXT4_MAX_BLOCKS(len, offset, blkbits);
 	/*
diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index fbe5572..57f7538 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -315,6 +315,13 @@ static ssize_t ext4_write_checks(struct kiocb *iocb, struct iov_iter *from)
 	if (ret)
 		return ret;
 
+	if (unlikely(ext4_test_inode_state(inode,
+					   EXT4_STATE_DISKSIZE_GROW_FAILED))) {
+		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		if (ret)
+			return ret;
+	}
+
 	/*
 	 * If the position is beyond the EOF, it is necessary to zero out the
 	 * partial block that beyond the existing EOF, as it may contains
@@ -528,6 +535,7 @@ static ssize_t ext4_dio_write_checks(struct kiocb *iocb, struct iov_iter *from,
 	size_t count;
 	ssize_t ret;
 	bool needs_zeroing = false;
+	bool failed;
 
 restart:
 	ret = ext4_generic_write_checks(iocb, from);
@@ -537,6 +545,7 @@ restart:
 	offset = iocb->ki_pos;
 	count = ret;
 
+	failed = ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED);
 	*extend = ext4_extending_io(inode, offset, count);
 
 	/*
@@ -552,7 +561,7 @@ restart:
 
 	/* Determine whether we need to upgrade to an exclusive lock. */
 	if (*ilock_shared &&
-	    (!IS_NOSEC(inode) || *extend || needs_zeroing)) {
+	    (!IS_NOSEC(inode) || *extend || needs_zeroing || failed)) {
 		if (iocb->ki_flags & IOCB_NOWAIT) {
 			ret = -EAGAIN;
 			goto out;
@@ -587,6 +596,12 @@ restart:
 		*dio_flags = IOMAP_DIO_FORCE_WAIT;
 	}
 
+	if (unlikely(failed)) {
+		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		if (ret)
+			goto out;
+	}
+
 	ret = kiocb_modified(iocb);
 	if (ret < 0)
 		goto out;
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b0..a7d4268 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -128,18 +128,45 @@ void ext4_inode_csum_set(struct inode *inode, struct ext4_inode *raw,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_inode_csum_set);
 
+static void __ext4_iomap_clear_disksize_pending(struct inode *inode)
+{
+	if (test_and_clear_wake_up_bit(
+		ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING),
+		ext4_inode_state_wait_word(inode)))
+		trace_ext4_iomap_clear_disksize_pending(inode);
+}
+
 /*
- * Clear the disksize-grow-pending state and wake up all waiters.
- * Called when the pending zeroed EOF block which straddles i_disksize
- * has completed writeback or its folio is discarded.
+ * Clear the disksize-grow-pending and disksize-grow-failed states and
+ * wake up all waiters.  Called after the pending zeroed EOF block has
+ * been written back successfully or its pending range was invalidated.
  */
 void ext4_iomap_clear_disksize_pending(struct inode *inode)
 {
-	if (!test_and_clear_wake_up_bit(
-		ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING),
-		ext4_inode_state_wait_word(inode)))
-		return;
+	__ext4_iomap_clear_disksize_pending(inode);
+	ext4_clear_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED);
+}
 
+/*
+ * Atomically transition the pending state to the failed state and wake
+ * up waiters.  If the pending state was already cleared, for example by a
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
+		if (!(old & (1UL << pbit)) || (old & (1UL << fbit)))
+			return;
+		new = (old & ~(1UL << pbit)) | (1UL << fbit);
+	} while (cmpxchg(word, old, new) != old);
+
+	wake_up_bit(word, pbit);
 	trace_ext4_iomap_clear_disksize_pending(inode);
 }
 
@@ -171,7 +198,8 @@ unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 	unsigned int blocksize = i_blocksize(inode);
 	loff_t disksize;
 
-	if (!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	if (!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED))
 		return 0;
 
 	/*
@@ -181,7 +209,8 @@ unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 	 */
 	down_read(&EXT4_I(inode)->i_data_sem);
 	disksize = READ_ONCE(EXT4_I(inode)->i_disksize);
-	if (!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) ||
+	if ((!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	     !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) ||
 	    WARN_ON_ONCE(IS_ALIGNED(disksize, blocksize))) {
 		up_read(&EXT4_I(inode)->i_data_sem);
 		return 0;
@@ -4453,12 +4482,13 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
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
@@ -5057,19 +5087,18 @@ int ext4_iomap_sync_zeroed_eof(struct inode *inode, loff_t offset, loff_t end)
 	if (!plen || offset > pstart || end < pstart + plen)
 		return 0;
 
+	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
+		ret = ext4_block_zero_eof(inode, pstart, pstart + plen);
+		if (ret)
+			return ret;
+	}
+
 	ret = filemap_write_and_wait_range(inode->i_mapping, pstart,
 					   pstart + plen - 1);
-	if (ret)
-		return ret;
 
-	/*
-	 * The pending bit should have been cleared by the ioend worker,
-	 * which runs before the folio writeback flag is cleared.  The
-	 * caller holds i_rwsem, so no concurrent ext4_block_zero_eof()
-	 * can re-set it.
-	 */
-	WARN_ON_ONCE(ext4_test_inode_state(inode,
-				EXT4_STATE_DISKSIZE_GROW_PENDING));
+	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) ||
+	    ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED))
+		return ret ? ret : -EIO;
 	return 0;
 }
 
@@ -5085,8 +5114,12 @@ int ext4_block_zero_eof(struct inode *inode, loff_t from, loff_t end)
 	unsigned int blocksize = i_blocksize(inode);
 	unsigned int offset;
 	loff_t length = end - from;
+	loff_t pstart;
 	bool did_zero = false;
 	bool zero_written = false;
+	bool failed = false;
+	bool recover_failed = false;
+	unsigned int plen;
 	int err;
 
 	offset = from & (blocksize - 1);
@@ -5104,6 +5137,24 @@ int ext4_block_zero_eof(struct inode *inode, loff_t from, loff_t end)
 	if (IS_ENCRYPTED(inode) && !fscrypt_has_encryption_key(inode))
 		return 0;
 
+	failed = ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED);
+	if (failed) {
+		plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
+		if (plen && from >= pstart && from < pstart + plen) {
+			from = pstart;
+			if (end < pstart + plen)
+				end = pstart + plen;
+			length = end - from;
+			offset = from & (blocksize - 1);
+			recover_failed = true;
+		} else if (plen && from < pstart &&
+			   (from >> inode->i_blkbits) ==
+				   (pstart >> inode->i_blkbits) &&
+			   end >= pstart + plen) {
+			recover_failed = true;
+		}
+	}
+
 	if (length > blocksize - offset)
 		length = blocksize - offset;
 
@@ -5128,10 +5179,17 @@ int ext4_block_zero_eof(struct inode *inode, loff_t from, loff_t end)
 			err = ext4_jbd2_inode_add_write(handle, inode, from,
 							length);
 			ext4_journal_stop(handle);
-		} else if (ext4_inode_buffered_iomap(inode))
+		} else if (ext4_inode_buffered_iomap(inode) &&
+			   (!failed || recover_failed))
 			err = ext4_iomap_mark_disksize_pending(inode, from);
 		if (err)
 			return err;
+		if (failed && recover_failed &&
+		    ext4_inode_buffered_iomap(inode) &&
+		    ext4_test_inode_state(inode,
+					  EXT4_STATE_DISKSIZE_GROW_PENDING))
+			ext4_clear_inode_state(inode,
+					EXT4_STATE_DISKSIZE_GROW_FAILED);
 	}
 
 	trace_ext4_block_zero_eof(inode, from, length, did_zero, zero_written);
@@ -7023,6 +7081,12 @@ static int ext4_truncate_up(struct inode *inode, loff_t oldsize, loff_t newsize)
 	handle_t *handle;
 	int ret;
 
+	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
+		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		if (ret)
+			return ret;
+	}
+
 	if (!IS_ALIGNED(oldsize | newsize, i_blocksize(inode))) {
 		ret = ext4_inode_attach_jinode(inode);
 		if (ret)
@@ -7092,7 +7156,10 @@ static int ext4_truncate_down(struct inode *inode, loff_t oldsize,
 	 * Truncate the zeroed EOF block invalidates the pending disksize
 	 * update, so clear the disksize-grow-pending state.
 	 */
-	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	if ((ext4_test_inode_state(inode,
+				   EXT4_STATE_DISKSIZE_GROW_PENDING) ||
+	     ext4_test_inode_state(inode,
+				   EXT4_STATE_DISKSIZE_GROW_FAILED)) &&
 	    (newsize <= EXT4_I(inode)->i_disksize))
 		ext4_iomap_clear_disksize_pending(inode);
 
@@ -7847,6 +7914,10 @@ int ext4_change_inode_journal_flag(struct inode *inode, int val)
 		filemap_invalidate_unlock(inode->i_mapping);
 		return err;
 	}
+	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
+		filemap_invalidate_unlock(inode->i_mapping);
+		return -EIO;
+	}
 	/* Before switch the inode journalling mode evict all the page cache. */
 	truncate_pagecache(inode, 0);
 
diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd..d6e0ce0 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -431,6 +431,14 @@ static long swap_inode_boot_loader(struct super_block *sb,
 	inode_dio_wait(inode);
 	inode_dio_wait(inode_bl);
 
+	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) ||
+	    ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED) ||
+	    ext4_test_inode_state(inode_bl, EXT4_STATE_DISKSIZE_GROW_PENDING) ||
+	    ext4_test_inode_state(inode_bl, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
+		err = -EIO;
+		goto err_out;
+	}
+
 	truncate_inode_pages(&inode->i_data, 0);
 	truncate_inode_pages(&inode_bl->i_data, 0);
 
diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 059827b..274edd4 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -605,6 +605,10 @@ static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
 	 * i_data_sem.
 	 */
 	down_write(&ei->i_data_sem);
+	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
+		up_write(&ei->i_data_sem);
+		return 0;
+	}
 	i_size = i_size_read(inode);
 
 	/*
@@ -747,12 +751,18 @@ void ext4_iomap_end_bio(struct bio *bio)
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
+		else if (!ext4_test_inode_state(ioend->io_inode,
+						EXT4_STATE_DISKSIZE_GROW_FAILED))
+			ext4_iomap_clear_disksize_pending(ioend->io_inode);
+	}
 
 	spin_lock_irqsave(&ei->i_completed_io_lock, flags);
 	if (list_empty(&ei->i_rsv_conversion_list))
-- 
2.50.1 (Apple Git-155)

