Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976228;
	b=aIM5m5ovHeZyqPxbY2zuMXHWvpb4YSelRVYTyfi4gU0HA5oH1JqNtZJo7x3byARt62uI
	 KcfWf9sQ9cKGJv44r+eHBExeoQs0+khkdb/GdD+H2PJduP/8AuG+YIcybkvsdaMMAxoIE
	 tyRLkEtn4sl01Y46LNjd4wBtkX7cDBrf0BFxRAhufOTxwZfN5f9Tn6ewef7+ifquSM/6c
	 ipQeZksKXlZDwm0DwKh3oCE4JaF1Sg5KNERzonOVY4/wz0xHwQgjJqDVkz3d1fdnRGGs9
	 iPKR4oD6BWeFL2Tn3tEwf3w+gjSr6fcDK+34HT5hUm0UOmoutXSTadQYqefoGrTRpBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Mailer;
	bh=ezmlGJxjWMjvqW4/EjM1xwRuB7LdbwamjlXbrG2Zn8U=;
	b=05SVtU08nO0f8MXC1aQYGX6a34uAoWEmD3lvJygt+sBbAqRrAOdeCTUoMZSLI+uy00LB
	 NcQT0fDqD7KI20kZh+N5yhpJcScoK2poeuTBjLYGDsu6Fu21wxpI67UIKZHaW/xUNA9Dx
	 z8oUXxl/38fO/LttfiMyaS27ljt2tisRTwjMd0tXNKvMweReU06tEtycCFtuIfge0qVlN
	 6gIYSsLhP/Ny/8CCXL6+u6Elg11XXgVaAoe6zlb1e8LzKk+NvHJnUuXMRaqjGNmXDTHla
	 tjotKA4sZe3NTXWItve+lmCUKZkAaJCXl/D/KULORRhA8ABw+2n5vNOPyJAjDknyzNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDP5N1AR;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C82606A31D
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 08:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDP5N1AR
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-ce116651417so356792a12.0
        for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 00:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796976228; x=1797581028; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ezmlGJxjWMjvqW4/EjM1xwRuB7LdbwamjlXbrG2Zn8U=;
        b=qDP5N1ARaYk5K17zbaHy+PzI1aF8aLEwSTQhzbvfuJ5HUGhf34PVcGBzGBXA4vggQ9
         tDMwz4zZzkc0TRfxj8tc8GsRV955e1l0dDjBt0YJC8e2AWeztrQAbmOEWGJeLFkrvP0U
         AYIBfDpcgSiwNF80HC4m5CA7OQlsT8Ek5TxFg4A8W7hY+ri69xOreZShyEOTRvsf/t+o
         tzJlteUjCDNh26Ah7Z5oI4hC7q2kcVJfCobJReesvwPybXgYWpiw9mj0XRDK4SZECV6Z
         hyKCTmd7PyyEVHEpqbfKaL6jEyMjaXlafx9yoU3Jma68IC9gtrGjwdNJuoYl7nKe8Tx9
         KFHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976228; x=1797581028;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ezmlGJxjWMjvqW4/EjM1xwRuB7LdbwamjlXbrG2Zn8U=;
        b=w6WaNKX0Tqvv3y1ZXURd4IprDZT25VB9gj5fsi/wk4ecm//9uj/gUWxxeCON7ObBdt
         8zGc5yi5kaXOwoLuIg+E15JXQQawGyauRRAeBHrxOMjDrwvzELdgRXvrS00lIo4QmtB3
         yc4yVNi3otNBTIJv7mgP58MTuEK7jRCYHl+dpUZ9j6fm92G8Jp/gdYqovqfYn61rkQUi
         KOnL+V07bZJj7yWChnVmje7h0Zg0NotQ0CdBgXri54Ilg7ltCjdYNoVD7IY2EHGx9qMC
         dZQ9XarEOjks/B2mTgC2emz5ilSqk6V+ph8EEqXblMiiIxHwehN6Rrut1S6lmWhctGtA
         3DzA==
X-Gm-Message-State: AB4q+uFJhmPbMGhb+jUvgKg+DE/oaRgrsjWL6TEzTIt3V7BXSmYNXf1B
	aHfiZpNS4KJiNHill7CtY0KiNeezRqA4VRTb3GYU1pzSTy9h8+k0hZ2s
X-Gm-Gg: AZFdTZfij6h9beKSDRLT5wV1RRKTlZBWdbQxiwMxUu2csWCgdfbVK6Rt7Tj8gvnDG6K
	fzSpKvknIwJAa6ke9o7UnSI1JKoGfaoM9sFvxkic0cw/haqqpUI5ItQVKJ3DTTUebypjLvJwY+q
	Vvqa/IBg1aNaKemPArWEWsboBZ2jK8Ovqg98y1tnsaAFEKQaA1V/oKpHe+8hCOrYQbZjol8GTzO
	oMVv4I/H/TDUb2X5yjAF/Vd/6wNCEuOp5mpvScrgtSbMH32eisAwwZ+HXufISRasBwl9t/S9z82
	cPhZCEaDN2crr4Q9UmsuvZl9F9TGKhiJBVp1qGIwM/s2/rmBBeRoZ3LDHxyp6YwzX8HvhwCrwSO
	Y59kxmE/Ra5t55phZgUFbPnY/w6L5nM0hKmbDwq/u7+s35wMCrCakUiD5FV3UmvutkIywYU2Syy
	+D8CNvn0I306oMcpSDMTldq933VZR+e9h0hdAewZmT6ZZ8Kjl6SyhDiHMjpgg5Csh5vhr+2KzBA
	8nRjlU691hC8LwcaLJmgnU+MZP+o/0H0CnGwYa7wR1+F9yysxsMphlmto6dTS03Wk0kKmTZ0dU9
	mDNNmX9kiAz7rq+8VOxrox4=
X-Received: by 2002:a05:6a00:9286:b0:8e2:80ca:5330 with SMTP id d2e1a72fcca58-8e7c43ac415mr1970183b3a.5.1796976227581;
        Fri, 11 Dec 2026 00:03:47 -0800 (PST)
Received: from hhost ([2409:8a55:3160:60f0:a257:3909:1f70:5f1d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2456665sm1138763b3a.32.2026.12.11.00.03.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:03:46 -0800 (PST)
Date: Fri, 11 Dec 2026 16:03:07 +0800
From: Xingyuan Mo <hdthky0@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: "open list:EXT4 FILE SYSTEM" <linux-ext4@vger.kernel.org>,
	Xingyuan Mo <hdthky0@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v2] ext4: set DQUOT_NOLIST_DIRTY at mount and remount
Message-ID: <20261211080303.2732824-1-hdthky0@gmail.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mailer: git-send-email 2.43.0

ext4_quota_on() sets or clears the per-superblock DQUOT_NOLIST_DIRTY
flag from s_qf_names[type] before dquot_quota_on() runs, so a Q_QUOTAON
that fails afterwards (-EACCES for a directory, -EBUSY for a type that
is already loaded) still flips the flag. With usrjquota= mounted and
user quota active, root can therefore toggle the flag at will by
alternating Q_QUOTAON(USRQUOTA) and Q_QUOTAON(GRPQUOTA).

The quota core reads that flag without any locking in
dquot_mark_dquot_dirty() and clear_dquot_dirty(). If the flag changes
between a dquot's mark and its clear, which are separated by the
sleeping ext4_journal_start() in ext4_write_dquot(), the clear takes
the bit-only path and leaves the dquot linked on dqi_dirty_list with
DQ_MOD_B clear. dquot_writeback_dquots() then spins forever on it, and
once the dquot drops to refcount 0 and is moved to free_dquots,
dqcache_shrink_scan() frees it while it is still linked. The next
list_add() of any other dquot then reads and writes the freed object.

The flag has to match ext4_is_quota_journalled(), which is what
ext4_mark_dquot_dirty() tests, and that only changes with the quota
options. ext4_check_quota_consistency() does not allow those to change
while any quota is loaded, so the value is stable whenever a dquot can
be dirty. Set it from the options at mount and remount time, next to
where quotas get enabled, and leave ext4_quota_on() alone.

KASAN report:

BUG: KASAN: slab-use-after-free in __list_add_valid_or_report+0x2f/0x110
Read of size 8 at addr ffff88801c1dfdf8 by task poc-q1/343

CPU: 0 UID: 0 PID: 343 Comm: poc-q1 Tainted: G W
7.4.0-rc4-00571-g9437ee8b6cf6 #1 PREEMPT(lazy)
Tainted: [W]=WARN
Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS
1.13.0-1ubuntu1.1 04/01/2014
Call Trace:
<TASK>
dump_stack_lvl+0x74/0xb0
print_report+0xce/0x5f0
? __list_add_valid_or_report+0x2f/0x110
? kasan_complete_mode_report_info+0x80/0x200
? __list_add_valid_or_report+0x2f/0x110
kasan_report+0xd6/0x110
? __list_add_valid_or_report+0x2f/0x110
__asan_load8+0x82/0xb0
__list_add_valid_or_report+0x2f/0x110
dquot_mark_dquot_dirty+0x15d/0x1a0
ext4_mark_dquot_dirty+0x77/0xc0
dquot_set_dqblk+0x306/0x830
quota_setquota+0x305/0x390
? __pfx_quota_setquota+0x10/0x10
? avc_has_perm_noaudit+0xda/0x290
? __pfx_avc_has_perm+0x10/0x10
? selinux_quotactl+0xcf/0x190
do_quotactl+0x750/0xb60
? __pfx_do_quotactl+0x10/0x10
? __kasan_slab_free+0x6d/0x80
? kmem_cache_free+0x22a/0x530
? putname+0x5b/0x90
? putname+0x5b/0x90
? quotactl_block+0x361/0x3f0
? __pfx_quotactl_block+0x10/0x10
? mntput_no_expire+0x92/0x130
__x64_sys_quotactl+0x113/0x280
? __pfx___x64_sys_quotactl+0x10/0x10
? __pfx_fput_close_sync+0x10/0x10
? do_raw_spin_unlock+0x9f/0x100
? rcu_is_watching+0x25/0x60
x64_sys_call+0x183a/0x21d0
do_syscall_64+0x11a/0x620
entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f1c6a63809a
Code: 73 01 c3 48 8b 0d 66 8d 0c 00 f7 d8 64 89 01 48 83 c8 ff c3 66 2e 0f
1f 84 00 00 00 00 00 66 90 49 89 ca b8 b3 00 00 00 0f 05 <48> 3d 01 f0 ff
ff 73 01 c3 48 8b 0d 36 8d 0c 00 f7 d8 64 89 01 48
RSP: 002b:00007ffeff832798 EFLAGS: 00000206 ORIG_RAX: 00000000000000b3
RAX: ffffffffffffffda RBX: 0000000000000003 RCX: 00007f1c6a63809a
RDX: 0000000000001388 RSI: 00007ffeff833ebe RDI: 0000000080000800
RBP: 00007ffeff8328c0 R08: 0000000000000007 R09: 00005583316653d0
R10: 00007ffeff8327c0 R11: 0000000000000206 R12: 0000000000000001
R13: 0000000000001388 R14: 0000000000000004 R15: 00007f1c6a52b6c0
</TASK>

Allocated by task 348:
kasan_save_stack+0x2c/0x60
kasan_save_track+0x18/0x50
kasan_save_alloc_info+0x3a/0x50
__kasan_slab_alloc+0x62/0x80
kmem_cache_alloc_noprof+0x1ed/0x5d0
dquot_alloc+0x1e/0x30
dqget+0x3db/0x6e0
__dquot_initialize+0x24c/0x6d0
dquot_initialize+0x17/0x20
__ext4_new_inode+0x41d/0x28c0
ext4_create+0x1f5/0x300
lookup_open+0x708/0xba0
path_openat+0x698/0xfb0
do_file_open+0x188/0x2c0
do_sys_openat2+0x110/0x170
__x64_sys_openat+0xea/0x170
x64_sys_call+0x1eac/0x21d0
do_syscall_64+0x11a/0x620
entry_SYSCALL_64_after_hwframe+0x77/0x7f

Freed by task 343:
kasan_save_stack+0x2c/0x60
kasan_save_track+0x18/0x50
kasan_save_free_info+0x3e/0x60
__kasan_slab_free+0x5c/0x80
kmem_cache_free+0x22a/0x530
dquot_destroy+0x1c/0x30
dqcache_shrink_scan+0x17a/0x320
shrink_slab+0x3fc/0xa70
drop_slab+0x91/0x130
drop_caches_sysctl_handler+0x8a/0xf0
proc_sys_call_handler+0x27e/0x390
proc_sys_write+0x17/0x20
vfs_write+0x609/0x7f0
ksys_write+0xd9/0x180
__x64_sys_write+0x47/0x60
x64_sys_call+0x16f5/0x21d0
do_syscall_64+0x11a/0x620
entry_SYSCALL_64_after_hwframe+0x77/0x7f

The buggy address belongs to the object at ffff88801c1dfdc0
which belongs to the cache dquot of size 376
The buggy address is located 56 bytes inside of
freed 376-byte region [ffff88801c1dfdc0, ffff88801c1dff38)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x1c1de
head: order:1 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0x100000000000040(head|node=0|zone=1)
page_type: f5(slab)
raw: 0100000000000040 ffff888007f188c0 dead000000000122 0000000000000000
raw: 0000000000000000 0000000000120012 00000000f5000000 0000000000000000
head: 0100000000000040 ffff888007f188c0 dead000000000122 0000000000000000
head: 0000000000000000 0000000000120012 00000000f5000000 0000000000000000
head: 0100000000000001 ffffffffffffff81 00000000ffffffff 00000000ffffffff
head: 0000000000000000 0000000000000000 00000000ffffffff 0000000000000000
page dumped because: kasan: bad access detected

Memory state around the buggy address:
ffff88801c1dfc80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
ffff88801c1dfd00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fc
>ffff88801c1dfd80: fc fc fc fc fc fc fc fc fa fb fb fb fb fb fb fb
^
ffff88801c1dfe00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
ffff88801c1dfe80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
==================================================================

Fixes: 91389240a252 ("ext4: Disable dirty list tracking of dquots when journalling quotas")
Cc: stable@vger.kernel.org
Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Xingyuan Mo <hdthky0@gmail.com>
---
v2: https://lore.kernel.org/linux-ext4/20261203173240.2282734-1-hdthky0@gmail.com/
- Set DQUOT_NOLIST_DIRTY in ext4_fill_super() and ext4_remount() instead of
  ext4_quota_on(), as suggested by Jan Kara, and drop the flag handling from
  ext4_quota_on() entirely so a failing Q_QUOTAON cannot flip it.
- Use ext4_is_quota_journalled(sb) instead of s_qf_names[type] so the order in
  which quota types are enabled cannot leave the flag clear, as pointed out by
  Sashiko. Quota options cannot change while quotas are loaded, so the value
  set at mount and remount stays valid for as long as dquots are live.

 fs/ext4/super.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04b..0dd8d0be57229 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5803,6 +5803,8 @@ static int __ext4_fill_super(struct fs_context *fc, struct super_block *sb)
 		goto failed_mount7;
 #ifdef CONFIG_QUOTA
 	/* Enable quota usage during mount. */
+	if (ext4_is_quota_journalled(sb))
+		sb_dqopt(sb)->flags |= DQUOT_NOLIST_DIRTY;
 	if (ext4_has_feature_quota(sb) && !sb_rdonly(sb)) {
 		err = ext4_enable_quotas(sb);
 		if (err)
@@ -6943,6 +6945,10 @@ static int __ext4_remount(struct fs_context *fc, struct super_block *sb)
 	}
 
 #ifdef CONFIG_QUOTA
+	if (ext4_is_quota_journalled(sb))
+		sb_dqopt(sb)->flags |= DQUOT_NOLIST_DIRTY;
+	else
+		sb_dqopt(sb)->flags &= ~DQUOT_NOLIST_DIRTY;
 	if (enable_quota) {
 		if (sb_any_quota_suspended(sb))
 			dquot_resume(sb, -1);
@@ -7292,13 +7298,6 @@ static int ext4_quota_on(struct super_block *sb, int type, int format_id,
 			ext4_msg(sb, KERN_WARNING,
 				"Quota file not on filesystem root. "
 				"Journaled quota will not work");
-		sb_dqopt(sb)->flags |= DQUOT_NOLIST_DIRTY;
-	} else {
-		/*
-		 * Clear the flag just in case mount options changed since
-		 * last time.
-		 */
-		sb_dqopt(sb)->flags &= ~DQUOT_NOLIST_DIRTY;
 	}
 
 	lockdep_set_quota_inode(path->dentry->d_inode, I_DATA_SEM_QUOTA);
-- 
2.43.0

