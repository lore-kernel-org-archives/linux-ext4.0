Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662566;
	b=c51IpBU4mK5sag7mCcOQ4YnOMKCeeqRNXwpvRV+KVNczvw08zB2IJ+EhuUT9rXrZrW6M
	 f7Tr1gjqFsSM7XQ5MIF+al0G54FEnpvCrzVavlmfK1kWduYMDGEnO0UTB+00y2TWO41Bl
	 IRvj8oB4yl4nPsfuuMTyMdtyxknTKayGdgvBWWwOo4Mhoaw3+zR2Qx4XVRVN364L58yZo
	 Jx9qmjt54/8hmUwem4FjHVH4D2oJ3bXDWpYdLcshnhq089I1j/WBVytkvwvvu3k9l+v7V
	 VSekvTYtCRVj6uULW4hs0Orr0c3e5xX/8LOhwY8rlM9/EKHh0YUxkN8jlo+pnrpKg/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=y+mW37av/UGuJRk3wbBuYiaL4bGO5Cron8571e9AqjI=;
	b=49UGhA7ASsQbUufaDV8BLVB8KFF6Qwl5inXrXPpDoexFy0AmpYXp0Pd77m6IVUsYeLMu
	 PXoBG3TTegSxQun/EsaBSpcNy/XtR/C9qST776t1E9xGxgTKl2QWzToyssMjTl9E5MBbS
	 9fz2uy4oIInvxk3RwEWS/EF4rbs4Wp8B4mz4Cz8iFYHvEJVm0c7IiUg1AtUVVlNH5/bLQ
	 5crtg2kg/Hbm49r+2VhvfqeWzM/To2zCg5V4QB9JpOEtZrWnozrygsZYwE3FE6NlbTxh8
	 YFsoPLJO3ZQ2LNOGl5k345TzdWMeR273zlW/Ud/7NmIsCN929B0CDu0+q2wkVWGu3Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--domhuh.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aSHGcS8V;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E83A606A683
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 20:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E83A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--domhuh.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aSHGcS8V
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-58653e4fc00so5302027b6e.3
        for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 12:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798662565; x=1799267365; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+mW37av/UGuJRk3wbBuYiaL4bGO5Cron8571e9AqjI=;
        b=aSHGcS8VEVSdFJeQ2gBk7aCLA7HdVntYrrw0mtC97JuxSQ7eNaicpYe5Jl++z4sv/C
         RvFojXAeNTvDOc6C99t6pu3ZZZ6AllzIPgfAn6d30DK+l4y0N9eASXOwTmhxFFJ8X+5q
         FcDkq40wicYnMT1RTuD3gxaOUf10I1KWieqe/cdhfgHsnC1N1urwoUG1iNS2XcGRtPIR
         NE+DdtK/K7n2lJOUGit7fioD+6/QMOpo3ZdYc/ihlVH5pLLDSC51r+yp8qA+Ju4Zcxy8
         1NeDdZy2HMHE+XVzRsZo0fRDhOIEbvB3QcJCmadFmbtTLjf4pRNpHASBcmhzeqQx/XnO
         LWDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662565; x=1799267365;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+mW37av/UGuJRk3wbBuYiaL4bGO5Cron8571e9AqjI=;
        b=PrhguH31VezTP7gxJiQ/0wQ2eGb142SmJ+xfDRqamwQuw4+o/eH3HDJ/WQfDb6bW2R
         8wG0m2JPI/GB7xQ/R0tqHtHYbmbsC09f+P3WJWO7ContCA/EFriMkPjh3+yjCDrpdMY4
         U4URWPKSI2jDRuj1S7JJdUNzxdrP7z08LhSpKclaL3TSC+sZASePh/R6PLkWoXSQR9Ku
         UwL6u00P0t+mhQaY7MeJocGOtjq3gBJRUPb7+Xa5u51VZZr1Z1roFXcnlAzy4k15uZLz
         J6nOwm7sQkjjCyRs6JZOjRF9XetE1tsAFNkQG0ONWABpbobubPbs0w7Sh2ENR3h6Xe+/
         oxTA==
X-Forwarded-Encrypted: i=1; AL+hErGw+Zy1H/8mgCbnShNSIq54hAU9KCMrgkfKmZrP7AjmEpta6AVV93xaszVXhBj6RWAtNv3hAqjLpX+o@vger.kernel.org
X-Gm-Message-State: AB4q+uEiIZ0xXphmhd4Y20TefLuEATiirO4dWZu0ViIWOPOl6leXnf/r
	LVJqe5zgIWw5IgocMButNd7i2Fbtm2PkCzHk4QPaxuvTJk+vBvg8PAuq6GAAEoEDtUHYJJz9OM7
	+0PkJNQ==
X-Received: from oiwv16.prod.google.com ([2002:a05:6808:e550:b0:56d:679a:b8])
 (user=domhuh job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:178f:b0:580:36ec:ef68
 with SMTP id 5614622812f47-5899d9c154emr22196415b6e.24.1798662564761; Wed, 30
 Dec 2026 12:29:24 -0800 (PST)
Date: Wed, 30 Dec 2026 20:29:06 +0000
In-Reply-To: <20261230202907.2066132-1-domhuh@google.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230202907.2066132-1-domhuh@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230202907.2066132-3-domhuh@google.com>
Subject: [PATCH 2/2] ext4: synchronize extent migration with writepages via
 per-inode atomic
From: Dom Huh <domhuh@google.com>
To: "Theodore Ts'o" <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	Ritesh Harjani <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, 
	Eric Biggers <ebiggers@google.com>, linux-ext4@vger.kernel.org, 
	Dom Huh <domhuh@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit cb85f4d23f79 ("ext4: fix race between writepages and enabling
EXT4_EXTENTS_FL") reused the filesystem-wide percpu_rw_semaphore
s_writepages_rwsem in ext4_ext_migrate() and ext4_ind_migrate() to
prevent concurrent ext4_writepages() from seeing EXT4_INODE_EXTENTS
change mid-call on the same inode.

Because toggling FS_EXTENT_FL requires only file ownership
(inode_owner_or_capable()), unprivileged tasks on a shared ext4
filesystem can repeatedly acquire s_writepages_rwsem for write. When
other readers hold the lock across blocking writeback
(jbd2_log_wait_commit() or wbt_wait()), each writer stalls waiting for
active readers to drain, and the sync() flusher re-queues behind waiting
writers on every inode in b_io. Foreground callers such as
fallocate(FALLOC_FL_INSERT_RANGE) calling filemap_write_and_wait_range()
can also block on s_writepages_rwsem while holding inode->i_rwsem,
stalling sibling writers. This can stall sync() or fallocate() for
minutes and trigger a hung-task panic when kernel.hung_task_panic=1.

Replace the filesystem-wide s_writepages_rwsem write lock in
ext4_ext_migrate() and ext4_ind_migrate() with a per-inode 4-byte
atomic_t i_writepages_cnt paired with wait_var_event() / wake_up_var():

- On 64-bit kernels, i_writepages_cnt fills the existing 4-byte padding
  hole between i_last_alloc_group (offset 896) and i_pending_tree
  (offset 904), adding 0 bytes to struct ext4_inode_info (verified with
  pahole: 1024 bytes, 16 cachelines on x86_64 defconfig + EXT4_FS +
  FS_DAX) and 0 bytes to struct ext4_sb_info, while avoiding the
  cross-inode hash collisions of a hashed lock table.
- Readers in ext4_writepages() and ext4_dax_writepages() acquire via
  atomic_try_cmpxchg_acquire() while EXT4_WP_MIGRATING (BIT(30)) is clear
  and sleep on wait_var_event() otherwise (non-exclusive, so
  wake_up_var() wakes all waiting readers).
- ext4_iomap_writepages() does not need the per-inode lock: inodes using
  buffered iomap always have EXT4_INODE_EXTENTS set (so they cannot enter
  ext4_ext_migrate()), and ext4_ind_migrate() rejects them with
  -EOPNOTSUPP.
- Writers are already serialized per inode by inode->i_rwsem across all
  callers (vfs_fileattr_set() and EXT4_IOC_MIGRATE), enforced with
  lockdep_assert_held_write(). They set EXT4_WP_MIGRATING via
  atomic_add_return(), wait for active readers to drain, and hold
  memalloc_nofs_save() across the critical section.
- Both unlock paths use full-barrier atomics (atomic_dec_return() and
  atomic_sub_return()) before wake_up_var() to order the state update
  before waitqueue_active() and avoid lost wakeups on weakly ordered
  architectures.

Update the ext4 migrate KUnit tests to initialize i_writepages_cnt and
hold inode->i_rwsem around ext4_ext_migrate() / ext4_ind_migrate() calls
so they match real callers and satisfy lockdep_assert_held_write().

s_writepages_rwsem remains for privileged EXT4_INODE_JOURNAL_DATA and
remount (DELALLOC / DIOREAD_NOLOCK) changes.

Fixes: cb85f4d23f79 ("ext4: fix race between writepages and enabling EXT4_EXTENTS_FL")
Cc: stable@vger.kernel.org
Signed-off-by: Dom Huh <domhuh@google.com>
---
 fs/ext4/ext4.h         | 60 +++++++++++++++++++++++++++++++++++++++-
 fs/ext4/inode.c        |  4 +++
 fs/ext4/migrate-test.c | 63 ++++++++++++++++++++++++++++--------------
 fs/ext4/migrate.c      |  8 +++---
 fs/ext4/super.c        |  1 +
 5 files changed, 110 insertions(+), 26 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a1..d8341669f5c8 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -29,6 +29,7 @@
 #include <linux/seqlock.h>
 #include <linux/mutex.h>
 #include <linux/timer.h>
+#include <linux/wait_bit.h>
 #include <linux/sched/signal.h>
 #include <linux/blockgroup_lock.h>
 #include <linux/percpu_counter.h>
@@ -1200,6 +1201,12 @@ struct ext4_inode_info {
 
 	/* ialloc */
 	ext4_group_t	i_last_alloc_group;
+	/*
+	 * Active ext4_writepages() count for this inode; EXT4_WP_MIGRATING
+	 * is set while ext4_ext_migrate() / ext4_ind_migrate() runs.
+	 * Fills the 4-byte hole before i_pending_tree on 64-bit kernels.
+	 */
+	atomic_t	i_writepages_cnt;
 
 	/* pending cluster reservations for bigalloc file systems */
 	struct ext4_pending_tree i_pending_tree;
@@ -1817,7 +1824,7 @@ struct ext4_sb_info {
 
 	/*
 	 * Barrier between writepages ops and changing any inode's JOURNAL_DATA
-	 * or EXTENTS flag or between writepages ops and changing DELALLOC or
+	 * flag or between writepages ops and changing DELALLOC or
 	 * DIOREAD_NOLOCK mount options on remount.
 	 */
 	struct percpu_rw_semaphore s_writepages_rwsem;
@@ -1925,6 +1932,57 @@ static inline void ext4_writepages_up_write(struct super_block *sb, int ctx)
 	percpu_up_write(&EXT4_SB(sb)->s_writepages_rwsem);
 }
 
+#define EXT4_WP_MIGRATING	BIT(30)
+
+static inline bool __ext4_inode_wp_trylock_read(atomic_t *cnt)
+{
+	int v = atomic_read(cnt);
+
+	do {
+		if (unlikely(v & EXT4_WP_MIGRATING))
+			return false;
+	} while (!atomic_try_cmpxchg_acquire(cnt, &v, v + 1));
+	return true;
+}
+
+static inline void ext4_inode_writepages_down_read(struct inode *inode)
+{
+	atomic_t *cnt = &EXT4_I(inode)->i_writepages_cnt;
+
+	if (unlikely(!__ext4_inode_wp_trylock_read(cnt)))
+		wait_var_event(cnt, __ext4_inode_wp_trylock_read(cnt));
+}
+
+static inline void ext4_inode_writepages_up_read(struct inode *inode)
+{
+	atomic_t *cnt = &EXT4_I(inode)->i_writepages_cnt;
+
+	/* Full barrier orders decrement before waitqueue_active(). */
+	if (unlikely(atomic_dec_return(cnt) == EXT4_WP_MIGRATING))
+		wake_up_var(cnt);
+}
+
+static inline int ext4_inode_writepages_down_write(struct inode *inode)
+{
+	atomic_t *cnt = &EXT4_I(inode)->i_writepages_cnt;
+
+	/* Serialized against other writers by inode->i_rwsem. */
+	lockdep_assert_held_write(&inode->i_rwsem);
+	if (atomic_add_return(EXT4_WP_MIGRATING, cnt) != EXT4_WP_MIGRATING)
+		wait_var_event(cnt, atomic_read_acquire(cnt) == EXT4_WP_MIGRATING);
+	return memalloc_nofs_save();
+}
+
+static inline void ext4_inode_writepages_up_write(struct inode *inode, int ctx)
+{
+	atomic_t *cnt = &EXT4_I(inode)->i_writepages_cnt;
+
+	memalloc_nofs_restore(ctx);
+	/* Full barrier orders flag clear before waitqueue_active(). */
+	WARN_ON_ONCE(atomic_sub_return(EXT4_WP_MIGRATING, cnt) != 0);
+	wake_up_var(cnt);
+}
+
 static inline int ext4_fc_lock(struct super_block *sb)
 {
 	mutex_lock(&EXT4_SB(sb)->s_fc_lock);
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 80f30f24811a..c48f9566dde7 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -3247,6 +3247,7 @@ static int ext4_writepages(struct address_space *mapping,
 		return 0;
 
 	alloc_ctx = ext4_writepages_down_read(sb);
+	ext4_inode_writepages_down_read(mapping->host);
 	ret = ext4_do_writepages(&mpd);
 	/*
 	 * For data=journal writeback we could have come across pages marked
@@ -3255,6 +3256,7 @@ static int ext4_writepages(struct address_space *mapping,
 	 */
 	if (!ret && mpd.journalled_more_data)
 		ret = ext4_do_writepages(&mpd);
+	ext4_inode_writepages_up_read(mapping->host);
 	ext4_writepages_up_read(sb, alloc_ctx);
 
 	return ret;
@@ -3295,12 +3297,14 @@ static int ext4_dax_writepages(struct address_space *mapping,
 		return ret;
 
 	alloc_ctx = ext4_writepages_down_read(inode->i_sb);
+	ext4_inode_writepages_down_read(inode);
 	trace_ext4_writepages(inode, wbc);
 
 	ret = dax_writeback_mapping_range(mapping,
 					  EXT4_SB(inode->i_sb)->s_daxdev, wbc);
 	trace_ext4_writepages_result(inode, wbc, ret,
 				     nr_to_write - wbc->nr_to_write);
+	ext4_inode_writepages_up_read(inode);
 	ext4_writepages_up_read(inode->i_sb, alloc_ctx);
 	return ret;
 }
diff --git a/fs/ext4/migrate-test.c b/fs/ext4/migrate-test.c
index 5a616827e78c..0efd8b1da5bc 100644
--- a/fs/ext4/migrate-test.c
+++ b/fs/ext4/migrate-test.c
@@ -98,6 +98,7 @@ static struct inode *migrate_test_alloc_inode(struct super_block *sb)
 	inode_init_once(&ei->vfs_inode);
 	inode_set_iversion(&ei->vfs_inode, 1);
 	ei->i_prealloc_node = RB_ROOT;
+	atomic_set(&ei->i_writepages_cnt, 0);
 	rwlock_init(&ei->i_prealloc_lock);
 	ext4_es_init_tree(&ei->i_es_tree);
 	rwlock_init(&ei->i_es_lock);
@@ -707,6 +708,26 @@ static int migrate_test_init(struct kunit *test)
 	return 0;
 }
 
+static int call_ext_migrate(struct inode *inode)
+{
+	int ret;
+
+	inode_lock(inode);
+	ret = ext4_ext_migrate(inode);
+	inode_unlock(inode);
+	return ret;
+}
+
+static int call_ind_migrate(struct inode *inode)
+{
+	int ret;
+
+	inode_lock(inode);
+	ret = ext4_ind_migrate(inode);
+	inode_unlock(inode);
+	return ret;
+}
+
 /*
  * Test 1: ext4_ext_migrate() precondition guards, fast symlink no-op, and
  * temporary inode allocation failure handling.
@@ -721,18 +742,18 @@ static void test_ext_migrate_precondition_checks_and_fast_symlink(struct kunit *
 
 	/* 1. Filesystem lacks extents feature -> -EINVAL */
 	ext4_clear_feature_extents(sb);
-	KUNIT_EXPECT_EQ(test, ext4_ext_migrate(inode), -EINVAL);
+	KUNIT_EXPECT_EQ(test, call_ext_migrate(inode), -EINVAL);
 	ext4_set_feature_extents(sb);
 
 	/* 2. Inode already uses extents -> -EINVAL */
 	ext4_set_inode_flag(inode, EXT4_INODE_EXTENTS);
-	KUNIT_EXPECT_EQ(test, ext4_ext_migrate(inode), -EINVAL);
+	KUNIT_EXPECT_EQ(test, call_ext_migrate(inode), -EINVAL);
 	ext4_clear_inode_flag(inode, EXT4_INODE_EXTENTS);
 
 	/* 3. Inline-data inode -> -EINVAL */
 	ext4_set_inode_flag(inode, EXT4_INODE_INLINE_DATA);
 	EXT4_I(inode)->i_inline_off = 164;
-	KUNIT_EXPECT_EQ(test, ext4_ext_migrate(inode), -EINVAL);
+	KUNIT_EXPECT_EQ(test, call_ext_migrate(inode), -EINVAL);
 	ext4_clear_inode_flag(inode, EXT4_INODE_INLINE_DATA);
 	EXT4_I(inode)->i_inline_off = 0;
 
@@ -740,14 +761,14 @@ static void test_ext_migrate_precondition_checks_and_fast_symlink(struct kunit *
 	symlink = migrate_make_test_inode(test, 13, S_IFLNK | 0777);
 	symlink->i_blocks = 0;
 	memcpy(EXT4_I(symlink)->i_data, "target/path", 11);
-	KUNIT_EXPECT_EQ(test, ext4_ext_migrate(symlink), 0);
+	KUNIT_EXPECT_EQ(test, call_ext_migrate(symlink), 0);
 	KUNIT_EXPECT_FALSE(test,
 			   ext4_test_inode_flag(symlink, EXT4_INODE_EXTENTS));
 	KUNIT_EXPECT_MEMEQ(test, EXT4_I(symlink)->i_data, "target/path", 11);
 
 	/* 5. Temporary inode allocation failure (-ENOSPC) propagates */
 	ctx->new_inode_err = -ENOSPC;
-	KUNIT_EXPECT_EQ(test, ext4_ext_migrate(inode), -ENOSPC);
+	KUNIT_EXPECT_EQ(test, call_ext_migrate(inode), -ENOSPC);
 	KUNIT_EXPECT_FALSE(test,
 			   ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
 	ctx->new_inode_err = 0;
@@ -787,7 +808,7 @@ static void test_ext_migrate_direct_and_ind_coalescing_and_holes(struct kunit *t
 	ind_data[10] = cpu_to_le32(350);
 	brelse(ind_bh);
 
-	KUNIT_EXPECT_EQ(test, ext4_ext_migrate(inode), 0);
+	KUNIT_EXPECT_EQ(test, call_ext_migrate(inode), 0);
 	KUNIT_EXPECT_TRUE(test,
 			  ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
 
@@ -892,7 +913,7 @@ static void test_ext_migrate_dind_tind_and_multilevel_tree(struct kunit *test)
 	((__le32 *)bh->b_data)[5] = cpu_to_le32(150);
 	brelse(bh);
 
-	KUNIT_EXPECT_EQ(test, ext4_ext_migrate(inode), 0);
+	KUNIT_EXPECT_EQ(test, call_ext_migrate(inode), 0);
 	KUNIT_EXPECT_TRUE(test,
 			  ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
 	KUNIT_EXPECT_EQ(test, le16_to_cpu(ext_inode_hdr(inode)->eh_depth), 1U);
@@ -957,7 +978,7 @@ static void test_ext_migrate_error_rollback_frees_tmp_extent_blocks(struct kunit
 		cpu_to_le32(MIGRATE_TEST_TOTAL_BLKS + 50);
 
 	/* The read error is reported to the caller, not swallowed */
-	KUNIT_EXPECT_EQ(test, ext4_ext_migrate(inode), -EIO);
+	KUNIT_EXPECT_EQ(test, call_ext_migrate(inode), -EIO);
 
 	/* Temporary extent leaf block allocated during build must be freed */
 	KUNIT_EXPECT_TRUE(test, migrate_was_freed(ctx, expected_leaf_blk));
@@ -1023,7 +1044,7 @@ static void test_ind_migrate_empty_and_single_direct_extent(struct kunit *test)
 	ext4_ext_tree_init(handle, inode);
 	ext4_journal_stop(handle);
 
-	KUNIT_EXPECT_EQ(test, ext4_ind_migrate(inode), 0);
+	KUNIT_EXPECT_EQ(test, call_ind_migrate(inode), 0);
 	KUNIT_EXPECT_FALSE(test,
 			   ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
 	for (i = 0; i < EXT4_N_BLOCKS; i++)
@@ -1044,7 +1065,7 @@ static void test_ind_migrate_empty_and_single_direct_extent(struct kunit *test)
 	ex->ee_len = cpu_to_le16(5);
 	ext4_ext_store_pblock(ex, 200);
 
-	KUNIT_EXPECT_EQ(test, ext4_ind_migrate(inode), 0);
+	KUNIT_EXPECT_EQ(test, call_ind_migrate(inode), 0);
 	KUNIT_EXPECT_FALSE(test,
 			   ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
 	for (i = 0; i < 3; i++)
@@ -1072,7 +1093,7 @@ static void test_ind_migrate_rejections(struct kunit *test)
 	inode = migrate_make_test_inode(test, 21, S_IFREG | 0644);
 
 	/* 1. Inode without EXT4_INODE_EXTENTS -> -EINVAL */
-	KUNIT_EXPECT_EQ(test, ext4_ind_migrate(inode), -EINVAL);
+	KUNIT_EXPECT_EQ(test, call_ind_migrate(inode), -EINVAL);
 
 	ext4_set_inode_flag(inode, EXT4_INODE_EXTENTS);
 	handle = ext4_journal_start(inode, EXT4_HT_MIGRATE, 1);
@@ -1082,12 +1103,12 @@ static void test_ind_migrate_rejections(struct kunit *test)
 
 	/* 2. Filesystem without extents feature -> -EINVAL */
 	ext4_clear_feature_extents(sb);
-	KUNIT_EXPECT_EQ(test, ext4_ind_migrate(inode), -EINVAL);
+	KUNIT_EXPECT_EQ(test, call_ind_migrate(inode), -EINVAL);
 	ext4_set_feature_extents(sb);
 
 	/* 3. bigalloc enabled -> -EOPNOTSUPP */
 	ext4_set_feature_bigalloc(sb);
-	KUNIT_EXPECT_EQ(test, ext4_ind_migrate(inode), -EOPNOTSUPP);
+	KUNIT_EXPECT_EQ(test, call_ind_migrate(inode), -EOPNOTSUPP);
 	ext4_clear_feature_bigalloc(sb);
 
 	/* 4. Extent reaching EXT4_NDIR_BLOCKS (end = 10 + 3 - 1 = 12) */
@@ -1097,7 +1118,7 @@ static void test_ind_migrate_rejections(struct kunit *test)
 	ex[0].ee_block = cpu_to_le32(10);
 	ex[0].ee_len = cpu_to_le16(3);
 	ext4_ext_store_pblock(&ex[0], 200);
-	KUNIT_EXPECT_EQ(test, ext4_ind_migrate(inode), -EOPNOTSUPP);
+	KUNIT_EXPECT_EQ(test, call_ind_migrate(inode), -EOPNOTSUPP);
 	KUNIT_EXPECT_TRUE(test,
 			  ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
 
@@ -1109,13 +1130,13 @@ static void test_ind_migrate_rejections(struct kunit *test)
 	ex[1].ee_len = cpu_to_le16(2);
 	ext4_ext_store_pblock(&ex[1], 210);
 	eh->eh_entries = cpu_to_le16(2);
-	KUNIT_EXPECT_EQ(test, ext4_ind_migrate(inode), -EOPNOTSUPP);
+	KUNIT_EXPECT_EQ(test, call_ind_migrate(inode), -EOPNOTSUPP);
 
 	/* 6. Filesystem > EXT4_MAX_BLOCK_FILE_PHYS -> -EOPNOTSUPP */
 	eh->eh_entries = cpu_to_le16(1);
 	ext4_blocks_count_set(ctx->es, (ext4_fsblk_t)EXT4_MAX_BLOCK_FILE_PHYS +
 				       100ULL);
-	KUNIT_EXPECT_EQ(test, ext4_ind_migrate(inode), -EOPNOTSUPP);
+	KUNIT_EXPECT_EQ(test, call_ind_migrate(inode), -EOPNOTSUPP);
 	ext4_blocks_count_set(ctx->es, MIGRATE_TEST_TOTAL_BLKS);
 }
 
@@ -1175,7 +1196,7 @@ static void test_ext_migrate_caps_long_run_at_init_max_len(struct kunit *test)
 	inode->i_blocks = (blkcnt_t)(len + 2 + nr_ind) *
 			  (MIGRATE_TEST_BLK_SIZE >> 9);
 
-	KUNIT_EXPECT_EQ(test, ext4_ext_migrate(inode), 0);
+	KUNIT_EXPECT_EQ(test, call_ext_migrate(inode), 0);
 	KUNIT_EXPECT_TRUE(test,
 			  ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
 	eh = ext_inode_hdr(inode);
@@ -1232,7 +1253,7 @@ static void test_ext_migrate_survives_handle_restart(struct kunit *test)
 	EXT4_I(inode)->i_data[4] = cpu_to_le32(200);
 	EXT4_I(inode)->i_data[8] = cpu_to_le32(300);
 
-	KUNIT_EXPECT_EQ(test, ext4_ext_migrate(inode), 0);
+	KUNIT_EXPECT_EQ(test, call_ext_migrate(inode), 0);
 	KUNIT_EXPECT_EQ(test, ctx->datasem_restarts, 3U);
 	KUNIT_EXPECT_TRUE(test,
 			  ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
@@ -1273,7 +1294,7 @@ static void test_ext_migrate_reports_concurrent_allocation(struct kunit *test)
 	EXT4_I(inode)->i_data[3] = cpu_to_le32(200);
 	ctx->race_inode = inode;
 
-	KUNIT_EXPECT_EQ(test, ext4_ext_migrate(inode), -EAGAIN);
+	KUNIT_EXPECT_EQ(test, call_ext_migrate(inode), -EAGAIN);
 	KUNIT_EXPECT_FALSE(test,
 			   ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
 	KUNIT_EXPECT_EQ(test, le32_to_cpu(EXT4_I(inode)->i_data[0]), 100U);
@@ -1314,7 +1335,7 @@ static void test_ext_migrate_credit_or_dirty_failure_keeps_live_blocks(
 	ctx->evict_tmp_seen = false;
 	ctx->ensure_credits_after_swap_inode = inode;
 	ctx->ensure_credits_err = -EROFS;
-	KUNIT_EXPECT_EQ(test, ext4_ext_migrate(inode), -EROFS);
+	KUNIT_EXPECT_EQ(test, call_ext_migrate(inode), -EROFS);
 	ctx->ensure_credits_err = 0;
 	ctx->ensure_credits_after_swap_inode = NULL;
 
@@ -1344,7 +1365,7 @@ static void test_ext_migrate_credit_or_dirty_failure_keeps_live_blocks(
 	ctx->evict_tmp_seen = false;
 	ctx->mark_dirty_err = -EIO;
 	ctx->mark_dirty_err_inode = inode;
-	KUNIT_EXPECT_EQ(test, ext4_ext_migrate(inode), -EIO);
+	KUNIT_EXPECT_EQ(test, call_ext_migrate(inode), -EIO);
 	ctx->mark_dirty_err = 0;
 	ctx->mark_dirty_err_inode = NULL;
 
diff --git a/fs/ext4/migrate.c b/fs/ext4/migrate.c
index 807bd30341e6..6ca59d217dae 100644
--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -448,7 +448,7 @@ int ext4_ext_migrate(struct inode *inode)
 		 */
 		return retval;
 
-	alloc_ctx = ext4_writepages_down_write(inode->i_sb);
+	alloc_ctx = ext4_inode_writepages_down_write(inode);
 
 	/*
 	 * Worst case we can touch the allocation bitmaps and a block
@@ -611,7 +611,7 @@ int ext4_ext_migrate(struct inode *inode)
 out_tmp_inode:
 	unlock_new_inode(tmp_inode);
 out_unlock:
-	ext4_writepages_up_write(inode->i_sb, alloc_ctx);
+	ext4_inode_writepages_up_write(inode, alloc_ctx);
 	iput(tmp_inode);
 	return retval;
 }
@@ -651,7 +651,7 @@ int ext4_ind_migrate(struct inode *inode)
 	if (test_opt(inode->i_sb, DELALLOC))
 		ext4_alloc_da_blocks(inode);
 
-	alloc_ctx = ext4_writepages_down_write(inode->i_sb);
+	alloc_ctx = ext4_inode_writepages_down_write(inode);
 
 	handle = ext4_journal_start(inode, EXT4_HT_MIGRATE, 1);
 	if (IS_ERR(handle)) {
@@ -701,7 +701,7 @@ int ext4_ind_migrate(struct inode *inode)
 	up_write(&EXT4_I(inode)->i_data_sem);
 	ext4_journal_stop(handle);
 out_unlock:
-	ext4_writepages_up_write(inode->i_sb, alloc_ctx);
+	ext4_inode_writepages_up_write(inode, alloc_ctx);
 	return ret;
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_ind_migrate);
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04..93094e73cdc6 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -1471,6 +1471,7 @@ static struct inode *ext4_alloc_inode(struct super_block *sb)
 	spin_lock_init(&ei->i_raw_lock);
 	ei->i_prealloc_node = RB_ROOT;
 	atomic_set(&ei->i_prealloc_active, 0);
+	atomic_set(&ei->i_writepages_cnt, 0);
 	rwlock_init(&ei->i_prealloc_lock);
 	ext4_es_init_tree(&ei->i_es_tree);
 	rwlock_init(&ei->i_es_lock);
-- 
2.98.0.rc2.307.g244b56dba8-goog

