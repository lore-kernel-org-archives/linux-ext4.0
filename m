Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266192;
	b=JiEsT7cBx1g5jENGA7YXnkb6TadDDAHa+Mrvmzh7471JwxXMUpj34bcVUN/EflFF3FAK
	 0UiGgmBjpLdKLv0pSJeXzKTwWc7uZKpg7BGRUwrvSZRh+PFt5ldKUA3J5iH4UCJcSCqpN
	 jkWhyQIu1qdlNVIlgwZ1UAiwvocoKZXApeOslpn+wmRJp8Z7y6iDdU3kgw7zo0qQcx6E9
	 OJy8UWGIjMaafcdu3hFbJy5bNk2luzSqhODRIsryEa5bGauWsIiEDkbBiUCtdt1PH8kan
	 1VRMLBmIln5nUKIsG1wr8ZoOuBkUbrLeX7jxuPl9rH7Ma7e/ZnY+WQQANT4Q7nezRew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266192;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5ok3REcRvsfXzuYsNEtfcBVJitOWtFR0vqU1V9a53TY=;
	b=xBGzInLm3xDuxgt5Zl7c2OAsu14NlEZyYNIyHeDbWzochz2xN9kZqgddZMte4Ofkn1ak
	 4y8ANM4w6xEj584D2tR2HNfo5mCyOjQTP8uZsWaLtaYyfU1kY4Eab6QlRF6E44i8gXaik
	 Tvxy4jijTgVYdC2i0t891TDQ1k7vWzP5kmtWRJgcFsKWPgI0EkJjFRq49A9kH12r6TI6v
	 6HDOa+5c/CjbYmilMD/72SNqCrbV+9gYmdcCfYaimc7/8qsaBiDtwdCiU2v3Pr44z1k93
	 Cs4uDXTBgSdTmBxOIsMhGB5VtJBayuceX4BH21VUV1RkyqR7T9rw6fxmIUT7tAHFGaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7e6J95E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D54606A688;
	Mon, 14 Dec 2026 16:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7e6J95E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116711F01571;
	Mon, 14 Dec 2026 16:36:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266192;
	bh=5ok3REcRvsfXzuYsNEtfcBVJitOWtFR0vqU1V9a53TY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=n7e6J95EEReG71Q8JZFcTXujuFGuesYPHYqz5Y80XP7XbSRjeY8WRkoKyL6r1iJEf
	 +maqQpQb9glfPUZBzHTuyetVcv35tFt8xnormr7gnQ2F/w8g1XqxNUcvQVRRd08+/p
	 9J5rmqqFnDpo1j5ua352BPsYax1z4KshSRbeC80wQwFJiX9zQbjmEZW5iTqy5hKvtH
	 Xb2S5VQBvapZZ11dR7haOPaVe3X3Og68NVWYFEwDLqdE9QPE+tvhiSPHa4upYC5MM9
	 IyHvGDkCkjtfVdSmZ2mNucHbFnITBZMIPQdCmvnZJwwGqdGKScES1f51wcanQXEDeB
	 e4bENDvqWpW1A==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 17:35:47 +0100
Subject: [PATCH 6/9] gfs2: don't handle page faults in gfs2_fiemap()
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
Message-Id: <20261214-work-fiemap-kbuf-v1-6-f7b64765130b@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1683; i=brauner@kernel.org;
 h=from:subject:message-id; bh=2EGr6QBBUqG92J3RGRQPCkVoTZ5vVYIUfXhlQHxJMf8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIBr1K0UJkaQLvSrA7DX2mpz7hYotsFH/ss7qa
 Q9tS4ruF1GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayAa9QAKCRCOsFbVPuyx
 LZ/dD/9T9zVUKDuUe4py2uFBoHoPKuc0OT0MgmFNfU6gJPylCFefc/DP8FZEbc/WZvJo1dN4seI
 z2WsyRYVjZb1bLOtDGGNmrOVVYEwqc0gmdJmh6X+pkISyOONWkvzowTc3HuTsv0Dbu5Nlpk7h42
 69UvRmc1y7ygBA4AU29TzynztStl/Ht0J/Kh20KD1epQI90gmY9elMWBD18+kCTjQoPFq3RZYZT
 2XSMAhaIMEvifBKy7gzYHE2qkCuSEsuKmLTuAccRbQ6M3ZCXNGG1GsOT023Vd3vaYvevOqAEFUz
 LZ8RTq8LjhwtNtFUOnc4psp8Cbz/U31YQkDuA6pr/wdICqyrGso90wRBEGxw8A7wipzLpGBHBrm
 SJ60G65txw2tHjSByklvAs0h8qNGPuNnYOr/agftYcez5aXkCyDY7As7n81C1vx6awER5AFNBfx
 jqqpUO6g1kCtF9GUYQ3E0YYWW6JqsFV5010onLCaDvC8Qw+2SzCwPKYhzj877xp7jjO+4d+rZKJ
 /UhnhMbXS+CjBX38NeMOo4Z1/P3xeMU31Jga3XAyappmpVvcSgK5bkiEZXwEjhB/dmexRUmnEB8
 HTNLKgbDvGWtZJn5QlcvObV1UE3yUQDvOdhMyEEPYcfoRTTpiZ7Bj6FFKGtRfLvAoqjl4Le+eRl
 cri1dnqBEfwKgMg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Commit e411d74cc5ba ("gfs2: fiemap page fault fix") disabled page faults
around iomap_fiemap() and faulted in the extent array by hand because a
page fault on the extent array could take the inode glock recursively.

The extents are copied to userspace after ->fiemap() returned now so
there can't be a page fault under the glock anymore. Remove it again.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/gfs2/inode.c | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
index 2c2dc459c037..fccfa8d42873 100644
--- a/fs/gfs2/inode.c
+++ b/fs/gfs2/inode.c
@@ -2206,14 +2206,6 @@ static int gfs2_getattr(const struct mnt_idmap *idmap,
 	return 0;
 }
 
-static bool fault_in_fiemap(struct fiemap_extent_info *fi)
-{
-	struct fiemap_extent __user *dest = fi->fi_extents_start;
-	size_t size = sizeof(*dest) * fi->fi_extents_max;
-
-	return fault_in_safe_writeable((char __user *)dest, size) == 0;
-}
-
 static int gfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		       u64 start, u64 len)
 {
@@ -2223,22 +2215,14 @@ static int gfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 
 	inode_lock_shared(inode);
 
-retry:
 	ret = gfs2_glock_nq_init(gl, LM_ST_SHARED, 0, &gh);
 	if (ret)
 		goto out;
 
-	pagefault_disable();
 	ret = iomap_fiemap(inode, fieinfo, start, len, &gfs2_iomap_ops);
-	pagefault_enable();
 
 	gfs2_glock_dq_uninit(&gh);
 
-	if (ret == -EFAULT && fault_in_fiemap(fieinfo)) {
-		fieinfo->fi_extents_mapped = 0;
-		goto retry;
-	}
-
 out:
 	inode_unlock_shared(inode);
 	return ret;

-- 
2.53.0

