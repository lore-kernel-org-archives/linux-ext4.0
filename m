Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798074234;
	b=4klcoxeEPP8tEMki/LlkiI9yAkFo2/7OPLCOP3ttzMCaAeCp8yFUUHawt5a3oYrbPt1R
	 OUCWds+NW34I4Y4PzwHspgtWDQX0/bI7WThu/RNh8eQcW6g+wnPNFbIB/xTUVWarAviEK
	 V4jyyXCiXRcZx7XAVAOHiOszlGmEeS4s7X87tUt2Ebr/430Byeau3WLEd9SdNHHs2wRNC
	 1DQAStsN9A4mtgjWdbskKrtuNBY5UQv7I3XGqqU14H8fR2IWLkmm/I3m/n204aUBbd6o0
	 Wama+OUatE2ikV1ckDYgfnMiY+6AJKg+ByRqC9gPHHUJr+SAWY9epJ4YIR+NnHZxhyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074234;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4imk+SK/IYl/AJ6DRHAEtWV48oXTLi3KX8qjnYIwvLQ=;
	b=LNqSx/L1dDTswHpKnJMoOyfQvWPI0z8GWpVJZMAC9fzwotiussiVUBV6pRvgeBt6HIJB
	 Sf8lSrv+R3V3LGOZGpcsdjErAD7dxU7nmsFjW+aAkO2xP3uhN4kksU74Ga7pDDbiKxBf3
	 P0Ms0RFFggaC9OYfYlV8HkoGksA8uiCDg1Xo1AfafEfGJz4D5v6EZFtW+F/tI8nkDLj3A
	 qqpfBklG3JkJ5XEqy8ebvH2qhtm4s7JRYuRqv8gaKzgTM5Aj6ek1KLhhBzgOvie2+jxOl
	 rgcXFR8Jx9RN7xclQH3/CVgji7nhE8yq+QS7HlsYy0E3wVPip7zF+rLy6kWr1HzhX/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aydpu7ZP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AC5606A337;
	Thu, 24 Dec 2026 01:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aydpu7ZP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798074234;
	b=l4EwTycIqwRh2RaVozdZ2BB6B5TJFXgATeVe3P2Rt1Neh3qq4xBz33KxItPcV16VDd9K
	 8rFqRaW+DQQfPNXT4e0yBHt3rySgCG6g4fIrggR+SV6/TZuuTfVrT8b6buRNWiCBHvmgk
	 a0k1f9rcS3wAK9V8uKyOUSzpyA/0/XVBAuAJauvpf8Ctya3WAHDnRQHWS2xUGTIIlsmQO
	 17D8ziAgUwaKA7VzP2j9OblS79uNZdX1kPNiZ/EhwdGGdmAlA9vMn9j2sGBs8ZlZGkIoG
	 yodg3fJ6d3PriTnFDkA9CXSi0B5aq7I/QROZq2TqusN5EH2J8K0FfF9j1tFniD9VHZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798074234;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4imk+SK/IYl/AJ6DRHAEtWV48oXTLi3KX8qjnYIwvLQ=;
	b=IafaWSveDNtlktPpy1Lv20CEX8S/Cq9DRZmra7MZfi27dlUMmwSVL2BeAdIOlveSPvXy
	 IHIrMWW0swRLhUVtWGvi89rPNgaRDeRnGmvFoXREMZQF4PJ/T340Zw/RLuEWIEsp3f+ij
	 TTxZ6m+xY0F9ex3OhvFu343sJ7nrX+mBuDuu9gQkgBhO3pau/sMu1kH+4VqVj9zDQjfDe
	 QmSPlslb7aBtdruHisCHlPD+250hH5SP0xppdfe7DI7IyrPCP0COTcz0Sh2AZh8Y3XVmR
	 e3cncU/AIjQGRYjInerqFHNt2hf+6mww5wSw1jHZtbytXmHm5gbEhk3zEEUryodvuwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C52C1F000DB;
	Thu, 24 Dec 2026 01:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074234;
	bh=4imk+SK/IYl/AJ6DRHAEtWV48oXTLi3KX8qjnYIwvLQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Aydpu7ZPl4+oPZoRp3umC7ajtxecVwzEOiDHyqctyxiexK0d+zLqLUmhf736jXQN2
	 q34tK0nBxmpA7vZvze+X7+5m9Ua1noE7Z7AO68lGcuhM+lfpLUkRBgrUyxqWUiT8RG
	 /2N4xZ/aceB1Sfbmtr16l4waLQ3Cicd6SR/oP2vaUljuQvMqZNrGWMx3oCdgtmPIUS
	 4jiK5i85KwqHEShRvUfJVGL8JYLjYl1lAZrmc53k7hkmQjnwI6IHBISZo5FcFMErSf
	 mOLuOI3aFdh8Y7HETEgX8ENGFbffirwXaywjtpIWOBZgZF7jofmYUjyKJHBEXav0Vb
	 jGC++hJFDvOhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C174B5725A;
	Thu, 24 Dec 2026 01:03:53 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 10:03:53 +0900
Subject: [PATCH 2/7] ext4: exclude whole clusters from allocation in fast
 commit replay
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
Message-Id: <20261224-ext4-fc-replay-blocks-v1-2-d7d9c0b6c54f@samsung.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798074231; l=2317;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=46zb240QCf4iRTwudGedp4h+v8U1MteOgmgqAcrDZqY=;
 b=gO46nNOQ+9m12Eitr2gLeawUMod70Q7wnavDWivwxEFO9PYczYh38ERQCxyebgNX/MxBbvCGk
 e+COSkM3WIWAItWJFocX1u7K7GvSVHNHYBLD1kpzN4nS4LdGrfD3Now
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

The replay allocator must not use blocks that the fast commit assigned
to a file. For each free cluster it calls
ext4_fc_replay_check_excluded(), but only with the first block of the
cluster. With bigalloc, an extent that starts later in the cluster is
not found, and the cluster becomes an extent tree block. File data and
the extent tree then share the cluster.

Compare clusters instead of blocks. On an almost full file system, the
replay can now fail with ENOSPC where it used such a cluster before, and
then the mount fails.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/ext4/fast_commit.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 9beb423b20..a2049892c5 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2400,22 +2400,24 @@ static int ext4_fc_set_bitmaps_and_counters(struct super_block *sb)
 }
 
 /*
- * Check if block is in excluded regions for block allocation. The simple
- * allocator that runs during replay phase is calls this function to see
- * if it is okay to use a block.
+ * Check if the cluster of a block overlaps a region that is excluded from block
+ * allocation. The simple allocator, which runs during the replay phase, calls
+ * this function to see if it is okay to use a cluster.
  */
 bool ext4_fc_replay_check_excluded(struct super_block *sb, ext4_fsblk_t blk)
 {
+	struct ext4_sb_info *sbi = EXT4_SB(sb);
+	struct ext4_fc_replay_state *state = &sbi->s_fc_replay_state;
+	ext4_fsblk_t cluster = EXT4_B2C(sbi, blk);
+	struct ext4_fc_alloc_region *region;
 	int i;
-	struct ext4_fc_replay_state *state;
 
-	state = &EXT4_SB(sb)->s_fc_replay_state;
 	for (i = 0; i < state->fc_regions_valid; i++) {
-		if (state->fc_regions[i].ino == 0 ||
-			state->fc_regions[i].len == 0)
+		region = &state->fc_regions[i];
+		if (region->ino == 0 || region->len == 0)
 			continue;
-		if (in_range(blk, state->fc_regions[i].pblk,
-					state->fc_regions[i].len))
+		if (cluster >= EXT4_B2C(sbi, region->pblk) &&
+		    cluster <= EXT4_B2C(sbi, region->pblk + region->len - 1))
 			return true;
 	}
 	return false;

-- 
2.43.0


