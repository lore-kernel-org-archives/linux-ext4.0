Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796012687;
	b=ExYL72qi94X/5wBtvD0OfAnWzMa9Gm3lXcf3ptjVAop0O95bgJyUqCR9NfDQCOHeWLez
	 Q+m6lMpDqSeE0EyaK0LaYegZzOBiDLpvcskmkV+L3THDQwv7q3a/2/Aacv5a/Fqgg88KX
	 GV/HCrnMTuNPEWSClq5Df+37kRQzIMvF9bR1Cms3DcjdaRBMasb1LDhvfjHUV0xHIwnM2
	 j/xMbURP2ntADu/f8JrDql8qX3TLX6HDtkVgqvhTOwX0XOk/VNO/I3y4DIIh7awqrZV7f
	 b7cx6BeuokOycfcdI3Vx4xzkhnBcsisXDec5p2jF2Y1xb8XJ8ZY4KjjwNeOrcMTcCUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=M7LCYYqTQyXp8dmw5aUlJ1btHtGB3wL0fNbV2Ix6sBU=;
	b=MHOmh0/BmGPi3jCYsACdMmdtfFU8soScIs3609no5yrWhNb1FWgR2XWPdLqLmZ6Mc3rj
	 lELvd42g11zXOMFEup7CtuuzEm1q0gQInTiSiugxhyWrBifx74fzjhDKVilniyObSIK/t
	 uJBWuvjRCGTBMu8PK1yHVsPWW944KEpxa0QlqR+zrvI9schiQ+nDoAETLBpmWJ97SOP3/
	 OE+OtsCkJJzqAsj3ucq3F9gFvYZ3asLV2UKlgNi8yif2ZQRJXaHy2CR6XsjFUOH3JEa9g
	 RftSzp3c/dKi4RB2kUPmeStZXj+jkLwWjgLaLNMnso4PmnAnc/j86nXOPlssSfs8q8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tensorlake.ai;
	spf=pass smtp.mailfrom=tensorlake.ai;
	dkim=pass header.d=tensorlake.ai header.i=@tensorlake.ai header.a=rsa-sha256 header.s=google header.b=kDSZQRPj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4D6606A325
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 04:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A4D6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tensorlake.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tensorlake.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tensorlake.ai header.i=@tensorlake.ai header.a=rsa-sha256 header.s=google header.b=kDSZQRPj
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so1859628866b.1
        for <linux-ext4@vger.kernel.org>; Sun, 29 Nov 2026 20:24:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796012685; cv=none;
        d=google.com; s=arc-20260327;
        b=l3IDrMVeXfdVHOcwvqvWa0XDULdUmkKajXzUhP5qnD4aoCqIdr1gooZ0efrw7NE6GA
         /wKIa30L/RXxy41NHxr8yhHc3LQXdI7ND92BrUjHjy1JxYQ/nRdU6BFrndhk6ox04vYn
         8gb/Q7YuBfcQMbP43M/pKvoTlcm+UNrkxvqbZTIvQjtpqSZVdAsnHignd14dRDrnIjE8
         nv9tExCrJRL7AuWJjPrzM72shnqxV51pPvk3uilVWu3mDtX/33HHQ4t1orf19wA7kX41
         Cgzl1K4UAz8LxEncb+uOSDmYcZuqIW1h2omQ+Dg+VhRWUyKegeXo8oHGBm7DiG+Or/UP
         7Jaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=M7LCYYqTQyXp8dmw5aUlJ1btHtGB3wL0fNbV2Ix6sBU=;
        fh=EGerTX3qFWngSkp5P8eG7qK9PouHikDAbbPSNOK4JwQ=;
        b=ohwj8PlibRsNAvf8Ryaf/AepWQEMDUsFH8HLUAN/bHUst788Ap1nQMvrNJCfEHRcja
         hCr85T8rlHrBdMvbCOB2ETMPkkH6P07qg6G1NGzL+zD9P2ObM+yYn7tE/WQmUNqxXSGE
         MgVHHJiv+hD0G9aQ7wfmufs/3vkwV1MfjCEJnjGewTGbsB5+wk+krUiEjnQCQKwIw+qN
         oKfp2h6eLjNq/rf1qpkSZTlPC61wptZcMZLq8qNjHy/zm6eyYoHStQtZp43eNl71xcoe
         Sqa85AneS+ZxpGUBbQhwCqclu/5yyGMQJ8pcKU5BGFkuVCYV2Lzf+ZIw+6JPMA8Zy2MS
         pMEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tensorlake.ai; s=google; t=1796012685; x=1796617485; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7LCYYqTQyXp8dmw5aUlJ1btHtGB3wL0fNbV2Ix6sBU=;
        b=kDSZQRPjCu3VuSDCxCEIJCHwzVQMP4np0HoXMy3Udg+IdNOkaGkw1tnk4vJZnm9DQx
         LEUNS8RCN/3MTAVfGGysDqq0xAhSj4LsXskFLpjnCTStc6vNNFtdnRpu5pJjbg0MEKZ/
         s5wfpU8Hfq4h9afmaYB8F4w4sFKe5tXkfVWqI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012685; x=1796617485;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M7LCYYqTQyXp8dmw5aUlJ1btHtGB3wL0fNbV2Ix6sBU=;
        b=mIAxLD8uwpCkIR/9kFIFO/qwvY9ZBszVVsaxQGjn2CBxTw0jXZ7miNmV8tzjG4IPVX
         c3ytSmcLskuAMEGkp+hawzAWMEhyQ91s4luRW19qNJuIOVghS2D6AAWXhqdg84Uc1BEt
         ZYPKj4RnlA9Tz/HDXX0/vlatpcPVd8Ux/mwkGW8TozSq5AWyCT9tebnP0V+okgVxwAqC
         1l9RYkUoizwmwZAFaUQG70qhMlG0Ph8CiGheFZwa4cUPnI9FH3GIQ/sOVivwpwjAl1CI
         gvRdXdb2VBfbmpz8q9EnFSLswL11+xWlqqtPKibvSrun5nEnke0oJgeLmR7cHjue1VBc
         7dLA==
X-Gm-Message-State: APuU4Z92JXJqSs7HCHoOJtsVXt26PRb3ve1Q1GEnGYLvsGJ8bKGyQqpj
	b5k9vUFHOGg+r707We1O8iSqQDqtRLsT0WYELc7pmTxy+VLZNZD1XTJMhy+VxCDxAzldI/BpKwx
	TKW+FjFzjTU02bLpn64VgHik4SQmmC0hJiwmkS7wjCeY+lvsnbUBlboIotg==
X-Gm-Gg: AZFdTZfiSeJ7d463fKfhmsA25QU8RrnSNjuP+0TzdbDyhx5Svo03tM/8m1GUOb9w6Wv
	i0DKaPbij5HeTMGWe336ORFxhDkL3Uwhfyih9iHeqoh5iAVL9FmxbltZ90YbZoE43B1BvUDLGrt
	dO6BpPS/x0528L65axkBLqiR5YuWei2kT3pRCvwU7CMH3SnC1+dc6zaQ+QrUIzK2GMjXQ5Gidcl
	k8xpbUqv6cTMkk2s/8/PLLU0mWB+zg/vxCSzjfd+JeYTfdK054d1gCVzQLRADmysHx5C8hSvD4+
	DygroQpGFklUQd8mDBeS5jcKyQcipD8PJKaSoi1G9G9gIV7D0wUTe3ghrz2PrQjMgHTXo080EGr
	VCxfWXyGlq1GXvzYrqTVnCJlvvBe38RR7o04WJw4uWbqYLNZIhQnU7eyLqPbJLIFzvhfkB02Nli
	/jGrUrS/fiqL1/xGjPenquWggn
X-Received: by 2002:a17:907:2d23:b0:c40:2439:4d9a with SMTP id
 a640c23a62f3a-c51319c24fcmr2797062166b.28.1796012685309; Sun, 29 Nov 2026
 20:24:45 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Diptanu Gon Choudhury <diptanu@tensorlake.ai>
Date: Sun, 29 Nov 2026 20:24:29 -0800
X-Gm-Features: Aa3M54r5I7vV1rp1VmB8W6VxMGQXzIuUYeWMQcwK8-1B2xtgYA21bcnbY-cnxCg
Message-ID: <CAFD16OA3c3-xDRQou9Sg-bsi-1mN1-aiLZ-ai0ss3eRdcbVDaA@mail.gmail.com>
Subject: [PATCH] ext4: protect GDT and meta_bg layout updates with a seqlock
To: linux-ext4@vger.kernel.org
Cc: "Theodore Ts'o" <tytso@mit.edu>
Content-Type: text/plain; charset="UTF-8"

From: Diptanu Choudhury <diptanu@tensorlake.ai>

During online resize, add_new_gdb() updates sbi->s_gdb_count and
es->s_reserved_gdt_blocks non-atomically with an RCU array free and a
sleeping lock_buffer(s_sbh) in between:

  rcu_assign_pointer(EXT4_SB(sb)->s_group_desc, n_group_desc);
  EXT4_SB(sb)->s_gdb_count++;
  ext4_kvfree_array_rcu(o_group_desc);

  lock_buffer(EXT4_SB(sb)->s_sbh);
  le16_add_cpu(&es->s_reserved_gdt_blocks, -1);

Meanwhile, a concurrent reader initializing an uninitialized block bitmap
(EXT4_BG_BLOCK_UNINIT) for a sparse_super backup-superblock group calls
ext4_read_block_bitmap_nowait() -> ext4_init_block_bitmap() ->
ext4_num_base_meta_blocks() while holding ext4_lock_group().  It reads
sbi->s_gdb_count and es->s_reserved_gdt_blocks without synchronization.

If this lands between s_gdb_count++ and s_reserved_gdt_blocks--, the
reader observes (s_gdb_count + 1) + s_reserved_gdt_blocks instead of the
invariant sum s_gdb_count + s_reserved_gdt_blocks, setting one extra bit
in the synthesized block bitmap.  ext4_mb_generate_buddy() then detects a
1-cluster mismatch against the group descriptor, aborts the journal, and
remounts the filesystem read-only (causing EXT4_IOC_RESIZE_FS to fail with
-EIO):

  EXT4-fs error (device vda): ext4_mb_generate_buddy:1314: group 9,
  block bitmap and bg descriptor inconsistent: 31737 vs 31738 free clusters

A similar race exists in ext4_convert_meta_bg(), which sets
EXT4_FEATURE_INCOMPAT_META_BG before setting es->s_first_meta_bg.  A
concurrent caller of ext4_bg_num_gdb() or ext4_num_base_meta_blocks() can
observe META_BG enabled with s_first_meta_bg == 0, misclassifying existing
non-meta_bg groups as meta_bg groups.  ext4_getfsmap_find_sb() can also
observe a torn pair of GDT and reserved GDT block counts across
ext4_bg_num_gdb() and es->s_reserved_gdt_blocks.

Add a leaf seqlock s_gdb_lock to struct ext4_sb_info:
- Update s_group_desc, s_gdb_count, and s_reserved_gdt_blocks together
  under write_seqlock(&sbi->s_gdb_lock) inside lock_buffer(s_sbh) in
  add_new_gdb(), deferring ext4_kvfree_array_rcu() until after unlock.
- Update s_group_desc and s_gdb_count under write_seqlock() in
  add_new_gdb_meta_bg().
- Update s_first_meta_bg and EXT4_FEATURE_INCOMPAT_META_BG together under
  write_seqlock() in ext4_convert_meta_bg(), ensuring
  ext4_update_dynamic_rev() runs beforehand.
- Introduce ext4_bg_num_gdb_and_resv() to snapshot the GDT and meta_bg
  layout consistently under read_seqbegin()/read_seqretry() (safe in
  atomic context under ext4_lock_group()), and use it from
  ext4_bg_num_gdb(), ext4_num_base_meta_blocks(), and
  ext4_getfsmap_find_sb().
- Initialize s_gdb_lock in ext4_fill_super() and the ext4 KUnit fixtures
  that construct struct ext4_sb_info directly, and use READ_ONCE() for
  the unlocked estimate in ext4_meta_trans_blocks().

Fixes: 717d50e4971b ("Ext4: Uninitialized Block Groups")
Fixes: 01f795f9e0d6 ("ext4: add online resizing support for meta_bg
and 64-bit file systems")
Cc: stable@vger.kernel.org
Signed-off-by: Diptanu Choudhury <diptanu@tensorlake.ai>
---
 fs/ext4/balloc-test.c         |  1 +
 fs/ext4/balloc.c              | 81 +++++++++++++++++++++--------------
 fs/ext4/block_validity-test.c |  1 +
 fs/ext4/ext4.h                |  5 +++
 fs/ext4/fsmap-test.c          |  1 +
 fs/ext4/fsmap.c               | 26 +++--------
 fs/ext4/ialloc-test.c         |  1 +
 fs/ext4/inode.c               |  6 ++-
 fs/ext4/mballoc-test.c        |  1 +
 fs/ext4/resize-test.c         |  1 +
 fs/ext4/resize.c              | 22 +++++++---
 fs/ext4/super-test.c          |  1 +
 fs/ext4/super.c               |  1 +
 13 files changed, 88 insertions(+), 60 deletions(-)

diff --git a/fs/ext4/balloc-test.c b/fs/ext4/balloc-test.c
index ab076c0ed..62637f3a5 100644
--- a/fs/ext4/balloc-test.c
+++ b/fs/ext4/balloc-test.c
@@ -637,6 +637,7 @@ static int balloc_test_init(struct kunit *test)
        set_opt(sb, DELALLOC);
        spin_lock_init(&sbi->s_bdev_wb_lock);
        spin_lock_init(&sbi->s_error_lock);
+       seqlock_init(&sbi->s_gdb_lock);
        spin_lock_init(&sbi->s_md_lock);

        ratelimit_state_init(&sbi->s_err_ratelimit_state,
diff --git a/fs/ext4/balloc.c b/fs/ext4/balloc.c
index d2f0f27bb..2f2c6c49c 100644
--- a/fs/ext4/balloc.c
+++ b/fs/ext4/balloc.c
@@ -896,16 +896,49 @@ static unsigned long ext4_bg_num_gdb_meta(struct
super_block *sb,
        return 0;
 }

-static unsigned long ext4_bg_num_gdb_nometa(struct super_block *sb,
-                                       ext4_group_t group)
+/**
+ * ext4_bg_num_gdb_and_resv - number of GDT and reserved GDT blocks in a group
+ * @sb: superblock for filesystem
+ * @group: group number to check
+ * @gdb_blocks: returned number of group descriptor blocks in @group
+ * @resv_gdb_blocks: returned number of reserved GDT blocks in @group
+ *
+ * Snapshot the GDT and meta_bg layout under s_gdb_lock so concurrent online
+ * resize updates in add_new_gdb() and ext4_convert_meta_bg() cannot expose
+ * inconsistent combinations of s_gdb_count, s_reserved_gdt_blocks,
+ * s_first_meta_bg, and EXT4_FEATURE_INCOMPAT_META_BG.
+ */
+void ext4_bg_num_gdb_and_resv(struct super_block *sb, ext4_group_t group,
+                             unsigned long *gdb_blocks,
+                             unsigned long *resv_gdb_blocks)
 {
-       if (!ext4_bg_has_super(sb, group))
-               return 0;
+       struct ext4_sb_info *sbi = EXT4_SB(sb);
+       unsigned long metagroup = group / EXT4_DESC_PER_BLOCK(sb);
+       unsigned long first_meta_bg, gdb_count;
+       unsigned int resv_gdb, seq;
+       bool meta_bg;
+
+       do {
+               seq = read_seqbegin(&sbi->s_gdb_lock);
+               meta_bg = ext4_has_feature_meta_bg(sb);
+               first_meta_bg =
le32_to_cpu(READ_ONCE(sbi->s_es->s_first_meta_bg));
+               gdb_count = READ_ONCE(sbi->s_gdb_count);
+               resv_gdb =
le16_to_cpu(READ_ONCE(sbi->s_es->s_reserved_gdt_blocks));
+       } while (read_seqretry(&sbi->s_gdb_lock, seq));
+
+       if (!meta_bg || metagroup < first_meta_bg) {
+               if (!ext4_bg_has_super(sb, group)) {
+                       *gdb_blocks = 0;
+                       *resv_gdb_blocks = 0;
+                       return;
+               }
+               *gdb_blocks = meta_bg ? first_meta_bg : gdb_count;
+               *resv_gdb_blocks = resv_gdb;
+               return;
+       }

-       if (ext4_has_feature_meta_bg(sb))
-               return le32_to_cpu(EXT4_SB(sb)->s_es->s_first_meta_bg);
-       else
-               return EXT4_SB(sb)->s_gdb_count;
+       *gdb_blocks = ext4_bg_num_gdb_meta(sb, group);
+       *resv_gdb_blocks = 0;
 }

 /**
@@ -919,15 +952,10 @@ static unsigned long
ext4_bg_num_gdb_nometa(struct super_block *sb,
  */
 unsigned long ext4_bg_num_gdb(struct super_block *sb, ext4_group_t group)
 {
-       unsigned long first_meta_bg =
-                       le32_to_cpu(EXT4_SB(sb)->s_es->s_first_meta_bg);
-       unsigned long metagroup = group / EXT4_DESC_PER_BLOCK(sb);
-
-       if (!ext4_has_feature_meta_bg(sb) || metagroup < first_meta_bg)
-               return ext4_bg_num_gdb_nometa(sb, group);
-
-       return ext4_bg_num_gdb_meta(sb,group);
+       unsigned long gdb_blocks, resv_gdb_blocks;

+       ext4_bg_num_gdb_and_resv(sb, group, &gdb_blocks, &resv_gdb_blocks);
+       return gdb_blocks;
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_bg_num_gdb);

@@ -938,23 +966,12 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_bg_num_gdb);
 unsigned int ext4_num_base_meta_blocks(struct super_block *sb,
                                       ext4_group_t block_group)
 {
-       struct ext4_sb_info *sbi = EXT4_SB(sb);
-       unsigned num;
-
-       /* Check for superblock and gdt backups in this group */
-       num = ext4_bg_has_super(sb, block_group);
+       unsigned long gdb_blocks, resv_gdb_blocks;

-       if (!ext4_has_feature_meta_bg(sb) ||
-           block_group < le32_to_cpu(sbi->s_es->s_first_meta_bg) *
-                         sbi->s_desc_per_block) {
-               if (num) {
-                       num += ext4_bg_num_gdb_nometa(sb, block_group);
-                       num += le16_to_cpu(sbi->s_es->s_reserved_gdt_blocks);
-               }
-       } else { /* For META_BG_BLOCK_GROUPS */
-               num += ext4_bg_num_gdb_meta(sb, block_group);
-       }
-       return num;
+       ext4_bg_num_gdb_and_resv(sb, block_group, &gdb_blocks,
+                                &resv_gdb_blocks);
+       return ext4_bg_has_super(sb, block_group) + gdb_blocks +
+              resv_gdb_blocks;
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_num_base_meta_blocks);

diff --git a/fs/ext4/block_validity-test.c b/fs/ext4/block_validity-test.c
index 97817befd..d7b12ed97 100644
--- a/fs/ext4/block_validity-test.c
+++ b/fs/ext4/block_validity-test.c
@@ -584,6 +584,7 @@ static int bv_test_init(struct kunit *test)
        set_opt(sb, ERRORS_CONT);
        spin_lock_init(&sbi->s_bdev_wb_lock);
        spin_lock_init(&sbi->s_error_lock);
+       seqlock_init(&sbi->s_gdb_lock);
        spin_lock_init(&sbi->s_md_lock);
        INIT_WORK(&sbi->s_sb_upd_work, bv_test_sb_upd_work);
        timer_setup(&sbi->s_err_report, bv_test_err_timer, 0);
diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c18133..d3e3b5446 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -1623,6 +1623,8 @@ struct ext4_sb_info {
        struct ext4_super_block *s_es;  /* Pointer to the super block
in the buffer */
        /* Array of bh's for the block group descriptors */
        struct buffer_head * __rcu *s_group_desc;
+       /* Protects GDT and meta_bg layout updates during online resize */
+       seqlock_t s_gdb_lock;
        unsigned int s_mount_opt;
        unsigned int s_mount_opt2;
        unsigned long s_mount_flags;
@@ -2927,6 +2929,9 @@ extern ext4_group_t ext4_get_group_number(struct
super_block *sb,
                                          ext4_fsblk_t block);

 extern int ext4_bg_has_super(struct super_block *sb, ext4_group_t group);
+void ext4_bg_num_gdb_and_resv(struct super_block *sb, ext4_group_t group,
+                             unsigned long *gdb_blocks,
+                             unsigned long *resv_gdb_blocks);
 extern unsigned long ext4_bg_num_gdb(struct super_block *sb,
                        ext4_group_t group);
 extern ext4_fsblk_t ext4_new_meta_blocks(handle_t *handle, struct inode *inode,
diff --git a/fs/ext4/fsmap-test.c b/fs/ext4/fsmap-test.c
index 0142dd7d2..e6223b323 100644
--- a/fs/ext4/fsmap-test.c
+++ b/fs/ext4/fsmap-test.c
@@ -235,6 +235,7 @@ static struct fsmap_test_ctx
*fsmap_create_ctx(struct kunit *test,
        ctx->log_bdev_file.f_mapping = &ctx->log_bdev.vfs_inode.i_data;

        spin_lock_init(&sbi->s_error_lock);
+       seqlock_init(&sbi->s_gdb_lock);
        spin_lock_init(&sbi->s_bdev_wb_lock);
        ratelimit_state_init(&sbi->s_err_ratelimit_state,
                             DEFAULT_RATELIMIT_INTERVAL,
diff --git a/fs/ext4/fsmap.c b/fs/ext4/fsmap.c
index f41c2298d..51cf9dc7c 100644
--- a/fs/ext4/fsmap.c
+++ b/fs/ext4/fsmap.c
@@ -371,11 +371,8 @@ static unsigned int ext4_getfsmap_find_sb(struct
super_block *sb,
                                          ext4_group_t agno,
                                          struct list_head *meta_list)
 {
-       struct ext4_sb_info *sbi = EXT4_SB(sb);
        ext4_fsblk_t fsb = ext4_group_first_block_no(sb, agno);
-       ext4_fsblk_t len;
-       unsigned long first_meta_bg = le32_to_cpu(sbi->s_es->s_first_meta_bg);
-       unsigned long metagroup = agno / EXT4_DESC_PER_BLOCK(sb);
+       unsigned long gdb_blocks, resv_gdb_blocks;
        int error;

        /* Record the superblock. */
@@ -387,27 +384,18 @@ static unsigned int ext4_getfsmap_find_sb(struct
super_block *sb,
        }

        /* Record the group descriptors. */
-       len = ext4_bg_num_gdb(sb, agno);
-       if (!len)
+       ext4_bg_num_gdb_and_resv(sb, agno, &gdb_blocks, &resv_gdb_blocks);
+       if (!gdb_blocks)
                return 0;
-       error = ext4_getfsmap_fill(meta_list, fsb, len,
+       error = ext4_getfsmap_fill(meta_list, fsb, gdb_blocks,
                                   EXT4_FMR_OWN_GDT);
        if (error)
                return error;
-       fsb += len;
+       fsb += gdb_blocks;

        /* Reserved GDT blocks */
-       if (!ext4_has_feature_meta_bg(sb) || metagroup < first_meta_bg) {
-               len = le16_to_cpu(sbi->s_es->s_reserved_gdt_blocks);
-
-               /*
-                * mkfs.ext4 can set s_reserved_gdt_blocks as 0 in some cases,
-                * check for that.
-                */
-               if (!len)
-                       return 0;
-
-               error = ext4_getfsmap_fill(meta_list, fsb, len,
+       if (resv_gdb_blocks) {
+               error = ext4_getfsmap_fill(meta_list, fsb, resv_gdb_blocks,
                                           EXT4_FMR_OWN_RESV_GDT);
                if (error)
                        return error;
diff --git a/fs/ext4/ialloc-test.c b/fs/ext4/ialloc-test.c
index c68b60c95..362125e83 100644
--- a/fs/ext4/ialloc-test.c
+++ b/fs/ext4/ialloc-test.c
@@ -844,6 +844,7 @@ static int ialloc_test_init(struct kunit *test)
        set_opt(sb, ORDERED_DATA);
        spin_lock_init(&sbi->s_bdev_wb_lock);
        spin_lock_init(&sbi->s_error_lock);
+       seqlock_init(&sbi->s_gdb_lock);
        spin_lock_init(&sbi->s_md_lock);
        mutex_init(&sbi->s_fc_lock);
        INIT_LIST_HEAD(&sbi->s_fc_q[FC_Q_MAIN]);
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d856..7d1dc755a 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7441,6 +7441,7 @@ int ext4_meta_trans_blocks(struct inode *inode,
int lblocks, int pextents,
                           int alloc_extents)
 {
        ext4_group_t groups, ngroups = ext4_get_groups_count(inode->i_sb);
+       unsigned long gdb_count;
        int gdpblocks;
        int idxblocks;
        int ret;
@@ -7459,8 +7460,9 @@ int ext4_meta_trans_blocks(struct inode *inode,
int lblocks, int pextents,
        gdpblocks = groups;
        if (groups > ngroups)
                groups = ngroups;
-       if (groups > EXT4_SB(inode->i_sb)->s_gdb_count)
-               gdpblocks = EXT4_SB(inode->i_sb)->s_gdb_count;
+       gdb_count = READ_ONCE(EXT4_SB(inode->i_sb)->s_gdb_count);
+       if (groups > gdb_count)
+               gdpblocks = gdb_count;

        /* bitmaps and block group descriptor blocks */
        ret = idxblocks + groups + gdpblocks;
diff --git a/fs/ext4/mballoc-test.c b/fs/ext4/mballoc-test.c
index bd5dabf74..ac5744391 100644
--- a/fs/ext4/mballoc-test.c
+++ b/fs/ext4/mballoc-test.c
@@ -179,6 +179,7 @@ static struct super_block *mbt_ext4_alloc_super_block(void)

        bgl_lock_init(sbi->s_blockgroup_lock);
        spin_lock_init(&sbi->s_error_lock);
+       seqlock_init(&sbi->s_gdb_lock);
        ratelimit_state_init(&sbi->s_err_ratelimit_state, 5 * HZ, 10);
        ratelimit_state_init(&sbi->s_warning_ratelimit_state, 5 * HZ, 10);
        ratelimit_state_init(&sbi->s_msg_ratelimit_state, 5 * HZ, 10);
diff --git a/fs/ext4/resize-test.c b/fs/ext4/resize-test.c
index 81c9fd968..725267aa2 100644
--- a/fs/ext4/resize-test.c
+++ b/fs/ext4/resize-test.c
@@ -699,6 +699,7 @@ static int resize_test_init(struct kunit *test)
        sbi->s_blockgroup_lock = &ctx->bgl;
        bgl_lock_init(&ctx->bgl);
        spin_lock_init(&sbi->s_error_lock);
+       seqlock_init(&sbi->s_gdb_lock);
        spin_lock_init(&sbi->s_md_lock);
        spin_lock_init(&sbi->s_bdev_wb_lock);
        spin_lock_init(&sbi->s_es_lock);
diff --git a/fs/ext4/resize.c b/fs/ext4/resize.c
index 8bc79819e..c643c3de2 100644
--- a/fs/ext4/resize.c
+++ b/fs/ext4/resize.c
@@ -925,14 +925,17 @@ static int add_new_gdb(handle_t *handle, struct
inode *inode,
               EXT4_SB(sb)->s_gdb_count * sizeof(struct buffer_head *));
        rcu_read_unlock();
        n_group_desc[gdb_num] = gdb_bh;
-       rcu_assign_pointer(EXT4_SB(sb)->s_group_desc, n_group_desc);
-       EXT4_SB(sb)->s_gdb_count++;
-       ext4_kvfree_array_rcu(o_group_desc);

        lock_buffer(EXT4_SB(sb)->s_sbh);
-       le16_add_cpu(&es->s_reserved_gdt_blocks, -1);
+       write_seqlock(&EXT4_SB(sb)->s_gdb_lock);
+       rcu_assign_pointer(EXT4_SB(sb)->s_group_desc, n_group_desc);
+       WRITE_ONCE(EXT4_SB(sb)->s_gdb_count, EXT4_SB(sb)->s_gdb_count + 1);
+       WRITE_ONCE(es->s_reserved_gdt_blocks,
+                  cpu_to_le16(le16_to_cpu(es->s_reserved_gdt_blocks) - 1));
+       write_sequnlock(&EXT4_SB(sb)->s_gdb_lock);
        ext4_superblock_csum_set(sb);
        unlock_buffer(EXT4_SB(sb)->s_sbh);
+       ext4_kvfree_array_rcu(o_group_desc);
        err = ext4_handle_dirty_metadata(handle, NULL, EXT4_SB(sb)->s_sbh);
        if (err)
                ext4_std_error(sb, err);
@@ -994,8 +997,10 @@ static int add_new_gdb_meta_bg(struct super_block *sb,
                return err;
        }

+       write_seqlock(&EXT4_SB(sb)->s_gdb_lock);
        rcu_assign_pointer(EXT4_SB(sb)->s_group_desc, n_group_desc);
-       EXT4_SB(sb)->s_gdb_count++;
+       WRITE_ONCE(EXT4_SB(sb)->s_gdb_count, EXT4_SB(sb)->s_gdb_count + 1);
+       write_sequnlock(&EXT4_SB(sb)->s_gdb_lock);
        ext4_kvfree_array_rcu(o_group_desc);
        return err;
 }
@@ -1955,10 +1960,13 @@ static int ext4_convert_meta_bg(struct
super_block *sb, struct inode *inode)
                goto errout;

        lock_buffer(sbi->s_sbh);
+       ext4_update_dynamic_rev(sb);
+       write_seqlock(&sbi->s_gdb_lock);
        ext4_clear_feature_resize_inode(sb);
+       WRITE_ONCE(sbi->s_es->s_first_meta_bg,
+                  cpu_to_le32(num_desc_blocks(sb, sbi->s_groups_count)));
        ext4_set_feature_meta_bg(sb);
-       sbi->s_es->s_first_meta_bg =
-               cpu_to_le32(num_desc_blocks(sb, sbi->s_groups_count));
+       write_sequnlock(&sbi->s_gdb_lock);
        ext4_superblock_csum_set(sb);
        unlock_buffer(sbi->s_sbh);

diff --git a/fs/ext4/super-test.c b/fs/ext4/super-test.c
index 606798ef0..aa120ef30 100644
--- a/fs/ext4/super-test.c
+++ b/fs/ext4/super-test.c
@@ -405,6 +405,7 @@ static int super_test_init(struct kunit *test)

        spin_lock_init(&sbi->s_bdev_wb_lock);
        spin_lock_init(&sbi->s_error_lock);
+       seqlock_init(&sbi->s_gdb_lock);
        spin_lock_init(&sbi->s_md_lock);
        INIT_WORK(&sbi->s_sb_upd_work, super_test_sb_upd_work);
        timer_setup(&sbi->s_err_report, super_test_err_timer, 0);
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6..2fec1b17f 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5552,6 +5552,7 @@ static int __ext4_fill_super(struct fs_context
*fc, struct super_block *sb)

        timer_setup(&sbi->s_err_report, print_daily_error_info, 0);
        spin_lock_init(&sbi->s_error_lock);
+       seqlock_init(&sbi->s_gdb_lock);
        mutex_init(&sbi->s_error_notify_mutex);
        INIT_WORK(&sbi->s_sb_upd_work, update_super_work);

--
2.50.1 (Apple Git-155)
