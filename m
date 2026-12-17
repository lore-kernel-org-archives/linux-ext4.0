Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502406;
	b=R05piArfq62lJBaoevydPE/tmoO3LChdRWEQiETUclUD2e7uzB5UxWs9xc/QztNMvbX9
	 Z08o3lwQUzQZyBoUZnGXHVD6Fm0P5Hks0izhnJrtQ94eFjPCKByMi5vyJBqxzbHepL42q
	 6s08kw3jS+VK1o6C5vIFgLx+cykFn8RlWjjcV/dryoaiRodod4DKksobwFAy0wvIwYK6Q
	 6astC9AO3MW6JwlV//nCHt6+vO1ZkxuBin9FbK6T4zruHBaazeO2fDiaJNh4zCbePHzE7
	 GnZoQTgDvOUhFCpy/HM7XcqnyP7L4rvhsrOaemZheEuCJkcFYhNDHeM+/Ydmuv1K8vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502406;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=l3/JgQEebCDFA7TYtKK2CLuM6TbZhpHQwscksfItbKA=;
	b=QRt7Z54NtNaT4Q4t7Zy3Mc95pJXYuwWnR3DewuAkD02xU/GPlnN60XUxtp5v8tj2ulef
	 ej1K/fRzZJQs/nxxLASlRCWgEgRaR1K8ftwnkHbAdtWrX3ZGLzrCgS/r0oijQQbU8ALox
	 L/oYT+YV/9srbztmBP6PQlaiFEOtAT9yBYkIV5iVn9wk/lb1S8FzLjgXBamoS8w0FHqfx
	 NtU1Rfq7U4uDmJ2AqKLrNwwhGAW4j/QfP+BEDJo/i56tGamD936fyEseqwQO3YpWfTned
	 tjctescyyUpaJBYq/QexaDBdPQE2ZFsm7fKLvoGo+X/pzcjxKeReOfFKQ8vNsL77e6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BycAvYQW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52692606A32E;
	Thu, 17 Dec 2026 10:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BycAvYQW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDEEC1F01568;
	Thu, 17 Dec 2026 10:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502406;
	bh=l3/JgQEebCDFA7TYtKK2CLuM6TbZhpHQwscksfItbKA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BycAvYQWEaG7PJn1BxnvSw3SbTI5cSdE9K5i/DICiY/BnebAmravJW/EBYeMez+6B
	 rCLy3SoH1jGLGTsV1+fOijLzPU5JLxcBwcDWS85knUcroWviMm9DJZ8A+gnkPAe/Ur
	 AKRNSlMuY/oB9gvf/rKjnYV3CfGpkpSMyKajdT/tY3sQxkDA91NpjRFYcDfzKDH6WR
	 WTwTEtIhp1k8oNMFb+dCXDyfVX3hH5IrFsGaSxgqYxBQkOvGPgZk1D5vWSiAOrsIF5
	 88VqSocAZKS0gc6XoDKYtqtuas5pn6sf8CIj/Nncam0FEH7CCqRAdRztwn/3xbSckz
	 MfFNmeV6a5d0Q==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 17 Dec 2026 11:12:36 +0100
Subject: [PATCH v2 02/12] ext4: continue EXT4_IOC_GET_ES_CACHE after a gap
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
Message-Id: <20261217-work-fiemap-kbuf-v2-2-2ee947d01c84@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2429; i=brauner@kernel.org;
 h=from:subject:message-id; bh=S+DPvfgQVTpzh3riYII23Mx4oa7mKlzKNiqLyd2ifr8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrI7WpDXcE1S/mIBChORzYPlo8mODRMvLHeQDTI
 KRZDwMWTR+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayO1qQAKCRCOsFbVPuyx
 LauDEACZQvtJzh3JWJbH58UR6RVNMZWMrvPgYbasTSb+KbBJfBwBehYY/vM7URyw9nGtWQ9KAGm
 wxTco+8uCinY0bvCc36pyHM1pv7/UDuI5l+rwm8rTt4wbw1fUDWT07SAy+bDfK8IwBO133gnFU1
 T7WTxM+7dtMdDOZcswnyDiTvkAEf5OXGpkJXGqMVrNqs9J8CHEaQPmediP+pUvBy8Z6M4pPb8u9
 x088T6DxCi8jtQKxOFh/4W2itE46emVVgGTvS3xzbJbhVARcv1vGaVbOYbUhgCWz3OURuhEq7my
 0vCqly1KWV3NLQrh8hZDV6ut+Gz7EQE2sbM0iHDuXK0c2hf3iae1U4wvO3x4i6HmXsWuJehlgQW
 qQ+PGDpFuibWgQjCf3sQLGabvx6lAD4An/kB45vZgSLE6C+uIy6MXer5o35xVJdFte5a7mHdhU9
 gvqudKMJ25WEfVUK68wkd8/kV0CHZGHGRc5gbqsgv2AyKd23SxU/hIqlA9LBEMEnLRUt2vVFAJI
 gXe4YaPcShDQcJt/PCe/8KbcG6yQuMSs+xclEUUT9/S/pHqX1WgFrWqVpfZkB7ptGGupBxRlYzo
 6Y2fvDP+ZCQVrc5WbNB8nlRFqP0Dv+nZ/zmjjM6Rh8jg95eJPuDYchWKT5E7ZhJ+ExK6MDchDk3
 OaRHXT5J9sGYRLQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

ext4_fill_es_cache_info() skips the gaps between cached extents but
reports nothing if the block it starts at isn't cached. So callers such
as filefrag -E that continue after the last extent they got never see
anything after the first gap that follows the last extent of a call.

Let ext4_es_lookup_extent() also return the start of the next cached
extent when the lookup misses and continue there. We do that under the
same lock as the lookup so the walk can't go backwards even if the
extent status tree changes concurrently.

Fixes: bb5835edcdf8 ("ext4: add new ioctl EXT4_IOC_GET_ES_CACHE")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ext4/extents.c        | 9 +++++++--
 fs/ext4/extents_status.c | 7 +++++++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b0261ee5c..5c086379c04d 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -2251,8 +2251,13 @@ static int ext4_fill_es_cache_info(struct inode *inode,
 	while (block <= end) {
 		next = 0;
 		flags = 0;
-		if (!ext4_es_lookup_extent(inode, block, &next, &es, NULL))
-			break;
+		if (!ext4_es_lookup_extent(inode, block, &next, &es, NULL)) {
+			/* Not cached so continue at the next cached extent. */
+			if (!next)
+				break;
+			block = next;
+			continue;
+		}
 		if (ext4_es_is_unwritten(&es))
 			flags |= FIEMAP_EXTENT_UNWRITTEN;
 		if (ext4_es_is_delayed(&es))
diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index b7fb8502f9d4..0a5c0a806949 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -1087,6 +1087,9 @@ void ext4_es_cache_extent(struct inode *inode, ext4_lblk_t lblk,
  *
  * ext4_es_lookup_extent is called by ext4_map_blocks/ext4_da_map_blocks.
  *
+ * If @next_lblk isn't NULL it is set to the start of the first extent that
+ * starts after @lblk or to 0 if there's none.
+ *
  * Return: 1 on found, 0 on not
  */
 int ext4_es_lookup_extent(struct inode *inode, ext4_lblk_t lblk,
@@ -1157,6 +1160,10 @@ int ext4_es_lookup_extent(struct inode *inode, ext4_lblk_t lblk,
 			*pseq = EXT4_I(inode)->i_es_seq;
 	} else {
 		percpu_counter_inc(&stats->es_stats_cache_misses);
+		if (next_lblk) {
+			es1 = __es_tree_search(&tree->root, lblk);
+			*next_lblk = es1 ? es1->es_lblk : 0;
+		}
 	}
 
 	read_unlock(&EXT4_I(inode)->i_es_lock);

-- 
2.53.0

