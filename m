Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798074235;
	b=KJdbOqN3QP+yHarVJh33cTzLwuEmfVy9kgJJAaKMydDlTN/TU/WzeY2aLYkKKMVMMloH
	 bALuGe7lpJKX/LJ7UHOfte0l1UGRbuRv2v2Y3iF90kXh3QRS4cNANsl4SSIQVMjOUotpG
	 NdTyjZRW29oehGGZ667ZrN4AWhz+6HfxxvzmkDLskL09R1K0pK6xQ9AVVMH3lYcYT9CkV
	 IpIgvfPKK0QkeZSBgpEjQll4rd4Tmpkmn457ENNHLbWaxjKjFl/WtsvgHNs+cQGIXnsGR
	 mn7hYDtIcpHM6Lj0UVmQusfVJHYU66/eQpyWnixyarAVwabEgWQ+Mar5RcsblZix3Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074235;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6uV+Nbk8LQe5+DtoZQfG0PEw94ou1aHYf1Gx5Zdpahc=;
	b=Ei0x5yJ0pP5GV2uZmBcaQY781xUjV6pEeu40YRFD4rO3z1E5wqg+uyt5UPkK85m+r0+l
	 ikzrgi6DDlI2ornAxu32IG0eNs4FHZ4ykVXakzlIfleCg2XDYDxZP78XEoAClVKFzCEem
	 d6PkuFdBV5KJrqbr7Rq58ld8cO46CACvu2Aeus4539zJz0g82UzN740aHH2h9qG0/tta1
	 tzgdIXJQ/SlBSYs9c+aG74BJ2JP40Fz8Zv5JcOe4enYzNJlPgPffeCKFzBydo/9ho//z3
	 OT/LO2B+YlbJqOK0jOy2wetf5uDGaF1IN6AVfbiVP0llFEYbpAlhEMgUtpkAVb1Cw9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvzentXO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C255606A684;
	Thu, 24 Dec 2026 01:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvzentXO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798074235;
	b=v0AevK2ViVpoOeYziKWsokVDBWUHUHKNXwD2CJVIEv+X15X3rJ4OdCB6pi939IPOlcLB
	 dU0HNk720giLLDEGLhLnPc+XrrThjmMlQLiq8colV3I35jfEokL8qONkLfNdeirtRFK65
	 4iTC1hNhRZDjYARkacqBwA9HFPVSGcM46Fo+eFkAvlIwafOCszmjNOIqo2mEKQtiPp0W6
	 04vRv5oudNv+6W7cO7OJL8AMkoZL+YsqDxaUjx8mk+DfRNrU/9mlV55HmTXQnF5/fwYQs
	 C373Pg4HJw37xpZvSfPcZtnRnoJcX4E/ku9yvwit/x9ipMa7T/S+8ejFnGwn/D10Y+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798074235;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6uV+Nbk8LQe5+DtoZQfG0PEw94ou1aHYf1Gx5Zdpahc=;
	b=QRrLW0uFDocjdZc+xYaR35Luv7M4m/Ue9MGlA90IoRWlkytBwReuFfci8b7IjO1X0FbS
	 UmiYRe3q7JyLWRABkX47j5PqVneN5B8eYkoAVNTrXP7WyGC9cGxseWAJBWXgMP3WrI3Sc
	 Og10R921MnRf2YQEidUrl+FqT5KwDIHLF9nfzHZ1KEvdKx/zWZHHFPTPfqJGVqYcKWyCM
	 5rNC50IxnIMbkQ3vIsGHbjBwcloj/93pMaMVa10YkgFLhsC8V5kaXtdK16XE5r+Nj0eyu
	 WIqXTXwYKNfLz/WCqYZoqLzKDuOK3OASbp4SH6zapFkDRHwLRI8na0zvONlHUqqctXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 78D131F000DC;
	Thu, 24 Dec 2026 01:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074235;
	bh=6uV+Nbk8LQe5+DtoZQfG0PEw94ou1aHYf1Gx5Zdpahc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QvzentXOMNAUpVDxTLtE5h9y7bPbGkVjyw61hW04UBwA1r8ba0Q+L26Ck/7uTUr/s
	 WUAZ2/kqoJwhiqC+o+mg7YM2F3UcnuKmwipjHqKPNHP/5Rdz8u2r/giLg7KtEvkzxs
	 iDfB6lLYNzEICOg5mbzg64BoIiGoujgOd6BEoSrBcN5kN0Wg+EdvwaI+Mb59GGR9d2
	 DCQHo+KGBL2b2TnKpCXf6DVG+q0DhT6Un3+JXg3NO4xo8u/PFHZVKyWJmqS4NWcP2M
	 KQ8SzxcV6cxfyX/anFpiOdANofuOqG//jPuRtedY1+TGmL0DeIgwxpv/vairigeFGR
	 aG8OI3oFBD4sQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 09A2C5725E;
	Thu, 24 Dec 2026 01:03:54 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 10:03:54 +0900
Subject: [PATCH 3/7] ext4: free only whole clusters early in fast commit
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
Message-Id: <20261224-ext4-fc-replay-blocks-v1-3-d7d9c0b6c54f@samsung.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798074231; l=2431;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=Z2q+zSpKCtwS1lm25GENZpNpTYPYYgR0pco77jJkt1Y=;
 b=VAh/AQkKPPRIhH/xxmkUUiaXCl7wwl0dfEoRV1i7GftJ9Bl9+53UwAGXi4F8zKBeZT/yPNxBl
 eDSi7eGzXgzBdYXYBpDwKIk3nShIbX+A89psHSMYkdJO56Vk6zSV1Dn
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

ext4_fc_replay_del_range() clears the bitmap bits of the whole range
before it calls ext4_ext_remove_space(). That function may have to split
an extent, and on a full file system the tree block for the split can
only come from the range.

With bigalloc, this also frees clusters that the blocks next to the
range still use. The split can put the tree block into such a cluster
and overwrite file data.

Clear only the bits of clusters that are completely inside the range.
This skips a partial cluster even if nothing else uses it. On a full
file system, the split can now fail with ENOSPC, and then the mount
fails.

A range that ends after the last logical block still fails with
-EFSCORRUPTED. Check it first now, because rounding up its start could
wrap around to block 0.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Not fixed here: the missing check for an inode without extents. Lingxing
Guo's "ext4: reject fast commits for non-extent inodes" v6 adds it.
---
 fs/ext4/fast_commit.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index a2049892c5..14de6744c1 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2283,7 +2283,7 @@ ext4_fc_replay_del_range(struct super_block *sb, u8 *val)
 	struct inode *inode;
 	struct ext4_fc_del_range lrange;
 	struct ext4_map_blocks map;
-	ext4_lblk_t cur, remaining;
+	ext4_lblk_t cur, remaining, skip;
 	int ret;
 
 	memcpy(&lrange, val, sizeof(lrange));
@@ -2306,6 +2306,21 @@ ext4_fc_replay_del_range(struct super_block *sb, u8 *val)
 	ext4_debug("DEL_RANGE, inode %llu, lblk %d, len %d\n",
 			inode->i_ino, le32_to_cpu(lrange.fc_lblk),
 			le32_to_cpu(lrange.fc_len));
+
+	/* The logical block must not wrap around below. */
+	if (remaining > EXT_MAX_BLOCKS - cur) {
+		ret = -EFSCORRUPTED;
+		goto out;
+	}
+
+	/*
+	 * Free the whole clusters of the range first, so that a split in
+	 * ext4_ext_remove_space() can use them. Blocks next to the range can
+	 * still use the other clusters.
+	 */
+	skip = min(remaining, EXT4_LBLK_COFF(EXT4_SB(sb), -cur));
+	cur += skip;
+	remaining = EXT4_LBLK_CMASK(EXT4_SB(sb), remaining - skip);
 	while (remaining > 0) {
 		map.m_lblk = cur;
 		map.m_len = remaining;

-- 
2.43.0


