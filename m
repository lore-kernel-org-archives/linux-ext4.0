Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909890;
	b=oIQdN5r+9YOvC7kQjloNZuC5ZtxU4l8Ol9HyeqU/gAzXeg2OWCrsfFo4vFjizMILYt2b
	 +W8dqQH5ViMalB8gkhrafETmY6xBrsQPBdQiMwukAfHQVlV/LEhjrMg/DXXrCRCvlN1kD
	 uiXofiRdGJARrUgks4BaR8E8/GpIP3yFqsS/oE4wQg5KpiCKxZsGKCt4juz3NUHL+E5US
	 /gfa4r/BWw3K+8LII78RlUqIhrpcotKEZsp698u/gQvz5BFL/hBvfcgvbRahHPqiy1WN5
	 ys3MB9Xx9NrdZUZVj735g9zC2xlszwjW5HVkd3vwbnwO8UiFDh5a+AFQOyIgEAMZi1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909890;
	h=DMARC-Filter:DKIM-Signature:To:From:Content-Type:Cc:Mime-Version:
	 In-Reply-To:X-Lms-Return-Path:Subject:Content-Transfer-Encoding:Date:
	 Message-Id:References:X-Original-From;
	bh=6xNY+TRAhvNKh5VMdvgRzu7FWoffviAdApzRN5jJtNg=;
	b=O33cZYwNYCb5k8snzVciEjmbCaPaWIA92Ya+nAk6rIV64y6p5HMpjuK06oYoDD8BAgmY
	 tminGlu+gFrzixCxpYY3MkVCeog/JxruwlBFtcudCYHgoQo+quYPaoAC+iNVVCMJAgErP
	 /zeVgfvLMTj1TP12XnUR/Gg2WiuCFwmvW8Sb06bILios0xCXHJAtoB15ic9r+tf3ntnZd
	 JS5J17jo7osPBM+PVbNJeR4oIWSAHV/hksxIbUtvgblYv7MYQmIdgBY2HGKC0vpCAwjhi
	 sgf1cNMZ62vNseia9SOqwqjRciEaZxSOS4o/AW7sL5I+ojIqzTBH6IJXUIeiSrplrCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=FZTMulMw;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF25E606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF25E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=FZTMulMw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797909880; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=6xNY+TRAhvNKh5VMdvgRzu7FWoffviAdApzRN5jJtNg=;
 b=FZTMulMw1fhz3aXwBg/kXWPR9X67thaBUbeLe9QJjzcrECYi8nm5ZJ+528T2xhHXOk135a
 wrw0hd7Ztyy3RsbbGePXHOxZ9HNidbv5qMdfEieskAAbp5tWdmvf58EsTyj1rnZOYPT8Jr
 blg0goOt/VlHmFSHbxMhFpm5QSHd41xxd4HK6bWg2R3slBrq36+C1FyNb/VJROVan6XNZj
 uQ+PUjyS+C363sVxhUV9rXvTOB+SWcnWZuFginSDa+s4p3EEmJX/ZWxK/Zg3Qn/Flwixxd
 ErbzDUaKZN567CpSkDz3R3EIvgBiNu/9RmDr4kNdW0qrqfu0XS/gxCVKRwH8JA==
To: "Theodore Ts'o" <tytso@mit.edu>, "Jan Kara" <jack@suse.cz>
From: "Xing Ma" <maxing.lan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Zhang Yi" <yi.zhang@huawei.com>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261222112403.1344614-1-maxing.lan@bytedance.com>
X-Lms-Return-Path: <lba+26b29ed76+7ee04f+vger.kernel.org+maxing.lan@bytedance.com>
Subject: [PATCH 2/3] jbd2: return -EIO from jbd2_complete_transaction() on aborted journal
Content-Transfer-Encoding: 7bit
Date: Tue, 22 Dec 2026 11:24:05 +0800
Message-Id: <20261222112403.1344614-3-maxing.lan@bytedance.com>
References: <20261222112403.1344614-1-maxing.lan@bytedance.com>
X-Original-From: Xing Ma <maxing.lan@bytedance.com>

Commit d76a3a77113d ("ext4/jbd2: don't wait (forever) for stale tid
caused by wraparound") introduced jbd2_complete_transaction() to
replace direct jbd2_log_start_commit() / jbd2_log_wait_commit() pairs,
returning 0 directly without calling jbd2_log_wait_commit() when tid is
neither running nor committing.

When a committing transaction fails with an I/O error,
jbd2_journal_commit_transaction() calls jbd2_journal_abort() (setting
JBD2_ABORT under write_lock(&journal->j_state_lock)) during phases 1-5
before phase 7 acquires write_lock(&journal->j_state_lock) to advance
j_commit_sequence and clear j_committing_transaction.  If a caller
enters jbd2_complete_transaction() after phase 7 completes, tid is
neither running nor committing, so it skips jbd2_log_wait_commit() and
returns 0 instead of -EIO despite the aborted journal.

When tid matches neither j_running_transaction nor
j_committing_transaction, check is_journal_aborted(journal) while still
holding read_lock(&journal->j_state_lock) and return -EIO if the
journal has aborted.  Because jbd2_journal_abort() sets JBD2_ABORT
under write_lock(&journal->j_state_lock) before phase 7 clears
j_committing_transaction under the same lock, callers observe either
j_committing_transaction->t_tid == tid (and wait for phase 7 cleanup in
jbd2_log_wait_commit(), which returns -EIO) or JBD2_ABORT here.
Keeping the running and committing paths unchanged preserves the
existing completion-wait semantics for in-flight transactions even
after an abort.

Note that this returns -EIO reflecting the aborted journal state even
when an earlier tid had already completed prior to a subsequent journal
abort, matching jbd2_log_wait_commit() and jbd2_fc_begin_commit().  All
current callers (ext4_fc_commit(), jbd2_fc_end_commit_fallback(), and
ocfs2_sync_file()) propagate negative errors to their callers;
jbd2_transaction_committed() is left unchanged as a boolean predicate
for ext4_inode_datasync_dirty().

Verified in KVM (CONFIG_PROVE_LOCKING=y) by invoking
jbd2_complete_transaction() with a finished tid: on a healthy journal
both unpatched and patched kernels return 0, whereas on an aborted
journal the unpatched kernel returns 0 and the patched kernel returns
-EIO.

Fixes: d76a3a77113d ("ext4/jbd2: don't wait (forever) for stale tid caused by wraparound")
Cc: stable@vger.kernel.org
Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 fs/jbd2/journal.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index eb8e944f1f9e..d323b52fed33 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -793,16 +793,13 @@ int jbd2_transaction_committed(journal_t *journal, tid_t tid)
 EXPORT_SYMBOL(jbd2_transaction_committed);
 
 /*
- * When this function returns the transaction corresponding to tid
- * will be completed.  If the transaction has currently running, start
- * committing that transaction before waiting for it to complete.  If
- * the transaction id is stale, it is by definition already completed,
- * so just return SUCCESS.
+ * Wait for the transaction corresponding to tid to complete.  If the
+ * transaction is currently running, start committing it before waiting.
+ * If tid is neither running nor committing, return -EIO if the journal
+ * has aborted (matching jbd2_log_wait_commit()), otherwise return 0.
  */
 int jbd2_complete_transaction(journal_t *journal, tid_t tid)
 {
-	int	need_to_wait = 1;
-
 	read_lock(&journal->j_state_lock);
 	if (journal->j_running_transaction &&
 	    journal->j_running_transaction->t_tid == tid) {
@@ -813,11 +810,13 @@ int jbd2_complete_transaction(journal_t *journal, tid_t tid)
 			goto wait_commit;
 		}
 	} else if (!(journal->j_committing_transaction &&
-		     journal->j_committing_transaction->t_tid == tid))
-		need_to_wait = 0;
+		     journal->j_committing_transaction->t_tid == tid)) {
+		int ret = is_journal_aborted(journal) ? -EIO : 0;
+
+		read_unlock(&journal->j_state_lock);
+		return ret;
+	}
 	read_unlock(&journal->j_state_lock);
-	if (!need_to_wait)
-		return 0;
 wait_commit:
 	return jbd2_log_wait_commit(journal, tid);
 }
-- 
2.39.5
