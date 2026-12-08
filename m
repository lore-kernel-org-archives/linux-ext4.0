Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699753;
	b=NC95j63ua+vnGU2md0bIiCfPaR8RBXHn8Nq0eB5fW00BaQXI0hWZcgiZ86qrBbW3j1ip
	 YIkUeOMGhDViQNaLz7fhTCA4Ge4rX6owydKzJqRWXveY+RO2psqQKSOZzfLB0Z6y7eD8c
	 NPwmWbq38yVb7jtxhDCawD+rYYWpiaWjPEsDdl8u709E9Yo/B3WOmQt+bL3E8xz/u05fI
	 CgW/i3SimHSP7qqu0kxrVD7syJ6z4G/KYjLu+lRPUF909syUZcJrmj9BWgG9QKaBdVtME
	 ivYN2pmV7kxo+0zhF7KbRqOZUaZjyNNrauk4ovyYN0/7QFGQ02Ecsn+sPrcaJySJnWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699753;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7EUfaz7AUKAxeAEx5a2BxmmBMWkqfDa7hJCC+yFn1RM=;
	b=Nla1QxQjnEZgiRZRkCndYR1B02qodtOTBrpo4kfAob+oVVwoH583lXakFYJcPT0FroQC
	 GAL3VDlC87NUJOqjrHBfV12GZh+qmNzeROxVVwwAn2oAYeMB9fzAsgOasO1o5S+yTl6+p
	 uT2ysZOzHZQVtHSXDgh5lkLCU7F60u9yCSe+VRNDFel4ksCqlsWMYZqmeFKk7GVSOkA6T
	 +wZYBBbYdKYOIZdFz98BHr66lJHfPgu2dydZlpJWQXcuVG4GdOkE/kbNxUj6iodew+UQ+
	 +GAUk6N/wGZ2TI6X3dcnOE34gtitcAM9LLP3KFhCOR3huNKgvYfc31s3Aa2KUde3jsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cg5GkDC1;
	arc=none smtp.remote-ip=91.218.175.92
Received: from mta0.migadu.com (out-92.mta0.migadu.com [91.218.175.92])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C1D606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 03:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cg5GkDC1
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/7SdISe2ioTpzTIJ627eC9iNOoahRk/VBjCvjkD2v0I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796699750; v=1; x=1797304550;
 b=cg5GkDC1ZWklK6k+Up1FNNIDyVBtLrGzmibsZHhqYssk/hGogl9L3Z+BzMbVAYMRPHAM2AaB
 V/AofWZ6ssSePp4ziJz3DfhMYuMvATwsocctqRKUccmXmB5HfebMK3iCl1DKKIcDEFJibhEuP2+
 J8w6hwH9DyH5QuReDVv2buKU=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6495a89cc9217d79;
	Tue, 08 Dec 2026 03:15:50 +0000
X-Mizu-Trace-ID: 6495a89cc9217d79
X-Migadu-Flow: FLOW_OUT
From: Lingxing Guo <lingxing.guo@linux.dev>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	harshadshirwadkar@gmail.com,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lingxing Guo <lingxing.guo@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH] ext4: reject fast commits for non-extent inodes
Date: Tue,  8 Dec 2026 03:15:01 +0000
Message-Id: <20261208031501.1917290-1-lingxing.guo@linux.dev>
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

Fast commit replay assumes that file block mappings use extents.
However, ext4_fc_track_range() and ext4_fc_track_inode() do not check
whether the inode uses extent-based mapping.

On a filesystem with fast_commit enabled but without the extents
feature (e.g. an ext3 filesystem upgraded in place), writing to an
indirect-mapped file and calling fsync() can generate ADD_RANGE
records. After a crash, fast commit replay interprets the inode's
indirect block pointers as an extent tree and may overwrite them
while reconstructing the mappings.

This can corrupt the inode and cause journal recovery to fail,
leaving the filesystem unmountable.

Tracking inode updates without block allocation is also unsafe,
as replay may process the INODE record using extent-specific
operations.

Mark transactions involving non-extent inodes as fast commit
ineligible in both ext4_fc_track_range() and ext4_fc_track_inode().
This forces a full journal commit instead of generating fast
commit records that cannot be safely replayed.

The issue was reproduced on an ext4 filesystem created with
-O ^extent,^64bit,fast_commit. A write followed by fsync()
and a simulated crash caused journal recovery to fail.

With the fix, the filesystem mounted successfully and the
file contents were preserved. Metadata-only updates on indirect
inodes also recovered successfully, while extent-based files
continued to use fast commits.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Lingxing Guo <lingxing.guo@linux.dev>
---
 fs/ext4/fast_commit.c       | 13 +++++++++++++
 fs/ext4/fast_commit.h       |  1 +
 include/trace/events/ext4.h |  4 +++-
 3 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 9beb423b208f8..eaddb59b3e195 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -588,6 +588,12 @@ void ext4_fc_track_inode(handle_t *handle, struct inode *inode)
 	if (!ext4_fc_eligible(inode->i_sb))
 		return;
 
+	if (!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS)) {
+		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
+					handle);
+		return;
+	}
+
 	/*
 	 * Fast commit snapshots inode state at commit time, so there's no need
 	 * to wait for EXT4_STATE_FC_COMMITTING here. If the inode is already
@@ -648,6 +654,12 @@ void ext4_fc_track_range(handle_t *handle, struct inode *inode, ext4_lblk_t star
 	if (!ext4_fc_eligible(inode->i_sb))
 		return;
 
+	if (!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS)) {
+		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
+					handle);
+		return;
+	}
+
 	if (ext4_has_inline_data(inode)) {
 		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR,
 					handle);
@@ -2726,6 +2738,7 @@ static const char * const fc_ineligible_reasons[] = {
 	[EXT4_FC_REASON_MIGRATE] = "Inode format migration",
 	[EXT4_FC_REASON_VERITY] = "fs-verity enable",
 	[EXT4_FC_REASON_MOVE_EXT] = "Move extents",
+	[EXT4_FC_REASON_NON_EXTENT] = "Inode doesn't use extents",
 };
 
 int ext4_fc_info_show(struct seq_file *seq, void *v)
diff --git a/fs/ext4/fast_commit.h b/fs/ext4/fast_commit.h
index 2f77a37fb1018..2e13c17a4a59d 100644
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
index 92048da9dae43..3f52f73b60bf5 100644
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
+		{ EXT4_FC_REASON_NON_EXTENT,	"NON_EXTENT"})
 
 TRACE_DEFINE_ENUM(CR_POWER2_ALIGNED);
 TRACE_DEFINE_ENUM(CR_GOAL_LEN_FAST);
-- 
2.34.1

