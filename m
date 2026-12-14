Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209025;
	b=4DGoXuAAKjqwhDCTwa2yKB9/EDkw8OpQKV6p41XEdESb2OFaI4B1dw8WBRUMTo0irdAD
	 TzLAr6GOMZQXbOmKZguEG7nIn/O+J77a+LlGJjA9Bt4TKZSDYYxsnFqqDb3NQVHLjNyCO
	 Jn8eDrkAMNWoEKXq23LZkUwBCCIODQFJgLXI1XZEQR4UU1bM7cAjVVzvKlOeVKPvI+VzZ
	 CwdIQLfADWnTv0qops9Df1pt49UmYgLyJmcNTZ2w0d+RXRuhSwLgI4KPhBEj99F7ln7Tk
	 Gjd9gua+kHjzNMdcajyayS1RQyK389rWM8ZwydT1AXvPcRDDAkvtOqLcgSquoHXh2Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209025;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=Jl6IoivLeI4YBbFeJKU969wMVukd0P9bQzMLHRZemUg=;
	b=Mb23f0+G127jm9UDQ8S7u2qQ6hmJl+K8r6uwwrz5DQ2vK7xoXiuVToQGnOmrvnv97qDW
	 JsmZ1/TQOpxIIzlqeamaypv1a1JJog9krMdoRodFj3FCXgPJGIpdOTDsKbCrHP3mScuuR
	 6JJfnipLKrWc+AYlZfcfCFoqCRhJg8OAA6uZyQDJF0lOF15DYAI6rqKxIrOylqKcQ1iHJ
	 ctTIK1aQ0sMxuH4V0XsagH34bjcO+YTuNUQ0DLW0NFdh5TI6/zoHrCbG4dtZiiAaxQTtd
	 NLV3UBScc1MXhqTIWdGuOZtxgaPXncVAAqJBzXPFdGr3Ep9uiOMHWsJ4/hIKKZsjSTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A6E0606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 00:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A6E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-862990b7bbbso1057667a34.0
        for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 16:43:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797209024; x=1797813824;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jl6IoivLeI4YBbFeJKU969wMVukd0P9bQzMLHRZemUg=;
        b=qZTM2ARKY6C6iIzLrqGny+nJLNsBLgPIkOHmkzw3MdHIDh2FbRQFpAqLzjtQeBvvbF
         kTULw9A2TpEEh5eI3hM5cKMChy7NPxap0Ig0/b8fWG6wxEnmgvdzvCspsT7f79Swx7Qz
         tIvdX6Dn+jZxzcUMcXGCAYOHHbWlekRTtMRPjto1POrcZKHp251Wli4VkQRA1nnAkH1V
         SKB1WzbMIc4xa+Y6MBCRYyd6yUYUJdJu28QfVIRIup4Nv64r3hwKoHimQZe7c6JpHgD+
         O9Ks1GOQzg/fkSroXAzWajd6wHklWoW3h7yOFWJa8ahxQQWl4+iGaWkNwuTsjtqmeZcr
         hOHw==
X-Forwarded-Encrypted: i=1; AL+hErGaRr5kFKYh9Im76deDOvKDb/WVwyVxIzozsl/ZFQl15JBBEAKsmoXjmosJmFcxgJMPgFmh2HN2uTbF@vger.kernel.org
X-Gm-Message-State: APuU4Z/b4FUxRs8FzP41RNzhTIO78xQTQiBtIXjd8dR/LK3H0Ijt3xGY
	X/hk7FfefEmHXhbIltyWGKv4s66L65cHta80qqrDcQaxVWV0QfhBoDQvYI4Aij87TzuWxkCf1RP
	UeqdwfsWs3xpUik41kArCMYX8jajl+bUnStQSZNahh8VOWDrLrqWeyPhxaEc=
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:188a:b0:715:453:c6e2 with SMTP id
 006d021491bc7-71c623b4865mr4975957eaf.33.1797209024109; Sun, 13 Dec 2026
 16:43:44 -0800 (PST)
Date: Sun, 13 Dec 2026 16:43:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1f3bc0.a1cee5ca.f58e.01d5.GAE@google.com>
Subject: [syzbot] [kernel?] KCSAN: data-race in desc_read / prb_reserve_in_last
From: syzbot <syzbot+47fe5759330eb5583183@syzkaller.appspotmail.com>
To: adilger.kernel@dilger.ca, jack@suse.cz, libaokun@linux.alibaba.com, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, syzkaller-bugs@googlegroups.com, 
	tytso@mit.edu, yi.zhang@huawei.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    b3b75d4f18c4 Merge tag 'kbuild-fixes-7.4-3' of git://git.k..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=15fdbd9b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=56904b035e217f5a
dashboard link: https://syzkaller.appspot.com/bug?extid=47fe5759330eb5583183
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/513855350936/disk-b3b75d4f.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/4eeeaac5233e/vmlinux-b3b75d4f.xz
kernel image: https://storage.googleapis.com/syzbot-assets/b2e90a57bad8/bzImage-b3b75d4f.xz

AI-generated root cause summary:
In kernel/printk/printk_ringbuffer.c, desc_read() locklessly copies struct
prb_data_blk_lpos (desc->text_blk_lpos) via plain memcpy() whenever the initial
descriptor state check (desc_read:A) sees a non-reserved state such as
desc_committed. Concurrently, another CPU in prb_reserve_in_last() can reopen
that desc_committed descriptor via desc_reopen_last() (transitioning state_var
back to desc_reserved with the same descriptor ID) and modify
d->text_blk_lpos.next via a plain write in data_realloc() (or both begin and
next in data_alloc()). In addition to the unannotated concurrent accesses
triggering KCSAN, if the writer finalizes the reopened descriptor via
prb_final_commit() before desc_read() re-reads state_var at desc_read:E,
desc_read() sees desc_finalized with the unchanged ID and fails to detect that
text_blk_lpos was modified in between, returning stale or torn block positions.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=47fe5759330eb5583183

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+47fe5759330eb5583183@syzkaller.appspotmail.com

==================================================================
BUG: KCSAN: data-race in desc_read / prb_reserve_in_last

write to 0xffffffff87091ea0 of 8 bytes by interrupt on cpu 0:
 data_realloc kernel/printk/printk_ringbuffer.c:1227 [inline]
 prb_reserve_in_last+0xa0b/0xb50 kernel/printk/printk_ringbuffer.c:1494
 vprintk_store+0x45b/0x910 kernel/printk/printk.c:2328
 vprintk_emit+0x1a4/0x580 kernel/printk/printk.c:2455
 vprintk_default+0x26/0x30 kernel/printk/printk.c:2494
 vprintk+0x1d/0x30 kernel/printk/printk_safe.c:82
 _printk+0x79/0xa0 kernel/printk/printk.c:2504
 print_daily_error_info+0x28a/0x300 fs/ext4/super.c:3829
 call_timer_fn+0x36/0x280 kernel/time/timer.c:1749
 expire_timers kernel/time/timer.c:1800 [inline]
 __run_timers kernel/time/timer.c:2375 [inline]
 __run_timer_base+0x40c/0x610 kernel/time/timer.c:2387
 run_timer_base kernel/time/timer.c:2396 [inline]
 run_timer_softirq+0x31/0x70 kernel/time/timer.c:2406
 handle_softirqs+0x109/0x310 kernel/softirq.c:669
 __do_softirq kernel/softirq.c:703 [inline]
 invoke_softirq kernel/softirq.c:542 [inline]
 __irq_exit_rcu+0x40/0xf0 kernel/softirq.c:786
 instr_sysvec_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1062 [inline]
 sysvec_apic_timer_interrupt+0x74/0x80 arch/x86/kernel/apic/apic.c:1062
 asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idtentry.h:674
 __sanitizer_cov_trace_pc+0x5e/0x80 kernel/kcov.c:228
 xas_find+0x3de/0x3f0 lib/xarray.c:1435
 find_get_entry mm/filemap.c:2114 [inline]
 find_lock_entries+0xd4/0x5d0 mm/filemap.c:2218
 shmem_undo_range+0x1dd/0xd10 mm/shmem.c:1382
 shmem_truncate_range mm/shmem.c:1536 [inline]
 shmem_evict_inode+0x140/0x500 mm/shmem.c:1680
 evict+0x301/0x570 fs/inode.c:829
 iput_final fs/inode.c:2036 [inline]
 iput+0x44f/0x5d0 fs/inode.c:2085
 dentry_unlink_inode+0x29a/0x2b0 fs/dcache.c:510
 dentry_kill+0x135/0x4f0 fs/dcache.c:857
 finish_dput+0x16/0x1d0 fs/dcache.c:1032
 dput+0x43/0x50 fs/dcache.c:1073
 __fput+0x45c/0x660 fs/file_table.c:520
 fput_close_sync+0xd5/0x1d0 fs/file_table.c:618
 filp_close_sync fs/open.c:1574 [inline]
 __do_sys_close fs/open.c:1597 [inline]
 __se_sys_close fs/open.c:1584 [inline]
 __x64_sys_close+0x55/0xf0 fs/open.c:1584
 x64_sys_call+0x812/0x2550 arch/x86/include/generated/asm/syscalls_64.h:4
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

read to 0xffffffff87091e98 of 16 bytes by task 3001 on cpu 1:
 desc_read+0xfe/0x220 kernel/printk/printk_ringbuffer.c:495
 desc_read_finalized_seq kernel/printk/printk_ringbuffer.c:1930 [inline]
 prb_read kernel/printk/printk_ringbuffer.c:1978 [inline]
 _prb_read_valid+0x125/0x610 kernel/printk/printk_ringbuffer.c:2168
 prb_read_valid+0x3c/0x60 kernel/printk/printk_ringbuffer.c:2240
 syslog_print+0x104/0x550 kernel/printk/printk.c:1612
 do_syslog+0x52b/0x7f0 kernel/printk/printk.c:1763
 __do_sys_syslog kernel/printk/printk.c:1855 [inline]
 __se_sys_syslog kernel/printk/printk.c:1853 [inline]
 __x64_sys_syslog+0x41/0x50 kernel/printk/printk.c:1853
 x64_sys_call+0x1d36/0x2550 arch/x86/include/generated/asm/syscalls_64.h:104
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 3001 Comm: klogd Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
==================================================================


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
