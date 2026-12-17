Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502411;
	b=Dbf734C1kNBxwFg1Vt3dz7uh+peDm0WLWqvBSqy3GdWunQUOdpGC2H+A1qVn+0JH+Rvs
	 SWRKY5I9hPe1PCNa7X6vM7+Yu5boWWY7mj7UN1SlJBSUM59+Ay1i4/FrwIAcJ40j1I3Pp
	 MEbowANnNLOf9HbZpDisXHoU36q5pb8WlWP30Z726Fv629108QtBTCxjaiGHhjhtUEHhw
	 TnJVtjFgprNu1cRTVrRBI6nE+74Un+7i2mU2gJCUAKRR8bTup1gazZkv6PgVFrc/mIKHV
	 gfQk0zhk/9sq4L6QmieI1duMXyL8nVpYeayKVbrHnkOEQ6mlVf8VMuM6dul21LI5zaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502411;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VIK/xGoe2ND3lMLKLcc0k5l94Vg16BQrlGhUZMmED/A=;
	b=IFPjo1R01fDkfib4F83dIhZH6PJfhh8jDOKiD4UmRQWceHiPfKT7GQgsfX4gYLFlshUq
	 y223HTeYRQK9VLveEFzBfYeNLgQ+dBzzVb1VCSY5MaOdHoaYdptwX/SMhiIoDHXMo62a1
	 HaLf0+9zayIDbQNzWboUfvlPeKmmdIbtYk2YtMF5au90xSHi2J40KZTBA16tO3FNgGUVC
	 geydg4cDRrZux9ZUYoz4wls0pO0Uf3K+BrvhF15r0RilbEoxbtHv2q+9axJrEx1ESWSUM
	 io/HPNfDgY2Pc+pJ0Yd7QRDN88RQ/R5MNH82U0S5LBCEan+Fv1AahR/3O94YRm7MpBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Avra/jZ4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23C8606A31D;
	Thu, 17 Dec 2026 10:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Avra/jZ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DE881F0156E;
	Thu, 17 Dec 2026 10:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502411;
	bh=VIK/xGoe2ND3lMLKLcc0k5l94Vg16BQrlGhUZMmED/A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Avra/jZ4/ibG73Sz8CGVd4hBkcsudgPWN2sA7wV8caoZDcMn2l63XxcqPA1/aKEqQ
	 gnI3cyLtxnrY1RCA1P5GX2iFttMf/5R9NG81yf8O5nWE1iX6Ahz3P77FzopzSzj2/2
	 nC+gLSmVKd9b2JrFb3dm666FUngmyCmTqg0eh/yH5TGro9DWzfLv9RNpZMjXqiVWSB
	 CEO/p8mYBdIqWO2rxka4+vFxcBrTJjjZBlWreeOQzO48Ea9mpS8EubHFfwmMdayDQH
	 9FQql9Oo7ctmyRfxWGdR/myE6uZg1weB6Yl5Kvl4J9UQCPiLIFIzXNzANtLbFqxAR5
	 eOQMVVIvPqCdg==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 17 Dec 2026 11:12:38 +0100
Subject: [PATCH v2 04/12] ext2: stop fiemap at a hole past EOF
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
Message-Id: <20261217-work-fiemap-kbuf-v2-4-2ee947d01c84@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1936; i=brauner@kernel.org;
 h=from:subject:message-id; bh=J5VBHb3LWfMCC+naAv85yvzEaTOmJVe//Q97Nyy8eeI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrI7WteVL+52bjTs2FP5Px9Bsa/DxsvDwsSMeAG
 Db7nYwjC0GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayO1rQAKCRCOsFbVPuyx
 LaXnD/9eqE4Xu4xSHGf6UktWeIC5gXy4a4cgdsMdvNhfKzWGThgfLjwznmSDaOGWpt3B+4PISLL
 oAx9cLKUwV4GQw32/4ZhF+fqXFeYJ42cIOfDRDfeZaej55MyJUX0vaqEDPxhsnPVGwOPhxJht02
 vh2WtM2ltYFjpMsBgMKkKhxtUhCdjMoQmFJu+hYpwOq/zMC9VNW8S6oB4My9iIJumEGZiNvLgJK
 vyB+irXKxJJugvdm2WdsM9cB7tegu0BT+erwwRjiNOJrJeoBj/9brm7MiFH+PrNFf0/aHCj7KvE
 h2cIahGVbtTj39KV1egKckU6PBvZxVh5Rdr2cm6Io4YIA2yrct5KV0EknxUZ4D3M5jMgRulxM4b
 wfaaPGhyEFOyk2/uk3FR5iXdKmiNv6dfNJkwI36Dta3Cd+cW1uSDqEQnw8/o4feFSLWFo9y0CQt
 8BsaePH6DrRkIGAEgxaPuXdYL6o1wNqOmSNghBsm7qRYnmFgM4OMMsOap+t+9CdVD00Wncj44CQ
 wDKvg93pUHkds0uSSGlCDLL44zQZGzxpQvy82aKJl0Jit3RNH1Bl85SZ3uLZFK9sIC+KnplCPYm
 VXWX425tQ1LDp0OYo9Ejpkm+oEGRUILGUs1VvsVHIFw2h515MbyTvFG8W/v4yoNW3b6wv8wPcGp
 Eopav9trTlqk4Pg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

ext2_fiemap() limits the length of the range to i_size but doesn't take
the start of the range into account. So a request that starts at offset
N maps up to N bytes past EOF and calls ext2_get_blocks() for each block
in there with the inode lock held. Every caller that continues after the
last extent it got runs into this. For a 4GiB file filefrag takes 75ms
instead of 2.6ms.

Similar to gfs2 let's stop at a hole at or past EOF in
ext2_iomap_begin() and drop the limit.

Fixes: 8b1e7076d26b ("ext2: use iomap_fiemap to implement ->fiemap")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ext2/inode.c | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/fs/ext2/inode.c b/fs/ext2/inode.c
index 9a5416fcd8ab..1891de2d763c 100644
--- a/fs/ext2/inode.c
+++ b/fs/ext2/inode.c
@@ -828,6 +828,9 @@ static int ext2_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		 */
 		if (!create && (flags & IOMAP_WRITE) && (flags & IOMAP_DIRECT))
 			return -ENOTBLK;
+		/* Stop at a hole past EOF instead of walking it block by block. */
+		if ((flags & IOMAP_REPORT) && offset >= i_size_read(inode))
+			return -ENOENT;
 		iomap->type = IOMAP_HOLE;
 		iomap->addr = IOMAP_NULL_ADDR;
 		iomap->length = 1 << blkbits;
@@ -867,19 +870,8 @@ int ext2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		u64 start, u64 len)
 {
 	int ret;
-	loff_t i_size;
 
 	inode_lock(inode);
-	i_size = i_size_read(inode);
-	/*
-	 * iomap_fiemap() returns EINVAL for 0 length. Make sure we don't trim
-	 * length to 0 but still trim the range as much as possible since
-	 * ext2_get_blocks() iterates unmapped space block by block which is
-	 * slow.
-	 */
-	if (i_size == 0)
-		i_size = 1;
-	len = min_t(u64, len, i_size);
 	ret = iomap_fiemap(inode, fieinfo, start, len, ext2_iomap_next);
 	inode_unlock(inode);
 

-- 
2.53.0

