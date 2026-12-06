Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588855;
	b=XfJLtV0CWPi4fQHkwkZ5E/WIqfYUWQsWfVsMMKH52AQy/UXBkOB9MtbDP5Tg0Dt4W7nT
	 0imkF1LhK68vlT4b3w2PnXGo74LkLrHrQkJQKwf+j1w6uMqdbqvGhrTqbLydQx9vIjyIL
	 t1W69yhaNn4SFKM8s0cxDU3MAd7uQ7rr/9THzz6Bc64xIcRJF7AZ+mp2WaE5kMGYuCxD7
	 sM7z11LjFS50beODqnOGl9FQHFW/nS/531qgHgy9Syob5t7ka1GtEAF/qtaIkNODb3o6z
	 cL/WMW7+xyHyL1ejGWADbWlg0/wQytpvscsiKXWvFMKUOJATdEBScQUyJGRMThICUBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588855;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=M0Dle4QGic/HNASB7nfHIgDbPRDV2kiURN9sE7Emj+o=;
	b=k7S3USvN9uhJWOx4h83qWeklSuc6hnTznGgUGO97KhgbHKcNDdNPA/qVaGzK50jh3z+7
	 +O7LcwzvRB+y86NuAr20RV6Jec32g3EhLWXQgnp/GYrwoUWoqDAG/hCbomx0vARdkggPK
	 PGD4xrWKzeIlJXRfIg+eafdXVKL6qklvv1zfxIO+j0qaEIhblpNbwm/P72biscBaxdfY3
	 PmjyJC8e0j4C7Hi1MCkUhzUs1pSk9vowHvT683pOjY2uMehdgxa+7m5mFqdCydmGdaGUu
	 3OM3K5Id6BoQxOsWfThrIw8oEOJk1Rjs5T/Zt+0+rlTK/KbM7YoLoko0DblJ1cMzMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6762F606A31F
	for <linux-ext4@vger.kernel.org>; Sun,  6 Dec 2026 20:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6762F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-5725b4210ffso1089789b6e.1
        for <linux-ext4@vger.kernel.org>; Sun, 06 Dec 2026 12:27:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588854; x=1797193654;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M0Dle4QGic/HNASB7nfHIgDbPRDV2kiURN9sE7Emj+o=;
        b=viZY5sAfHuBSOHVuBGIluiOHQ3isMtTgMMHH9SZxsHJW6+11iKtFKg4raWXvnLKLEf
         zITR6YfWoMD2L1f/HnVSWFVwg03GoqTGiN5+YCFMd86GN1RGQa/3uFRG+co0XDuoeTfL
         VcG+ZKQEQKq28daUNBr1h45WSG8tXHrIDU/hEMrHnFvyImjju6Hh1Z5GCqkWxRg8RYNx
         bf21qDgNMzXoctBgcZ1vE6tVefDts51OKA9gk5BmW23u4gEj7EQCUPlX7EH6ieVz2Nx8
         kuRuJ7D68o3+kaQ6uq6LZrrn+iTa42Zx7Z4oC7CJfGlrS3kqR+YscJtH80rleacgbnOP
         /2YA==
X-Forwarded-Encrypted: i=1; AL+hErHa3ZdPBiRjDgyh8+MKkRsI99GGOdgp4EFePNtfD/azSGyOkSdinwUUI2rd6eA/m0IafSN2CAj72dtS@vger.kernel.org
X-Gm-Message-State: APuU4Z/sp7myMdc5k2aGefenF+kmFkoky49XoIgrz+GBUephk0vlQWuq
	jgKDyeWjKXM8rlS9loa4Y/EmVcG3dU1pFybEi+MA7iqivwbihRpI28EnyAMWg79832k3n+3DstE
	WmmtO7VESGKwAnVPl1zl8512LA9wEu3W7So7889M8m7e4HzxFlKHhsaQHys4=
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4fe3:b0:572:a102:ad54 with SMTP id
 5614622812f47-57f207c2100mr8675219b6e.40.1796588853815; Sun, 06 Dec 2026
 12:27:33 -0800 (PST)
Date: Sun, 06 Dec 2026 12:27:33 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b15c535.5bcce40b.3b9993.0091.GAE@google.com>
Subject: [syzbot] [ext4?] WARNING in ext4_destroy_inode
From: syzbot <syzbot+dff60cf055441c35f817@syzkaller.appspotmail.com>
To: adilger.kernel@dilger.ca, jack@suse.cz, libaokun@linux.alibaba.com, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, syzkaller-bugs@googlegroups.com, 
	tytso@mit.edu, yi.zhang@huawei.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git for-kernelci
console output: https://syzkaller.appspot.com/x/log.txt?x=173d5553580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=8a2c451d0965145f
dashboard link: https://syzkaller.appspot.com/bug?extid=dff60cf055441c35f817
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=11600dd9580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=148b6fbd580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/e592b7e2107f/disk-9c9253b2.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/194ce61e5e54/vmlinux-9c9253b2.xz
kernel image: https://storage.googleapis.com/syzbot-assets/17c20f101264/Image-9c9253b2.gz.xz
mounted in repro #1: https://storage.googleapis.com/syzbot-assets/4aae716f4aa6/mount_0.gz
  fsck result: OK (log: https://syzkaller.appspot.com/x/fsck.log?x=12600dd9580000)
mounted in repro #2: https://storage.googleapis.com/syzbot-assets/6ed5410c95d0/mount_9.gz
  fsck result: OK (log: https://syzkaller.appspot.com/x/fsck.log?x=16600dd9580000)

The issue was bisected by AI to:

commit 8c4f6e3376348fc3162eed86a05b933921c8f9ed
Author: Zhang Yi <yi.zhang@huawei.com>
Date:   Fri Oct 9 10:38:31 2026 +0000

    ext4: introduce a mount option for iomap buffered I/O path

reasoning:      https://syzkaller.appspot.com/ai_job?id=eca24105-be0c-4982-ad26-6a0b0ceb9345

AI-generated root cause summary:
In ext4's iomap buffered I/O path, ext4_block_zero_eof() zeroes the tail of the
EOF block before i_size is extended and unlocks the folio before calling
ext4_iomap_mark_disksize_pending(). If writeback cleans that EOF block during
this gap (without advancing i_disksize because i_size is still unextended) and
another block in the same multi-block folio is dirtied (e.g. via concurrent
ext4_page_mkwrite(), which does not take inode_lock),
ext4_iomap_mark_disksize_pending() checks folio-wide folio_test_dirty(folio)
instead of the sub-folio dirty state for the EOF block and erroneously sets
EXT4_STATE_DISKSIZE_GROW_PENDING. Subsequent writeback skips the already-clean
EOF block in iomap_folio_state and never submits an
EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO bio to clear the flag, leaving
EXT4_STATE_DISKSIZE_GROW_PENDING set when ext4_destroy_inode() runs during
unmount.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=dff60cf055441c35f817

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+dff60cf055441c35f817@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 8c4f6e337634 ("ext4: introduce a mount option for iomap buffered I/O path")

------------[ cut here ]------------
WARNING: fs/ext4/super.c:1555 at ext4_destroy_inode+0x310/0x3dc fs/ext4/super.c:1554, CPU#0: syz-executor/4866
Modules linked in:
CPU: 0 UID: 0 PID: 4866 Comm: syz-executor Not tainted syzkaller #0 PREEMPT 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
pstate: 83400005 (Nzcv daif +PAN -UAO +TCO +DIT -SSBS BTYPE=--)
pc : ext4_destroy_inode+0x310/0x3dc fs/ext4/super.c:1554
lr : ext4_destroy_inode+0x310/0x3dc fs/ext4/super.c:1554
sp : ffff8000969a7890
x29: ffff8000969a7890 x28: 1ffff0001131f575 x27: 1fffe0001c0fac28
x26: 0000000000000000 x25: 1fffe0001b722081 x24: 1fffe0001c0faba1
x23: 1fffe0001c0fab5e x22: ffff0000e07d5af0 x21: dfff800000000000
x20: 0000c02200080000 x19: ffff0000e07d5ce0 x18: 00000000ffffffff
x17: ffff0001ace4d3c4 x16: ffff0000c54c1d94 x15: 0000000000000000
x14: 0000000000001fef x13: 0000000000000001 x12: ffff80012359d000
x11: ffff0001ace41fc0 x10: ffff8000898a4fc0 x9 : 0000000000000000
x8 : 0000000000000000 x7 : ffff800080e4ae04 x6 : 0000000000000000
x5 : 0000000000000000 x4 : 0000000000000001 x3 : ffff80008118fe48
x2 : 0000800000000000 x1 : ffff0000c54c1d80 x0 : 0000000000000000
Call trace:
 ext4_destroy_inode+0x310/0x3dc fs/ext4/super.c:1554 (P)
 destroy_inode+0xb0/0x148 fs/inode.c:387
 evict+0x610/0x7e4 fs/inode.c:853
 dispose_list+0x10c/0x16c fs/inode.c:871
 evict_inodes+0x4d4/0x528 fs/inode.c:924
 generic_shutdown_super+0xb8/0x2c0 fs/super.c:709
 kill_block_super+0x48/0xa4 fs/super.c:1852
 ext4_kill_sb+0x68/0xa8 fs/ext4/super.c:7638
 deactivate_locked_super+0xcc/0x128 fs/super.c:558
 deactivate_super+0xd4/0xf4 fs/super.c:586
 cleanup_mnt+0x190/0x220 fs/namespace.c:1396
 __cleanup_mnt+0x20/0x30 fs/namespace.c:1403
 task_work_run+0x1cc/0x25c kernel/task_work.c:233
 resume_user_mode_work include/linux/resume_user_mode.h:50 [inline]
 __exit_to_user_mode_loop kernel/entry/common.c:70 [inline]
 exit_to_user_mode_loop+0x10c/0x17c kernel/entry/common.c:101
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [inline]
 arm64_syscall_exit_to_user_mode arch/arm64/kernel/entry-common.c:147 [inline]
 el0_svc+0x12c/0x1d8 arch/arm64/kernel/entry-common.c:798
 el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606
irq event stamp: 146340
hardirqs last  enabled at (146339): [<ffff8000805021c8>] rcu_do_enqueue+0x3a4/0x60c kernel/rcu/tree.c:3203
hardirqs last disabled at (146340): [<ffff80008698d5e0>] el1_brk64+0x20/0x54 arch/arm64/kernel/entry-common.c:484
softirqs last  enabled at (146098): [<ffff8000801383b8>] local_bh_enable include/linux/bottom_half.h:33 [inline]
softirqs last  enabled at (146098): [<ffff8000801383b8>] put_cpu_fpsimd_context arch/arm64/kernel/fpsimd.c:251 [inline]
softirqs last  enabled at (146098): [<ffff8000801383b8>] do_sve_acc+0x3ac/0x56c arch/arm64/kernel/fpsimd.c:1332
softirqs last disabled at (146096): [<ffff800080138110>] local_bh_disable include/linux/bottom_half.h:20 [inline]
softirqs last disabled at (146096): [<ffff800080138110>] get_cpu_fpsimd_context arch/arm64/kernel/fpsimd.c:234 [inline]
softirqs last disabled at (146096): [<ffff800080138110>] do_sve_acc+0x104/0x56c arch/arm64/kernel/fpsimd.c:1307
---[ end trace 0000000000000000 ]---
EXT4-fs (loop0): Inode 13 (000000003e416d41): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (000000007b41a8e3): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000703983d0): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000eaedec55): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (000000006df7eb15): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (0000000033e69312): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000e4f9e2eb): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (0000000087878087): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (000000002360b61d): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000a7f6e14e): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (000000006f4211f1): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000be981c58): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000006d6ef2): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000f7c5d77c): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000ef74fc94): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000bda8e28f): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (000000002bab68a5): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000f86516cf): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (000000000156750b): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000270defaf): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000983f33e2): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (000000002156737a): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (0000000092136ac9): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (0000000047eb3a33): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000693ff681): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (000000004bf00305): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (0000000022940633): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (0000000053526999): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000f6265127): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000a1380624): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000a63b16c2): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000595d994f): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): unmounting filesystem 00000000-0000-0000-0000-000000000000.
EXT4-fs (loop0): Inode 13 (00000000d54ec7c7): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (0000000095192e65): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000007d9ca34f): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000007e2b5841): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000006642d82d): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (0000000077ce9902): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000001ba57376): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000528794c5): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000002b9b28d3): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (0000000067f5b7c6): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000f79a889c): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000001d34e954): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (0000000065a52a61): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000b3597a35): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000c06bc8dc): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000df15e426): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000003bb1b986): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000324d09e0): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000a462179b): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (0000000016a1e20c): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000c2352b48): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000be1b6b6b): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000000bd173b1): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000617fc3ca): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (0000000004fe40ed): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000fc7051ce): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000cc5ca4b1): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000a2655d43): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000009a45faef): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (0000000042f09a5d): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000b713ab32): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000278b224a): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000001a80793f): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000087e28cf): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000001a73e40d): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000005ce60402): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000520ea439): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000d371205d): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000009372f566): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000f34a6993): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000eaedec55): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000c473fd87): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000f2c2b785): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000e91c38d8): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000330d76ce): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000a7f6e14e): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000bda8e28f): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000391b07cb): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000000156750b): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000009113cfff): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (0000000031c8cc50): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000bed59107): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (0000000025cf03c8): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000dbd51dfd): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (000000001e251630): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000561dc243): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (00000000d132beca): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!
EXT4-fs (loop0): Inode 13 (0000000086746b77): EXT4_STATE_DISKSIZE_GROW_PENDING not cleared!


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
