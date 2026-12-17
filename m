Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502414;
	b=LVFbPU7ykO16TjzLe6J8/ctBiUdEWbSsLbsXkDrP657+/NCt7k7REFOmv77t1EJjloe+
	 Htx4Wz7NSQ+fP4g/MC1HSVgpyAVd2fb5he/9BV1uiak3JiCGg9xJOtfTWbL27UPr/ajr4
	 FPjAvyWPAfc2GuRxAHV929JT+fHtqB0+dI9wYE56kVnK1EdCmAh5xzs3G/doITQsUXkKu
	 oP2Jhkcl2aCE6Rs4nZcHKV79bvX5/dPYpJtlceD7FmL5/vN8Judoh8w9q7yp3yPMfxKIZ
	 EcYa/r6mBqEhsgOLJkij3QOPW+Y0VnU4GAt04hmJy8V/303QdzaySFCTe4Fxs3gfibw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502414;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AhNzSDPRUE+9rcbafehdEv/cuHoeBk/b95oxJgUvez0=;
	b=qavqmCodMvuXSYmjw0zO3A9OgHXJ8/w91a8hazCJvt83UBwNaOO4MUULZkW7rzf+OsCB
	 K+f/gCHmqs8+mVI5Sm1ULvHc8BhbyiahVeFEBfud8G+mrh3vuu7ag945qfypssHgcZuGQ
	 j8Sg98IeOFGHitZcJ/jH4PsiWVID15FfsX7Zryy/IvLSdyqglp29deubfBHWb/fJOcCIM
	 Y+vjLnYLDTDi2K5yTnHE0PoCAKdEhZWWaiWB39PZcguhuPF9w3pUKITzGxmANlRCe/WZD
	 lqielHG+Nw4/uBDo4Gc+cyKRVjqEK50EDyvkdqoz+U4+XJ3j/CCgn2QMlz7fztqH9Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMV8wiNl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E894606A333;
	Thu, 17 Dec 2026 10:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMV8wiNl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D72C01F01565;
	Thu, 17 Dec 2026 10:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502414;
	bh=AhNzSDPRUE+9rcbafehdEv/cuHoeBk/b95oxJgUvez0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VMV8wiNlcElJC5DCLvmMSL85heUDEynGWhr2k4Zgrgrnt0tTr6ITZkd5qzXTmTSfV
	 7U4iIqcep6Dh0BVgucQXW5KxMuk4aUXEOGEYrm0ZypaRjaLv+53OVrMT2hv8h5nlox
	 ptcwZBzDifG9tCU5jilIsMQj0Ks7AyN6YZQJabnqwS5j/mTmzcqnjMo5GSLTNra8KX
	 jjA1hBwIH07YwJHUhU9qBLzGPkuOrdBAoXcmDzCSXHr+J0cZHWZKYS5Nb0PPQcrcJZ
	 uHU8bXUvaldNIDiWi6BwdkRSxcKR3RiYvLdbBpS1OBJTVv76VeE/1WuUaUqmB80Mia
	 H7F2PK9JN8mUw==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 17 Dec 2026 11:12:39 +0100
Subject: [PATCH v2 05/12] hpfs: stop fiemap at a hole past EOF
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
Message-Id: <20261217-work-fiemap-kbuf-v2-5-2ee947d01c84@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1434; i=brauner@kernel.org;
 h=from:subject:message-id; bh=cfpxg9Y69D8YKLrmq8zCygbfu8d4YgG4j0YaYtyIiHk=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrI7WuDJe6Ni1Ngc/GvYIESxMnFYVufoLwMwn6o
 qYP4s2cwh2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayO1rgAKCRCOsFbVPuyx
 LYrRD/9W9qQJgocpmYXlpNXRFYCyO2q/X9+28XLomr5EvMyRLygGbXlQphKOonxhyXc5KGbGZUA
 mla195d6htI4uaAPmaoGnYbuAuoV39oFxyknqiQeZgpuAJwEkGzaQS2l9FjWHe6OsKdqPcOpj9i
 jGZtf0ZC3PTX/2zOJ+h/q0/Eqbn+pbmen9Nn6x7YHhaLuOp/QcoH7yMVf0mlHcFN+qOyoRXoIT1
 6bxL0yeos1WWV3ryM+qpJSCxF0FmLP0o7XqBGIiwT6SM06uRIhqTC0xB1CspbXGUrUEbcKy6swx
 SIfoymNaNuTFoE13c2UEKRpXWc3qQQIM6RGF6qeDwC3kgmvnAUMQZKUMG+9yvU/OERBdB/hXGC/
 U9gd6s5U22JDoJfuNCz55jj4xnOOtye+OY/zk4J8H3QaDnbpf0SynmA/TwwD3vSR4szXT5KvSd1
 wZ3PQkt9QD1IdKX1foevuIrHYqoXD7zlqOpUdieAQZcYVsR1wP/6XzSeHpiyVmgl+3IiKYIVi9z
 S2Az8Q2zoWaC+u/93E5rVOnWui7BTHbmhdyhGEK7ESxD2gLaHH68QDoi4gWa6dMbCUE4t3tA8QH
 aV6IF3456SZIZmajzjS5O/CitXWYv5Eetqb1B9K1Ld1m5Druhr1GHDQyUN6aZOJ88zuaklImcVi
 pIa9zVKjHjzKuQA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

hpfs_fiemap() limits the length of the range to i_size but doesn't take
the start of the range into account. So a request that starts at offset
N maps up to N bytes past EOF and takes hpfs_lock() for each sector in
there with the inode lock held. Every caller that continues after the
last extent it got runs into this. And fiemap on an empty file fails
with EINVAL because the length becomes 0.

Similar to gfs2 let's stop at a hole at or past EOF in
hpfs_iomap_begin() and drop the limit.

Fixes: e0cba89d22b7 ("hpfs: use iomap_fiemap to implement ->fiemap")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/hpfs/file.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/hpfs/file.c b/fs/hpfs/file.c
index ef7eb601be09..3f709e0bbd6f 100644
--- a/fs/hpfs/file.c
+++ b/fs/hpfs/file.c
@@ -153,6 +153,10 @@ static int hpfs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 	}
 
 	hpfs_unlock(sb);
+
+	/* Stop at a hole past EOF instead of walking it sector by sector. */
+	if (!s && offset >= i_size_read(inode))
+		return -ENOENT;
 	return 0;
 }
 
@@ -233,7 +237,6 @@ static int hpfs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 	int ret;
 
 	inode_lock(inode);
-	len = min_t(u64, len, i_size_read(inode));
 	ret = iomap_fiemap(inode, fieinfo, start, len, hpfs_iomap_next);
 	inode_unlock(inode);
 

-- 
2.53.0

