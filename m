Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266198;
	b=viNU/gX3JyG3p69pziqPISQM5IOnz/rpdUekTMlUW6iHEbF8jqwhbN+jGuNAQoF9we4c
	 QFrRWu/XY2tudlkvZXMosYcjiiBe7w49tdzfgy0OCx2ygqsgTlU1db+ckKgPLDWIcpSpm
	 JUGIVundB3XdOWNAcKSIAUnfecfU9jPFYKjZ+GjFocIFp8Mod1oH752RRD4IDgFSWzYJW
	 r4VEZSiIloc52AXwEbFB0oRA8BaG8drfwJ79KBWIK930aVHWDDpIRU6/nto8ch3wV8Tnp
	 b6ujeJ8xxlo76RWVY5u3DJ9VWJ+hagJ+owSyOTXDAUkHelHq3v/ThRCfznIwkYNpRWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266198;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yOQbGHXNfbI9/LEDA0/WCB7ia7qSv1K7UPN+cdlwpUw=;
	b=otPohAewOsPVqcF/agpKPx6lVUtm2/sqSwtYSeOZ6YB+n7FLTPlIX5+Ia1hkwDVxq4u/
	 yVpBwzjHUQJZtqMl1C/1/x60Qw5s42Tuikws9gKcTUgkWTrDVxklhfAzZez0miAUnZoAM
	 KbZA843XSZTGdB6gwaWSuo5dhCQr9wXmoP5Azc6Wv5NQ22r4h40PZkRffYX/qBn0dY+cq
	 v/fUmk0V9Hjw+dsvIQsb7gfDW2dSJv58FYgng21Bqlk6SBly1jyqi4KKTxQbVHappo0Ch
	 6Zm17p1cBKlL93tUWUPAudVmWBb15rUQeLKL1RviT/Ncr9wDK9dllGrCWB8vF8F185w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cRa/30QG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0BE606A339;
	Mon, 14 Dec 2026 16:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRa/30QG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B3FF1F0156B;
	Mon, 14 Dec 2026 16:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266198;
	bh=yOQbGHXNfbI9/LEDA0/WCB7ia7qSv1K7UPN+cdlwpUw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cRa/30QGmwPKIjpqE7ZmPOV3lPR+Yd5Sd+TdkeBq+KZZgpXT4vapuGYVva2+Z5nuU
	 a6+Xn2pgIYEFWjr1lgYw4gdPedw+k8afPczw5inQS6vTuuJ5n5pcSkgLf+pmGlHVia
	 RUhpyTGxBlqWQXSgOl7jigUPeZL3qwWL0zXqz2GSg/Je06rapK7JD346JrHj2aKq8C
	 MgioFbPbJh0IM5/flE2/V5+a/yZuoTPqlWmZ5lqpbE7Gzient2bsp+w3Gy/PwrpocW
	 mHLRlvIEq7rsZKZyihI4OGtZTIrVDqhZ9r5z9HSexacEHxy5AxIDFDBt7QUaI+JQKG
	 2QZjdbBzCELOw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 17:35:49 +0100
Subject: [PATCH 8/9] btrfs: remove the fiemap extent buffer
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
Message-Id: <20261214-work-fiemap-kbuf-v1-8-f7b64765130b@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8920; i=brauner@kernel.org;
 h=from:subject:message-id; bh=nWoHvTRnGAH25ykdzPMXyn2Oie4AAfTXMOjzSvx+n6c=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIBr45g1vVKFaj8pj4Q7sRMNuBYq2w7inqqKJF
 PnMXUaYLmWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayAa+AAKCRCOsFbVPuyx
 Ldn1D/0Y0/i9hZxQtuuYYGqpMiNu2PBuZSeF7iqDMhvEdlLwNh42d1BMznSGgA67yLHoAKwQTI6
 5lNQaRE4DXkDSTslPd9SbRWCpOqXwamc1CoVY9ikZ/iy4I1Evo7nTz9DCoGim4SS8Ur7yGWwQxl
 KNyTWWsKvVU3V1leyMPb5TL+fvhOurB8akhmOqXORvumC6230u3qgWAzfgRgomqXoSSrHs9mjN+
 ptA3+MqSld0/4fWKTz6DJjRQatYWXxM9Lg6zrEe8yUnAggwfl3BxWRQOAoIiB3IBJffnq7fSc2Y
 DCpkdMhSdoVJWAoZysDrVVXuBKRXYftjKGoe8Hk5820PVicKa6WVPLiXrCZT3p63aWraXrC2a40
 DZi35AS67MWHaBaVLixqmRL2fNwkNctPrhrX65DNly+3V/sAQg5QwHkEzI5TA91UJ3+wDFLLVHx
 Ly66varIIEJ+hlyypXNptMh/BbPOBHOoHki+ZrZsBRnw5z+PvJ12xKjyWbGJAnSZJBfV8ytjUd7
 hT8b63KpJiP/5Wz2Ejcgginhqc2CzihXqVQgB4BqH5bwpt/psB/kjGKrcX0fv1KltzC+KNOet9x
 wrLDmYCh4b21tjlcR+RYKlswAvcS49MIngiHrNkyEvkrYxowy9b40dBO1+YWUjhOU7GFLY/OaWo
 5w5QRTmSnQANjbQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Commit 978b63f7464a ("btrfs: fix race when detecting delalloc ranges
during fiemap") started to collect the extents in a buffer because a
page fault on the extent array could deadlock in btrfs_page_mkwrite()
with the extent range that fiemap has locked if the extent array is a
mapping of the file itself. Whenever the buffer was full we had to
unlock the extent range, release the path, flush the buffer and search
the tree again.

The extents are copied to userspace after ->fiemap() returned now so
there can't be a page fault under the extent range lock anymore. Pass
the extents to fiemap_fill_next_extent() directly again.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/btrfs/fiemap.c | 152 ++++--------------------------------------------------
 1 file changed, 11 insertions(+), 141 deletions(-)

diff --git a/fs/btrfs/fiemap.c b/fs/btrfs/fiemap.c
index fdd3611d659a..ff705ea4e145 100644
--- a/fs/btrfs/fiemap.c
+++ b/fs/btrfs/fiemap.c
@@ -6,65 +6,11 @@
 #include "file.h"
 #include "file-item.h"
 
-struct btrfs_fiemap_entry {
-	u64 offset;
-	u64 phys;
-	u64 len;
-	u32 flags;
-};
-
 /*
- * Indicate the caller of emit_fiemap_extent() that it needs to unlock the file
- * range from the inode's io tree, unlock the subvolume tree search path, flush
- * the fiemap cache and relock the file range and research the subvolume tree.
- * The value here is something negative that can't be confused with a valid
- * errno value and different from 1 because that's also a return value from
- * fiemap_fill_next_extent() and also it's often used to mean some btree search
- * did not find a key, so make it some distinct negative value.
- */
-#define BTRFS_FIEMAP_FLUSH_CACHE (-(MAX_ERRNO + 1))
-
-/*
- * Used to:
- *
- * - Cache the next entry to be emitted to the fiemap buffer, so that we can
- *   merge extents that are contiguous and can be grouped as a single one;
- *
- * - Store extents ready to be written to the fiemap buffer in an intermediary
- *   buffer. This intermediary buffer is to ensure that in case the fiemap
- *   buffer is memory mapped to the fiemap target file, we don't deadlock
- *   during btrfs_page_mkwrite(). This is because during fiemap we are locking
- *   an extent range in order to prevent races with delalloc flushing and
- *   ordered extent completion, which is needed in order to reliably detect
- *   delalloc in holes and prealloc extents. And this can lead to a deadlock
- *   if the fiemap buffer is memory mapped to the file we are running fiemap
- *   against (a silly, useless in practice scenario, but possible) because
- *   btrfs_page_mkwrite() will try to lock the same extent range.
+ * Used to cache the next entry to be emitted to the fiemap buffer, so that we
+ * can merge extents that are contiguous and can be grouped as a single one.
  */
 struct fiemap_cache {
-	/* An array of ready fiemap entries. */
-	struct btrfs_fiemap_entry *entries;
-	/* Number of entries in the entries array. */
-	int entries_size;
-	/* Index of the next entry in the entries array to write to. */
-	int entries_pos;
-	/*
-	 * Once the entries array is full, this indicates what's the offset for
-	 * the next file extent item we must search for in the inode's subvolume
-	 * tree after unlocking the extent range in the inode's io tree and
-	 * releasing the search path.
-	 */
-	u64 next_search_offset;
-	/*
-	 * This matches struct fiemap_extent_info::fi_mapped_extents, we use it
-	 * to count ourselves emitted extents and stop instead of relying on
-	 * fiemap_fill_next_extent() because we buffer ready fiemap entries at
-	 * the @entries array, and we want to stop as soon as we hit the max
-	 * amount of extents to map, not just to save time but also to make the
-	 * logic at extent_fiemap() simpler.
-	 */
-	unsigned int extents_mapped;
-	/* Fields for the cached extent (unsubmitted, not ready, extent). */
 	u64 offset;
 	u64 phys;
 	u64 len;
@@ -72,28 +18,6 @@ struct fiemap_cache {
 	bool cached;
 };
 
-static int flush_fiemap_cache(struct fiemap_extent_info *fieinfo,
-			      struct fiemap_cache *cache)
-{
-	for (int i = 0; i < cache->entries_pos; i++) {
-		struct btrfs_fiemap_entry *entry = &cache->entries[i];
-		int ret;
-
-		ret = fiemap_fill_next_extent(fieinfo, entry->offset,
-					      entry->phys, entry->len,
-					      entry->flags);
-		/*
-		 * Ignore 1 (reached max entries) because we keep track of that
-		 * ourselves in emit_fiemap_extent().
-		 */
-		if (ret < 0)
-			return ret;
-	}
-	cache->entries_pos = 0;
-
-	return 0;
-}
-
 /*
  * Helper to submit fiemap extent.
  *
@@ -108,8 +32,8 @@ static int emit_fiemap_extent(struct fiemap_extent_info *fieinfo,
 				struct fiemap_cache *cache,
 				u64 offset, u64 phys, u64 len, u32 flags)
 {
-	struct btrfs_fiemap_entry *entry;
 	u64 cache_end;
+	int ret;
 
 	/* Set at the end of extent_fiemap(). */
 	ASSERT((flags & FIEMAP_EXTENT_LAST) == 0, "flags=0x%u", flags);
@@ -122,9 +46,7 @@ static int emit_fiemap_extent(struct fiemap_extent_info *fieinfo,
 	 * find an extent that starts at an offset behind the end offset of the
 	 * previous extent we processed. This happens if fiemap is called
 	 * without FIEMAP_FLAG_SYNC and there are ordered extents completing
-	 * after we had to unlock the file range, release the search path, emit
-	 * the fiemap extents stored in the buffer (cache->entries array) and
-	 * the lock the remainder of the range and re-search the btree.
+	 * while we call btrfs_next_leaf() (through fiemap_next_leaf_item()).
 	 *
 	 * For example we are in leaf X processing its last item, which is the
 	 * file extent item for file range [512K, 1M[, and after
@@ -237,35 +159,11 @@ static int emit_fiemap_extent(struct fiemap_extent_info *fieinfo,
 
 emit:
 	/* Not mergeable, need to submit cached one */
-
-	if (cache->entries_pos == cache->entries_size) {
-		/*
-		 * We will need to research for the end offset of the last
-		 * stored extent and not from the current offset, because after
-		 * unlocking the range and releasing the path, if there's a hole
-		 * between that end offset and this current offset, a new extent
-		 * may have been inserted due to a new write, so we don't want
-		 * to miss it.
-		 */
-		entry = &cache->entries[cache->entries_size - 1];
-		cache->next_search_offset = entry->offset + entry->len;
-		cache->cached = false;
-
-		return BTRFS_FIEMAP_FLUSH_CACHE;
-	}
-
-	entry = &cache->entries[cache->entries_pos];
-	entry->offset = cache->offset;
-	entry->phys = cache->phys;
-	entry->len = cache->len;
-	entry->flags = cache->flags;
-	cache->entries_pos++;
-	cache->extents_mapped++;
-
-	if (cache->extents_mapped == fieinfo->fi_extents_max) {
-		cache->cached = false;
-		return 1;
-	}
+	ret = fiemap_fill_next_extent(fieinfo, cache->offset, cache->phys,
+				      cache->len, cache->flags);
+	cache->cached = false;
+	if (ret)
+		return ret;
 assign:
 	cache->cached = true;
 	cache->offset = offset;
@@ -645,17 +543,13 @@ static int extent_fiemap(struct btrfs_inode *inode,
 	bool stopped = false;
 	int ret;
 
-	cache.entries_size = PAGE_SIZE / sizeof(struct btrfs_fiemap_entry);
-	cache.entries = kmalloc_objs(struct btrfs_fiemap_entry,
-				     cache.entries_size);
 	backref_ctx = btrfs_alloc_backref_share_check_ctx();
 	path = btrfs_alloc_path();
-	if (!cache.entries || !backref_ctx || !path) {
+	if (!backref_ctx || !path) {
 		ret = -ENOMEM;
 		goto out;
 	}
 
-restart:
 	range_start = round_down(start, sectorsize);
 	range_end = round_up(start + len, sectorsize);
 	prev_extent_end = range_start;
@@ -849,36 +743,12 @@ static int extent_fiemap(struct btrfs_inode *inode,
 out_unlock:
 	btrfs_unlock_extent(&inode->io_tree, range_start, range_end - 1, &cached_state);
 
-	if (ret == BTRFS_FIEMAP_FLUSH_CACHE) {
-		btrfs_release_path(path);
-		ret = flush_fiemap_cache(fieinfo, &cache);
-		if (ret)
-			goto out;
-		len -= cache.next_search_offset - start;
-		start = cache.next_search_offset;
-		goto restart;
-	} else if (ret < 0) {
-		goto out;
-	}
-
-	/*
-	 * Must free the path before emitting to the fiemap buffer because we
-	 * may have a non-cloned leaf and if the fiemap buffer is memory mapped
-	 * to a file, a write into it (through btrfs_page_mkwrite()) may trigger
-	 * waiting for an ordered extent that in order to complete needs to
-	 * modify that leaf, therefore leading to a deadlock.
-	 */
-	btrfs_free_path(path);
-	path = NULL;
-
-	ret = flush_fiemap_cache(fieinfo, &cache);
-	if (ret)
+	if (ret < 0)
 		goto out;
 
 	ret = emit_last_fiemap_cache(fieinfo, &cache);
 out:
 	btrfs_free_extent_state(delalloc_cached_state);
-	kfree(cache.entries);
 	btrfs_free_backref_share_ctx(backref_ctx);
 	return ret;
 }

-- 
2.53.0

