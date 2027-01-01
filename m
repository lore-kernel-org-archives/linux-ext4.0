Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829014;
	b=yUGeE+g5NoL6B8BFnS3HrRQ2kUPi4S+I0VBiZ5FfTXFGfgXhAL+DCYjT/gB1WROmu6cm
	 aGfte43bjYdRTpD69PPl2ZdW/0yw+dGh3Vp37ajZTeMa75D1CftCiS3KyrZmIjfElKn0A
	 hFldOlCikhoaK/UBsCGX6CSuPj9/mcJ+YvEICjJjcYLy1BfrDxJ8xR1cCpLL780eXCzpX
	 jDCGMoyUx/Iw+35YULZ6OfkAeUl0840pHCVz09vEEVQ4oWEr4VtdqFxpHIgk7KiyfBPFP
	 zNEjcjSbUCzl+XBofLdmu9T2L/xWGlvhZxcxgyRU6sfICGpNx6XhipBQRex4L52IpHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829014;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Q/vST3szKbKyCfbgmkAUH0Guw6vjPNCQc0Wcx49dYcg=;
	b=A+HeUr2NbW/hHgtdOiaa45Q0eil6CQwuCUw2zt83+e1Xq4aPHMnZZI2/wY7M1h1dW9P6
	 MkfvY/sBZXf/3L98lqZmyIIA0BIsauSoALIid8DY+34URae73Bwj9M1XDxOfY/YRcFA0E
	 haxIEXhkaBPHnSZfm+bbN5gT5OFd3HIjqEJvZbOYOdTBOcROj1U4OO67ByzVGUZPpVI6a
	 IpYX3czvIfxbbVitGilRGk2oPnB2gK4t2m2XqMmUoLHmdLrBcUKXFbPX7N6sOHFQJt//l
	 ZjU8VS5h9eQoKeHub6PW2lxtdlGvyESxDPIJyDhb8wexDicRBpjFExvf6eWJRgsrlkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q8f2acsP;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6912C606A31F;
	Fri,  1 Jan 2027 18:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6912C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q8f2acsP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Q/
	vST3szKbKyCfbgmkAUH0Guw6vjPNCQc0Wcx49dYcg=; b=Q8f2acsPLrHZb0o9PG
	b4GXfzuRjTyuB4PvIK2A8X3Z2DeJ10GXRk8kCKsX7DF89ET2I9pyFKeDYh1ZvC8h
	VWAG+6zmDHIshXFzyE8jDCj1AhOgE9FKsHk78cdJcnJriO3vfJc1HQ2IrJyjrBMQ
	S+gMfdwaxfdnkoIYDqk7zWLr8=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wBnVzmr8zdrbl+ZTA--.65274S2;
	Sat, 02 Jan 2027 02:42:52 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Forest Huang <foresthhys@163.com>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Oleg Kiselev <okiselev@amazon.com>,
	linux-ext4@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ext4: complete partial clusters when resizing bigalloc filesystems
Date: Sat,  2 Jan 2027 02:42:50 +0800
Message-ID: <20270101184250.2383959-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261229120948.3499384-1-foresthhys@163.com>
References: <20261229120948.3499384-1-foresthhys@163.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBnVzmr8zdrbl+ZTA--.65274S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3WrW8AF17tF48tw4fXr4DCFg_yoWxXFyrp3
	9rAr15Wr95Wr1kua1xJw17XFyxuw10yF15Wry7Gr1UAF9xJF1fA3ZrtF1rtF1UKFs3ArnF
	q3Z8W34kuF4DWa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UKJPiUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8g3Q12s3862UCAAA3m

ext4_resize_fs() rounds the requested filesystem size down to a
cluster boundary when bigalloc is enabled, but an existing filesystem
may end partway through its last cluster.  Growing such a filesystem
past its current group can make the group-add path treat that partial
cluster as newly added space, freeing a cluster that already contains
live filesystem blocks.  The subsequent flex-group setup can also hit
BUG_ON(last) because it assumes an aligned starting offset.

Reuse the existing group-extension path to complete a partial last
cluster.  Distinguish the new logical filesystem boundary from the
blocks that become newly allocatable: advance the filesystem boundary
over the partial cluster without adding that cluster to the block
allocator, then release only complete clusters after the aligned
boundary.  Filesystems whose size is already aligned are unaffected.

Fixes: d77147ff443b ("ext4: add support for online resizing with bigalloc")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

Changes in v2:
- Complete a partial last cluster and continue resizing instead of
  rejecting the resize.
- Reuse the existing group-extension transaction while keeping the
  partial cluster's allocation state unchanged.
- Validate the target geometry before committing any resize metadata.
- Update both callers for the new group-extension boundary argument.

Testing:
- scripts/checkpatch.pl --no-tree --strict: passed with no errors,
  warnings, or checks.
- git apply --check: passed against the v2 base revision.
- fs/ext4/resize.o: compiled successfully with the existing x86-64
  kernel build configuration and GCC 14.2.0.

Original reproducer and logs:
https://gist.github.com/ForestHYS/96ef630df598499896113e09a84ad12c

diff --git a/fs/ext4/resize.c b/fs/ext4/resize.c
index 8bc79819ef16..d72df9639e4d 100644
--- a/fs/ext4/resize.c
+++ b/fs/ext4/resize.c
@@ -1767,15 +1767,27 @@
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_group_add);
 
 /*
- * extend a group without checking assuming that checking has been done.
+ * Extend a group without checking, assuming that checking has been done.
+ *
+ * @n_blocks_count is the new logical filesystem boundary.  For bigalloc, an
+ * existing partial cluster at the old boundary is completed without becoming
+ * allocatable.  Only complete clusters after that boundary are added to the
+ * block allocator.
  */
 static int ext4_group_extend_no_check(struct super_block *sb,
-				      ext4_fsblk_t o_blocks_count, ext4_grpblk_t add)
+				      ext4_fsblk_t o_blocks_count,
+				      ext4_fsblk_t n_blocks_count)
 {
 	struct ext4_super_block *es = EXT4_SB(sb)->s_es;
+	ext4_fsblk_t first_cluster_block;
+	ext4_fsblk_t free_blocks;
 	handle_t *handle;
 	int err = 0, err2;
 
+	first_cluster_block = EXT4_C2B(EXT4_SB(sb),
+				       EXT4_NUM_B2C(EXT4_SB(sb), o_blocks_count));
+	free_blocks = n_blocks_count - first_cluster_block;
+
 	/* We will update the superblock, one block bitmap, and
 	 * one group descriptor via ext4_group_add_blocks().
 	 */
@@ -1795,19 +1807,27 @@
 	}
 
 	lock_buffer(EXT4_SB(sb)->s_sbh);
-	ext4_blocks_count_set(es, o_blocks_count + add);
-	ext4_free_blocks_count_set(es, ext4_free_blocks_count(es) + add);
+	ext4_blocks_count_set(es, n_blocks_count);
+	ext4_free_blocks_count_set(es,
+				   ext4_free_blocks_count(es) + free_blocks);
 	ext4_superblock_csum_set(sb);
 	unlock_buffer(EXT4_SB(sb)->s_sbh);
-	ext4_debug("freeing blocks %llu through %llu\n", o_blocks_count,
-		   o_blocks_count + add);
-	/* We add the blocks to the bitmap and set the group need init bit */
-	err = ext4_group_add_blocks(handle, sb, o_blocks_count, add);
-	if (err)
-		goto errout;
+
+	if (free_blocks) {
+		ext4_debug("freeing blocks %llu through %llu\n",
+			   first_cluster_block,
+			   first_cluster_block + free_blocks - 1);
+		/* We add the blocks to the bitmap and set the group need init bit */
+		err = ext4_group_add_blocks(handle, sb, first_cluster_block,
+					    free_blocks);
+		if (err)
+			goto errout;
+	}
 	ext4_handle_dirty_metadata(handle, NULL, EXT4_SB(sb)->s_sbh);
-	ext4_debug("freed blocks %llu through %llu\n", o_blocks_count,
-		   o_blocks_count + add);
+	if (free_blocks)
+		ext4_debug("freed blocks %llu through %llu\n",
+			   first_cluster_block,
+			   first_cluster_block + free_blocks - 1);
 errout:
 	err2 = ext4_journal_stop(handle);
 	if (err2 && !err)
@@ -1894,7 +1914,8 @@
 	}
 	brelse(bh);
 
-	return ext4_group_extend_no_check(sb, o_blocks_count, add);
+	return ext4_group_extend_no_check(sb, o_blocks_count,
+					  o_blocks_count + add);
 } /* ext4_group_extend */
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_group_extend);
 
@@ -2009,6 +2030,7 @@
 	ext4_group_t o_group;
 	ext4_group_t n_group;
 	ext4_fsblk_t o_blocks_count;
+	ext4_fsblk_t resize_blocks_count;
 	ext4_fsblk_t n_blocks_count_retry = 0;
 	unsigned long last_update_time = 0;
 	int err = 0;
@@ -2054,7 +2076,22 @@
 		ext4_warning(sb, "resize would cause inodes_count overflow");
 		return -EINVAL;
 	}
-	ext4_get_group_no_and_offset(sb, o_blocks_count - 1, &o_group, &offset);
+
+	/*
+	 * The requested size is already cluster-aligned.  Since it is larger
+	 * than o_blocks_count, it necessarily reaches the end of a partial
+	 * last cluster.  Use that boundary for old filesystem geometry, but
+	 * do not commit it until the request passes the checks above.
+	 */
+	resize_blocks_count = o_blocks_count;
+	if (ext4_has_feature_bigalloc(sb) &&
+	    (o_blocks_count & (sbi->s_cluster_ratio - 1)))
+		resize_blocks_count = EXT4_C2B(sbi,
+					       EXT4_NUM_B2C(sbi,
+							    o_blocks_count));
+
+	ext4_get_group_no_and_offset(sb, resize_blocks_count - 1,
+				     &o_group, &offset);
 
 	n_desc_blocks = num_desc_blocks(sb, n_group + 1);
 	o_desc_blocks = num_desc_blocks(sb, sbi->s_groups_count);
@@ -2125,11 +2162,12 @@
 
 	/* extend the last group */
 	if (n_group == o_group)
-		add = n_blocks_count - o_blocks_count;
+		add = n_blocks_count - resize_blocks_count;
 	else
 		add = EXT4_C2B(sbi, EXT4_CLUSTERS_PER_GROUP(sb) - (offset + 1));
-	if (add > 0) {
-		err = ext4_group_extend_no_check(sb, o_blocks_count, add);
+	if (add > 0 || o_blocks_count != resize_blocks_count) {
+		err = ext4_group_extend_no_check(sb, o_blocks_count,
+						 resize_blocks_count + add);
 		if (err)
 			goto out;
 	}
-- 
2.47.1

