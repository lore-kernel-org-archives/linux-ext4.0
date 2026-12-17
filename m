Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502430;
	b=RkmHpxtOcwDd8oetTxmML79qRcDABwIvGffQPSX4R6wZPhOPaP/qKo23DTXCbHSaWA1R
	 ZO1Oi3OUkJU1YH4b1fH2b76R923aPQycHeA0HWTtPh7hn2mSF3g/OpMj2XvdGd9uss7co
	 HtkeAifFG4kBSAt/kxpLhgmk5zHgKMNPaLIvb5vWzp0D0hsTz/pdKI7TxX61LPHpQ3J82
	 MFc3lkywMPxil5+tn1kdK/wc5hmnoaS/jZgRNANe7c0jUyGK6uFqvKldAGFGOu1AZvtAt
	 WIsDdL2jUCOWiibG3IZRU++aM4c/0K57AL2tzIV2PUTwBx6/OCKCpB2PEr4jLksUpYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502430;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=a8HnH1CTMHKFc1qOPQdUYuEy2Autntol5/jwXgUId2o=;
	b=FAh3Nej8ddMdLyqMn103hBRTjzO4PmIKQcSvOVHrZ4RXZQvqRdPKvYrmlh2i5Bmiqoy3
	 iybbYy18LNZdkK2+sf0YYkbd+Us9OP6vRXXiYmBc9wp+pUTNjY6KPzkDKpcMEJWFVb8hn
	 a5ggaSF2+30WzVcWzsk2MVw8etNlGRQ+MngxivEsnt0ofEuh2A06nXsLEWKnOTSBCJQsQ
	 fkBxscOCA9ZnhQjcoavFeLksxglBwqU4yMl/exI40EayJRWC8xZx+Zgs9myxj87v24F7F
	 ZVcDbz7o55jHmOkwyTedBUBjz3AW0FtI5+0oepciartJ8PH41Myced0NHAcctGcVqjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePGtKqf7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A652E606A32F;
	Thu, 17 Dec 2026 10:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePGtKqf7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E49C1F01564;
	Thu, 17 Dec 2026 10:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502430;
	bh=a8HnH1CTMHKFc1qOPQdUYuEy2Autntol5/jwXgUId2o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ePGtKqf7trAluaJuv8DjqNHSWsnuWDBT67nKae9wLl6INrvhYPe3UHj+Y+MAiC4cb
	 jG4RGkQVgz2JgsnIE6PpAiSNWJYgVos3gOXszNULQ7XR0PNigrIROnJUNgQumIOWsF
	 c8MwqKUxOvuzCoDznjviqComE8gbOgkcD1TaXcgC1PcKuHoQUQGa5zp1Ekbnhtm4FX
	 NsMmOWaHIp6gCOsoJ0Srtlk41uRCpVxx10ai0gEQ9LqtbouS7rdjMngVlbFEPD1hTV
	 m75pHBIivBTd64MP6RddPfgMCydsYHJTHeY4YJxtorMt5R3gEcGxM5xvJEEE9vJYZ0
	 yDKs8vNIms1zw==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 17 Dec 2026 11:12:45 +0100
Subject: [PATCH v2 11/12] gfs2: don't handle page faults in gfs2_fiemap()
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
Message-Id: <20261217-work-fiemap-kbuf-v2-11-2ee947d01c84@kernel.org>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
In-Reply-To: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
To: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
 linux-fsdevel@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
 ocfs2-devel@lists.linux.dev, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Andreas Gruenbacher <agruenba@redhat.com>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1768; i=brauner@kernel.org;
 h=from:subject:message-id; bh=bKE3v80p186eWM4egQQ9nPZLj9XvmWApMTRvuEhk+/s=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrI7W4G6jzX6n00wv7+JPRUm/6Vs2Vqyo30SzWB
 wmLjt7ZyjuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayO1uAAKCRCOsFbVPuyx
 Le2UD/9ca0Fxe/n2gpfZGy6177ZkNHs3itAd8e0dBhw2Fo5P3MGFoPi4oz+dkX/+8KrOmcdRsOr
 gFRWOumbu5OasRdP+QPhrmfGD9yBvqnqhusTMor1m4+C9zrxj1VBwBBn8iHgm/DPgwoDDuf2Fu/
 S/CMZz4lQNZIwcXNuyl5TNIIIN1H9yVckq8mUZspoVBcEuOGfXqELzaHgCbR17fGFFk/Nlxy8Ac
 Gb7rKE9FOtSkJxNl41KznLH5F9y2BOpB0tOPRovfgL8vX3RHEWdyIcejR+O9Dc9qs09ec7k23MN
 J3ZjnXeqqvtTarqLQIw4TEBuL8WWL/w2un2AQYhkOhz56pT9jT+2SdyBbruRJJ2hMgxyHG/P5KA
 41NXNjxck7828vIK+pOioVmDjk2e3x9MeQmvSl63K7YY5PbbhU+cKOp6XSKfwo5D7cJuy7ZEiCK
 EHZ5hfoDPXAdhSEh9YiQ2zTCTboMqsCFO6WKQMcAyRzrJwUmtlW+YwXiKg96dJw5/gWiNwwNLQN
 /aiAVdqKiVP5jRwsZJbCfUF+JHRBY+K0Se4cGYjvILnFMIvKIFdQIycO1Bxqfc+AyUUcDiF7NVN
 4Bln4vPXJmHqvxkoqiavNH0F5bQjsb6SzwVJH5Wt8e909zxwlbjeEsi6zkxaElAx5vHkRqclzGf
 mTZHi+XfDKsJEdA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Commit e411d74cc5ba ("gfs2: fiemap page fault fix") disabled page faults
around iomap_fiemap(), faulted in the extent array by hand and retried
on -EFAULT because a page fault on the extent array could take the inode
glock recursively.

Now that the extents are copied to userspace after ->fiemap() returned
there can't be a page fault under the glock anymore. So remove that
again.

Reviewed-by: Andreas Gruenbacher <agruenba@redhat.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/gfs2/inode.c | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
index 75fb1a0c9142..ee7fb568a217 100644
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
 	ret = iomap_fiemap(inode, fieinfo, start, len, gfs2_iomap_next);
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

