Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613221;
	b=GETco86Etu+Vq1bifqdHQTUh9batMCRvGFHJtzBXp0i0rA7umA7HrA+bMwMHlyw6KGK3
	 M8B3iCZ41riSVunBy++eVDlOKTfkxeyqgMxpVx1nlVwYy9u6SdBzmp19hlfrUULqWwXmz
	 UXFe2LbSN+yMTp4gbToD9K1C6sSDh1jmYdBEYuXWja/IkuxBQgedzfQuhpPj9EwxQ6qzY
	 cp6pfEYC5f4QuHXldVGteYFV3XoX1bM9H88pQNNDa79SdYjIgTcYS6oSJpYtQMxjgpvgR
	 MRajigTNA6KOrZOmZOGJ3iy89ou+nhzr9Vwr+W8t71bzF6DAhAxumrtCCClXyIQy/eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613221;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=I79Bfv/6o98SfZqljhjsybqiJIIqcjolpMoRsTY/ChQ=;
	b=GPJ/76xpvCANF+5+LStUJYGwBwwQQgqxHu0EzyflC6f7tzGmXBEJA4x58qnsbHb5RS7O
	 fuVkIrCBSzohWXN+7MOX/eYSracVaVHcwqGWOGaenAKU1lsP++NKBldzSXzbq2WEWxqni
	 SDMWRZIyJmb/U95CkNdDAQ5IwEv0Uvor3mIJR4ljnAUpGle92CNdAVstU5kBtnRLiQXtZ
	 cAoWr7NHZDimlK5dnVSDVSPujUmrUvvdRt3klCz6vPd3yhYVLIWauB4bBuSc0ZtsJvpLU
	 FTscYCi/VZRwSzx7UrmaJMZmSGtD3V3/EdYXtkvSTsPM31cHsIG6Zyq6tgfxcv7GzNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332ED606A31F
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 06:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86883731599so147054a34.3
        for <linux-ext4@vger.kernel.org>; Tue, 29 Dec 2026 22:47:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613220; x=1799218020;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I79Bfv/6o98SfZqljhjsybqiJIIqcjolpMoRsTY/ChQ=;
        b=bjY5hCyR5cnnKs1WFlJ5wDXcq45U4IIOYCtp8k0PhPifGunIAu101i7aFrdX3w8HWI
         CMXMkBRE4Ef+8YsVSccw1xXPbUm7IHz0y13yoQEd4l5fGlOBGEJhUEC/4q1z68PJmsvd
         LsfXXyKNCSTYHu20tBEd3qx8B9l9o5nTJExFOBoAWW5RUCRxX70uv4xfWSXNqDG6fq5/
         ofDAG1C2S6IHetonjGWHarJ4UotcPC5jvXWof966m4xJ0I0a56kZpZGC1LZUUAMAfwY9
         1oXo057bHWzhb5/ILDa+rUfmZDhT0NmLFMivZhBezvwwKRy1dSLlEP2+fgyuAHyKz4OV
         EUaw==
X-Forwarded-Encrypted: i=1; AL+hErFApjsYsjDm0gCkWrHaTwcIzZsdh5gY134d1sev8di1RARWLkTB4tm3PVYg1Yi/Jl2jxD6+BxTpF7mZ@vger.kernel.org
X-Gm-Message-State: AB4q+uF7/WuUn4N0xacCh21+SeAaba1+/gnQ99YXvYBIVgpHS03FBlnp
	/eGupCR8sWNWrsVywOSob+pN2cJSALMoL3n2yOFi6PzG8XivOjA1hyqgsoemJlGfY/kU5zCz6BX
	4EFP+79W+rtRfaxgpBJJbPh0EZ8lbT1fQEL8bxlhhH6AKyNcU+Sj/Mp/3Fu0=
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:bce:b0:588:e381:548c with SMTP id
 5614622812f47-5899d5b775cmr22091545b6e.61.1798613220159; Tue, 29 Dec 2026
 22:47:00 -0800 (PST)
Date: Tue, 29 Dec 2026 22:47:00 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b34a8e4.c414113d.21e78.1367.GAE@google.com>
Subject: [syzbot] [ext4?] [block?] possible deadlock in mpol_rebind_mm
From: syzbot <syzbot+c623550646f9be657bbb@syzkaller.appspotmail.com>
To: cgroups@vger.kernel.org, hannes@cmpxchg.org, linux-block@vger.kernel.org, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, longman@redhat.com, 
	mkoutny@suse.com, ridong.chen@linux.dev, syzkaller-bugs@googlegroups.com, 
	tj@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    f69035c81d74 Merge tag 'kgdb-7.5-rc1' of git://git.kernel...
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=146294ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=12af03aecade4f19
dashboard link: https://syzkaller.appspot.com/bug?extid=c623550646f9be657bbb
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=137da4a7580000

AI-generated root cause summary:
Lockdep reports an 8-lock circular dependency linking cpuset_mutex ->
&mm->mmap_lock -> mapping.invalidate_lock -> &sbi->s_writepages_rwsem ->
&mk->mk_sem -> tfms_init_lock -> bio_slab_lock -> cpu_hotplug_lock ->
cpuset_mutex. The cycle is formed because (1) ext4_ext_migrate() holds
sbi->s_writepages_rwsem for write (and an active journal transaction with
memalloc_nofs_save()) while calling ext4_new_inode(), which invokes
fscrypt_prepare_new_inode() and acquires mk->mk_sem; (2)
blk_crypto_fallback_start_using_mode() lazily calls blk_crypto_fallback_init()
-> bioset_init() -> bio_find_or_create_slab() (acquiring bio_slab_lock) under
tfms_init_lock from filesystem/fscrypt contexts; and (3) bio_put_slab() calls
kmem_cache_destroy() while holding bio_slab_lock, pulling cpu_hotplug_lock
(cpus_read_lock()) underneath bio_slab_lock. On the cpuset side,
cpu_hotplug_lock -> cpuset_mutex -> &mm->mmap_lock already exists in
cpuset_attach() and cpuset_update_tasks_nodemask(), while cpuset_fork()
(CLONE_INTO_CGROUP) additionally acquires cpuset_mutex -> &mm->mmap_lock without
holding cpus_read_lock().

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=c623550646f9be657bbb

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+c623550646f9be657bbb@syzkaller.appspotmail.com

fscrypt: AES-256-XTS using blk-crypto-fallback
======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz-executor178/6079 is trying to acquire lock:
ffff8880795e1bc0 (&mm->mmap_lock){++++}-{4:4}, at: mmap_write_lock include/linux/mmap_lock.h:572 [inline]
ffff8880795e1bc0 (&mm->mmap_lock){++++}-{4:4}, at: mpol_rebind_mm+0xe3/0x670 mm/mempolicy.c:627

but task is already holding lock:
ffffffff903aafa0 (cpuset_mutex){+.+.}-{4:4}, at: cpuset_fork+0x3ad/0x860 kernel/cgroup/cpuset.c:3856

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #8 (cpuset_mutex){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       cpuset_full_lock kernel/cgroup/cpuset.c:330 [inline]
       cpuset_css_online+0x69/0x1c0 kernel/cgroup/cpuset.c:3694
       online_css+0xbf/0x310 kernel/cgroup/cgroup.c:6130
       css_create kernel/cgroup/cgroup.c:6210 [inline]
       cgroup_apply_control_enable+0x9ed/0xda0 kernel/cgroup/cgroup.c:3686
       cgroup_apply_control+0x9b/0x730 kernel/cgroup/cgroup.c:3770
       cgroup_subtree_control_write+0xa65/0x1090 kernel/cgroup/cgroup.c:3924
       cgroup_file_write+0x331/0x8f0 kernel/cgroup/cgroup.c:4638
       kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:352
       new_sync_write fs/read_write.c:580 [inline]
       vfs_write+0x612/0xba0 fs/read_write.c:672
       ksys_write+0x150/0x270 fs/read_write.c:724
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #7 (cpu_hotplug_lock){++++}-{0:0}:
       percpu_down_read_internal include/linux/percpu-rwsem.h:53 [inline]
       percpu_down_read include/linux/percpu-rwsem.h:77 [inline]
       cpus_read_lock+0x3d/0x160 kernel/cpu.c:490
       kvfree_rcu_barrier_on_cache mm/slab_common.c:2219 [inline]
       kmem_cache_destroy+0x39/0x180 mm/slab_common.c:573
       bio_put_slab block/bio.c:163 [inline]
       bioset_exit+0x3c3/0x4d0 block/bio.c:2031
       mddev_destroy+0x31/0x50 drivers/md/md.c:842
       raid_set_free+0x49f/0x4e0 drivers/md/dm-raid.c:806
       raid_ctr+0xdf0/0x2af0 drivers/md/dm-raid.c:3330
       dm_table_add_target+0x58d/0xc70 drivers/md/dm-table.c:736
       populate_table drivers/md/dm-ioctl.c:1602 [inline]
       table_load+0x325/0x8a0 drivers/md/dm-ioctl.c:1645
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
       setup_v1_file_key_derived fs/crypto/keysetup_v1.c:251 [inline]
       fscrypt_setup_v1_file_key+0x1ed/0x5e0 fs/crypto/keysetup_v1.c:264
       setup_file_encryption_key fs/crypto/keysetup.c:535 [inline]
       fscrypt_setup_encryption_info+0x6e1/0x1460 fs/crypto/keysetup.c:621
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

-> #5 (tfms_init_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       blk_crypto_fallback_start_using_mode+0xb3/0x5f0 block/blk-crypto-fallback.c:641
       fscrypt_prepare_inline_crypt_key+0x51a/0x8f0 fs/crypto/block.c:123
       setup_v1_file_key_derived fs/crypto/keysetup_v1.c:251 [inline]
       fscrypt_setup_v1_file_key+0x1ed/0x5e0 fs/crypto/keysetup_v1.c:264
       setup_file_encryption_key fs/crypto/keysetup.c:535 [inline]
       fscrypt_setup_encryption_info+0x6e1/0x1460 fs/crypto/keysetup.c:621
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
       filemap_fault+0x6ab/0x12f0 mm/filemap.c:3632
       __do_fault+0x139/0x410 mm/memory.c:5733
       do_shared_fault mm/memory.c:6283 [inline]
       do_fault mm/memory.c:6357 [inline]
       do_pte_missing+0x612/0x3540 mm/memory.c:4812
       handle_pte_fault mm/memory.c:6772 [inline]
       __handle_mm_fault mm/memory.c:6924 [inline]
       handle_mm_fault+0x186e/0x3120 mm/memory.c:7091
       do_user_addr_fault+0xb35/0x1480 arch/x86/mm/fault.c:1343
       handle_page_fault arch/x86/mm/fault.c:1483 [inline]
       exc_page_fault+0x6a/0xc0 arch/x86/mm/fault.c:1536
       asm_exc_page_fault+0x26/0x30 arch/x86/include/asm/idtentry.h:595

-> #1 (vm_lock){++++}-{0:0}:
       __vma_start_exclude_readers+0x283/0x9b0 mm/mmap_lock.c:124
       __vma_start_write+0xdc/0x290 mm/mmap_lock.c:147
       vma_start_write include/linux/mmap_lock.h:326 [inline]
       mprotect_fixup+0x57e/0xe20 mm/mprotect.c:804
       setup_arg_pages+0x5a3/0xb30 fs/exec.c:675
       load_elf_binary+0xd2f/0x2980 fs/binfmt_elf.c:1041
       search_binary_handler fs/exec.c:1792 [inline]
       exec_binprm fs/exec.c:1824 [inline]
       bprm_execve+0x8d2/0x1500 fs/exec.c:1879
       kernel_execve+0x8af/0x9a0 fs/exec.c:2021
       try_to_run_init_process+0x13/0x60 init/main.c:1551
       kernel_init+0xb2/0x1d0 init/main.c:1684
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #0 (&mm->mmap_lock){++++}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5284
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5941
       down_write+0x91/0x200 kernel/locking/rwsem.c:1641
       mmap_write_lock include/linux/mmap_lock.h:572 [inline]
       mpol_rebind_mm+0xe3/0x670 mm/mempolicy.c:627
       cpuset_attach_task+0x18d/0x270 kernel/cgroup/cpuset.c:3347
       cpuset_fork+0x5ac/0x860 kernel/cgroup/cpuset.c:3868
       cgroup_post_fork+0x43c/0xaa0 kernel/cgroup/cgroup.c:7416
       copy_process+0x3fc0/0x4380 kernel/fork.c:2620
       kernel_clone+0x2d7/0x940 kernel/fork.c:2837
       __do_sys_clone3 kernel/fork.c:3140 [inline]
       __se_sys_clone3+0x33c/0x360 kernel/fork.c:3119
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  &mm->mmap_lock --> cpu_hotplug_lock --> cpuset_mutex

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(cpuset_mutex);
                               lock(cpu_hotplug_lock);
                               lock(cpuset_mutex);
  lock(&mm->mmap_lock);

 *** DEADLOCK ***

locks held by syz-executor178/6079: 3, on CPU#0:
 #0: ffffffff9039aa20 (cgroup_mutex){+.+.}-{4:4}, at: cgroup_lock include/linux/cgroup.h:490 [inline]
 #0: ffffffff9039aa20 (cgroup_mutex){+.+.}-{4:4}, at: cgroup_css_set_fork kernel/cgroup/cgroup.c:7159 [inline]
 #0: ffffffff9039aa20 (cgroup_mutex){+.+.}-{4:4}, at: cgroup_can_fork+0x7c/0xf90 kernel/cgroup/cgroup.c:7289
 #1: ffffffff9039ad90 (cgroup_threadgroup_rwsem){++++}-{0:0}, at: copy_process+0x27d5/0x4380 kernel/fork.c:2456
 #2: ffffffff903aafa0 (cpuset_mutex){+.+.}-{4:4}, at: cpuset_fork+0x3ad/0x860 kernel/cgroup/cpuset.c:3856

stack backtrace:
CPU: 0 UID: 0 PID: 6079 Comm: syz-executor178 Not tainted syzkaller #0 PREEMPT(full) 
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
 down_write+0x91/0x200 kernel/locking/rwsem.c:1641
 mmap_write_lock include/linux/mmap_lock.h:572 [inline]
 mpol_rebind_mm+0xe3/0x670 mm/mempolicy.c:627
 cpuset_attach_task+0x18d/0x270 kernel/cgroup/cpuset.c:3347
 cpuset_fork+0x5ac/0x860 kernel/cgroup/cpuset.c:3868
 cgroup_post_fork+0x43c/0xaa0 kernel/cgroup/cgroup.c:7416
 copy_process+0x3fc0/0x4380 kernel/fork.c:2620
 kernel_clone+0x2d7/0x940 kernel/fork.c:2837
 __do_sys_clone3 kernel/fork.c:3140 [inline]
 __se_sys_clone3+0x33c/0x360 kernel/fork.c:3119
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f80a4d5fa29
Code: c0 79 93 eb d5 48 8d 7c 1d 00 eb 99 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 d8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffd7a6acdc8 EFLAGS: 00000246 ORIG_RAX: 00000000000001b3
RAX: ffffffffffffffda RBX: 00007ffd7a6ace38 RCX: 00007f80a4d5fa29
RDX: 0000000000000000 RSI: 0000000000000058 RDI: 00007ffd7a6ace30
RBP: 0000000000000000 R08: 0000000000000000 R09: 00007ffd7a6ace30
R10: 0000000000000000 R11: 0000000000000246 R12: 00007f80a4db8173
R13: 0000000200000100 R14: 00007f80a4de9ad0 R15: 0000000000000003
 </TASK>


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
