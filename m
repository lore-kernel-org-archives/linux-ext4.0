Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266195;
	b=pXWvRhO3sDl9ebda9ip48DdraAb/dR7Dk3Mq64hjSDWXWyXxBFFF1cz0uUbDB5o09sv1
	 rvm/h8jote9OA4Wi+v38vhHScVxi6xIPEkLMq3JXYM4chg7pzFPo5lMUXnKWvZ7M+aFV0
	 BQyZtFQO+YbvlGjtAZdeNcvsbBOa16+orfS/Li/RUMnXipEaAvWuhWkBD8ob3qC8Xtg5a
	 riT1Rot1Wi/X3gsoosPVf30JriDhfBXA+mOD5TKpFQG/BR2Et3e42IMBx4TkJBRTmXT6/
	 PyOa0Y11//iE2fRcI4TMAvCNrrHf97OSsq7WzhIaq0Wnkn30I220knGbB5IVjME2oBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266195;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=d48aNPH9q+81cSk73LtFDvN0t4avJ3qqo9aLIm2wwDg=;
	b=SYzfi40FzpaKvS4qVfesxBL9TjVV/KS5DubUmHb1Kxe04kP/gFm3kBdrB/fJ7yELYgfd
	 Fm0t7ZCoez3FlFUExFdXqGEsBGb3hQwiQF5AA7ojQg8zAUO5HfoiGaMaP8Yowd+HktWJB
	 6E8LzB+mFaESxMZXffJO8OXmupaxcayeNv/MCaTxRH9qV4K01zGlaXJqUVxtZFhAfqDnK
	 Cs4yJvXkoAN7WbLzfMnFPyFTEpU7FCBKWxL/y4YnbnL/3bnTDCf3S4dcHG7mz4Zi9aTf+
	 A1ly6amfOFMc8YEensocUHTpo/JNPb9c77tzyFTe6u/Sft2EODNne/uXEHYOpwHuF2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAo1khM0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAFD606A68E;
	Mon, 14 Dec 2026 16:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAo1khM0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 000391F01569;
	Mon, 14 Dec 2026 16:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266195;
	bh=d48aNPH9q+81cSk73LtFDvN0t4avJ3qqo9aLIm2wwDg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kAo1khM0W5B/Cs7/3G+19AheSquNTWeIoR1sbCEo4QAa6OLJFXHh/nDozaiZbKuGA
	 qPzRC01CWinCQbeMYO9wyPpBsznDCs7JayVGWJzOLmoR82kNGmOYh8TVeL5ARdILzK
	 p4RVeSXYNwsseXUYtwqhHuafyX5A9tOvVPV9KrkFTLxwXFEfpIyVIpsvDOCyrQE6ap
	 OBnS3GjZQGQJNVk51g8B/j/FLjLZxQrN3BWIiY+N+V98AyUP8qz8rIkr6C7heXWh4f
	 eS0FJxMPf/vbb3nvoUujniB3v63ouY6zoCwE5q70d667wxeMPu0ylL6hR4GWJcEgck
	 yN6A09+rbC0Xg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 17:35:48 +0100
Subject: [PATCH 7/9] ocfs2: don't drop ip_alloc_sem in ocfs2_fiemap()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-fiemap-kbuf-v1-7-f7b64765130b@kernel.org>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
To: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
 linux-fsdevel@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
 ocfs2-devel@lists.linux.dev, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1803; i=brauner@kernel.org;
 h=from:subject:message-id; bh=cK/WC8EBZxajdFbpsFQikZGOfrAWPlenfdjJ+6rqL8g=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIBr2pTrU6Rf4cqBwcWEzDk+l/kIwcMHM6SV8C
 If6nSreRFuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayAa9gAKCRCOsFbVPuyx
 LYpCEACxnq8h/QheHKHJN35zokc/4+ut52AdXebv6RL6dBHYhTEbZbKQ8QTFwcUtGSl7Al1DB/c
 PWvHyV6Tha/Uahzlip/lwqLBXsWZUkR58/Mqgvg9u6HNIcatsyIXNuOkw1NGcWCM+oWOHpf3hzJ
 M79C9MdwFnkuhVes6kF3kaTh+Jz+b7+TUddSzQooRP45TTY+z3+O9uGleP5TnD70ZBSkNG+V971
 S84diofO7x0pPqWfhTfMLvDmHb2VEgFEJ6mOYMCzhl307Q8LbsNLNUvKwVWLhdU0P0uJ9DyWEZc
 JAG8Yclv2Atn5mWS0qTlcpop8pR3OdoGpdeZ+xnF/eXgBMKdSDTxnYKCbTU6YLRmUI48wGTWW0T
 QnwImxE/lVFEE7WXo20obnYdtUA2GfOttLU8o2k6SMFiFojDiae6NDVVKEenmiSXoze3Qv4OYZG
 t7jtSOaaFVDwS7AnqQ/pSVq9ue2k8BC8wgMSX0qri6VUCbhEc8CUVNhrcoVYt2HJ+8qx/k5zr/U
 PmPWjZawNNillmb84+xxG4fSfpDENeQ2ECJRVL9MsiOQoZym/TOuTCLo0KbzBvY6xRP/i/7smwF
 PbMSZ95S+pqvjf3LTvUfXNb2BrBDGpHCbSSNFBC177YCzx+DKyj/IntqfCSkh8EtrFAIKd2Nywi
 DOqZicZvSPF9PXw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Commit 04100f775c2e ("ocfs2: fix recursive semaphore deadlock in fiemap
call") dropped ip_alloc_sem around fiemap_fill_next_extent() because a
page fault on the extent array could end up in ocfs2_page_mkwrite()
which takes ip_alloc_sem as well.

The extents are copied to userspace after ->fiemap() returned now so
there can't be a page fault under ip_alloc_sem anymore. Hold it across
the whole walk again.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ocfs2/extent_map.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/fs/ocfs2/extent_map.c b/fs/ocfs2/extent_map.c
index eb5dcd17d437..8054663daff8 100644
--- a/fs/ocfs2/extent_map.c
+++ b/fs/ocfs2/extent_map.c
@@ -735,11 +735,8 @@ static int ocfs2_fiemap_inline(struct inode *inode, struct buffer_head *di_bh,
 			phys += offsetof(struct ocfs2_dinode,
 					 id2.i_data.id_data);
 
-		/* Release the ip_alloc_sem to prevent deadlock on page fault */
-		up_read(&OCFS2_I(inode)->ip_alloc_sem);
 		ret = fiemap_fill_next_extent(fieinfo, 0, phys, id_count,
 					      flags);
-		down_read(&OCFS2_I(inode)->ip_alloc_sem);
 		if (ret < 0)
 			return ret;
 	}
@@ -808,11 +805,8 @@ int ocfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		len_bytes = (u64)le16_to_cpu(rec.e_leaf_clusters) << osb->s_clustersize_bits;
 		phys_bytes = le64_to_cpu(rec.e_blkno) << osb->sb->s_blocksize_bits;
 		virt_bytes = (u64)le32_to_cpu(rec.e_cpos) << osb->s_clustersize_bits;
-		/* Release the ip_alloc_sem to prevent deadlock on page fault */
-		up_read(&OCFS2_I(inode)->ip_alloc_sem);
 		ret = fiemap_fill_next_extent(fieinfo, virt_bytes, phys_bytes,
 					      len_bytes, fe_flags);
-		down_read(&OCFS2_I(inode)->ip_alloc_sem);
 		if (ret)
 			break;
 

-- 
2.53.0

