Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798345188;
	b=UZYLClfecwzVmBoa4HiRm6EsRrvOfx35JZSRuCqfie+xYca7sha4buuimUvIvXwlxx+Y
	 8+iMbjw4+9VuUBt88BdcO5EdbpM/zN2huvCAKkBmGfOiCnwk4QRNSJJNYfERY+h86vAvt
	 J8xPw6H8oesAdAGfUArLzSEjnRa6PGAc37gmt3Eg1eHEwh/C1MrbpjbMGGjesuKlA//cH
	 eXEz6wYubAcfRoe+oTiIOr/G+0TBp/P6fjqzDG4/cL1yJ6AH7q0OG+zITw77TawiS+liL
	 7wFBIfCeIXVNLAxdCWQeUNR5qR2nL+C+/H/utcdpRXd4McA4YbUE2mweLRCHNCKxRPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798345188;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=+gk7JbvknzOiwxHSO7HFWzRPjpTeXGGnK0NQchMPxG0=;
	b=o6n/M7f+YwArdZEGGOlSOIyAUizteOgyHE4v7VKr+QcEoapoK8thk070yX9mKhK46eLt
	 uwKBPVBzns5AIfkuEvWKk3gvx2ym0kgqsajxjIIPk+dKvfCNHHF0vaghJyYZ8qoMbZxy4
	 lOx/en2lIu0i4LTMiTD+ezsOO+NAoso53GXVzUOfjBotoIXcfOV9TsRysGT48mkRF/xyl
	 uuo2mFdsw3wnrWrb/USaAbNQRaJo82WBzyxuElDgbtbwvajDkbptLtgpexTQLXnLvP5v1
	 J5191gI3QN/8xTFLld96bAGEcKUzH9fQQqw5grN5FNN5ZubYNkKr8mBQef5H9exMc8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF16D606A31F
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 04:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF16D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-586319a7a83so2051369b6e.0
        for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 20:19:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798345187; x=1798949987;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+gk7JbvknzOiwxHSO7HFWzRPjpTeXGGnK0NQchMPxG0=;
        b=wzAP4BUBJnMq0OlidEoOhR4m0lOtm6ARxPp6V2ARtaRqtaAJ1hCekWWTPYE+DROhE/
         XMjGEiNQT8RJDwzABa32/bJ3M3sc0gJj87auPp8Kfi+nq2mSVO51vqRLZicQkIEsxVwe
         fz6y3ZKb+xAXaq/yuMMRGaZW7/AUfbK0Ji2+t9Sr6N5KRq0PjjKUFEKA1xqtxgYXVdYW
         edxbon6ooGKUhE5+8sTbbeCNoLiqxMgnKIhwBVtHO8PVNJn4UIzYz1NI5sgSudqbTu8e
         TMcja4cOlwSntw8KfoYHUIQF76eK19VwWhrU8Aed/DZl8xCGNlQVefHGaGWtqqdx1/NI
         2keg==
X-Forwarded-Encrypted: i=1; AL+hErHyKYV3DuNvLe9bgKesHPV+/Wm9PEgciI7DGpnetir9+NLNKgq3T7aZvj9CitaSfxjx5xzbzS55JGgG@vger.kernel.org
X-Gm-Message-State: AB4q+uF51qCOc63bec5LTietXGm0krYtiBigla6+BF7KZ689EXh4z+D4
	tbrqnZNKZ//ztPA2h3mCgx6Rz/1+AaWNRvD6t85GCr9RX6EZ5waHm+E8n86LaeyTlatWX0zMPqd
	E4qwSZYKkyygm5Jmpi26IZd3kBW2ejPWDwrZFrQuIBehBrTQDYUi1HKDGZeI=
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c125:b0:4bb:ac05:9ebf with SMTP id
 5614622812f47-589a2727d1cmr13937683b6e.14.1798345186830; Sat, 26 Dec 2026
 20:19:46 -0800 (PST)
Date: Sat, 26 Dec 2026 20:19:46 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b3091e2.61d2ff64.2be1a.001c.GAE@google.com>
Subject: [syzbot] [cxl?] [mm?] [block?] [ext4?] possible deadlock in ksm_memory_callback
From: syzbot <syzbot+e54b606588bcdb7c2e5e@syzkaller.appspotmail.com>
To: ebiggers@kernel.org, hch@lst.de, linux-block@vger.kernel.org, 
	linux-cxl@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, luto@kernel.org, 
	peterz@infradead.org, syzkaller-bugs@googlegroups.com, tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    19ccdec18fd3 Merge tag 'for-v7.5' of git://git.kernel.org/..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=12d0cfb5580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=1f067a19bb108964
dashboard link: https://syzkaller.appspot.com/bug?extid=e54b606588bcdb7c2e5e
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/74d2db904a81/disk-19ccdec1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/94ea5911a390/vmlinux-19ccdec1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/228bb404a446/bzImage-19ccdec1.xz

The issue was bisected by AI to:

commit 5acc6f649a687526bd42c4242098a2582689587b
Author: Eric Biggers <ebiggers@kernel.org>
Date:   Mon Jul 13 02:36:56 2026 +0000

    fscrypt: Always use blk-crypto for contents on block-based filesystems

reasoning:      https://syzkaller.appspot.com/ai_job?id=9096e4b8-d565-4a67-ada2-97fe569fd847

AI-generated root cause summary:
Lockdep detected a 10-lock circular locking dependency connecting
`ksm_thread_mutex` -> `&mm->mmap_lock` -> `mapping.invalidate_lock` ->
`&sbi->s_writepages_rwsem` -> `&mk->mk_sem` -> `tfms_init_lock` ->
`bio_slab_lock` -> `cpu_hotplug_lock` -> `pcp_batch_high_lock` ->
`(memory_chain).rwsem` -> `ksm_thread_mutex`. Key lock-scope inversions include
`offline_pages()` holding `pcp_batch_high_lock` (via `zone_pcp_disable()`)
across `memory_notify(MEM_GOING_OFFLINE, ...)` into `ksm_memory_callback()`,
`bio_put_slab()` holding `bio_slab_lock` across `kmem_cache_destroy()` (which
takes `cpus_read_lock()`), and `ext4_ext_migrate()` holding `s_writepages_rwsem`
for write across `ext4_new_inode()` / `fscrypt_prepare_new_inode()`. Because
`percpu_down_write(&cpu_hotplug_lock)` blocks new readers
(`kmem_cache_destroy()`) while waiting for active readers (`offline_pages()`
holding `cpus_read_lock()` from `mem_hotplug_begin()`), the cycle can produce a
real multi-thread deadlock if the concurrent paths interleave during one-time
`blk_crypto_fallback_init()`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=e54b606588bcdb7c2e5e

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+e54b606588bcdb7c2e5e@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 5acc6f649a68 ("fscrypt: Always use blk-crypto for contents on block-based filesystems")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Tainted: G             L      
------------------------------------------------------
syz.6.2790/18612 is trying to acquire lock:
ffffffff904b4620 (ksm_thread_mutex){+.+.}-{4:4}, at: ksm_memory_callback+0x4e6/0x660 mm/ksm.c:3578

but task is already holding lock:
ffffffff90e5ea48 ((memory_chain).rwsem){++++}-{4:4}, at: blocking_notifier_call_chain+0x54/0x90 kernel/notifier.c:484

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #9 ((memory_chain).rwsem){++++}-{4:4}:
       down_read+0x45/0x320 kernel/locking/rwsem.c:1584
       blocking_notifier_call_chain+0x54/0x90 kernel/notifier.c:484
       offline_pages+0x514/0x1c10 mm/memory_hotplug.c:2062
       memory_block_offline drivers/base/memory.c:314 [inline]
       memory_block_action drivers/base/memory.c:349 [inline]
       memory_block_change_state+0x4ba/0xad0 drivers/base/memory.c:371
       device_offline+0x2d2/0x3c0 drivers/base/core.c:4307
       state_store+0x99/0x170 drivers/base/memory.c:432
       kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:352
       new_sync_write fs/read_write.c:580 [inline]
       vfs_write+0x612/0xba0 fs/read_write.c:672
       ksys_write+0x150/0x270 fs/read_write.c:724
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #8 (pcp_batch_high_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       zone_pcp_update mm/page_alloc.c:6494 [inline]
       page_alloc_cpu_online+0x63/0x90 mm/page_alloc.c:6661
       cpuhp_invoke_callback+0x434/0x810 kernel/cpu.c:194
       __cpuhp_invoke_callback_range kernel/cpu.c:972 [inline]
       cpuhp_invoke_callback_range kernel/cpu.c:996 [inline]
       cpuhp_up_callbacks kernel/cpu.c:1027 [inline]
       _cpu_up+0x2ce/0x5b0 kernel/cpu.c:1673
       cpu_up+0x1d2/0x220 kernel/cpu.c:1705
       cpuhp_bringup_mask+0xb2/0x1a0 kernel/cpu.c:1771
       cpuhp_bringup_cpus_parallel+0x109/0x120 kernel/cpu.c:1861
       bringup_nonboot_cpus+0x17/0x30 kernel/cpu.c:1875
       smp_init+0x32/0x110 kernel/smp.c:1151
       kernel_init_freeable+0x27f/0x3e0 init/main.c:1730
       kernel_init+0x22/0x1d0 init/main.c:1628
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #7 (cpu_hotplug_lock){++++}-{0:0}:
       percpu_down_read_internal include/linux/percpu-rwsem.h:53 [inline]
       percpu_down_read include/linux/percpu-rwsem.h:77 [inline]
       cpus_read_lock+0x3d/0x160 kernel/cpu.c:490
       kvfree_rcu_barrier_on_cache mm/slab_common.c:2219 [inline]
       kmem_cache_destroy+0x39/0x180 mm/slab_common.c:573
       bio_put_slab block/bio.c:163 [inline]
       bioset_exit+0x3c3/0x4d0 block/bio.c:2031
       dm_free_md_mempools+0x2b/0x40 drivers/md/dm.c:3430
       dm_table_destroy+0x3bc/0x4a0 drivers/md/dm-table.c:210
       table_load+0x3e5/0x8a0 drivers/md/dm-ioctl.c:1714
       ctl_ioctl drivers/md/dm-ioctl.c:2212 [inline]
       dm_ctl_ioctl+0x9ec/0xe10 drivers/md/dm-ioctl.c:2234
       vfs_ioctl fs/ioctl.c:52 [inline]
       __do_sys_ioctl fs/ioctl.c:604 [inline]
       __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #6 (bio_slab_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       bio_find_or_create_slab block/bio.c:130 [inline]
       bioset_init+0x244/0x7e0 block/bio.c:2072
       blk_crypto_fallback_init+0xb7/0x440 block/blk-crypto-fallback.c:549
       blk_crypto_fallback_start_using_mode+0xf8/0x5f0 block/blk-crypto-fallback.c:645
       fscrypt_prepare_inline_crypt_key+0x51a/0x8f0 fs/crypto/block.c:123
       fscrypt_set_per_file_enc_key fs/crypto/keysetup.c:183 [inline]
       fscrypt_setup_v2_file_key fs/crypto/keysetup.c:406 [inline]
       setup_file_encryption_key fs/crypto/keysetup.c:538 [inline]
       fscrypt_setup_encryption_info+0x883/0x1460 fs/crypto/keysetup.c:621
       fscrypt_prepare_new_inode+0x27a/0x3b0 fs/crypto/keysetup.c:796
       __ext4_new_inode+0x80b/0x3e80 fs/ext4/ialloc.c:1069
       ext4_create+0x237/0x480 fs/ext4/namei.c:2681
       vfs_create_no_perm fs/namei.c:4240 [inline]
       vfs_create+0x332/0x680 fs/namei.c:4310
       filename_mknodat+0x3e8/0x680 fs/namei.c:5452
       __do_sys_mknod fs/namei.c:5489 [inline]
       __se_sys_mknod+0x3a/0x150 fs/namei.c:5486
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #5 (tfms_init_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       blk_crypto_fallback_start_using_mode+0xb3/0x5f0 block/blk-crypto-fallback.c:641
       fscrypt_prepare_inline_crypt_key+0x51a/0x8f0 fs/crypto/block.c:123
       fscrypt_set_per_file_enc_key fs/crypto/keysetup.c:183 [inline]
       fscrypt_setup_v2_file_key fs/crypto/keysetup.c:406 [inline]
       setup_file_encryption_key fs/crypto/keysetup.c:538 [inline]
       fscrypt_setup_encryption_info+0x883/0x1460 fs/crypto/keysetup.c:621
       fscrypt_prepare_new_inode+0x27a/0x3b0 fs/crypto/keysetup.c:796
       __ext4_new_inode+0x80b/0x3e80 fs/ext4/ialloc.c:1069
       ext4_create+0x237/0x480 fs/ext4/namei.c:2681
       vfs_create_no_perm fs/namei.c:4240 [inline]
       vfs_create+0x332/0x680 fs/namei.c:4310
       filename_mknodat+0x3e8/0x680 fs/namei.c:5452
       __do_sys_mknod fs/namei.c:5489 [inline]
       __se_sys_mknod+0x3a/0x150 fs/namei.c:5486
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #4 (&mk->mk_sem){.+.+}-{4:4}:
       down_read+0x45/0x320 kernel/locking/rwsem.c:1584
       setup_file_encryption_key fs/crypto/keysetup.c:512 [inline]
       fscrypt_setup_encryption_info+0x5a4/0x1460 fs/crypto/keysetup.c:621
       fscrypt_prepare_new_inode+0x27a/0x3b0 fs/crypto/keysetup.c:796
       __ext4_new_inode+0x80b/0x3e80 fs/ext4/ialloc.c:1069
       ext4_ext_migrate+0x726/0x1170 fs/ext4/migrate.c:475
       __ext4_ioctl fs/ext4/ioctl.c:1734 [inline]
       ext4_ioctl+0x2311/0x4ba0 fs/ext4/ioctl.c:1963
       vfs_ioctl fs/ioctl.c:52 [inline]
       __do_sys_ioctl fs/ioctl.c:604 [inline]
       __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #3 (&sbi->s_writepages_rwsem){++++}-{0:0}:
       percpu_down_read_internal include/linux/percpu-rwsem.h:53 [inline]
       percpu_down_read include/linux/percpu-rwsem.h:77 [inline]
       ext4_writepages_down_read+0x72/0x230 fs/ext4/ext4.h:1906
       ext4_writepages+0x1f1/0x4e0 fs/ext4/inode.c:3246
       do_writepages+0x39a/0x640 mm/page-writeback.c:2569
       filemap_writeback mm/filemap.c:391 [inline]
       filemap_fdatawrite_range mm/filemap.c:416 [inline]
       filemap_write_and_wait_range+0x335/0x3f0 mm/filemap.c:688
       ext4_zero_range+0x83a/0xf50 fs/ext4/extents.c:4946
       ext4_fallocate+0x36b/0x400 fs/ext4/extents.c:5101
       vfs_fallocate+0x714/0x890 fs/open.c:342
       ksys_fallocate fs/open.c:366 [inline]
       __do_sys_fallocate fs/open.c:371 [inline]
       __se_sys_fallocate fs/open.c:369 [inline]
       __x64_sys_fallocate+0xbf/0x110 fs/open.c:369
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #2 (mapping.invalidate_lock#2){++++}-{4:4}:
       down_read+0x45/0x320 kernel/locking/rwsem.c:1584
       filemap_invalidate_lock_shared include/linux/fs.h:1096 [inline]
       do_page_cache_ra mm/readahead.c:347 [inline]
       page_cache_ra_order+0xb62/0xf30 mm/readahead.c:562
       do_async_mmap_readahead mm/filemap.c:3531 [inline]
       filemap_fault+0x613/0x12f0 mm/filemap.c:3630
       __do_fault+0x139/0x410 mm/memory.c:5733
       do_read_fault mm/memory.c:6219 [inline]
       do_fault mm/memory.c:6353 [inline]
       do_pte_missing+0x20cf/0x3540 mm/memory.c:4812
       handle_pte_fault mm/memory.c:6772 [inline]
       __handle_mm_fault mm/memory.c:6924 [inline]
       handle_mm_fault+0x186e/0x3120 mm/memory.c:7091
       faultin_page mm/gup.c:1222 [inline]
       __get_user_pages+0xfdb/0x1d30 mm/gup.c:1524
       __get_user_pages_locked mm/gup.c:1787 [inline]
       get_dump_page+0x1b5/0x410 mm/gup.c:2318
       dump_user_range+0x208/0xca0 fs/coredump.c:1597
       elf_core_dump+0x346a/0x3a70 fs/binfmt_elf.c:2121
       coredump_write fs/coredump.c:1152 [inline]
       do_coredump+0x5e0a/0x67e0 fs/coredump.c:1239
       vfs_coredump+0xac3/0x10c0 fs/coredump.c:1314
       get_signal+0x107f/0x12d0 kernel/signal.c:3078
       arch_do_signal_or_restart+0xbb/0x860 arch/x86/kernel/signal.c:337
       __exit_to_user_mode_loop kernel/entry/common.c:66 [inline]
       exit_to_user_mode_loop kernel/entry/common.c:101 [inline]
       __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
       irqentry_exit_to_user_mode_prepare include/linux/irq-entry-common.h:244 [inline]
       irqentry_exit_to_user_mode include/linux/irq-entry-common.h:315 [inline]
       irqentry_exit+0x348/0x9b0 kernel/entry/common.c:152
       asm_exc_page_fault+0x26/0x30 arch/x86/include/asm/idtentry.h:595

-> #1 (&mm->mmap_lock){++++}-{4:4}:
       down_read+0x45/0x320 kernel/locking/rwsem.c:1584
       mmap_read_lock include/linux/mmap_lock.h:640 [inline]
       unmerge_and_remove_all_rmap_items mm/ksm.c:1278 [inline]
       run_store+0x2aa/0xb70 mm/ksm.c:3729
       kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:352
       new_sync_write fs/read_write.c:580 [inline]
       vfs_write+0x612/0xba0 fs/read_write.c:672
       ksys_write+0x150/0x270 fs/read_write.c:724
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (ksm_thread_mutex){+.+.}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5284
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5941
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       ksm_memory_callback+0x4e6/0x660 mm/ksm.c:3578
       notifier_call_chain+0x1a5/0x3d0 kernel/notifier.c:86
       blocking_notifier_call_chain+0x6a/0x90 kernel/notifier.c:485
       offline_pages+0x514/0x1c10 mm/memory_hotplug.c:2062
       memory_block_offline drivers/base/memory.c:314 [inline]
       memory_block_action drivers/base/memory.c:349 [inline]
       memory_block_change_state+0x4ba/0xad0 drivers/base/memory.c:371
       device_offline+0x2d2/0x3c0 drivers/base/core.c:4307
       state_store+0x99/0x170 drivers/base/memory.c:432
       kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:352
       new_sync_write fs/read_write.c:580 [inline]
       vfs_write+0x612/0xba0 fs/read_write.c:672
       ksys_write+0x150/0x270 fs/read_write.c:724
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  ksm_thread_mutex --> pcp_batch_high_lock --> (memory_chain).rwsem

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock((memory_chain).rwsem);
                               lock(pcp_batch_high_lock);
                               lock((memory_chain).rwsem);
  lock(ksm_thread_mutex);

 *** DEADLOCK ***

locks held by syz.6.2790/18612: 10, on CPU#0:
 #0: ffff88802d726470 (&f->f_pos_lock){+.+.}-{4:4}, at: fdget_pos+0x118/0x160 fs/file.c:1435
 #1: ffff88802dcf2478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write include/linux/fs.h:2800 [inline]
 #1: ffff88802dcf2478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0 fs/read_write.c:668
 #2: ffff888022c2e880 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0x1e0/0x610 fs/kernfs/file.c:343
 #3: ffff88801d834e18 (kn->active#88){.+.+}-{0:0}, at: kernfs_get_active_of fs/kernfs/file.c:74 [inline]
 #3: ffff88801d834e18 (kn->active#88){.+.+}-{0:0}, at: kernfs_fop_write_iter+0x22f/0x610 fs/kernfs/file.c:344
 #4: ffffffff90e43e80 (device_hotplug_lock){+.+.}-{4:4}, at: lock_device_hotplug_sysfs+0x1b/0x70 drivers/base/core.c:2443
 #5: ffff88801d94e148 (&dev->mutex){....}-{4:4}, at: device_lock include/linux/device.h:1104 [inline]
 #5: ffff88801d94e148 (&dev->mutex){....}-{4:4}, at: device_offline+0x1b5/0x3c0 drivers/base/core.c:4302
 #6: ffffffff901e4d50 (cpu_hotplug_lock){++++}-{0:0}, at: mem_hotplug_begin+0xe/0x20 mm/memory_hotplug.c:266
 #7: ffffffff904a0fd0 (mem_hotplug_lock){++++}-{0:0}, at: memory_block_offline drivers/base/memory.c:308 [inline]
 #7: ffffffff904a0fd0 (mem_hotplug_lock){++++}-{0:0}, at: memory_block_action drivers/base/memory.c:349 [inline]
 #7: ffffffff904a0fd0 (mem_hotplug_lock){++++}-{0:0}, at: memory_block_change_state+0x359/0xad0 drivers/base/memory.c:371
 #8: ffffffff9049c2c0 (pcp_batch_high_lock){+.+.}-{4:4}, at: zone_pcp_disable+0x30/0x1a0 mm/page_alloc.c:7864
 #9: ffffffff90e5ea48 ((memory_chain).rwsem){++++}-{4:4}, at: blocking_notifier_call_chain+0x54/0x90 kernel/notifier.c:484

stack backtrace:
CPU: 0 UID: 0 PID: 18612 Comm: syz.6.2790 Tainted: G             L       syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_circular_bug+0x2e2/0x300 kernel/locking/lockdep.c:2087
 check_noncircular+0x12f/0x150 kernel/locking/lockdep.c:2219
 check_prev_add kernel/locking/lockdep.c:3209 [inline]
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5284
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5941
 __mutex_lock_common kernel/locking/mutex.c:646 [inline]
 __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
 ksm_memory_callback+0x4e6/0x660 mm/ksm.c:3578
 notifier_call_chain+0x1a5/0x3d0 kernel/notifier.c:86
 blocking_notifier_call_chain+0x6a/0x90 kernel/notifier.c:485
 offline_pages+0x514/0x1c10 mm/memory_hotplug.c:2062
 memory_block_offline drivers/base/memory.c:314 [inline]
 memory_block_action drivers/base/memory.c:349 [inline]
 memory_block_change_state+0x4ba/0xad0 drivers/base/memory.c:371
 device_offline+0x2d2/0x3c0 drivers/base/core.c:4307
 state_store+0x99/0x170 drivers/base/memory.c:432
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:352
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f343a3a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f343b338028 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007f343a635fa0 RCX: 00007f343a3a9c99
RDX: 0000000000000007 RSI: 0000200000000180 RDI: 0000000000000004
RBP: 00007f343a43e253 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f343a636038 R14: 00007f343a635fa0 R15: 00007fff03cf1a28
 </TASK>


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
