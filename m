Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716580;
	b=i3yWl8hl9SN+iC4056BNCe8hEwana2KzSnl2ZRDS7eyO8/ty42sj3PyUQRYH1+ep6dq/
	 VxCaWUWNf+kQPooqSwe0pjZKmHmSpBo/7H/PvWAKgY0NsoJETcmzb7y7+tBZRa4Th+iFW
	 8vW+fXHazafthSxZDlAaYgyy4IjGxiT9FWS7ETJt7jG4rQT/PgK0GMg9o9fjAKhYWelov
	 fIB4updMLSYPm+4IX4AArnyBgIZGWAFDbAv35dm3+5xTp7mzVxP8aDGd6VlQ7kFx/Bdv1
	 OpSznvvb+KkJN1HSjzctrcNldcgFulCama4MRwLnXyAhMC6QpDiiBZGkntkhWflJBMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716580;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dtOmJrppSQuJ0xLdqTVkpDXarUp4eo6WvD/eaz4f9OM=;
	b=aQmHQlp+SZnsBMRC0k0X0oTEeVn9rVjAtYwpqFOvosK+lLfGa5YbzjQQrexuO2IiArNg
	 rU9njvro5cYTn0RWHrzlAxpmMgsPOwi2KttVZB/y/olzWUZplHZ7OM7HvNNeUxxh3gYmu
	 9ry4mv6k/ehXX89CamIoiIJBvd9417lD77FDGHZl4T36N1oEZHrRa9tqAAgKQKONKu7TZ
	 NhyuAChm68KIKA0d+teCt0OIJQ585ZM8E57iUEuSs8LLKt2uyjsOQNg26NI0MO7xxDGuo
	 FDyD7IAWXqf5FJVp557JEY+AMVz2wrLxQ77ddb/Znp7n6v9ZNrsAkuZOK/mrmEmjzMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kkslc+J8;
	arc=none smtp.remote-ip=91.218.175.99
Received: from mta0.migadu.com (out-99.mta0.migadu.com [91.218.175.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717F1606A330
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 717F1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kkslc+J8
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=K5hJw/sNTzPdSOcRgZuGvGWMLvwJd2YYQYOH7cRd0b8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796716577; v=1; x=1797321377;
 b=kkslc+J81sXv5ZqVf40tFmn44suuh3keJN5W7RiJ01WnxikDz9fVhq9epOY2a9dBWd36XBXI
 AzehsB8hB315PBS5svAJE0YsEc8pewDykkD2qm1AIKAjpQJvRI8Afufvr2hbGMbY0Ke8rC8rCCa
 LEgu1PU8Xaed6/yZMJGOHczc=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ad762bc0b4dd24a9;
	Tue, 08 Dec 2026 07:56:17 +0000
X-Mizu-Trace-ID: ad762bc0b4dd24a9
X-Migadu-Flow: FLOW_OUT
From: Lingxing Guo <lingxing.guo@linux.dev>
To: tytso@mit.edu
Cc: jack@suse.cz,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	harshadshirwadkar@gmail.com,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Lingxing Guo <lingxing.guo@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH v2] ext4: reject fast commits for non-extent inodes
Date: Tue,  8 Dec 2026 07:55:28 +0000
Message-Id: <20261208075528.2310678-1-lingxing.guo@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208031501.1917290-1-lingxing.guo@linux.dev>
References: <20261208031501.1917290-1-lingxing.guo@linux.dev>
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

Fast commit replay expects file block mappings to use extents. Applying
ADD_RANGE or INODE records to an inode whose i_block field contains
indirect pointers or a fast symlink is not safe.

Fast commit tracking must reject unsupported inode formats before
checking the global fast commit eligibility state. Otherwise, a
non-extent update in a newer transaction can be skipped while an older
ineligible transaction is being committed. When the older transaction
is cleaned up, the ineligible flag may be cleared without advancing
s_fc_ineligible_tid to cover the newer update.

Check inode and range updates before the eligibility test, and also
reject unsupported non-extent inodes during creation. The creation
check covers newly created regular files and directories that have no
later range or inode update. Preserve the existing handling of
inline-data inodes, which have dedicated replay support. Other
non-extent inode formats conservatively force a full JBD2 commit.

Make ext4_fc_stats print all fast-commit ineligibility reasons,
including MIGRATE, VERITY, MOVE_EXT, and the new NON_EXTENT reason.

On an ext4 filesystem created with -O ^extent,^64bit,fast_commit,
a write followed by a successful fsync() and a forced QEMU power loss
caused journal recovery to fail on the original kernel. With this
change, the filesystem recovered the 8292-byte file in 3/3 trials.
Metadata-only non-extent updates, indirect directories, extent-based
files, no-fast-commit, and nodelalloc controls also recovered
successfully. Fast-symlink creation recovered successfully as well;
that test exercised the existing journal-data fallback.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Lingxing Guo <lingxing.guo@linux.dev>
---
Changes since v1:
- Check non-extent inode formats before the global eligibility test so
  s_fc_ineligible_tid is updated for newer transactions.
- Use a common helper for inode, range, and create tracking while
  preserving the existing inline-data handling.
- Extend the fast-commit reason trace output to cover all reason values.

Testing:
- Baseline: indirect-file write + fsync + forced QEMU power loss failed
  journal recovery in 1/1 trial.
- V2: the same workload recovered the 8292-byte file in 3/3 trials.
- Metadata-only non-extent updates, indirect directories, extent files,
  fast symlinks, no-fast-commit, and nodelalloc controls recovered
  successfully.

 fs/ext4/fast_commit.c       | 36 +++++++++++++++++++++++++++++++++---
 fs/ext4/fast_commit.h       |  1 +
 include/trace/events/ext4.h | 11 +++++++++--
 3 files changed, 43 insertions(+), 5 deletions(-)

diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 9beb423b208f..bfed18f6bc1f 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -235,6 +235,17 @@ static bool ext4_fc_eligible(struct super_block *sb)
 		!(ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
 }
 
+/*
+ * Fast commit replay only supports block mappings represented by extents.
+ * Inline data has its own fast-commit representation and is deliberately
+ * kept eligible here.
+ */
+static bool ext4_fc_is_non_extent_inode(struct inode *inode)
+{
+	return !ext4_has_inline_data(inode) &&
+		!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS);
+}
+
 /*
  * Wait for an inode fast-commit state bit to clear while dropping the
  * fast-commit lock around schedule().
@@ -556,6 +567,12 @@ void ext4_fc_track_create(handle_t *handle, struct dentry *dentry)
 {
 	struct inode *inode = d_inode(dentry);
 
+	if (ext4_fc_is_non_extent_inode(inode)) {
+		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
+					handle);
+		return;
+	}
+
 	if (ext4_fc_eligible(inode->i_sb))
 		__ext4_fc_track_create(handle, inode, dentry);
 }
@@ -585,6 +602,12 @@ void ext4_fc_track_inode(handle_t *handle, struct inode *inode)
 		return;
 	}
 
+	if (ext4_fc_is_non_extent_inode(inode)) {
+		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
+					handle);
+		return;
+	}
+
 	if (!ext4_fc_eligible(inode->i_sb))
 		return;
 
@@ -645,15 +668,21 @@ void ext4_fc_track_range(handle_t *handle, struct inode *inode, ext4_lblk_t star
 	if (S_ISDIR(inode->i_mode))
 		return;
 
-	if (!ext4_fc_eligible(inode->i_sb))
-		return;
-
 	if (ext4_has_inline_data(inode)) {
 		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR,
 					handle);
 		return;
 	}
 
+	if (ext4_fc_is_non_extent_inode(inode)) {
+		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
+					handle);
+		return;
+	}
+
+	if (!ext4_fc_eligible(inode->i_sb))
+		return;
+
 	args.start = start;
 	args.end = end;
 
@@ -2726,6 +2755,7 @@ static const char * const fc_ineligible_reasons[] = {
 	[EXT4_FC_REASON_MIGRATE] = "Inode format migration",
 	[EXT4_FC_REASON_VERITY] = "fs-verity enable",
 	[EXT4_FC_REASON_MOVE_EXT] = "Move extents",
+	[EXT4_FC_REASON_NON_EXTENT] = "Inode doesn't use extents",
 };
 
 int ext4_fc_info_show(struct seq_file *seq, void *v)
diff --git a/fs/ext4/fast_commit.h b/fs/ext4/fast_commit.h
index 2f77a37fb101..2e13c17a4a59 100644
--- a/fs/ext4/fast_commit.h
+++ b/fs/ext4/fast_commit.h
@@ -100,6 +100,7 @@ enum {
 	EXT4_FC_REASON_MIGRATE,
 	EXT4_FC_REASON_VERITY,
 	EXT4_FC_REASON_MOVE_EXT,
+	EXT4_FC_REASON_NON_EXTENT,
 	EXT4_FC_REASON_MAX
 };
 
diff --git a/include/trace/events/ext4.h b/include/trace/events/ext4.h
index 92048da9dae4..ded6be57e5c9 100644
--- a/include/trace/events/ext4.h
+++ b/include/trace/events/ext4.h
@@ -105,6 +105,7 @@ TRACE_DEFINE_ENUM(EXT4_FC_REASON_ENCRYPTED_FILENAME);
 TRACE_DEFINE_ENUM(EXT4_FC_REASON_MIGRATE);
 TRACE_DEFINE_ENUM(EXT4_FC_REASON_VERITY);
 TRACE_DEFINE_ENUM(EXT4_FC_REASON_MOVE_EXT);
+TRACE_DEFINE_ENUM(EXT4_FC_REASON_NON_EXTENT);
 TRACE_DEFINE_ENUM(EXT4_FC_REASON_MAX);
 
 #undef EM
@@ -141,7 +142,8 @@ TRACE_SNAP_ERR
 		{ EXT4_FC_REASON_ENCRYPTED_FILENAME,	"ENCRYPTED_FILENAME"}, \
 		{ EXT4_FC_REASON_MIGRATE,		"MIGRATE"},	\
 		{ EXT4_FC_REASON_VERITY,		"VERITY"},	\
-		{ EXT4_FC_REASON_MOVE_EXT,		"MOVE_EXT"})
+		{ EXT4_FC_REASON_MOVE_EXT,		"MOVE_EXT"},		\
+		{ EXT4_FC_REASON_NON_EXTENT,		"NON_EXTENT"})
 
 TRACE_DEFINE_ENUM(CR_POWER2_ALIGNED);
 TRACE_DEFINE_ENUM(CR_GOAL_LEN_FAST);
@@ -2911,7 +2913,8 @@ TRACE_EVENT(ext4_fc_stats,
 	),
 
 	TP_printk("dev %d,%d fc ineligible reasons:\n"
-		  "%s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u"
+		  "%s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, "
+		  "%s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, %s:%u, "
 		  "num_commits:%lu, ineligible: %lu, numblks: %lu",
 		  MAJOR(__entry->dev), MINOR(__entry->dev),
 		  FC_REASON_NAME_STAT(EXT4_FC_REASON_XATTR),
@@ -2924,6 +2927,10 @@ TRACE_EVENT(ext4_fc_stats,
 		  FC_REASON_NAME_STAT(EXT4_FC_REASON_FALLOC_RANGE),
 		  FC_REASON_NAME_STAT(EXT4_FC_REASON_INODE_JOURNAL_DATA),
 		  FC_REASON_NAME_STAT(EXT4_FC_REASON_ENCRYPTED_FILENAME),
+		  FC_REASON_NAME_STAT(EXT4_FC_REASON_MIGRATE),
+		  FC_REASON_NAME_STAT(EXT4_FC_REASON_VERITY),
+		  FC_REASON_NAME_STAT(EXT4_FC_REASON_MOVE_EXT),
+		  FC_REASON_NAME_STAT(EXT4_FC_REASON_NON_EXTENT),
 		  __entry->fc_commits, __entry->fc_ineligible_commits,
 		  __entry->fc_numblks)
 );
-- 
2.34.1

