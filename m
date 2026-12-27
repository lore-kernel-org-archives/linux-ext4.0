Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359326;
	b=PS54bJJcO1/Q3KYwJGO6hcplP0yNnK3RKi8Hi3ipfkoUeXXXTgOHfgDQhT3ZxL9hjUSb
	 H8ERLqtFYEHZvxpIUPTVsfeNpIlhKwW/Ktbp3tFxstbiNKp4BiiZxByDxixHnjzr+VxGv
	 aGRXQmCsq7+O+abknjQ9BrSV4m1KdL2Ok9h6w62zuUTD2nxL4KDthh6HXkTk9xCx6kV3x
	 5zlNPQRUjxCX00l9E2BXmPw6WQtoqcK+cwiq1ysgktgz7PIak8zdDmbsk6qfRqWLoiOK2
	 zfUxbG7F0xh7EIUGf/nPN2YPeuw0WRDx3IbBkvelUY/CHQY16ecB8LEvZed5njziYPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359326;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=eT4d7W30FGpLovB0Locd4utoqhxJzhOm0HAfIHsB530=;
	b=3KBaYZjZMsukBio4b8E3RGIycgnOaFg7NPIAt3P9jyVyd3zLhSn5OtbA/O3IHUtKbVZT
	 obA4hD8T/YfzCOLgM17mzhd/APLEtSzLuIP9G+TEs8T568rPmE3flUIu/GHo2A3kwEfJK
	 Ug7gwQMVphbwKa7WTolmw5NV2s3r4f74nVX6xRO/1qSi2UQDWGk2HNZ0iI159kkqiNrjC
	 BwqM/yI0fCY8YQVmhiYOn5o+5RDgpTDSGicAixwUJ7T/KQ1HNx5IKTq5L6JTSr4AtdDDH
	 1LaVKnPFl3Pcxo8GvVXe0pMp2FfchagtCcIahp7tCVXCCKq++jpuiKj4RC8xLTrsawA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=e67FG+ZP;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2A3606A31F;
	Sun, 27 Dec 2026 08:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB2A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=e67FG+ZP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=eT
	4d7W30FGpLovB0Locd4utoqhxJzhOm0HAfIHsB530=; b=e67FG+ZPbWR6+S8cvG
	1S/fw1ghuOch9P292j0e6ZrJVNPfB33vziN1Neva8geAmbSEbXqiPeo+r+QtzAcX
	qEvXxzpPZmXYV1v4FXi6TYudYfP0ZJQZOOs0Ic/3q9OdnivCo9ksu3KJmJhejkkp
	ASFMVNeWsfa/WbpnWdRaS93jo=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgCnZx7vyDBr43KPNQ--.60648S2;
	Sun, 27 Dec 2026 16:14:40 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	linux-ext4@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ext4: reject inode creation exceeding journal credit limit
Date: Sun, 27 Dec 2026 08:14:38 +0000
Message-Id: <20261227081438.3016431-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PSgvCgCnZx7vyDBr43KPNQ--.60648S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jry7tw1DGFW5ZF17Wr1xKrg_yoW3CrWDpa
	nxKr1rurs09a47Za1fCr4UJFya9w4IkFy7WryYkrn7Kan5Xr92qrW5tr1YyFyUtFWag3Wj
	qF1UC3yDG3yjka7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joVbgUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzxBVY2swyPB42QAA3r


When creating a directory with a default POSIX ACL, ext4 reserves credits
for copying both the access and default ACL to the new directory.  With
the ea_inode feature, the credits needed for each ACL grow with the ACL
value size.  A sufficiently large inherited ACL can therefore make the
requested transaction larger than the maximum user transaction supported
by a small journal.

JBD2 rounds the revoke-record count passed to jbd2__journal_start() up to
the number of revoke descriptor blocks needed to store the records.  The
resulting credits are checked against the per-handle limit in
start_this_handle().  An oversized request currently triggers a JBD2
WARN_ON(), and __ext4_new_inode() reports the resulting -ENOSPC through
ext4_std_error().  A normal user request can therefore force an otherwise
healthy filesystem read-only, or panic with errors=panic or panic_on_warn.

Add a JBD2 helper that rounds revoke records into blocks and applies the
same reserved and total credit limits used when starting a handle.  Use it
to reject an oversized inode-creation request before JBD2 warns.  Check
ext4's journal state first so an already-aborted journal still follows
ext4's normal error handling.  The credit check only examines the request;
it does not reserve credits or start a handle.

Do not report -ENOSPC or -ENOMEM from a failed journal start as a
filesystem error; the transaction has not started and the inode bitmap has
not been modified.  Continue to report other failures, such as -EROFS if
the journal aborts after ext4_journal_check_start() succeeds, so the
configured filesystem error policy is still applied in that case.  The
journal limits used by this check are fixed for the lifetime of the mounted
journal, so the preflight check requires no additional locking.

Fixes: af65207c76ce ("ext4: fix __ext4_new_inode() journal credits calculation")
Cc: stable@vger.kernel.org

Tested: build of fs/ext4/ialloc.o, fs/ext4/ext4_jbd2.o, and fs/jbd2/transaction.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
 fs/ext4/ext4_jbd2.c   |  2 +-
 fs/ext4/ext4_jbd2.h   |  1 +
 fs/ext4/ialloc.c      | 12 +++++++++++-
 fs/jbd2/transaction.c | 23 +++++++++++++++++++----
 include/linux/jbd2.h  | 23 +++++++++++++++++++++++
 5 files changed, 55 insertions(+), 6 deletions(-)

diff --git a/fs/ext4/ext4_jbd2.c b/fs/ext4/ext4_jbd2.c
index a52998c709da9..0e0cad488750d 100644
--- a/fs/ext4/ext4_jbd2.c
+++ b/fs/ext4/ext4_jbd2.c
@@ -76,7 +76,7 @@ static void ext4_put_nojournal(handle_t *handle)
 /*
  * Wrappers for jbd2_journal_start/end.
  */
-static int ext4_journal_check_start(struct super_block *sb)
+int ext4_journal_check_start(struct super_block *sb)
 {
 	int ret;
 	journal_t *journal;
diff --git a/fs/ext4/ext4_jbd2.h b/fs/ext4/ext4_jbd2.h
index be54e93bde0b1..5fbe5518847da 100644
--- a/fs/ext4/ext4_jbd2.h
+++ b/fs/ext4/ext4_jbd2.h
@@ -180,6 +180,7 @@ int __ext4_handle_dirty_metadata(const char *where, unsigned int line,
 handle_t *__ext4_journal_start_sb(struct inode *inode, struct super_block *sb,
 				  unsigned int line, int type, int blocks,
 				  int rsv_blocks, int revoke_creds);
+int ext4_journal_check_start(struct super_block *sb);
 int __ext4_journal_stop(const char *where, unsigned int line, handle_t *handle);
 
 /* Note:  Do not use this for NULL handles.  This is only to determine if
diff --git a/fs/ext4/ialloc.c b/fs/ext4/ialloc.c
index 3f24063d50e80..0d8e93993cb67 100644
--- a/fs/ext4/ialloc.c
+++ b/fs/ext4/ialloc.c
@@ -1084,6 +1084,15 @@ struct inode *__ext4_new_inode(const struct mnt_idmap *idmap,
 			goto out;
 		}
 		nblocks += ret2;
+		if (!(sbi->s_mount_state & EXT4_FC_REPLAY)) {
+			err = ext4_journal_check_start(sb);
+			if (err)
+				goto out;
+			err = jbd2_journal_check_start(sbi->s_journal, nblocks, 0,
+						       ext4_trans_default_revoke_credits(sb));
+			if (err)
+				goto out;
+		}
 	}
 
 	if (!goal)
@@ -1165,7 +1174,8 @@ struct inode *__ext4_new_inode(const struct mnt_idmap *idmap,
 				 ext4_trans_default_revoke_credits(sb));
 			if (IS_ERR(handle)) {
 				err = PTR_ERR(handle);
-				ext4_std_error(sb, err);
+				if (err != -ENOSPC && err != -ENOMEM)
+					ext4_std_error(sb, err);
 				goto out;
 			}
 		}
diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
index 85d84d909f785..5555c70a4d214 100644
--- a/fs/jbd2/transaction.c
+++ b/fs/jbd2/transaction.c
@@ -194,6 +194,23 @@ static int jbd2_max_user_trans_buffers(journal_t *journal)
 				journal->j_transaction_overhead_buffers;
 }
 
+static int jbd2_check_start(journal_t *journal, int blocks, int rsv_blocks)
+{
+	int max = jbd2_max_user_trans_buffers(journal);
+
+	if (rsv_blocks > max / 2 || rsv_blocks + blocks > max)
+		return -ENOSPC;
+	return 0;
+}
+
+int jbd2_journal_check_start(journal_t *journal, int blocks, int rsv_blocks,
+			     int revoke_records)
+{
+	blocks += jbd2_revoke_records_to_blocks(journal, revoke_records);
+	return jbd2_check_start(journal, blocks, rsv_blocks);
+}
+EXPORT_SYMBOL_GPL(jbd2_journal_check_start);
+
 /*
  * Wait until we can add credits for handle to the running transaction.  Called
  * with j_state_lock held for reading. Returns 0 if handle joined the running
@@ -325,8 +342,7 @@ static int start_this_handle(journal_t *journal, handle_t *handle,
 	 * size and limit the number of total credits to not exceed maximum
 	 * transaction size per operation.
 	 */
-	if (rsv_blocks > jbd2_max_user_trans_buffers(journal) / 2 ||
-	    rsv_blocks + blocks > jbd2_max_user_trans_buffers(journal)) {
+	if (jbd2_check_start(journal, blocks, rsv_blocks)) {
 		printk(KERN_ERR "JBD2: %s wants too many credits "
 		       "credits:%d rsv_credits:%d max:%d\n",
 		       current->comm, blocks, rsv_blocks,
@@ -480,8 +496,7 @@ handle_t *jbd2__journal_start(journal_t *journal, int nblocks, int rsv_blocks,
 		return handle;
 	}
 
-	nblocks += DIV_ROUND_UP(revoke_records,
-				journal->j_revoke_records_per_block);
+	nblocks += jbd2_revoke_records_to_blocks(journal, revoke_records);
 	handle = new_handle(nblocks);
 	if (!handle)
 		return ERR_PTR(-ENOMEM);
diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
index 94f71291ba1fb..877c1308f799e 100644
--- a/include/linux/jbd2.h
+++ b/include/linux/jbd2.h
@@ -1523,6 +1523,22 @@ static inline handle_t *journal_current_handle(void)
  * Register buffer modifications against the current transaction.
  */
 
+/**
+ * jbd2_journal_check_start - check whether a handle fits the journal limits
+ * @journal: initialized, live journal
+ * @blocks: requested buffer credits
+ * @rsv_blocks: requested reserved buffer credits
+ * @revoke_records: requested revoke records
+ *
+ * Checks the same per-handle limits as jbd2__journal_start(), including
+ * converting revoke records to revoke descriptor blocks.  Returns 0 if the
+ * request fits, or -ENOSPC otherwise.  The check does not reserve credits,
+ * start a handle, or check the journal's health.  A subsequent journal start
+ * may still fail for other reasons.  The journal's credit limits are fixed
+ * while it is live, so callers do not need to hold j_state_lock.
+ */
+int jbd2_journal_check_start(journal_t *journal, int blocks, int rsv_blocks,
+			     int revoke_records);
 extern handle_t *jbd2_journal_start(journal_t *, int nblocks);
 extern handle_t *jbd2__journal_start(journal_t *, int blocks, int rsv_blocks,
 				     int revoke_records, gfp_t gfp_mask,
@@ -1814,6 +1830,13 @@ static inline tid_t  jbd2_get_latest_transaction(journal_t *journal)
 	return tid;
 }
 
+static inline int jbd2_revoke_records_to_blocks(journal_t *journal,
+						int revoke_records)
+{
+	return DIV_ROUND_UP(revoke_records,
+			    journal->j_revoke_records_per_block);
+}
+
 static inline int jbd2_handle_buffer_credits(handle_t *handle)
 {
 	journal_t *journal;
-- 
2.47.1

