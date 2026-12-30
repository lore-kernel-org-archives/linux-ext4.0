Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589138;
	b=SOZm/k/qnAeIadRa5tNtr16E4MMzwGAjLtMXPEc0L/w7PEyYrlHkrUHcphXfvAjhqwJs
	 HVdqPSLMz/EGvMlLy4+c9RUUWBv5jIhtQAxqp6mrIE04wa25LQGLmjTTWolN13CEcWIdG
	 aul49eQvVwRwodbp1eNZMivBigoyFcP5/nMDgVx2km5DmrUrLA6+8q5IdOHmUu04luxzo
	 2tQ1P+E2rZSC8uAYltQpyU2+0hNqV8SFjdG1puWHxmLhPtrQIpdlKmi3T65Qz8Adfh+Zd
	 266Ikjr8mTDMYeN/JYkj6qC0MzNl5jJV9EBEKEWABWqBS7+54CdA7LpOH8rfRwmG6NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589138;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=1+vvCcwRiRhskCLUDvfADDNntL6xK6PrtD+Lr3LdL6E=;
	b=Z5XgZx9TphaE7aDlmnCpcpzT6LqZDADEwNy+doeQ5MW+kXQISSpMt2vn4/Jvc7d6SNxH
	 am5hw0sy5sjmjasAe48pH44NS4G4jViicqDTahM9wmdoFv5M5uuyqVDyXVgNcAGJlhuIB
	 Ukk9NjNHNEBxIwT4gSOP+d0tV93q/CXG40qd6Xk34C295mniP94UnZgCfGrTMKRt1uji5
	 mx5LJ8a8px/gvKUlKB9ml6g/jvLMLRGI6uQTc/u3rMJruCW469SFrYOhm1U5AyDZt8Uru
	 oKHHqA78WMwMr+9NcrMWOCSvZ9C9ecgFeeGvi9cpQWQn2004TxQp6hQsRAm8wqa6HfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F738606A683
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 00:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F738606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-58b2e1bbb7aso2403265b6e.1
        for <linux-ext4@vger.kernel.org>; Tue, 29 Dec 2026 16:05:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798589137; x=1799193937;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+vvCcwRiRhskCLUDvfADDNntL6xK6PrtD+Lr3LdL6E=;
        b=nOL1ttsEZXGCOtbK//dFEJQm2CPlr4sTehpBdgqF/1ScQzGDicxAdV5XzN2ts8NuwH
         LW/bq4kbj7PVjij2nBh28DfE18q/rKOt/9NOkUYvxNDI9xW+eRWjsqGUJmwX5WvahFtT
         36ju8jqq20Xra5UpR+5hK3bb8z4YOaQcXzq6SZwe6ux5wVNhrhNKbqSqOQpFPKOwXAOR
         C8DpvNNPEx3uRvUSF4qE6vWJj8p9D03/HXiGIy/cAvJIBfHkorzqy9r/UoBmiH6rFL8U
         Rz6YIhntljFayCwgnbRe2D9Uhoq+Qo+b83N9qXdXirDTdJK9Qq+udjax1g+pO+PVoSNz
         YGtg==
X-Forwarded-Encrypted: i=1; AL+hErGfi7PLlviJe6Iyd/xWBkKpFrnIk8smB5Xz/ww4oKxB6c6FwuK4VT3Q0mwJ5Kz5+VjoZMSMf3P/Cxz3@vger.kernel.org
X-Gm-Message-State: AB4q+uG/rHFqMLeWAUuIqumLAgqHw+tOKeyAdKScEzSLuNp1vrn6/dKd
	RB3uwuZ39DNd4LHghjuOybRbhtLX8ml7I3VBEPn2LdDHu4aywagQ7CWnxV3jAAASp5hewFTOOg3
	m0AOCw6wOiFgMb0Pdqu+XYD0ln7wOUuv/UuFwSsnSO1CvoP372z/S6hdvbqQ=
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c2ca:b0:588:9171:c74a with SMTP id
 5614622812f47-589a2f42e0cmr21825862b6e.36.1798589137480; Tue, 29 Dec 2026
 16:05:37 -0800 (PST)
Date: Tue, 29 Dec 2026 16:05:37 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b344ad1.be6d0952.1f44bd.0023.GAE@google.com>
Subject: [syzbot] [arch?] [kvm?] BUG: soft lockup in sys_mount (2)
From: syzbot <syzbot+925ec48073c550eedcaf@syzkaller.appspotmail.com>
To: jack@suse.cz, kvm@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com, tytso@mit.edu
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git for-kernelci
console output: https://syzkaller.appspot.com/x/log.txt?x=10f91839580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=17a56a55036ef4ac
dashboard link: https://syzkaller.appspot.com/bug?extid=925ec48073c550eedcaf
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/e592b7e2107f/disk-9c9253b2.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/194ce61e5e54/vmlinux-9c9253b2.xz
kernel image: https://storage.googleapis.com/syzbot-assets/17c20f101264/Image-9c9253b2.gz.xz

AI-generated root cause summary:
CPU 0 triggered a softlockup report immediately upon re-enabling interrupts at
raw_local_irq_restore(flags) in lock_acquire() (called via fast_dput() from
do_lock_mount()), while CPU 1 was waiting in csd_lock_wait() for CPU 0 to
acknowledge a kick_all_cpus_sync() IPI from KFENCE's toggle_allocation_gate().
Inspection of do_lock_mount() and fast_dput() shows no deadlock, preemption
leak, or uninterruptible loop (and CONFIG_DEBUG_ATOMIC_SLEEP=y would have caught
invalid atomic context in dput()'s might_sleep()). Thus, the 29-second stall
while IRQs were disabled inside lock_acquire() is attributable to
lockdep/sanitizer execution combined with likely hypervisor vCPU preemption on
arm64 GCE, where kvm_check_and_clear_guest_paused() is an unimplemented stub
returning false.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=925ec48073c550eedcaf

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+925ec48073c550eedcaf@syzkaller.appspotmail.com

watchdog: BUG: soft lockup - CPU#0 stuck for 69s! [syz.5.782:12036]
Modules linked in:
irq event stamp: 1181
hardirqs last  enabled at (1181): [<ffff8000869b3a10>] __raw_spin_unlock_irqrestore include/linux/spinlock_api_smp.h:210 [inline]
hardirqs last  enabled at (1181): [<ffff8000869b3a10>] _raw_spin_unlock_irqrestore+0x38/0x98 kernel/locking/spinlock.c:221
hardirqs last disabled at (1180): [<ffff8000869b3654>] __raw_spin_lock_irqsave include/linux/spinlock_api_smp.h:153 [inline]
hardirqs last disabled at (1180): [<ffff8000869b3654>] _raw_spin_lock_irqsave+0x2c/0x7c kernel/locking/spinlock.c:181
softirqs last  enabled at (1060): [<ffff80008013ab20>] local_bh_enable include/linux/bottom_half.h:33 [inline]
softirqs last  enabled at (1060): [<ffff80008013ab20>] put_cpu_fpsimd_context arch/arm64/kernel/fpsimd.c:251 [inline]
softirqs last  enabled at (1060): [<ffff80008013ab20>] fpsimd_restore_current_state+0x39c/0x9c8 arch/arm64/kernel/fpsimd.c:1780
softirqs last disabled at (1058): [<ffff80008013a7c8>] local_bh_disable include/linux/bottom_half.h:20 [inline]
softirqs last disabled at (1058): [<ffff80008013a7c8>] get_cpu_fpsimd_context arch/arm64/kernel/fpsimd.c:234 [inline]
softirqs last disabled at (1058): [<ffff80008013a7c8>] fpsimd_restore_current_state+0x44/0x9c8 arch/arm64/kernel/fpsimd.c:1773
CPU: 0 UID: 0 PID: 12036 Comm: syz.5.782 Not tainted syzkaller #0 PREEMPT 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
pstate: 63400005 (nZCv daif +PAN -UAO +TCO +DIT -SSBS BTYPE=--)
pc : lock_acquire+0x168/0x320 arch/arm64/include/asm/irqflags.h:-1
lr : lockdep_recursion_finish kernel/locking/lockdep.c:470 [inline]
lr : lock_acquire+0x148/0x320 kernel/locking/lockdep.c:5945
sp : ffff8000963e6dd0
x29: ffff8000963e6e20 x28: 0000000000000000 x27: ffff0000f7c69d80
x26: ffff800089894338 x25: 0000000000000000 x24: 0000000000000001
x23: 0000000000000000 x22: ffff0000d4660740 x21: ffff8000811c379c
x20: 0000000000000000 x19: 0000000000000000 x18: 00000000ffffffff
x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000000
x14: 00000000000e68fc x13: 0000000000000001 x12: 0000000000000003
x11: 0000000000000000 x10: 0000000000000003 x9 : 0000000000000000
x8 : 00000000000000c0 x7 : 0000000000000000 x6 : ffff8000804a39ac
x5 : 0000000000000000 x4 : 0000000000000000 x3 : ffff8000804b386c
x2 : 0000000100000002 x1 : ffff0000f7c69d80 x0 : 0000000000000000
dump_backtrace(regs = 000000003a7f3915 tsk = 0000000000000000)
Call trace:
 __daif_local_irq_restore arch/arm64/include/asm/irqflags.h:175 [inline] (P)
 arch_local_irq_restore arch/arm64/include/asm/irqflags.h:195 [inline] (P)
 lock_acquire+0x168/0x320 kernel/locking/lockdep.c:5946 (P)
 __raw_spin_lock include/linux/spinlock_api_smp.h:190 [inline]
 _raw_spin_lock+0x48/0x60 kernel/locking/spinlock.c:173
 spin_lock include/linux/spinlock.h:347 [inline]
 do_get_write_access+0x904/0x1308 fs/jbd2/transaction.c:1054
 jbd2_journal_get_write_access+0x1d8/0x214 fs/jbd2/transaction.c:1263
 __ext4_journal_get_write_access+0x84/0x2dc fs/ext4/ext4_jbd2.c:265
 __ext4_new_inode+0xf74/0x3368 fs/ext4/ialloc.c:1173
 ext4_mkdir+0x328/0x9a8 fs/ext4/namei.c:2868
 vfs_mkdir+0x2ec/0x4cc fs/namei.c:5428
 ovl_do_mkdir fs/overlayfs/overlayfs.h:267 [inline]
 ovl_workdir_create+0x2ec/0x6e4 fs/overlayfs/super.c:366
 ovl_make_workdir fs/overlayfs/super.c:718 [inline]
 ovl_get_workdir+0x298/0x1340 fs/overlayfs/super.c:878
 ovl_fill_super_creds fs/overlayfs/super.c:1513 [inline]
 ovl_fill_super+0x1170/0x3730 fs/overlayfs/super.c:1637
 get_tree_super+0xb8/0x148 fs/super.c:1360
 get_tree_nodev+0x2c/0x3c fs/super.c:1380
 ovl_get_tree+0x28/0x38 fs/overlayfs/params.c:747
 vfs_get_tree+0x90/0x28c fs/super.c:1881
 fc_mount+0x24/0xac fs/namespace.c:1282
 do_new_mount_fc fs/namespace.c:3910 [inline]
 do_new_mount+0x2a4/0x538 fs/namespace.c:3986
 path_mount+0x5f0/0xa88 fs/namespace.c:4337
 do_mount+0xe8/0x148 fs/namespace.c:4350
 __do_sys_mount fs/namespace.c:4563 [inline]
 __se_sys_mount fs/namespace.c:4540 [inline]
 __arm64_sys_mount+0x33c/0x388 fs/namespace.c:4540
 __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
 invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
 el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
 do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
 el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
 el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606
Sending NMI from CPU 0 to CPUs 1:
NMI backtrace for cpu 1
CPU: 1 UID: 0 PID: 12041 Comm: syz-executor Not tainted syzkaller #0 PREEMPT 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
pstate: 83400005 (Nzcv daif +PAN -UAO +TCO +DIT -SSBS BTYPE=--)
pc : __sanitizer_cov_trace_const_cmp8+0x24/0x30 kernel/kcov.c:337
lr : __sanitizer_cov_trace_const_cmp8+0x24/0x30 kernel/kcov.c:335
sp : ffff800096027170
x29: ffff800096027170 x28: fffffdffc38c7880 x27: fffffdffc38c7880
x26: 0010000000000001 x25: fffffdffc38c7880 x24: 0000ffffb05d4000
x23: dfff800000000000 x22: 00e00001231e2fc3 x21: ffff800096027640
x20: 0000000000000000 x19: 05ffc00000020028 x18: ffff8001235c3000
x17: ffff0001ace733d2 x16: ffff0000c97f3b14 x15: 00000000000000f6
x14: fffffffffffffff5 x13: 0000000000000001 x12: 0000000000000000
x11: 0000000000000000 x10: ffff8000960270c0 x9 : 0000000000000000
x8 : 0000000000000000 x7 : 0000000000000000 x6 : ffff800080cbad38
x5 : 0000000000000000 x4 : 0000000000000000 x3 : ffff800080a87f98
x2 : 0000000000000000 x1 : ffff0000c97f3b00 x0 : 0000000000000000
dump_backtrace(regs = 00000000ab8c009f tsk = 0000000000000000)
Call trace:
 __sanitizer_cov_trace_const_cmp8+0x24/0x30 kernel/kcov.c:335 (P)
 generic_test_bit include/asm-generic/bitops/generic-non-atomic.h:128 [inline]
 folio_test_head include/linux/page-flags.h:848 [inline]
 folio_test_large include/linux/page-flags.h:869 [inline]
 folio_mapcount include/linux/mm.h:2095 [inline]
 zap_present_folio_ptes mm/memory.c:1783 [inline]
 zap_present_ptes mm/memory.c:1839 [inline]
 do_zap_pte_range mm/memory.c:1941 [inline]
 zap_pte_range mm/memory.c:2043 [inline]
 zap_pmd_range mm/memory.c:2134 [inline]
 zap_pud_range mm/memory.c:2162 [inline]
 zap_p4d_range mm/memory.c:2183 [inline]
 __zap_vma_range+0x1a7c/0x42fc mm/memory.c:2223
 unmap_vmas+0x2e0/0x43c mm/memory.c:2292
 exit_mmap+0x1e8/0x9e0 mm/mmap.c:1315
 __mmput+0xe0/0x2e8 kernel/fork.c:1192
 mmput+0x70/0xa8 kernel/fork.c:1215
 exit_mm+0x13c/0x1f0 kernel/exit.c:586
 do_exit+0x518/0x1a64 kernel/exit.c:967
 do_group_exit+0x198/0x238 kernel/exit.c:1123
 get_signal+0x104c/0x1130 kernel/signal.c:3113
 arch_do_signal_or_restart+0x288/0x444c arch/arm64/kernel/signal.c:1646
 __exit_to_user_mode_loop kernel/entry/common.c:66 [inline]
 exit_to_user_mode_loop+0x70/0x17c kernel/entry/common.c:101
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [inline]
 arm64_syscall_exit_to_user_mode arch/arm64/kernel/entry-common.c:147 [inline]
 el0_svc+0x12c/0x1d8 arch/arm64/kernel/entry-common.c:798
 el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
