Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502408;
	b=RhseKaFMlEpcclDdDN7cxhp4SPTwfTyXUcRlxtCZkoaHQivZW9GgmkmKnUAv4kXhc0SA
	 RO/4JE04mC7M9tzBLC88WywXwLTOWWb0oTzgQ3Vmzw8qNaeJQOA/i1ZDjyMZ0ZaJPasmg
	 VRps1Ac39h/miB50GfMGvYwCZSqTDD0xqNWMigl2Eu50Xuv3uX/ClPPy/GhXGH8mKlVNk
	 jUsH4NELez0G+GOEp77EaRt9oWRA5vzL8UBdNfPtSfcCdE5HqnwFKZRhYhAjIT40y20pk
	 YKoO2UfokbXJjpyjFrVKJK6ygSZvjCPhfE3fz4cPC6pcFkLFCBJ+b8cIcqWx5AeRNpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502408;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=T7bbxI+mkMZpBN9wDVut3eeGw7tUrzKI37GpqVxK7WY=;
	b=3DCdlNs9RVfl6y3AdzPJ8z/lBJFhEqAPmSNc7Mr6NniYhQk8xkvl71pWRA4XWogaM6tx
	 3hz+AT8EGkfEoCyuEJ9a9d4kB42GlmbL2cRNzi5NOrmlq3d4ym3OJu+eZqQwTRXxL1Nst
	 tXeTVk3Pgboa0Iq6w3gwRrDvTOXv2TV3HP5dGv3LecFqrjMrDrHnhwMxTLeF0s3fff8jx
	 6cVAIoJzwU9LVQN6tVhXo/ww12LDJdLSBNwnRyNXO9nYB9/C3ZKCruaJV8PGSV8JabXZ1
	 KMTc3I0CfbmCgQrwh+CyS0FeH6ucuOeW/n9eTjQBhEOVLCOufrgyHvFhHSDTZkU0Qhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm1OnQ6u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAF2606A32E;
	Thu, 17 Dec 2026 10:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm1OnQ6u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 763FC1F00936;
	Thu, 17 Dec 2026 10:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502408;
	bh=T7bbxI+mkMZpBN9wDVut3eeGw7tUrzKI37GpqVxK7WY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Rm1OnQ6uefsVNP/eIv8ijsdLPSqPuRfPPx5kKrhj6owvgp2ruHOvpQvIh29VIFB88
	 6Ge+dYjlEs5BzPhQvY83aWL9eikVoc+GQylBE+5ZEdGzJXHS9vmkcpkUq/VUXrAqA8
	 UZ04Iy4FE1vm0FaM+FOREZDMENT8AYIyenApB9uHvIWH+jh1+vhW2Ru9t6SbcfcK+O
	 JZTEey+H20IWEZALG9DvIBtcDZXQLQiB6hXb0E6bOO31ZBaSyAa3LWiDiAupZWCmm2
	 39zfYvQmTE4uxwKZN7VsClfU5nT6UjwNKATcJTjSLeYeNeYq+WJPz9qzf2zJqDqtNQ
	 l5bNb5GH6MkLA==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 17 Dec 2026 11:12:37 +0100
Subject: [PATCH v2 03/12] f2fs: fix fiemap starting inside a compressed
 cluster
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
Message-Id: <20261217-work-fiemap-kbuf-v2-3-2ee947d01c84@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2045; i=brauner@kernel.org;
 h=from:subject:message-id; bh=VvnJ7XDXcfMmiMg96F+EnwcEk3jfeeJKsl18PoOLL9o=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrI7WrZh9TI3YrhCsxmf0PSrX4D3jGzxMpSCYY5
 ueOsFgL9ISJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayO1qwAKCRCOsFbVPuyx
 LeynEADe1NVIIlNaHw3cRpaUU9VpxDEQ/9hPQFaEfszuL6EsH3f8+p+K7JmawxYMIostD8lh+6y
 a88aVSQJ6l+IVUCSfLw9UwrYjLUN/yW2mbdcITf8Z7SdUM83RlawNkTOm/zlRucFQaCqf0YYYZV
 auweJIGVbQo/iVpYfwdHGr4tDhpr0kKPweksWkKKmomLxtfn58qFOeugDNDb/iVzRGlCEgA2D05
 2Oq0mXD/MlapXCGUCzYcWz7hAolHqb4VRWCJD1cF/CLmaCwpITAbVIEXitthJPt2WMi9wphhlB2
 Hes+dSs3Sys3+d0Nvbs3YdWgGKWaFLP4xIZiF1ZrmfEs+uvqboKIXAelCajwvDZGYIP4FeJeHmx
 huO68lbWkXkQBPrFT7Pv0TKXvc5XYnw5outruQWhNw8J02rJKRrg1RLardqjCvgM+eG7U5/jdfx
 o+eY9CR8q+USrrbZpzCAt59fcb2nVT6mVGak1ckQ/2Pdthu8Qy0NyZhP8Csv5x0PIHHjGFq4m/v
 y/wQ0bkBxrvZrAJVGfHnlmSJ41JpdtKQdDAeHHQIirTUAmxUj4EG6w4HOtZm57B4v8yLTzSPGNZ
 4jnoZcRCucO1n20tp2gT2JFuOp17W/Es+4KrZG9CnUohQkg7v6yQGEB/5MgePYcU4EtBYNc0bSc
 ihm1qb9kp7DXuyA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

f2fs_fiemap() can only map a compressed cluster from its first block. If
the range starts inside a compressed cluster the blocks of the cluster
are reported as regular extents without FIEMAP_EXTENT_ENCODED. Blocks
that were already reported are reported again and the unused blocks of
the cluster show up as unwritten extents at physical address 0. That
can happen when the caller continues after the last extent it got like
filefrag does.

Fix this by starting at the first block of the cluster and skipping the
extents of that cluster that end before the range. So a request that
starts inside a compressed cluster gets the extents of the whole
cluster. That's how btrfs and erofs report compressed extents as well.

Fixes: bf38fbad12b3 ("f2fs: support fiemap on compressed inode")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/f2fs/data.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 7c5aa95b7da8..b901dcbd59c7 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -2321,6 +2321,17 @@ int f2fs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 
 	start_blk = F2FS_BYTES_TO_BLK(sbi, start);
 	last_blk = F2FS_BYTES_TO_BLK(sbi, start + len - 1);
+
+	/* A compressed cluster can only be mapped from its first block. */
+	if (f2fs_compressed_file(inode) &&
+	    !IS_ALIGNED(start_blk, cluster_size)) {
+		ret = f2fs_is_compressed_cluster(inode, start_blk);
+		if (ret < 0)
+			goto out;
+		if (ret)
+			start_blk = round_down(start_blk, cluster_size);
+	}
+
 	blk_len = last_blk - start_blk + 1;
 	max_len = F2FS_BYTES_TO_BLK(sbi, maxbytes) - start_blk;
 
@@ -2369,6 +2380,10 @@ int f2fs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		goto skip_fill;
 	}
 
+	/* Skip extents of the first cluster that end before the range. */
+	if (size && logical + size <= start)
+		size = 0;
+
 	if (size) {
 		flags |= FIEMAP_EXTENT_MERGED;
 		if (IS_ENCRYPTED(inode))

-- 
2.53.0

