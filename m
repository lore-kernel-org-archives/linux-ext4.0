Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291813;
	b=wK8JbsW1TMiGcw6YznV2fA2LIj1VtI5lfwnBySr/T8uquYu/vITfxSn9blcY1V05AgjK
	 ehr+qlWSVlDHEh6BzYgasfRN3aG2EkFwHtB8haV11F4Z7lorzjFIlcqtrWKhxO2bueZHN
	 GFCrl+dVaALdlKspjLpwOKVzSXqzZyTD0RQwfM9iEoTsckjWhGXU9p9Wyhf6auIghGCuM
	 79k7boprgLS2LH2nb5POs53RqHZ9SgBHaNGSg0CwR2YQoNT8ReJGEwwI06tpMeGfY0xtA
	 9S3lT+/fZ47MdDuxcVQHHInVAvh8KvnZAvcAskJC8ofIIUtf5QNfa4QDFnb58dY/7Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291813;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PdGY3ICXIBfMrQha8U91LJbs7wmx3oFlZb7o+AfttLA=;
	b=NjFF4MmH6ImMcDxS+DQLnDI71h/YbCg6An1Xo5TR5HMZunmLhSnj25do3zC3ZvymoBIO
	 eITGlo7MonJoYGQa8yOus0PCaDEclRTCIcAs29JCYuQkEmoLs6u6cXgO90yuzWcbrpPHm
	 HghFhfw15YT6cJh0n7BbMiU2eavi4os9hCtqbzaJPqqwHKqPq5OT+6P3WEDGpSRWnOAD9
	 pbG2fqxQxUvBvp/9dGQFPT2VGSmOmv3AJrwsRjPDuw06uihR59zzq3SImzeYDf6VB5/8c
	 969PBeJ2fITsyG1pxY6Q3yfBokKZ2XZ5+oiXzV5A1W5bHbG1iepOcP4lGRpOo1JIZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=DVchwwZP;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906AC606A322
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 13:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 906AC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=DVchwwZP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798291808; x=1798551008;
	bh=PdGY3ICXIBfMrQha8U91LJbs7wmx3oFlZb7o+AfttLA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=DVchwwZP7z+4zVVc2HVLO9HfAaYe+1krFrMxAtP6RDLRz9JAF54VWg04UxpL61VFg
	 XRdfr162dZBgzCc9Z3jOBmgR4U59akPG3VSgoN7k36/Upx3RnyGQQUzTFT3KZ+NdF5
	 5/3vmwp3ZwBc5T8LMEVezGhFHw53c+ddegpvAipbDS+A8XnIoldG/0UWmA8o6il2kb
	 6lmVuZVZuW3dAlk9JzXo4yBAB5PzX/DwFX5vKcKWgtQS0kdn6vETYTOf+8BHVJrRXj
	 H8SHemzO8Dl/g0b/0Bh+fmEmlXDZwFyoNkT+p0rElaJzEPsgvlr0ideUIFlVhpTPQv
	 GrZC1kQvkpe+g==
X-Pm-Submission-Id: 4jxNkk6McTz2ScQD
From: Miroslav Cimerman <mc@raidlab.org>
To: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>
Cc: "Darrick J. Wong" <djwong@kernel.org>,
	linux-ext4@vger.kernel.org
Subject: [PATCH 1/2] jbd2: drop an incomplete last transaction with async commit
Date: Sat, 26 Dec 2026 13:29:50 +0000
Message-ID: <20261226132951.290114-2-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226132951.290114-1-mc@raidlab.org>
References: <20261226132951.290114-1-mc@raidlab.org>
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

With journal_async_commit, the commit block is written together with the
rest of the transaction. After a power cut, the commit block can be on
disk while a data block is missing.

A v2/v3 checksum in the commit block covers only the commit block
itself, so PASS_SCAN accepts the transaction. PASS_REPLAY writes its
good blocks, skips the bad one and returns an error. The file system
cannot be mounted:

  JBD2: Invalid checksum recovering data block 21 in journal block 17
  JBD2: journal recovery failed
  EXT4-fs (loop0): error loading journal

At the end of PASS_SCAN, check the data blocks of the last transaction.
If one is bad, end the log before this transaction.

With barriers, this does not lose fsynced data. An fsync() returns only
after the flush that follows the commit block. If a block is missing
after a power cut, that flush did not complete.

The next transaction is written only after that flush. If a descriptor
or revoke block of the next transaction is found, this transaction was
complete. The bad block is then corruption, and the mount still fails.

A kernel without this patch writes the good blocks to the file system
before its mount fails. Dropping the transaction after that would leave
half of it there. So if all good blocks are already in their places, the
mount still fails, and e2fsck has to repair the file system.

Known limits:
- After a simple power cut, the mount can still fail if all good blocks
  have the same content as before the transaction. This was seen with
  the superblock in the first transaction after a mount.
- If a power cut interrupts the mount attempt of an older kernel, this
  patch does not notice that attempt. Part of the transaction can then
  stay in the file system without an error.
- The same can happen if ext4 recorded an error in the transaction, but
  then the file system is marked with errors and the next e2fsck checks
  it.
- If the last transaction is corrupted and no block of the next one is
  found, it can look like an interrupted one. It is then dropped with a
  notice, and fsynced data in it is lost. Fast commits after it are
  ignored as well.

Found with FuzzyRAID, a fault injection tester for RAID.

Fixes: c390087591dc ("jbd2: checksum data blocks that are stored in the journal")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
 fs/jbd2/recovery.c | 123 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 123 insertions(+)

diff --git a/fs/jbd2/recovery.c b/fs/jbd2/recovery.c
index cac8c2cd4a92..dce0c2d4faaf 100644
--- a/fs/jbd2/recovery.c
+++ b/fs/jbd2/recovery.c
@@ -487,6 +487,102 @@ static int jbd2_block_tag_csum_verify(journal_t *j, journal_block_tag_t *tag,
 		return tag->t_checksum == cpu_to_be16(csum32);
 }
 
+/* Is a data block of the journal already in its place in the file system? */
+static bool jbd2_data_block_in_place(journal_t *journal,
+				     journal_block_tag_t *tag,
+				     struct buffer_head *data_bh)
+{
+	unsigned int skip = 0;
+	struct buffer_head *fs_bh;
+	bool equal;
+
+	fs_bh = __bread(journal->j_fs_dev, read_tag_block(journal, tag),
+			journal->j_blocksize);
+	if (!fs_bh)
+		return false;
+	/* The first word of an escaped block is not the one in the journal. */
+	if (tag->t_flags & cpu_to_be16(JBD2_FLAG_ESCAPE))
+		skip = sizeof(__be32);
+	equal = !memcmp(fs_bh->b_data + skip, data_bh->b_data + skip,
+			journal->j_blocksize - skip);
+	brelse(fs_bh);
+	return equal;
+}
+
+/*
+ * Check the data blocks of the last transaction. Return true if one is bad and
+ * the good ones were not replayed yet: one of them is not in its place in the
+ * file system, or there are none.
+ *
+ * If all of them are in place, an older kernel may have replayed them before
+ * its mount failed. Return false then, so that PASS_REPLAY reports the error.
+ */
+static bool jbd2_trans_incomplete(journal_t *journal,
+				  unsigned long first_log_block,
+				  unsigned int sequence)
+{
+	int tag_bytes = journal_tag_bytes(journal);
+	unsigned long next_log_block = first_log_block;
+	struct buffer_head *bh, *data_bh;
+	journal_header_t *header;
+	journal_block_tag_t tag;
+	bool found_bad = false, found_good = false, not_in_place = false;
+	char *tagp;
+	int nr;
+
+again:
+	while (!not_in_place && !jread(&bh, journal, next_log_block)) {
+		cond_resched();
+		next_log_block++;
+		wrap(journal, next_log_block);
+
+		header = (journal_header_t *)bh->b_data;
+		if (header->h_blocktype == cpu_to_be32(JBD2_DESCRIPTOR_BLOCK)) {
+			nr = count_tags(journal, bh);
+		} else if (header->h_blocktype == cpu_to_be32(JBD2_REVOKE_BLOCK)) {
+			nr = 0;
+		} else {
+			brelse(bh);
+			break;
+		}
+
+		tagp = &bh->b_data[sizeof(journal_header_t)];
+		for (; nr > 0; nr--) {
+			memcpy(&tag, tagp, sizeof(tag));
+			if (!jread(&data_bh, journal, next_log_block)) {
+				if (!jbd2_block_tag_csum_verify(journal, &tag,
+						(journal_block_tag3_t *)tagp,
+						data_bh->b_data, sequence)) {
+					if (!found_bad) {
+						/* now check the good ones */
+						found_bad = true;
+						brelse(data_bh);
+						brelse(bh);
+						next_log_block = first_log_block;
+						goto again;
+					}
+				} else if (found_bad) {
+					/* second walk, this block is good */
+					found_good = true;
+					if (!jbd2_data_block_in_place(journal,
+							&tag, data_bh))
+						not_in_place = true;
+				}
+				brelse(data_bh);
+			}
+			next_log_block++;
+			wrap(journal, next_log_block);
+
+			tagp += tag_bytes;
+			if (!(tag.t_flags & cpu_to_be16(JBD2_FLAG_SAME_UUID)))
+				tagp += 16;
+		}
+		brelse(bh);
+	}
+
+	return found_bad && (not_in_place || !found_good);
+}
+
 static __always_inline int jbd2_do_replay(journal_t *journal,
 					  struct recovery_info *info,
 					  struct buffer_head *bh,
@@ -590,6 +686,7 @@ static int do_one_pass(journal_t *journal,
 {
 	unsigned int		first_commit_ID, next_commit_ID;
 	unsigned long		next_log_block, head_block;
+	unsigned long		last_trans_block = 0;
 	int			err, success = 0;
 	journal_superblock_t *	sb;
 	journal_header_t *	tmp;
@@ -598,6 +695,7 @@ static int do_one_pass(journal_t *journal,
 	int			blocktype;
 	__u32			crc32_sum = ~0; /* Transactional Checksums */
 	bool			need_check_commit_time = false;
+	bool			next_trans_started = false;
 	__u64			last_trans_commit_time = 0, commit_time;
 
 	/*
@@ -719,6 +817,8 @@ static int do_one_pass(journal_t *journal,
 				jbd2_debug(1,
 					"invalid descriptor block found in %lu\n",
 					next_log_block);
+			} else {
+				next_trans_started = true;
 			}
 
 			/* If it is a valid descriptor block, replay it
@@ -873,6 +973,8 @@ static int do_one_pass(journal_t *journal,
 
 chksum_ok:
 			last_trans_commit_time = commit_time;
+			last_trans_block = head_block;
+			next_trans_started = false;
 			head_block = next_log_block;
 			next_commit_ID++;
 			continue;
@@ -895,6 +997,8 @@ static int do_one_pass(journal_t *journal,
 				jbd2_debug(1, "JBD2: invalid revoke block found in %lu\n",
 					  next_log_block);
 				need_check_commit_time = true;
+			} else {
+				next_trans_started = true;
 			}
 
 			err = scan_revoke_records(journal, pass, bh,
@@ -920,6 +1024,25 @@ static int do_one_pass(journal_t *journal,
 	 */
 
 	if (pass == PASS_SCAN) {
+		/*
+		 * With async commit, the commit block of the last transaction
+		 * can be on disk while some of its data blocks are missing. The
+		 * v2/v3 checksum covers only the commit block, so check the
+		 * data blocks here. If the next transaction was started, this
+		 * one was complete. A bad data block in it is then corruption,
+		 * and PASS_REPLAY reports it.
+		 */
+		if (!info->end_transaction && !next_trans_started &&
+		    next_commit_ID != first_commit_ID &&
+		    jbd2_has_feature_async_commit(journal) &&
+		    jbd2_journal_has_csum_v2or3(journal) &&
+		    jbd2_trans_incomplete(journal, last_trans_block,
+					  next_commit_ID - 1)) {
+			next_commit_ID--;
+			head_block = last_trans_block;
+			pr_notice("JBD2: Ignoring incomplete transaction %u block %lu\n",
+				  next_commit_ID, head_block);
+		}
 		if (!info->end_transaction)
 			info->end_transaction = next_commit_ID;
 		if (!info->head_block)
-- 
2.53.0

