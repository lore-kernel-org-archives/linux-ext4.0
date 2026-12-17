Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502428;
	b=fFXu2ls5vclTW3kJ1R5jxAnPYLxmIouiMVSciWYHx60VVDdX3kkD3befPl9EtX+z8Mdw
	 bk1aeDivTeI+tQUntHBHhC0QuCa8sIDRogslNzvmtUw9T+rJXi7zmm9ie/XuRmexQQM8E
	 L7H7/n/PP2ssH67JXWL6BeDPvKN/ul7qjOsDbH4UBIVwealFuty9Aj9WSW9SUQ28SaZFl
	 DnD+I7VBSV9/yGqcjqfjL01MBK7C/noXmKuLmgS8Oigh7jkuKS7g0bGyfTlE0VLkozGB0
	 sG2zHYF8YWHiO+hC4pXj7DMK21uB04bHiZEcOZqC8A+yUxLfuGiVE1rUJhC5Fa5kH5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502428;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=s/HpI7ObjP8oiVhUmvEOuNXVI/ghVb2H1uW5pFotiQI=;
	b=l7mpgozvZZ72Ni09XbZIKIruUdVuzzFJvPJTszGyUlcHjp+gCFcJPuMnXmRMxkCERSKb
	 Ta7vgPSs6RPJCmBeQeg9KG5BM8P4SRCRFOnWHHjhgl44hUCj7FTkeDsx2c2xrQOQjnpsr
	 Q6A/Y1Yzxx5lQVswxqqNi7vt7t8lMcaWUUtOKj7OZti7Gcdmexhe/A/p6gh5uY/jZ7Ng9
	 O2H2uR6PN2Ez8AuIwRdie/oCo6BV9S5Ldv/s7blcDGG8vy/893xrcuRzTEHwG0Lc04EYt
	 ZtFEKtltWJ8nRqinXwgNHhaEUgewVSVpAdI0xkjSrAAX/0kAWZFKZKmjK39vpei08pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqWOiPbf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D6D606A32F;
	Thu, 17 Dec 2026 10:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqWOiPbf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67F7C1F00936;
	Thu, 17 Dec 2026 10:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502427;
	bh=s/HpI7ObjP8oiVhUmvEOuNXVI/ghVb2H1uW5pFotiQI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DqWOiPbff7VTv4EO+LMSRnF4mQmf8X2ofIg8zrQViIRbAez2Dt41XHqgXWue+anvm
	 92pyTClK642p9+5D3O0oF++VnwXZvQ8+ffU3fATkbSeU1lQhGMrWWUDptoWfxNBCMb
	 jObGlrGMfXteTmQg0ksx3U4hL0tqdpFzlHfbjKspChws70TNa9yuOmKkCdAYXbMB3L
	 phGatuQsJoXAzuIh5TEvdiWqry4MEP9PTk7timvM7Qmt/FBsDUoMANoKIQsaFPb3Ca
	 j8GPQg+kwwr5pj3zM4T/BOj6+xjBRcyT+D59twczFMsEhbwUQunAKTg15W4WvC5N4z
	 T+seyChjkN5GQ==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 17 Dec 2026 11:12:44 +0100
Subject: [PATCH v2 10/12] btrfs: keep the fiemap backref context across
 calls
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
Message-Id: <20261217-work-fiemap-kbuf-v2-10-2ee947d01c84@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4172; i=brauner@kernel.org;
 h=from:subject:message-id; bh=0SCfO4o7QzYJghAh79EgSu3f4OC/0STAF8vpbk5SsOQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrI7W3Hz0xgdgeRpuUHJ7sge51BaRNMznlxutPj
 2UdBPgGsfuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayO1twAKCRCOsFbVPuyx
 LdHYEACC13YtVzh6tZPYhdPJXov8xXnK5jE6NXvgOc2A1PvSElRKgt/WVdi+dN9tYRgd23cTf44
 T2u/lEFlg/kK/KbxRLNxvkSz6AtvE2rDa/x/jKeTFbWg2SYcIL245FBsdstqlO6KcBRW1EoT6S2
 6KtvuZDqUu+tH/9gcBUzQdxROulwqvtuFUregGgx8R9xsH2gj14Pn2ZUMfao+SL14lpGSRF7GJy
 qQvVqwI8sPy5/unYqavR8PDl4UB1jQ+K0053HHII71Uc36RW41GijTv4yF8wxbqCDA5/yiUXwUY
 qOJeMztS02u/s3LOzIMgztO2ji9y1lTTZEn475fn7hDeYLdveXoPTQDfnq+Wt6fFRW2wadGpgDK
 5cA6nzHDsC+fzA07Rbv1hCFBJupGoYu4p2JyLKJBh5E90DZF8gF8icDUjwkfKojMCnYFe2s/HH4
 4IJTr7vCXPNHIxYoLNyNRat/Pc3f2wQFYLFxJLhtJLp6w0XW/MIQFtBKNvDst0C6iJ11zyBs057
 7RcwvgtNZo0RVgw384XLiif7h/bOgyqDct0CBEWbrxc54UUi1rUDCkRa8fQaw5YRyY+/ESQfQYc
 mege9nuCqstURWwaJ90SUEBq/AQZznlvjwskZ5qDNVWkxapo8QpPR1xHJzSWC+lDEfpUY9ZoubJ
 BW9oUityRWoklyw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The VFS now calls ->fiemap() once for every 73 extents and we allocate a
new struct btrfs_backref_share_check_ctx in each call. That context
caches which tree blocks on the path to a leaf are shared. Without it
the first extent of each call has to walk the backrefs up to the root
again. Because of that mapping 100000 extents of a file that shares its
extents with a snapshot takes 16% longer than on mainline.

Stash the context in fi_private and let the VFS free it after the last
call. The cached tree blocks stay valid because a lookup checks them
against the generation of the last snapshot and of the last dropped
root. But the cached data extents don't. They're only valid as long as
we hold the inode lock. Once that is dropped the extents can be
reflinked, deduplicated or freed. So reset that part at the beginning of
each call.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/btrfs/backref.c | 10 ++++++++++
 fs/btrfs/backref.h |  1 +
 fs/btrfs/fiemap.c  | 31 +++++++++++++++++++++++++++++--
 3 files changed, 40 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/backref.c b/fs/btrfs/backref.c
index 9c93c0c0d6f5..ed2c074eaa07 100644
--- a/fs/btrfs/backref.c
+++ b/fs/btrfs/backref.c
@@ -1811,6 +1811,16 @@ struct btrfs_backref_share_check_ctx *btrfs_alloc_backref_share_check_ctx(void)
 	return ctx;
 }
 
+/*
+ * Forget the sharedness of the data extents checked so far. It's only valid
+ * as long as the caller holds the inode lock.
+ */
+void btrfs_reset_prev_extents_cache(struct btrfs_backref_share_check_ctx *ctx)
+{
+	memset(ctx->prev_extents_cache, 0, sizeof(ctx->prev_extents_cache));
+	ctx->prev_extents_cache_slot = 0;
+}
+
 void btrfs_free_backref_share_ctx(struct btrfs_backref_share_check_ctx *ctx)
 {
 	if (!ctx)
diff --git a/fs/btrfs/backref.h b/fs/btrfs/backref.h
index 179791de6b19..4d6424bda1ee 100644
--- a/fs/btrfs/backref.h
+++ b/fs/btrfs/backref.h
@@ -212,6 +212,7 @@ struct btrfs_backref_share_check_ctx {
 
 struct btrfs_backref_share_check_ctx *btrfs_alloc_backref_share_check_ctx(void);
 void btrfs_free_backref_share_ctx(struct btrfs_backref_share_check_ctx *ctx);
+void btrfs_reset_prev_extents_cache(struct btrfs_backref_share_check_ctx *ctx);
 
 int extent_from_logical(struct btrfs_fs_info *fs_info, u64 logical,
 			struct btrfs_path *path, struct btrfs_key *found_key,
diff --git a/fs/btrfs/fiemap.c b/fs/btrfs/fiemap.c
index e21242468ef4..476326505951 100644
--- a/fs/btrfs/fiemap.c
+++ b/fs/btrfs/fiemap.c
@@ -630,6 +630,34 @@ static int fiemap_find_last_extent_offset(struct btrfs_inode *inode,
 	return 0;
 }
 
+static void btrfs_fiemap_release(void *private)
+{
+	btrfs_free_backref_share_ctx(private);
+}
+
+/*
+ * Keep the backref sharedness context across all calls of a fiemap request.
+ * The VFS frees it after the last call.
+ */
+static struct btrfs_backref_share_check_ctx *
+fiemap_backref_ctx(struct fiemap_extent_info *fieinfo)
+{
+	struct btrfs_backref_share_check_ctx *ctx = fieinfo->fi_private;
+
+	if (ctx) {
+		/* The inode lock was dropped since the last call. */
+		btrfs_reset_prev_extents_cache(ctx);
+		return ctx;
+	}
+
+	ctx = btrfs_alloc_backref_share_check_ctx();
+	if (ctx) {
+		fieinfo->fi_private = ctx;
+		fieinfo->fi_release = btrfs_fiemap_release;
+	}
+	return ctx;
+}
+
 static int extent_fiemap(struct btrfs_inode *inode,
 			 struct fiemap_extent_info *fieinfo,
 			 u64 start, u64 len)
@@ -651,7 +679,7 @@ static int extent_fiemap(struct btrfs_inode *inode,
 	cache.entries_size = PAGE_SIZE / sizeof(struct btrfs_fiemap_entry);
 	cache.entries = kmalloc_objs(struct btrfs_fiemap_entry,
 				     cache.entries_size);
-	backref_ctx = btrfs_alloc_backref_share_check_ctx();
+	backref_ctx = fiemap_backref_ctx(fieinfo);
 	path = btrfs_alloc_path();
 	if (!cache.entries || !backref_ctx || !path) {
 		ret = -ENOMEM;
@@ -885,7 +913,6 @@ static int extent_fiemap(struct btrfs_inode *inode,
 out:
 	btrfs_free_extent_state(delalloc_cached_state);
 	kfree(cache.entries);
-	btrfs_free_backref_share_ctx(backref_ctx);
 	return ret;
 }
 

-- 
2.53.0

