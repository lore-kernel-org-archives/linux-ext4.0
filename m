Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910081;
	b=qx/3dJJU4jz9KGQI5HX5nUp9gVm5wIAdr84easIjTA+cVNqI/RuHC94XtuPEfj2TVN5F
	 mVbd4Qzv678cPPjBLnQKlbuDyraI4uTUOt8UylVEwXXSUUETcmqjC1pclu28GpcLiZNd7
	 axaO2i7kXD7E12Uc71O3hcw1rMK4Fo1XPzzV/JiYmTgSJrqW8FsHO1lS9bu1adWb4aK+a
	 Ur1neL8SCI8x0XWBguv9ATrYNGpfDMo7hC3F0f+GASBCKlKb9hK/7dBspF4hIVbLxo4lz
	 froxegxmLlcK/lV1Il+t1cfYNEmFdVosaJNd67QS6ysPmC9Qw79kqEa63778AsjF+mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910081;
	h=DMARC-Filter:DKIM-Signature:Cc:From:Subject:
	 Content-Transfer-Encoding:Message-Id:Mime-Version:Content-Type:To:
	 Date:X-Original-From:X-Lms-Return-Path;
	bh=J592Vsk9fuoNOv6hk+jFzxxGSqVDZbSyUjwqo8PEbc0=;
	b=F8EH4fv34YNO26u8allIeGYj3iNto5OWmMo5RiwFG8nl42UG2KMusSJa2TBHUWG4SZ2v
	 n7nr3MvPBRRDoBLclgUY6IWXaNyaXON38TbFQ8MWb9RxbM1JLk3C5IBs85d3p64GAnHOT
	 POHvdYHj3/f8GzLPCzCWcCcRCMr5vROn/5+QGRsiFkD88aUS0pEHTa7yJK+lpT8fHK0rw
	 mRM5AjEeioGxjL9PmSSYTeK43nc/1aZvpN0H7Bji+PrnQ066DkOA/96W6qnWOkRPSRshm
	 VuRm5rDnM8wVEDhJgdLte+6tXGEImBbGg1ik+qRkvuzq+aEPE83WvznNdiGZVFTgVcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=qTazTeTH;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54736606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54736606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=qTazTeTH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797910075; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=J592Vsk9fuoNOv6hk+jFzxxGSqVDZbSyUjwqo8PEbc0=;
 b=qTazTeTHqwCFjqF5U6phJmIEoXwc2Of3FHjHHN/1aQkH77wIXor2tOzxz543IRsvwjvzXL
 CsUBGhOb94GDtUGcA2w7vHWjVey67RbeR5YHPlf8TsKUmJk5tB0LLFUWbkqJpov9M9/bZ0
 bizdfso3nEaHD0As6J9iuTwIDCEjCVRjYZzeCpvgpyxQeItnQhXOW3yueXrQgGL+ceczIg
 zRT6itzRe2IUy50XDjS8SpV8XMROMw8pVdz4qbyxqhQkfmvDQrqywxOKDlBt4QYdW4W31X
 pT0K48LiTFDgZADkbvreLIL/Fh/BY5sr42Qd2pjUYgfVQsnDjcZ5zNWa2Ulz0A==
Cc: "Jan Kara" <jack@suse.cz>, "Zhang Yi" <yi.zhang@huawei.com>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
From: "Xing Ma" <maxing.lan@bytedance.com>
Subject: [PATCH] ext4: preserve cache_es unless reclaimed during shrink
Content-Transfer-Encoding: 7bit
Message-Id: <20261222112741.1386496-1-maxing.lan@bytedance.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
To: "Theodore Ts'o" <tytso@mit.edu>
Date: Tue, 22 Dec 2026 11:27:41 +0800
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
X-Lms-Return-Path: <lba+26b29ee3a+18f061+vger.kernel.org+maxing.lan@bytedance.com>

es_reclaim_extents() unconditionally clears ei->i_es_tree.cache_es at
the end of each inode scan, even when nr_shrunk is 0 (for example, all
scanned extents were still marked REFERENCED) or when the reclaimed
extents did not include tree->cache_es.

Because ext4_es_lookup_extent() does not update tree->cache_es on an
rb-tree hit (unlike __es_insert_extent() and __es_find_extent_range()),
clearing tree->cache_es when the cached extent survives forces
subsequent ext4_es_lookup_extent() calls targeting that extent to walk
the rb-tree instead of skipping the tree search via cache_es, until a
later insert or range-find repopulates it.

Clear tree->cache_es inside es_do_reclaim_extents() right before
rb_erase() and ext4_es_free_extent(), and only when it matches the
extent being freed.  Because es_do_reclaim_extents() is the sole shrink
reclaim path under the ei->i_es_lock write lock held by __es_shrink(),
this avoids unnecessary invalidation without allowing tree->cache_es to
dangle.

Add a KUnit test verifying that cache_es is preserved when the cached
extent is scanned while REFERENCED (nr_shrunk == 0) and when an
unrelated extent is reclaimed, and is cleared when the cached extent
itself is reclaimed on wrap-around while another shrinkable extent
remains in the tree.

Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 fs/ext4/extents_status-test.c | 63 +++++++++++++++++++++++++++++++++++
 fs/ext4/extents_status.c      |  3 +-
 2 files changed, 65 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/extents_status-test.c b/fs/ext4/extents_status-test.c
index 825d12513e4a..2aea84c41712 100644
--- a/fs/ext4/extents_status-test.c
+++ b/fs/ext4/extents_status-test.c
@@ -1575,6 +1575,68 @@ test_es_shrinker_skips_precached_inode_until_last_resort(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ctx->ei->i_es_shk_nr, 0U);
 }
 
+static void test_es_shrinker_preserves_unreclaimed_cache_es(struct kunit *test)
+{
+	struct es_test_ctx *ctx = test->priv;
+	struct inode *inode = &ctx->ei->vfs_inode;
+	struct shrink_control sc;
+	struct extent_status es;
+	struct extent_status *cached;
+	unsigned long shrunk;
+	static const struct expected_es remaining[] = {
+		{ .lblk = 30, .len = 2, .pblk = 300,
+		  .type = EXTENT_STATUS_WRITTEN },
+	};
+
+	/*
+	 * Insert [20, 22), [30, 32), and [10, 12) last so cache_es points to
+	 * [10, 12).  Mark [30, 32) and [10, 12) as REFERENCED right after each
+	 * insert so both survive their first scan.
+	 */
+	es_insert_extent(inode, 20, 2, 200, EXTENT_STATUS_WRITTEN, false);
+	es_insert_extent(inode, 30, 2, 300, EXTENT_STATUS_WRITTEN, false);
+	KUNIT_ASSERT_EQ(test,
+			ext4_es_lookup_extent(inode, 30, NULL, &es, NULL), 1);
+	es_insert_extent(inode, 10, 2, 100, EXTENT_STATUS_WRITTEN, false);
+	KUNIT_ASSERT_EQ(test,
+			ext4_es_lookup_extent(inode, 10, NULL, &es, NULL), 1);
+
+	cached = ctx->ei->i_es_tree.cache_es;
+	KUNIT_ASSERT_NOT_NULL(test, cached);
+	KUNIT_ASSERT_EQ(test, cached->es_lblk, 10U);
+	KUNIT_ASSERT_TRUE(test, ext4_es_is_referenced(cached));
+
+	/*
+	 * Scan 1: visits [10, 12) (cache_es itself), clears REFERENCED without
+	 * reclaiming it (nr_shrunk == 0). cache_es must be preserved.
+	 */
+	sc = (struct shrink_control){ .nr_to_scan = 1 };
+	shrunk = es_shrinker_scan(ctx, &sc);
+	KUNIT_EXPECT_EQ(test, shrunk, 0UL);
+	KUNIT_EXPECT_PTR_EQ(test, ctx->ei->i_es_tree.cache_es, cached);
+
+	/*
+	 * Scan 2: reclaims unrelated cold [20, 22). cache_es must survive.
+	 */
+	sc = (struct shrink_control){ .nr_to_scan = 1 };
+	shrunk = es_shrinker_scan(ctx, &sc);
+	KUNIT_EXPECT_EQ(test, shrunk, 1UL);
+	KUNIT_EXPECT_EQ(test, ctx->ei->i_es_shk_nr, 2U);
+	KUNIT_EXPECT_PTR_EQ(test, ctx->ei->i_es_tree.cache_es, cached);
+
+	/*
+	 * Scan 3: ages [30, 32) and wraps around to reclaim [10, 12).
+	 * cache_es must be cleared even while shrinkable [30, 32) remains
+	 * in the tree (i_es_shk_nr == 1).
+	 */
+	sc = (struct shrink_control){ .nr_to_scan = 2 };
+	shrunk = es_shrinker_scan(ctx, &sc);
+	KUNIT_EXPECT_EQ(test, shrunk, 1UL);
+	KUNIT_EXPECT_NULL(test, ctx->ei->i_es_tree.cache_es);
+	KUNIT_EXPECT_EQ(test, ctx->ei->i_es_shk_nr, 1U);
+	assert_es_tree(test, inode, remaining, ARRAY_SIZE(remaining));
+}
+
 static void test_es_seq_shrinker_info_show_formats_stats(struct kunit *test)
 {
 	struct es_test_ctx *ctx = test->priv;
@@ -1630,6 +1692,7 @@ static struct kunit_case extents_status_test_cases[] = {
 	KUNIT_CASE(test_es_shrinker_ages_referenced_and_keeps_delayed),
 	KUNIT_CASE(test_es_shrinker_cursor_advances_and_wraps_around),
 	KUNIT_CASE(test_es_shrinker_skips_precached_inode_until_last_resort),
+	KUNIT_CASE(test_es_shrinker_preserves_unreclaimed_cache_es),
 	KUNIT_CASE(test_es_seq_shrinker_info_show_formats_stats),
 	{}
 };
diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index b7fb8502f9d4..76560fed8881 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -1954,6 +1954,8 @@ static int es_do_reclaim_extents(struct ext4_inode_info *ei, ext4_lblk_t end,
 			goto next;
 		}
 
+		if (tree->cache_es == es)
+			tree->cache_es = NULL;
 		rb_erase(&es->rb_node, &tree->root);
 		ext4_es_free_extent(inode, es);
 		(*nr_shrunk)++;
@@ -1988,7 +1990,6 @@ static int es_reclaim_extents(struct ext4_inode_info *ei, int *nr_to_scan)
 	    start != 0)
 		es_do_reclaim_extents(ei, start - 1, nr_to_scan, &nr_shrunk);
 
-	ei->i_es_tree.cache_es = NULL;
 	return nr_shrunk;
 }
 

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.39.5
