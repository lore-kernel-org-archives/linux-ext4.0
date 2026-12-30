Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642083;
	b=1XpTSLgGiMjK+DuT1Xu4zMKM8Zq/g9bnAw28/hfBmlqydvjB08eUULI9unZP44zyUSuq
	 O8yoCYckarT6o49xnvYdrZqu38/AKHsLP9TaMi6rBuuOSsM4+yFNvWRQGKjtp38l0IV7n
	 P4W8WNY++dtHQ3oMu33o9JdRztlERnTkXmYMqM1OGsoJrByY02ZjBZZSOzhrnPjpiiKpK
	 wEjBvtgAclSYCvJXGR0452UiIOy+DO2HNOrgSgrkckV3ZlVX5whOOxV5g4hro7111Onzp
	 o58Ea04Ec9RwNJqkchrvlWhNowTCb3hn6ok4qUuFwUhkmOXZw9cvbUJkijrJlU3vVnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642083;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=jYxwmk7tKnB2Gt9n0z42HzlFQqeyrUxWnjh2AOwEpgs=;
	b=SxDJtdB104UDH86kCRApSPzyb2INpIhGk3eLPaHzShXHqTY/X/AZZZD1+rE/NRPh65vF
	 /r+c5prn9/qXB50Ol7UKKY5oLAYgvZgr+XHNv5q5fSV9fQkL0yppyczy9skS3i1T5Zdkm
	 CxaXLtFoejFHXqWB1aBzAXwkbw8hRRarJ3L9/JhvahwtD+M0oJQ/IgguZ9ZcKANEZXeUv
	 n+lxIvvTJLDVvr3kz1bl9NnX2wP9oNS+Actvk+wXYF8SNoulkemb94K6eisiezK+ryTjD
	 hdP2iOhfTZFCN/7rrGiPhYf+A0dUme+HIZzGfKZK81I4ExIWHW371nY0dJEC7IlGmFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC589606A684
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 14:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC589606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-595b3f5481bso1760162b6e.2
        for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 06:48:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798642082; x=1799246882;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jYxwmk7tKnB2Gt9n0z42HzlFQqeyrUxWnjh2AOwEpgs=;
        b=xf3YD88oRX0hZmF9waslY+GN6bHTLfwJAX1KURtD2m8djj53torbiXPz0fRvPhXhpR
         QSSHWBrlc1B3mbLKHJx2nMDR2xgPGCH/ao2F2ZXE7JcuRkammry1PHDM/EGJN2/jw0ub
         GVXfvFH1Uk7AQkxLCITbOYmkMqTDUQD1Or2WyUo0S8zqNywvQjk0zsmZCGws6tutFt6f
         dSAfOUVdAgD+rg/bW8+nF9DaRuwfXBOiEI7lMnQD4m1ah0Hm11+XC7EBToBmGwZp+mH8
         Yubyp0K+PtcMlVusDdYkiGH3u1ncSZMserFRPLZzkTl9592iq1j/10EvR4EO/F+LDP+r
         WI0g==
X-Forwarded-Encrypted: i=1; AL+hErHMBK+6/cOYSf/9Fc9DhwrW51qKY73Mx8mRB+FZELTdbtVcUZ4rllqjhlXymQUcdj3w65lmEYc+ebFz@vger.kernel.org
X-Gm-Message-State: AB4q+uF6WnLgsEZjuINcma8aEgjQ/Y02Ux2rqOBbs9zt4JhOl1Puw96q
	4Jj1f3ZVlOffdeQa4j9fp2twFBTYQ6L7Kk0cKMqrVwd/1rOzQxqhKAmoq5AfLos6piZvAgmo4oj
	O+ZRPPY8uCn41UcOT1gZZ9vwU+aKyf4wj02Vo9qfis8zHhMkDPlh1etnFb4I=
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:670d:b0:586:59a8:f47d with SMTP id
 5614622812f47-5899d3b1b44mr22307687b6e.39.1798642081858; Wed, 30 Dec 2026
 06:48:01 -0800 (PST)
Date: Wed, 30 Dec 2026 06:48:01 -0800
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b3519a1.00b9346b.be1cf.0774.GAE@google.com>
Subject: [syzbot ci] Re: quota: fix dquot lookup and acquisition against freezing
From: syzbot ci <syzbot+cif7de03378082d3a2@syzkaller.appspotmail.com>
To: adilger.kernel@dilger.ca, akpm@linux-foundation.org, 
	baolin.wang@linux.alibaba.com, chao@kernel.org, david@kernel.org, 
	hch@infradead.org, heming.zhao@suse.com, hughd@google.com, jack@suse.cz, 
	jaegeuk@kernel.org, jfs-discussion@lists.sourceforge.net, jlbec@evilplan.org, 
	joseph.qi@linux.alibaba.com, linux-ext4@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net, linux-fsdevel@vger.kernel.org, 
	linux-mm@kvack.org, mark@fasheh.com, ocfs2-devel@lists.linux.dev, 
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, shaggy@kernel.org, 
	tytso@mit.edu, viro@zeniv.linux.org.uk, yebin@huaweicloud.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v4] quota: fix dquot lookup and acquisition against freezing
https://lore.kernel.org/all/20261223115636.275396-1-yebin@huaweicloud.com
* [PATCH v4 01/12] quota: pass read-only flag to ->acquire_dquot()
* [PATCH v4 02/12] shmem: support read-only dquot lookup
* [PATCH v4 03/12] ext4: use read-only dquot lookup in ext4_statfs_project()
* [PATCH v4 04/12] f2fs: use read-only dquot lookup in f2fs_statfs_project()
* [PATCH v4 05/12] f2fs: protect dquot acquisition against freezing
* [PATCH v4 06/12] quota: serialize dq_dqb initialization in qtree_read_dquot()
* [PATCH v4 07/12] ocfs2: support read-only dquot lookup in ->acquire_dquot()
* [PATCH v4 08/12] jfs: protect dquot acquisition against freezing
* [PATCH v4 09/12] ext2: protect dquot acquisition against freezing
* [PATCH v4 10/12] quota: use read-only dquot lookup for quota queries
* [PATCH v4 11/12] quota: wait for thaw for Q_SYNC
* [PATCH v4 12/12] ext4: protect ext4_acquire_dquot against freezing

and found the following issue:
possible deadlock in jbd2_log_wait_commit

Full report is available here:
https://ci.syzbot.org/series/326f28fa-0a33-4d4f-a4ff-646f89fb3fda

***

possible deadlock in jbd2_log_wait_commit

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm.git
base:      1d13ac1521613f14596217d28de93389b3cd2924
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/858c866c-95f8-4bdb-8439-9866d36ec28a/config

loop5: detected capacity change from 0 to 4096
EXT4-fs warning (device sda1): verify_group_input:180: Cannot read last block (266218)
======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz.5.3996/6913 is trying to acquire lock:
ffff88810f858950 (jbd2_handle){++++}-{0:0}, at: jbd2_log_wait_commit+0x16c/0x4d0

but task is already holding lock:
ffff88810f858168 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_lock_updates+0x2cc/0x370

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #5 (&journal->j_barrier){+.+.}-{4:4}:
       __mutex_lock+0x197/0x15a0
       jbd2_journal_lock_updates+0x2cc/0x370
       __ocfs2_flush_truncate_log+0x2b3/0x1230
       ocfs2_flush_truncate_log+0x4f/0x70
       ocfs2_sync_fs+0x11c/0x340
       sync_filesystem+0x21c/0x280
       generic_shutdown_super+0x7a/0x2d0
       kill_block_super+0x44/0xa0
       deactivate_locked_super+0xbe/0x110
       cleanup_mnt+0x204/0x2a0
       task_work_run+0x1d9/0x260
       exit_to_user_mode_loop+0x204/0x770
       do_syscall_64+0x336/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #4 (&ocfs2_sysfile_lock_key[TRUNCATE_LOG_SYSTEM_INODE]){+.+.}-{4:4}:
       down_write+0x91/0x200
       ocfs2_xattr_set+0xc96/0x13f0
       __vfs_setxattr+0x507/0x560
       __vfs_setxattr_noperm+0x12a/0x660
       vfs_setxattr+0x151/0x370
       ovl_get_workdir+0xd29/0x1ac0
       ovl_fill_super+0x1a89/0x4d60
       get_tree_nodev+0xbe/0x150
       vfs_get_tree+0x92/0x2a0
       do_new_mount+0x319/0xc10
       __se_sys_mount+0x31d/0x420
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #3 (&ocfs2_quota_ip_alloc_sem_key){++++}-{4:4}:
       down_read+0x45/0x320
       ocfs2_lock_global_qf+0x260/0x400
       ocfs2_acquire_dquot+0x2ad/0xd80
       __dqget+0x7a9/0xcd0
       dquot_get_next_dqblk+0xb7/0x150
       quota_getnextquota+0x2d7/0x4e0
       __se_sys_quotactl+0x703/0x820
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #2 (&dquot->dq_lock){+.+.}-{4:4}:
       __mutex_lock+0x197/0x15a0
       __dqget+0x706/0xcd0
       dquot_transfer+0x446/0x660
       ext4_setattr+0x8be/0x1550
       notify_change+0xd76/0x10a0
       chown_common+0x45e/0x6e0
       ksys_fchown+0xe9/0x160
       __x64_sys_fchown+0x7a/0x90
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #1 (&ei->xattr_sem){++++}-{4:4}:
       down_write+0x91/0x200
       ext4_xattr_set_handle+0x198/0x15f0
       ext4_xattr_set+0x257/0x340
       __vfs_setxattr+0x507/0x560
       __vfs_setxattr_noperm+0x12a/0x660
       vfs_setxattr+0x151/0x370
       file_setxattr+0x1d9/0x2b0
       __se_sys_fsetxattr+0x331/0x370
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (jbd2_handle){++++}-{0:0}:
       __lock_acquire+0x164c/0x2de0
       lock_acquire+0x115/0x350
       jbd2_log_wait_commit+0x182/0x4d0
       jbd2_journal_flush+0x224/0xd40
       ext4_ioctl_group_add+0x231/0x430
       ext4_ioctl+0x2286/0x4ba0
       __se_sys_ioctl+0xfc/0x170
       do_syscall_64+0x171/0x540
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  jbd2_handle --> &ocfs2_sysfile_lock_key[TRUNCATE_LOG_SYSTEM_INODE] --> &journal->j_barrier

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(&journal->j_barrier);
                               lock(&ocfs2_sysfile_lock_key[TRUNCATE_LOG_SYSTEM_INODE]);
                               lock(&journal->j_barrier);
  lock(jbd2_handle);

 *** DEADLOCK ***

locks held by syz.5.3996/6913: 2, on CPU#0:
 #0: ffff88810f842478 (sb_writers#4){.+.+}-{0:0}, at: mnt_want_write_file+0x60/0x250
 #1: ffff88810f858168 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_lock_updates+0x2cc/0x370

stack backtrace:
CPU: 0 UID: 0 PID: 6913 Comm: syz.5.3996 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 print_circular_bug+0x2e2/0x300
 check_noncircular+0x12f/0x150
 __lock_acquire+0x164c/0x2de0
 lock_acquire+0x115/0x350
 jbd2_log_wait_commit+0x182/0x4d0
 jbd2_journal_flush+0x224/0xd40
 ext4_ioctl_group_add+0x231/0x430
 ext4_ioctl+0x2286/0x4ba0
 __se_sys_ioctl+0xfc/0x170
 do_syscall_64+0x171/0x540
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7ff1af5a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ff1b0464028 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007ff1af835fa0 RCX: 00007ff1af5a9c99
RDX: 0000200000000300 RSI: 0000000040286608 RDI: 0000000000000003
RBP: 00007ff1af63b203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007ff1af836038 R14: 00007ff1af835fa0 R15: 00007ffed5d56418
 </TASK>
kcov: kcov_task_exit: t = ffff88810e3d9e40, kcov->t = ffff88810e3d9e40


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
