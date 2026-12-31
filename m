Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681017;
	b=fyyWO1HfhcBIevXt/LZ1AlWwMNGZd8NfYgr7hCvH+cM76hQZYgA49dg2HgpPIgnsW8im
	 OM3z/CSTsZgmR5Fzb46tB2hrz1G3mMWGaDvQpePzepUk+R+ewCEkBQjmRl+03TpPIXzKR
	 VyvlUPdxU5lh+kHebZm2xsVSAZU43CMOkjEYz6pbv9gEYN8ZJhOIdspoKa20SIHKub56K
	 zOsT8S6ObFD00gg9LZUnpGN4QAmsctE6iYco4yvteVTNnpFXbBR3U0S+0538HLD8b1xQK
	 AmTcmMl05XwqNsne+f+7UIakSU5oaaBFkIUhk6vHsmf9Bjdpn2NuljS+OMtFPzX7aNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681017;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7BlTJFLpNbuXMUaObCDOdVSCl7xxSxGTPzw+7PC3hcs=;
	b=tBorYkRlh/umi1sGusQekMNBec6QuqtiyAilYILFCGNiBwLlAzXAAUk1nXFxMm4jJa9h
	 +uCVpddPCdSz8Pp+czfobL/D0Ee2oZKRwQkBF2QaUF8uVUhCSiHgoYb9XD2wlB7bp5SdR
	 0lbGFJ+DSe62zC+vH4j30PlzHzx9Qv+UPdRY3SAxTZ4ioMiMvTR3dMGOQJr6yie87OHe5
	 bJC8nl4GlTN/lJrHpxkaNhgnzgHrZrKoMji1XnTQt7frozqNQfwOaTe8L9xiwvMZO41Nw
	 n5F4KDHY8GaE8/5BYrlKx4AR1Xxf9o9ympOqZYHkgoFhBKc3l55r12tbk9MLVa5cJCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tW+P+X4N;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A98D606A31F;
	Thu, 31 Dec 2026 01:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A98D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tW+P+X4N
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798681013; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=7BlTJFLpNbuXMUaObCDOdVSCl7xxSxGTPzw+7PC3hcs=;
	b=tW+P+X4NjSVF6f2PifVDwvM8OGn+rpRAsgfiXMlXaV/xoiaDzPsbBiliAlToVh8+LpdNZIsUKZEi8+HPz3rGz6P+OYytXKv23o0cCGeEBqu6Zhkzq6Wk8Z+7pABKKv56lmBbykLqqUwhToY/F30kq4K3NE5RLbIAVgsmdU578QU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XJ6XnBp_1798681012;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XJ6XnBp_1798681012 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 09:36:53 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Heming Zhao <heming.zhao@suse.com>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	linux-ext4@vger.kernel.org,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [PATCH] jbd2: use BH_Verified instead of NULL j_sb_buffer for superblock validity
Date: Thu, 31 Dec 2026 09:36:41 +0800
Message-Id: <20261231013641.1686263-1-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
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

Replace the NULL j_sb_buffer sentinel with the existing jbd2 BH_Verified
buffer bit ("metadata block has been verified ok"), as suggested by Jan
Kara.  journal_load_superblock() sets BH_Verified once the superblock
passes journal_check_superblock(); journal_fail_superblock() clears it
but keeps the buffer instead of dropping it and NULLing j_sb_buffer.

jbd2_write_superblock() now refuses to write an unverified buffer, which
covers the I/O side for all callers.  It cannot cover the in-memory side:
jbd2_journal_update_sb_errno(), jbd2_journal_update_sb_log_tail() and
jbd2_mark_journal_empty() all modify the superblock before calling it.

jbd2_journal_update_sb_errno() is the one that can run on an unverified
buffer.  jbd2_journal_load() clears JBD2_ABORT before calling
journal_reset(), so if reset fails because the journal is too short,
BH_Verified is clear while the journal is not aborted.  A subsequent
jbd2_journal_destroy() that finds a writeback error on the filesystem
device then calls jbd2_journal_abort() -> jbd2_journal_update_sb_errno().
Without a check there, s_errno would be updated in the cached buffer while
jbd2_write_superblock() returns -EIO before recomputing s_checksum, and
brelse() leaves that buffer uptodate.  A later read would see a superblock
whose checksum no longer matches.

So replace the old NULL check with a buffer_verified() check taken after
lock_buffer() and before s_errno is modified, rather than dropping it.
The other two writers only run on a loaded journal, and
jbd2_journal_destroy() already checks the bit before calling
jbd2_mark_journal_empty(), so they need no extra guard.

jbd2_journal_destroy() marks the journal empty only when the buffer is
verified, and still releases it; the init error path
(journal_init_common()) releases the buffer instead of
journal_fail_superblock().

Centralizing the validity check in the writer is more robust than
NULL-checking j_sb_buffer in every consumer, which is how the original
NULL dereference slipped through.

Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
---
 fs/jbd2/journal.c | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index 1351d6d012cc..7833c62aadfa 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -1304,15 +1304,14 @@ static unsigned long jbd2_journal_shrink_count(struct shrinker *shrink,
 }
 
 /*
- * If the journal init or create aborts, we need to mark the journal
- * superblock as being NULL to prevent the journal destroy from writing
- * back a bogus superblock.
+ * Mark the journal superblock buffer as unverified so jbd2_write_superblock()
+ * and jbd2_journal_destroy() will not write back a bogus superblock.  Keep the
+ * buffer itself: it is released by the init error path or jbd2_journal_destroy().
  */
 static void journal_fail_superblock(journal_t *journal)
 {
-	struct buffer_head *bh = journal->j_sb_buffer;
-	brelse(bh);
-	journal->j_sb_buffer = NULL;
+	if (journal->j_sb_buffer)
+		clear_buffer_verified(journal->j_sb_buffer);
 }
 
 /*
@@ -1492,6 +1491,7 @@ static int journal_load_superblock(journal_t *journal)
 		journal_fail_superblock(journal);
 		return err;
 	}
+	set_buffer_verified(bh);
 
 	journal->j_tail_sequence = be32_to_cpu(sb->s_sequence);
 	journal->j_tail = be32_to_cpu(sb->s_start);
@@ -1623,6 +1623,7 @@ static journal_t *journal_init_common(struct block_device *bdev,
 	kfree(journal->j_wbuf);
 	jbd2_journal_destroy_revoke(journal);
 	journal_fail_superblock(journal);
+	brelse(journal->j_sb_buffer);
 	lockdep_unregister_key(&journal->jbd2_trans_commit_key);
 	kfree(journal);
 	return ERR_PTR(err);
@@ -1801,7 +1802,7 @@ static int jbd2_write_superblock(journal_t *journal, blk_opf_t write_flags)
 	int ret = 0;
 
 	/* Buffer got discarded which means block device got invalidated */
-	if (!buffer_mapped(bh)) {
+	if (!buffer_mapped(bh) || !buffer_verified(bh)) {
 		unlock_buffer(bh);
 		return -EIO;
 	}
@@ -2053,11 +2054,17 @@ void jbd2_journal_update_sb_errno(journal_t *journal)
 	journal_superblock_t *sb = journal->j_superblock;
 	int errcode;
 
-	/* j_sb_buffer is NULL after journal_fail_superblock(); nothing to write */
-	if (!journal->j_sb_buffer)
-		return;
-
 	lock_buffer(journal->j_sb_buffer);
+
+	/*
+	 * Do not touch a superblock that failed verification: the write
+	 * would be refused and the buffer would keep a modified s_errno
+	 * with a stale checksum.
+	 */
+	if (!buffer_verified(journal->j_sb_buffer)) {
+		unlock_buffer(journal->j_sb_buffer);
+		return;
+	}
 	errcode = journal->j_errno;
 	if (errcode == -ESHUTDOWN)
 		errcode = 0;
@@ -2186,7 +2193,8 @@ int jbd2_journal_destroy(journal_t *journal)
 	}
 
 	if (journal->j_sb_buffer) {
-		if (!is_journal_aborted(journal)) {
+		if (!is_journal_aborted(journal) &&
+		    buffer_verified(journal->j_sb_buffer)) {
 			mutex_lock_io(&journal->j_checkpoint_mutex);
 
 			write_lock(&journal->j_state_lock);
-- 
2.39.3

