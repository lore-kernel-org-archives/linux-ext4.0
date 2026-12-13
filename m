Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139582;
	b=upZYn8j2t5LLml1Fx1Y68Tazt3yzIQamUWzS6ZqhlZmTeg+z5hqmdRLfKKxXaMTwhPyk
	 b6/ujbJpsUkntswUgxg0x9sIf5uNIy1qpP7W7aZ6DsizL2Rj27kMeODIeR8VrKWPIzxVX
	 SWFWSKiO5WS+sPK/3FCfNL1x38eh+8Eb5U865WvoNpYEYLhJWn7ByouWttrlm1Xh0Y2l6
	 M7UTMY2606Yl5oSZGN36nQjBVma7VKHNaVMISXU7Kcu1Bo1hpahFDFtvm8mk6GJM6qvig
	 V114zOA+KT3RCo4bZt8bOK8CBEjZQQ36x9bso10ylATuUxkn9+c7tv8PztIQgDMzAkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6Bq1ltd6kefHe3TJqZD1EbRxs9Ofay/f89ja5Mekh1k=;
	b=N93NkLmPQcid6Shm8FJvzIUcs2xk7Tv7vnMcklTDi5fPnQspxOuBaxYm4NfTELOnDLNh
	 n1oAlUxNuMkdmoGPtam4kTrcmFxoWmeEo5mJr3NhD+naFX5e7rgGKn+fTMDtU7/VI6Z17
	 3x3iYrS4nRqE9csTs2DnMIUsuNeXPlQLHAz3qtaHXDkPVCv2d7RGacXdgYFVG6y5MPeMJ
	 oawpgw0dwZIyCnoaXhypEzPCk8x/nG463MBCksAAIvb4PBBZUNILgSt9M3qdSPVA5KOl5
	 7Q9Ydg+Xwuh4nAmEFlt5RkU5fUpA+/hxecBc/5dtTIOI+MtGzptr808OJ8nmlC8VGKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=bVKPhMQC;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B6A606A680
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B6A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=bVKPhMQC
Received: from trampoline.thunk.org (pool-173-48-102-67.bstnma.fios.verizon.net [173.48.102.67])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BD5Q5bw032343
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 00:26:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797139567; bh=6Bq1ltd6kefHe3TJqZD1EbRxs9Ofay/f89ja5Mekh1k=;
	h=From:Subject:Date:Message-ID:MIME-Version;
	b=bVKPhMQCjIYRERa5M9a3DumZrbNMCxMmoa9THS7S2WzmS2YCJJbitXIaXItdVmRKZ
	 vtbXAY1Z96CGh5moIHoB38zx6hEhSigBX7DKbLOrJzZ+yEHte2SCnn6KAToBdr8SyF
	 HSJQaCOWj/SG/L5Njwu2L4Se8JMTeZ/lENgiwSxAaFUJhgTcIlJn6yzxT+lAJ7uxuC
	 2ndP+k9+hLROR2Wl7Ndn6djopBAad83yPS5v9o1Dx93Upt8TgO7hc/MHgnm9BlpMIR
	 lqzbbwOcSk57etAauIaF3/niJ1DkNG6HWspPYJMXjaOCekBBFALgwwtieM9AOP1Qz5
	 cYnFI65SUoK4A==
Received: by trampoline.thunk.org (Postfix, from userid 15806)
	id 705DC2E0121; Sun, 13 Dec 2026 00:26:05 -0500 (EST)
From: "Theodore Ts'o" <tytso@mit.edu>
To: Ext4 Developers List <linux-ext4@vger.kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>, stable@kernel.org
Subject: [PATCH 02/15] jbd2: reset log head when enabling fast commit after cycle record
Date: Sun, 13 Dec 2026 00:25:48 -0500
Message-ID: <20261213052604.3026989-3-tytso@mit.edu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213052604.3026989-1-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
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

In commit c7fc60555864 ("jbd2: continue to record log between each
mount") ext4 unconditionally enabled JBD2_CYCLE_RECORD so that new
transactions are recorded starting after the last recorded
transaction, instead of reseting the journal head to the beginning of
the journal when the file system is mounted.

This can potentially break if at the time when tune2fs -O fast_commit
is first enabled, or when we switch from data=journal to data=ordered,
jhead is in the fast_commit region of the journal, hilarity can ensue,
with normal jbd2 transactions getting written into the fast commit
area.

Fix this by having jbd2_journal_initialize_fast_commit() reseting
j_head and j_tail to the beginning of the journal if j_head is in the
fast commit part of the journal, and persisting the new j_tail before
starting the journal.

Also add a safety guard to make sure jbd2_journal_initialize_fast_commit()
is only called once, and to document in jbd2_journal_set_features()
that enabling the fast commit feature must only be done on an idle,
empty journal immediately after jbd2_journal_load(),

Cc: stable@kernel.org
Fixes: c7fc60555864 ("jbd2: continue to record log between each mount")
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
---
 fs/jbd2/journal.c | 54 +++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 47 insertions(+), 7 deletions(-)

diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index eb8e944f1f9e..686b3bb03472 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -2280,7 +2280,12 @@ static int
 jbd2_journal_initialize_fast_commit(journal_t *journal)
 {
 	journal_superblock_t *sb = journal->j_superblock;
+	struct buffer_head **wbuf;
 	unsigned long long num_fc_blks;
+	unsigned long new_last, tail_blk = 0;
+	tid_t tail_seq = 0;
+	bool reset_head = false, update_sb = false;
+	int err;
 
 	num_fc_blks = jbd2_journal_get_num_fc_blks(sb);
 	if (num_fc_blks > journal->j_last)
@@ -2289,17 +2294,50 @@ jbd2_journal_initialize_fast_commit(journal_t *journal)
 		return -ENOSPC;
 
 	/* Are we called twice? */
-	WARN_ON(journal->j_fc_wbuf != NULL);
-	journal->j_fc_wbuf = kmalloc_objs(struct buffer_head *, num_fc_blks);
-	if (!journal->j_fc_wbuf)
+	if (WARN_ON(journal->j_fc_wbuf != NULL))
+		return -EINVAL;
+
+	wbuf = kmalloc_objs(struct buffer_head *, num_fc_blks);
+	if (!wbuf)
 		return -ENOMEM;
 
+	read_lock(&journal->j_state_lock);
+	new_last = journal->j_last - num_fc_blks;
+	if ((journal->j_flags & JBD2_LOADED) &&
+	    (journal->j_head >= new_last || journal->j_tail >= new_last)) {
+		reset_head = true;
+		if (!(journal->j_flags & JBD2_FLUSHED)) {
+			update_sb = true;
+			tail_seq = journal->j_tail_sequence;
+			tail_blk = journal->j_first;
+		}
+	}
+	read_unlock(&journal->j_state_lock);
+
+	if (update_sb) {
+		mutex_lock_io(&journal->j_checkpoint_mutex);
+		err = jbd2_journal_update_sb_log_tail(journal, tail_seq,
+						      tail_blk, REQ_FUA);
+		mutex_unlock(&journal->j_checkpoint_mutex);
+		if (err) {
+			kfree(wbuf);
+			return err;
+		}
+	}
+
+	write_lock(&journal->j_state_lock);
+	journal->j_fc_wbuf = wbuf;
 	journal->j_fc_wbufsize = num_fc_blks;
 	journal->j_fc_last = journal->j_last;
-	journal->j_last = journal->j_fc_last - num_fc_blks;
+	journal->j_last = new_last;
 	journal->j_fc_first = journal->j_last + 1;
 	journal->j_fc_off = 0;
 	journal->j_free = journal->j_last - journal->j_first;
+	if (reset_head) {
+		journal->j_head = journal->j_first;
+		journal->j_tail = journal->j_first;
+	}
+	write_unlock(&journal->j_state_lock);
 
 	return 0;
 }
@@ -2311,8 +2349,10 @@ jbd2_journal_initialize_fast_commit(journal_t *journal)
  * @ro: bitmask of features that force read-only mount
  * @incompat: bitmask of incompatible features
  *
- * Mark a given journal feature as present on the
- * superblock.  Returns true if the requested features could be set.
+ * Mark a given journal feature as present on the superblock.  Returns true if
+ * the requested features could be set.  Enabling
+ * %JBD2_FEATURE_INCOMPAT_FAST_COMMIT must only be done on an idle, empty
+ * journal (immediately after jbd2_journal_load()).
  *
  */
 
@@ -2347,7 +2387,7 @@ int jbd2_journal_set_features(journal_t *journal, unsigned long compat,
 
 	sb = journal->j_superblock;
 
-	if (incompat & JBD2_FEATURE_INCOMPAT_FAST_COMMIT) {
+	if (INCOMPAT_FEATURE_ON(JBD2_FEATURE_INCOMPAT_FAST_COMMIT)) {
 		if (jbd2_journal_initialize_fast_commit(journal)) {
 			pr_err("JBD2: Cannot enable fast commits.\n");
 			return 0;
-- 
2.53.0

