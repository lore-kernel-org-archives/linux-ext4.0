Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798074235;
	b=ucadxnYGrsC6ENBUy2Axl2JKWdHPqEcxhHO9z7AyWncFnWbtci0TCDQ6jTMlSXe2iNO9
	 imWdtZORG8uPUAQvEz1o4wlfSiEJ2UCRfVeb/LfncaU5veJC5kzVozDNNoZcZmjQC0o76
	 Dm9VyEVpgryAgqZvTzULE14IbCZZ8y7gb/DcDs84+p3darRelhy1/ItrEG0ag7EJkJysy
	 2q5nJr1ES9YLhoCTgcqOe6dvFN0fIF79yFEzEc+ixA4u9zgS12fd0KrTMTJZqbBsMay4Q
	 jLORIEwHvLtpJuV6xpGXZvhtrII6jufffIr9tnyDigKRu3TsitDyUyw2D4ihi/f8bIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074235;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JNZrCBQJXuayvB1wRqQUCJEe6JEuwOZgXWZ7R40s4Pk=;
	b=ADVMPk/Vmncq8rlALrtXF2x/9GXvdj06vNVTFmM0TTP7Lgi/SNxqrsTxr+4xig5t+mSW
	 0aDcQGR1s/XzGG3+LFOQO3sYgmkT5bihygvuap/IccH9XXNFZ9qIngUbG4RBjB5d/ppvF
	 Z4YAsnAI9rrf+SNI0vBeZ8kaELlVhgScdPHWV61zqoWpZ/TSSSQV1Qu8kIj1PT3cqJprZ
	 kHekpQSdzRHhAWgpq9wfR9kXg9unE+WXQKqwNPB3roGPB4DljfETfdUwn1A+UqARdvyRW
	 MU3nKUAPnbDvGsM529pFj1kiEYhAtqoQSMWkDciD4M54ON4vg24mMyilAe0bNIimS1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqEgYI4B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98885606A687;
	Thu, 24 Dec 2026 01:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqEgYI4B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798074235;
	b=3ds5HlpfkkAcinEjoaH98DC7aVWg/fL4gszLaFaJiQ5JZHz7BV7Vt1deSkt2O4+fZUO4
	 yPYoVm8/zpR77ra39LzzuhUiPZ/dWqPFZV8OAyiNYaS766hOkE7c8+LCo2gvRDec8HK3/
	 dnZMu+e/LT5AiJwUJR5Xe/geNgP9cW+wSRFrAQpUKdtZN+WvJxprjPWgK+J+NVRWiHMC9
	 bEwX5rSStEtTMTWIzJrMhcCmRyp0J7UrEO2z8jFRA3yyanmyz1XtLr7RetJctn+H6ddWO
	 /lMwFCwNY4rCSzGSH8dHUuyHH23gmeBu37WIxNFX4ONhmboeTjKjZNnpuwKyCu82ALg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798074235;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JNZrCBQJXuayvB1wRqQUCJEe6JEuwOZgXWZ7R40s4Pk=;
	b=v+scSgYmEuoqzBnMYPV5pPxDqVWjdcV5TjGuPSE5Drp4yaSWzrtfisgLiuUy58+aOxps
	 LuXXLtnU46cPCcCnl8/0P8tBwgHyZhBq+FXps7HnDNZJPwSZRehzqPMZvRdUCNtbJImSx
	 FQ8IuCvazFR+5cVLLWw8FWCs5Bw8a3FXiCG1nzWvlm5UiaYCXvMb0FchtKBdaOu9Li9EO
	 +9XmrBe1o8kcI82UqFjN9vzihL38hHxGeVAN7nYq0nGBBO71Is4kMX5v2EEe3aoKuFHem
	 9pS4ZBDNGH2Ia/11AP5L8B+CBV4rkIfslrVxatqwAypWYrhlU4nFUfjRr7FBM2AZMrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE6501F000D9;
	Thu, 24 Dec 2026 01:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074235;
	bh=JNZrCBQJXuayvB1wRqQUCJEe6JEuwOZgXWZ7R40s4Pk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FqEgYI4BbzYLQ/2wuNSH27SHW0qvMdjYPOAq3Ar/kvixZX7arrfdzpN/+dlJSWBXJ
	 cg+tyZJLl4eRqWUweikoj3gm5vuweGzV44+ocI3Ajbi8WqyeLAe7wpanNja0Npdice
	 vvcOM1ArRyQd4Z2odj3DxMScFRsdi/inHUAxTO8URP2nnJWl5G1jDj3lnza8JXs2F+
	 OpJOTUP6/tGrt83v482mWJ3mkh/xSrspLQ97Dr8mPQ4/d4bmdam3SI7BE8DkG+j7pY
	 tOqON6hjZo8Ax6UhOH09BJSgWRCbChYZiCRn1qiYB7xpVgjqga1e7SPpv7uWyWiK4V
	 wTmisUugqaWUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 41D0E57262;
	Thu, 24 Dec 2026 01:03:54 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 10:03:55 +0900
Subject: [PATCH 4/7] ext4: don't allocate a block twice in fast commit
 replay
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-ext4-fc-replay-blocks-v1-4-d7d9c0b6c54f@samsung.com>
References: <20261224-ext4-fc-replay-blocks-v1-0-d7d9c0b6c54f@samsung.com>
In-Reply-To: <20261224-ext4-fc-replay-blocks-v1-0-d7d9c0b6c54f@samsung.com>
To: Theodore Ts'o <tytso@mit.edu>, linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, 
 Harshad Shirwadkar <harshadshirwadkar@gmail.com>, 
 Daejun Park <pdaejun@gmail.com>, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798074231; l=5908;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=gZLwE2gft5B1+mPzksmeBxiZyacsixae5q2ECcYMI2Y=;
 b=mPeRtQ4ctwyCx1HZOJWisAc31z98lnHnV4+jm8tFVFXdlot9Uc1llNf8XUmcmIWmWtbS2sXXX
 ntVG86rXQHdDYiXzfrEHeprsY2zaI9iL9NfuLjsM3ZNJahieMfuE+iK
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

The replay allocator marks a block as used only in the block bitmap, and
the replay can clear that bit again while the block is in use:

- A split during a DEL_RANGE tag can use a block of the range, and
  ext4_ext_remove_space() then frees the whole range.

- With bigalloc, two ADD_RANGE tags can move blocks out of one cluster.
  The second tag frees the cluster again after a split used it.

The next allocation can then return the same block, and two extent tree
blocks overwrite each other.

Exclude each returned block until the replay frees it as metadata.
Blocks freed from an EA inode stay excluded, because a worker frees them
and the region list has no lock. Keep the regions of the tags, because a
second replay after a crash can need them. The second replay still does
not know which blocks the first one allocated. Use GFP_NOFS, because the
allocator runs with i_data_sem held.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/ext4/ext4.h         |  2 ++
 fs/ext4/fast_commit.c  | 23 ++++++++++++++++++++++-
 fs/ext4/fast_commit.h  | 10 +++++-----
 fs/ext4/mballoc-test.c |  1 +
 fs/ext4/mballoc.c      | 10 +++++++++-
 5 files changed, 39 insertions(+), 7 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337..827635c154 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -3157,6 +3157,8 @@ void ext4_fc_track_inode(handle_t *handle, struct inode *inode);
 void ext4_fc_mark_ineligible(struct super_block *sb, int reason, handle_t *handle);
 void ext4_fc_del(struct inode *inode);
 bool ext4_fc_replay_check_excluded(struct super_block *sb, ext4_fsblk_t block);
+void ext4_fc_replay_forget_alloc(struct super_block *sb, ext4_fsblk_t block,
+				 unsigned long count);
 void ext4_fc_replay_cleanup(struct super_block *sb);
 int ext4_fc_commit(journal_t *journal, tid_t commit_tid);
 int __init ext4_fc_init_dentry_cache(void);
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 14de6744c1..867bbe10ff 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2131,7 +2131,7 @@ int ext4_fc_record_regions(struct super_block *sb, int ino,
 				      sizeof(struct ext4_fc_alloc_region) *
 				      (state->fc_regions_size +
 				       EXT4_FC_REPLAY_REALLOC_INCREMENT),
-				      GFP_KERNEL);
+				      GFP_NOFS);
 		if (!fc_regions)
 			return -ENOMEM;
 		state->fc_regions_size +=
@@ -2438,6 +2438,27 @@ bool ext4_fc_replay_check_excluded(struct super_block *sb, ext4_fsblk_t blk)
 	return false;
 }
 
+/*
+ * Let the simple allocator return blocks again that it allocated and that the
+ * replay then freed as metadata. Keep the regions that tags recorded. Without
+ * them, a second replay after a crash can give a tree block in use to another
+ * file.
+ */
+void ext4_fc_replay_forget_alloc(struct super_block *sb, ext4_fsblk_t block,
+				 unsigned long count)
+{
+	struct ext4_fc_replay_state *state = &EXT4_SB(sb)->s_fc_replay_state;
+	struct ext4_fc_alloc_region *region;
+	int i;
+
+	for (i = 0; i < state->fc_regions_valid; i++) {
+		region = &state->fc_regions[i];
+		if (region->lblk == EXT_MAX_BLOCKS &&
+		    in_range(region->pblk, block, count))
+			region->len = 0;
+	}
+}
+
 /* Cleanup function called after replay */
 void ext4_fc_replay_cleanup(struct super_block *sb)
 {
diff --git a/fs/ext4/fast_commit.h b/fs/ext4/fast_commit.h
index 2f77a37fb1..e7e8ff3a6c 100644
--- a/fs/ext4/fast_commit.h
+++ b/fs/ext4/fast_commit.h
@@ -130,11 +130,11 @@ struct ext4_fc_stats {
 #define EXT4_FC_REPLAY_REALLOC_INCREMENT	4
 
 /*
- * Physical block regions added to different inodes due to fast commit
- * recovery. These are set during the SCAN phase. During the replay phase,
- * our allocator excludes these from its allocation. This ensures that
- * we don't accidentally allocating a block that is going to be used by
- * another inode.
+ * Physical block regions that the replay allocator must not return, because
+ * an inode uses them or is going to use them. The SCAN phase records the
+ * regions of the ADD_RANGE tags. The replay phase adds the old blocks of an
+ * inode when it replays an INODE tag, and each block that the allocator
+ * returns. The regions of the allocator have the lblk EXT_MAX_BLOCKS.
  */
 struct ext4_fc_alloc_region {
 	ext4_lblk_t lblk;
diff --git a/fs/ext4/mballoc-test.c b/fs/ext4/mballoc-test.c
index ecdbc692d8..3ea08e2f7a 100644
--- a/fs/ext4/mballoc-test.c
+++ b/fs/ext4/mballoc-test.c
@@ -204,6 +204,7 @@ static void mbt_ext4_free_super_block(struct super_block *sb)
 	struct ext4_sb_info *sbi = EXT4_SB(sb);
 
 	kfree(sbi->s_blockgroup_lock);
+	kfree(sbi->s_fc_replay_state.fc_regions);
 	deactivate_super(sb);
 	kfree(fsb);
 }
diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
index 322b4d42f1..3d825173d4 100644
--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -6220,10 +6220,14 @@ ext4_mb_new_blocks_simple(struct ext4_allocation_request *ar, int *errp)
 	}
 
 	block = ext4_group_first_block_no(sb, group) + EXT4_C2B(sbi, i);
+	/* Replay can clear this bit again. Keep the cluster excluded. */
+	*errp = ext4_fc_record_regions(sb, ar->inode->i_ino, EXT_MAX_BLOCKS,
+				       block, 1, 1);
+	if (*errp)
+		return 0;
 	ext4_mb_mark_bb(sb, block, 1, true);
 	ar->len = 1;
 
-	*errp = 0;
 	return block;
 }
 
@@ -6759,6 +6763,10 @@ void ext4_free_blocks(handle_t *handle, struct inode *inode,
 	}
 
 	if (sbi->s_mount_state & EXT4_FC_REPLAY) {
+		/* A worker frees EA inodes. The region list has no lock. */
+		if ((flags & EXT4_FREE_BLOCKS_METADATA) &&
+		    !ext4_test_inode_flag(inode, EXT4_INODE_EA_INODE))
+			ext4_fc_replay_forget_alloc(sb, block, count);
 		ext4_mb_mark_bb(sb, block, count, false);
 		return;
 	}

-- 
2.43.0


