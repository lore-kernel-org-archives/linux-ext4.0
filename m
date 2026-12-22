Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909875;
	b=Gb22Gk/r3rAizjWWiNi3HrhIhYUAvj5TDu/HJxJlY2+qd5247ZYsCHKOjXPdPnVXOqwE
	 1ht/EuSbELNQppk3yWCIZbzcBudRQNqwNfbuzAcaVCYvKjDQtjZIdqVXNtJIIx/mFzSpL
	 h8AKhqpaKRQpwenEeaHL6Be2wC/tr8wdX49H+87Dt2vnzV7bXuvcds3E1i0xmL0XmshBY
	 XLEFwq+NZIk0RWfpxwJ0aNEg39gu4rFz9gV0AImKnyJ8IPSTXqg0u8i/8cgY9pT/xcO4y
	 DaO2uVTY71olA5MyApkisadZ5+goYZh84UiQyJ4hK//fwD6I94CzkrjJUpDV8Rh9ZhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909875;
	h=DMARC-Filter:DKIM-Signature:To:Cc:From:Message-Id:Mime-Version:
	 In-Reply-To:Content-Type:Subject:Date:X-Lms-Return-Path:
	 X-Original-From:Content-Transfer-Encoding:References;
	bh=o5zGjajqqAt3rE2pnTsS5NveXGp5k4tC27/r5KylT4c=;
	b=gOUlwXuoUDAGNNbHw2F9YiVF2fz0frNNMyjmtLr8HHvNuW4ek5Vk5RLpoSGRE798F+52
	 XHgHQ6TSsvfNzHg7bfamlIgETqUHyfdHK1EuV/wKI8K1JpdF70QHbKFaMgZJpP4Pplup+
	 +CCzbjaI/sQKvmQH6ekr0VPUncbgr15luJ1f11dEnzGAUhINyjynCM/ypsrPQMLxFcHyN
	 GI3vV+as/ZzIN08JK1qnaLOk5+kXyy7QtMor4R/NtLE1nAoTdKDLnoQfsHGcb/X5OCMSp
	 ZCNz3HFwuwHl0cfLPa4ChukciD+17b6oleegMSgMGKzGcSHcCcFeK07bblz3aeB0n+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=LvM4KxIs;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF12C606A333
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF12C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=LvM4KxIs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797909869; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=o5zGjajqqAt3rE2pnTsS5NveXGp5k4tC27/r5KylT4c=;
 b=LvM4KxIs52XLzR6Gn82egVxW5/193IsZF81lckanHVzYg24NIAIQk7kduJsPDBULNt8h3t
 3URRKYJ/XIwjzRd5CSnwZIbIDP7FG09QjRa+I4qfESxemtj2qhT8P0RzmD9GISHOiEYuCJ
 4oJy+mY0rnRnEbtMfl27LCI6HSRwd9n1U009ph6sCCNq9o+Wf63OGAC3Ht6JRv0Gba58Jz
 78fMqylSNBYTLGnX2z96ztpVqIKSDzedvUdmo+Au+iyuVqRt6KMSKuegwCtAPGGXKDKJss
 qOPbsndz6eQbx49MRyT9cM+C6664SQg06e0OnjRYknClFh4vHbxrrXEW7GK6HA==
To: "Theodore Ts'o" <tytso@mit.edu>, "Jan Kara" <jack@suse.cz>
Cc: "Zhang Yi" <yi.zhang@huawei.com>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
From: "Xing Ma" <maxing.lan@bytedance.com>
Message-Id: <20261222112403.1344614-2-maxing.lan@bytedance.com>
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
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH 1/3] ext4: propagate ext4_journal_stop() errors in fallocate helpers
Date: Tue, 22 Dec 2026 11:24:04 +0800
X-Lms-Return-Path: <lba+26b29ed6b+2ae9ff+vger.kernel.org+maxing.lan@bytedance.com>
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
Content-Transfer-Encoding: 7bit
References: <20261222112403.1344614-1-maxing.lan@bytedance.com>

The unaligned path of ext4_zero_range(), along with ext4_punch_hole(),
ext4_collapse_range(), and ext4_insert_range(), calls
ext4_handle_sync(handle) when O_SYNC, O_DSYNC, or IS_SYNC(inode) is
set, and then discards the return value of ext4_journal_stop(handle).
When handle->h_sync is set on the outermost handle outside PF_MEMALLOC,
jbd2_journal_stop() performs the synchronous transaction commit and
returns any commit failure from jbd2_log_wait_commit(); on
non-synchronous handles, __ext4_journal_stop() also returns errors
recorded on handle->h_err.

Every goto out_handle branch in these four helpers is already an error
path (ret != 0).  Propagate the return value of ext4_journal_stop()
when ret is 0 so synchronous commit failures and handle errors are not
silently dropped.  This patch is scoped to the ext4_fallocate()
helpers.

Verified in KVM (CONFIG_PROVE_LOCKING=y) with dm-flakey error_writes
enabled before O_SYNC fallocate() across all four helpers (unaligned
FALLOC_FL_ZERO_RANGE on a sparse range, FALLOC_FL_PUNCH_HOLE,
FALLOC_FL_COLLAPSE_RANGE, and FALLOC_FL_INSERT_RANGE): on the unpatched
kernel all four reach out_handle with ret == 0 and return 0 despite the
failed journal commit in ext4_journal_stop(), whereas the patched
kernel returns -EIO for all four operations.

Fixes: a4bb6b64e39a ("ext4: enable "punch hole" functionality")
Fixes: 9eb79482a971 ("ext4: Add support FALLOC_FL_COLLAPSE_RANGE for fallocate")
Fixes: b8a8684502a0 ("ext4: Introduce FALLOC_FL_ZERO_RANGE flag for fallocate")
Fixes: 331573febb6a ("ext4: Add support FALLOC_FL_INSERT_RANGE for fallocate")
Cc: stable@vger.kernel.org
Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 fs/ext4/extents.c | 18 ++++++++++++------
 fs/ext4/inode.c   |  6 ++++--
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b0261ee5c..4a4c95602b6b 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4848,7 +4848,7 @@ static long ext4_zero_range(struct file *file, loff_t offset,
 	loff_t end = offset + len;
 	unsigned int blocksize = i_blocksize(inode);
 	unsigned int partial_zeroed = 0;
-	int ret, flags;
+	int ret, err, flags;
 
 	trace_ext4_zero_range(inode, offset, len, mode);
 	WARN_ON_ONCE(!inode_is_locked(inode));
@@ -4967,7 +4967,9 @@ static long ext4_zero_range(struct file *file, loff_t offset,
 		ext4_handle_sync(handle);
 
 out_handle:
-	ext4_journal_stop(handle);
+	err = ext4_journal_stop(handle);
+	if (!ret)
+		ret = err;
 	return ret;
 }
 
@@ -5748,7 +5750,7 @@ static int ext4_collapse_range(struct file *file, loff_t offset, loff_t len)
 	handle_t *handle;
 	unsigned int credits;
 	loff_t start, new_size;
-	int ret;
+	int ret, err;
 
 	trace_ext4_collapse_range(inode, offset, len);
 	WARN_ON_ONCE(!inode_is_locked(inode));
@@ -5835,7 +5837,9 @@ static int ext4_collapse_range(struct file *file, loff_t offset, loff_t len)
 		ext4_handle_sync(handle);
 
 out_handle:
-	ext4_journal_stop(handle);
+	err = ext4_journal_stop(handle);
+	if (!ret)
+		ret = err;
 	return ret;
 }
 
@@ -5857,7 +5861,7 @@ static int ext4_insert_range(struct file *file, loff_t offset, loff_t len)
 	struct ext4_extent *extent;
 	ext4_lblk_t start_lblk, len_lblk, ee_start_lblk = 0;
 	unsigned int credits, ee_len;
-	int ret, depth;
+	int ret, err, depth;
 	loff_t start;
 
 	trace_ext4_insert_range(inode, offset, len);
@@ -5966,7 +5970,9 @@ static int ext4_insert_range(struct file *file, loff_t offset, loff_t len)
 		ext4_handle_sync(handle);
 
 out_handle:
-	ext4_journal_stop(handle);
+	err = ext4_journal_stop(handle);
+	if (!ret)
+		ret = err;
 	return ret;
 }
 
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..33e6b78de79c 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -5359,7 +5359,7 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 	handle_t *handle;
 	unsigned int credits;
 	unsigned int partial_zeroed = 0;
-	int ret;
+	int ret, err;
 
 	trace_ext4_punch_hole(inode, offset, length, 0);
 	WARN_ON_ONCE(!inode_is_locked(inode));
@@ -5461,7 +5461,9 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 	if ((file->f_flags & O_SYNC) || IS_SYNC(inode))
 		ext4_handle_sync(handle);
 out_handle:
-	ext4_journal_stop(handle);
+	err = ext4_journal_stop(handle);
+	if (!ret)
+		ret = err;
 	return ret;
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_punch_hole);

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.39.5
