Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502403;
	b=LaNkkoMrF7iCYwtSbdYSnqd02EMZkkY2wR+DH20/pzFIlemP4db273dml87BGN6XVbHo
	 cqkPdpXZkKckj/DaOSy/GkMTkRevFIyz0k3D4NCPAiSiCVeaPoSadt/PecJ+maZQz4d4n
	 B892X7WkioYICGyodTrT5nnr5Urd1RBpRl4BeWng3cwwww3f1muoRcpBFsN+z3FinLC/a
	 81i5xRmsGhEbfdV7+0P9jiSDDwob7IbKWOJwMtVTaC6WdIPE+jaGUZIm0ihto5kdgw+L/
	 MKCM+rw3gRuUnTxLOxMOW42zb0E6CQDwZDyvQerTrpQqOm8S93xGLZ/GPnKIjfTrUdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502403;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qb/pXkqCfjXNcq/2Yl5lz9TtZupymp35U0xwaGWd9c4=;
	b=sSMfZHkuRoGuEq2nK7HFaQH5eyLuPCi8jOXkeh95plgeGN0NpWQYc+ZR/U+4aESUSHfi
	 byQ1chzM60jLe9mdZIcHAWf2iwjpa2WW+hzhYwDLYXjSTN+oI9OlnnbeNVJO0B0e0dL5G
	 uJd8iq2fi6lvlKEbAHI3cZCzve6apGQPIUPbg96ztwKudfSm9jpS/tjcuLUViec2oGbEw
	 KKQmc2mu+n7c7sEed0819VghhjARMVdkNawZ7jGih/maMvW+8UXiGSJ0SzUzfeDxpbC5W
	 84q36zC6ouPF/ATMlaI3L3VMnI3Lq08eLoZefmsjpMuc6Bm26WtnUWBL5e8DesWoFvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNaGNGDe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3F7606A329;
	Thu, 17 Dec 2026 10:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNaGNGDe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15F2B1F01564;
	Thu, 17 Dec 2026 10:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502403;
	bh=qb/pXkqCfjXNcq/2Yl5lz9TtZupymp35U0xwaGWd9c4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bNaGNGDeG1m6ymO3r7G5CI2+h9oZAnnyeuv8DogRbmeC/PwjD5nw94s1TnuZFTRDP
	 qTjKdHC4VwrGYrJC0i01Slgxf9Y3uSULy3z30G+3WVOJCzYASnxXPQqfsaGOgsT+hP
	 +MA5Py3HIfC+mRxfzKmEXqbkpyuWlW6yIb2C3hNWo01bM/ENfuhprSoG1g3D8TRW+N
	 BzMHTZ1V4Jw5Lg9hpfyWrS+k8yjnt2BciAPr36Ba7ftjq1okoMIRRpE9IA2H4/1Xya
	 +yqUNR82YnVjNvNjw9OKn5WgQrMHSp+fpbvLV+Fst/HvO57GXqcOOc5kzlgLIo0Py5
	 FBjt9BLw/a7GA==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 17 Dec 2026 11:12:35 +0100
Subject: [PATCH v2 01/12] btrfs: don't report ranges before the fiemap
 range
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
Message-Id: <20261217-work-fiemap-kbuf-v2-1-2ee947d01c84@kernel.org>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
In-Reply-To: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
To: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
 linux-fsdevel@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
 ocfs2-devel@lists.linux.dev, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=3788; i=brauner@kernel.org;
 h=from:subject:message-id; bh=PHOLLk/3r22ZhjCVqKSCvVg3L7yBxlxLcypogzLbcWE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrI7WocCXnonYhd2X7a7FZY09ECm9nhPW+z8NiE
 Bu4UjsBtkSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayO1qAAKCRCOsFbVPuyx
 LQRCD/4u3EJuxfBExvOiuuRmn+tl4yqFu3xg39R8EQHbcTCahCub5l4MWcLjHvuh0yfri/5OV/J
 RqtBsOICwgbjzyvnCzBA/0GsOCUHXLCfHyw0ZPYzxkP+8qCTQEnvW8Le6H40Mx0MykZ1Fm1Wjjz
 cbxAwDZivAE42hPrDk65OEQ/LkmQP5pKl8N7GgwTVPzEo71ZMfxiSWQ1CxjmDivJF8YA5tVoSxD
 5MoO9iOahOpF/z2gMBBF1qWvUZIIdv1bCrXqq8Tl+1+NXVcyJAotRWeHgCkJOTvezVi4X6WBsGf
 hhoc0FVYZKrgd5x7wk6rcFwXE4hmj0AMUnZt4MGA24YqakSU254IhUOByB371ewl52FeFHE6tFr
 SmtV+JoZtJ6MoB7fTTygeAYvgOMoS9q93J3JQ50vSrBWvsy2Kx37h2Jt3zbAhrsgVEO6KrdOuE7
 QGV6bQMev96LmPl/qyQr+Un7TlYolP+pwmLpbqmQvNiZn9oDFFErNAjFQ2UvXC4Yhg7oHFwg3Fx
 Um+md8F8ylyNgih4yKUp1jRk60YhZHgqF4YLlSnYOdhxJ3iZztt/giJGU96aDRb2jjByXnVXiQZ
 agRxk4NSOuiDNi06IFEivZUgehaKrgH27AILcpEJz2zDrbidYzEwdoJ7YUtbVBX40S5TfwxuJty
 Dihy5IDMMnLAeeQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

If the fiemap range starts in the middle of a prealloc extent or a hole
we process the file extent item from its start. So we report the
delalloc ranges in there and the prealloc parts between them even if
they end before the fiemap range.

Callers such as filefrag continue after the last extent they got. They
get the same extents again and never get past that file extent item.
btrfs itself does the same when it searches the tree again after
flushing the fiemap cache. For a prealloc extent with 100 delalloc
ranges in it we report the same extents over and over until the
caller's array is full. And a request that only counts extents loops
until writeback is done with the delalloc ranges.

Fix this by starting at the beginning of the range like we already do
for implicit holes. A prealloc extent that the range starts in is then
reported from the start of the range.

We also need to skip a file extent item that doesn't end after the
previous one. Otherwise we'd report a prealloc extent of length zero or
with an underflowed length. We can see such an item if an ordered extent
completes and splits the first item of the range before
btrfs_next_leaf() searches the tree again. Then we end up at the rest of
an item we already processed. A broken tree can also have overlapping
items in different leaves.

Fixes: ac3c0d36a2a2 ("btrfs: make fiemap more efficient and accurate reporting extent sharedness")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/btrfs/fiemap.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/fiemap.c b/fs/btrfs/fiemap.c
index 285398eb36dc..e21242468ef4 100644
--- a/fs/btrfs/fiemap.c
+++ b/fs/btrfs/fiemap.c
@@ -690,6 +690,7 @@ static int extent_fiemap(struct btrfs_inode *inode,
 		u64 extent_end;
 		u64 extent_len;
 		u64 extent_offset = 0;
+		u64 hole_start;
 		u64 extent_gen;
 		u64 disk_bytenr = 0;
 		u64 flags = 0;
@@ -704,9 +705,12 @@ static int extent_fiemap(struct btrfs_inode *inode,
 
 		/*
 		 * The first iteration can leave us at an extent item that ends
-		 * before our range's start. Move to the next item.
+		 * before our range's start. And if an ordered extent before our
+		 * range completed and split the first extent item before
+		 * btrfs_next_leaf() searched the tree again we end up at the
+		 * rest of an item we already processed. Move to the next item.
 		 */
-		if (extent_end <= range_start)
+		if (extent_end <= prev_extent_end)
 			goto next_item;
 
 		backref_ctx->curr_leaf_bytenr = leaf->start;
@@ -734,6 +738,11 @@ static int extent_fiemap(struct btrfs_inode *inode,
 			}
 		}
 
+		/*
+		 * The first extent may start before our range. Don't report
+		 * the delalloc and prealloc sections in front of our range.
+		 */
+		hole_start = max(key.offset, prev_extent_end);
 		extent_len = extent_end - key.offset;
 		ei = btrfs_item_ptr(leaf, path->slots[0],
 				    struct btrfs_file_extent_item);
@@ -759,15 +768,16 @@ static int extent_fiemap(struct btrfs_inode *inode,
 			ret = fiemap_process_hole(inode, fieinfo, &cache,
 						  &delalloc_cached_state,
 						  backref_ctx,
-						  disk_bytenr, extent_offset,
-						  extent_gen, key.offset,
+						  disk_bytenr,
+						  extent_offset + hole_start - key.offset,
+						  extent_gen, hole_start,
 						  extent_end - 1);
 		} else if (disk_bytenr == 0) {
 			/* We have an explicit hole. */
 			ret = fiemap_process_hole(inode, fieinfo, &cache,
 						  &delalloc_cached_state,
 						  backref_ctx, 0, 0, 0,
-						  key.offset, extent_end - 1);
+						  hole_start, extent_end - 1);
 		} else {
 			/* We have a regular extent. */
 			if (fieinfo->fi_extents_max) {

-- 
2.53.0

