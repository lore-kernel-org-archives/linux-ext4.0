Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798074235;
	b=hyCFmaCEdpxBM69G9McG1IYlGwfiqAnPvsWpF6qQ/wsnvNfs1i7a70Gzcu3htiRJc+zv
	 azMcXng7+xFDz/Edr5kqcc9qIHbuFAN2Ks+DTOjbm0A2vOxsCUTXamRmviQUWA9FcgKoC
	 qtPo6xQc9+XyC+NR30upNqzPXDxbr0VdojgHhKMwOaEH7Qc7GqCMeNkEVFym5N6OnR4D8
	 NBI6DKqWF86/ZX+/7KD7VWGk0M6iJo94A8jK2EKLo6GBHcZIVQ0sVzcRlea3TPlXTYmcw
	 T6/AMjP0Ag/Bhs6A/pfmxu98A8t5eAGmzOnKRApc8sKcGYgi5yHmf/SvGU3gGgDtdsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074235;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pFkM3o/2pmMv0KeZEQCOUOprK7FMduu2YM/JbdbY3AU=;
	b=wxwvdXa98t6+Ll+Ib98tOP3rTe8pif7RSqi2WFqOTlnofWQe2a5m2skD0VzHHsxc9CNX
	 LHw4ooxrssMdrBIlYQQY+W03BVFbU0Y0oVzhfNtzDISiQbjlFJ8qE19b9HTVx73/piEIJ
	 ShyfLrz0i/PNTk48nO2dQXjTpYzw+0WcB6ekIbWWAM5mCubVG4SLfr8qXkBdo6b1vlUlQ
	 DjHazXy8lnDUwUE8GvcMqpzWqiMTZHeMb6A8iUTSZVu1VmdSAYispZwtTRcY/fIR9DQT6
	 FpqbLY8QJLOU1lNH21iSM9+dsBbvlG6kYSqUsU+1dPsQZ+lWYO4r33ZbfjhG6ICcg2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bdUGrl/5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5FF606A68B;
	Thu, 24 Dec 2026 01:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdUGrl/5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798074235;
	b=M3YOQ63cDFpvFg5gGr7tepTGFerm17Ws1wY9RkDceB+Jbw7Pmb28EQi3FTuHQHoTc1gy
	 jkSZd+P6F8tV2GVXPPQUStbbNygyLoIgAJ0FlzxDSKbW7wDZDh/aHcQcw15ZW0sGqBYKf
	 +StBzjLCYxtfpBAMmb6+MyCi6H8TjfNR145EE+N3un7lxmosQX14ps12x/mE90nAJSK1l
	 jcz1X3ZC2WnHvrYsiec7IdyuRwcs+RYie6KHSigk1qaOgrswYj8/7rhC/AWmJvbTFimKM
	 /PmRIARmjP06/EkQcfa+5g4y4VIqR1U537DWYUmXnEDZcTbL4XRu8T08GEGyV+NGtzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798074235;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pFkM3o/2pmMv0KeZEQCOUOprK7FMduu2YM/JbdbY3AU=;
	b=DRLtYY7KK5layDDPwgW1w286XYODBoUldFOOpD2AIdEzFQC2umPbyHtX0m9cf+U6Dag4
	 qoZkwYDWEAgDQglN/qZ0kWJQB5lkJJoPjrrut9+mQG1c1NF/VkQRx/scWCX1f67BY1KRZ
	 uBc1/Cw7nbZLEdbX8jBi6bAcoAjdYaS4Q0dYRSgjA7imzOc2M6tkCXj2wekzJjRVQXex7
	 +5tTdhRDpFF03PZYGeqBaOW/fuMOnXw32oKrVhwM3uRCtzseETLlQwHfQGSUz6rxjq7Ha
	 mvrepPeHTkW6jXRAP2q+xJ7AyMWhJGIdQZ3KPwdNOwFLbo7wG6gydG4hLecyPq6OxTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EAB431F000DD;
	Thu, 24 Dec 2026 01:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074235;
	bh=pFkM3o/2pmMv0KeZEQCOUOprK7FMduu2YM/JbdbY3AU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bdUGrl/5ALw9o19dPcXOMvY9opVGGu9wV33ZpXoaQxWLn5NbllkLy96WRb+2HiDow
	 jp4/GH03CYvJbILtToD6n/dZd3hhtg0fGke5/ffW0iI7A7meQKT8SPDcU8CywpPOjX
	 e2vIv4Lf9+aXdJMRdLjDgs8IZ1FQisIqZQAdNiWIQWYi5bevo/WCFkh/97ZaH5T569
	 BuocnvVPpIlrond628c5ys4pC7RVG4WoQjLInOuC2IoK6PHkr/CQp9CN8LZCdgciLM
	 9ryiNVJEHbW86kmxwk2YQJGz1zGXFp48DHlApns4t+T0SLegmAtT2YRMethCIkouhh
	 04V7SqSyKru1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7AE5257265;
	Thu, 24 Dec 2026 01:03:54 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 10:03:56 +0900
Subject: [PATCH 5/7] ext4: fix lost cluster in fast commit replay with
 bigalloc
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
Message-Id: <20261224-ext4-fc-replay-blocks-v1-5-d7d9c0b6c54f@samsung.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798074231; l=1416;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=Sa0S2z5IB6rkOrz7klg2w5zPwKAk1OVNDdBq/2QZ6vs=;
 b=7WsnaW1JbZIWrjlRzsM669LK59GPs2wq0SG0TPOKtVRvdSYIViVOWZvz3klGOzzeGhL2KSA/e
 wp0ZKIz/mxXB0nPZGOXoPfZSXU+MmLpeClPyWHpCh31WBVh/s7zeLPg
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

ext4_mb_mark_bb() converts the length of a range to clusters, but
ignores where in its cluster the range starts. With bigalloc, a range of
two blocks that crosses a cluster boundary counts as one cluster.

The last cluster of an unaligned extent can therefore be free in the
bitmap after a fast commit replay. The allocator can give it to another
file, which overwrites fsynced data. When the replay clears the bits of
such an extent, its last cluster stays marked as used.

Round the start down to its cluster and add the offset to the length.
This also keeps the walk on cluster boundaries when the range crosses a
block group.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/ext4/mballoc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
index 3d825173d4..20466c0b6f 100644
--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -4271,6 +4271,10 @@ void ext4_mb_mark_bb(struct super_block *sb, ext4_fsblk_t block,
 
 	KUNIT_STATIC_STUB_REDIRECT(ext4_mb_mark_bb, sb, block, len, state);
 
+	/* Start at a cluster boundary, so that the last cluster is counted. */
+	len += EXT4_PBLK_COFF(sbi, block);
+	block = EXT4_PBLK_CMASK(sbi, block);
+
 	while (len > 0) {
 		ext4_get_group_no_and_offset(sb, block, &group, &blkoff);
 

-- 
2.43.0


