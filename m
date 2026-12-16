Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439056;
	b=uANIxHNqrPTrpHiMDxtGyaghcZdyrggqzdUTaPklJ/ndFctUm1J9Dk6XTYZ/xuFbD3VL
	 XXPg64Wi17/GXTxcWhwHdT+dafbCwMD77CrwQ5r7XqKmLcAac2kZJ1wJsSvilGnknhEeK
	 zpadD2R2E36SoT18c7B6H+WowY/5vFmqziPYieE8hd6+rFJ4KF3cY5R6tXem5HgHYbbrA
	 MS94V5IWSdDZKAKeH3Ors8DyDJ3ewlYFsRFwbCXdFECExuPfN4N2L5gZBuUGYN1P5n492
	 KDNvkWMPJ4ZzqDSb2tczCxY4IzhvB5thmZ9ny6KdkTD985Nis4u/IwSXTDjFN4s8DqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439056;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=y6yHgZZ8gZUAjSZ3dGBtOKcnNjyMVuUHJi+DTZ1NjDk=;
	b=XML8aX66S/5vkKxzwjBMFDJaNv24rHXJ2JHGp87IkKPC+uZC0JIXtkWPLYnczFg1vtoK
	 eaK9ZhEFlNg0E9DoSqm/3z+NSMzUDofEOjgAIEAjDl+12yozttZoXOr43bA02vlg/9aev
	 DT68fGdWMaRZM4HIiQalTXBNBNKzMYUgRMpR0hpOLMqYdRB8I1MFYm4C83sTC+BWgHSsM
	 G7Oie7uJ9PfQg0D/VLcqHF0OVqpLED5QIR00uFowccXkzVSY2bjfVhxellCP5yBungA0b
	 pwkt3s5RecICtOoVQEKIF3+SUqSX3PtJNQWjiFWk/HKmgN0Ud1hctaKGvxZahMCFpKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3521E606A33E
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 16:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3521E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-849c2965b9eso789084a34.1
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 08:37:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439055; x=1798043855;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y6yHgZZ8gZUAjSZ3dGBtOKcnNjyMVuUHJi+DTZ1NjDk=;
        b=kuG+juaf3ZjxmGwjaPzzmDZ1vSR2/Q5JTcEmVozPb/pKkOT+M5kXqVixY6SgaBg55w
         OuxVnA5hq+gmLEmmib4wtgR2jEbmnNjPxifJ5Mbepopk+yp+JwN7v1tWGjycNTjMhVds
         oo/APbOZriKe4VfHi69szEdi7TE4yaZZxeUR3ds6Rsww5cxGXa2Rz9UfoPcucY5QH/g+
         9GqqeevWwn/5gwETLvlYySVJaeRRyh6LvmukoYPYXlcRwVp2sEIaD6vmCGEMt5XpdNJ1
         09pdjiyFYgRtvFq26EdC5WKRM72ihs0rpNqXj6gkst5O7yuNzZdRxzU+SBsruf91JOSU
         Ievg==
X-Forwarded-Encrypted: i=1; AL+hErHD0C3pTMkgaNhkXdG67zq/8Ff8E4k0bmpPyr+eQFbESQ0izyjUvj6ZduBLYCo0zHuVx8aqqaYQr6JQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGPgx0XXs1tF6YNqCAgLcE9FjTsy/pbnl+GtjCy3xLsgw9qVUKI
	d+xLZKpQ4kP9k3ptyOZAclaAmtzITr1cABfqsAaNjtZEBW0d06b4JrSBFJDj6C2YEaHGf9iPjRf
	5CNnoR2v9MZaJT5SVj24HRNkSZQoiBTRjgfgRI/8cx4U95sHgbtdyQm+QPFc=
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1381:b0:71d:d780:c58c with SMTP id
 006d021491bc7-71ff8d4d833mr2242506eaf.85.1797439055178; Wed, 16 Dec 2026
 08:37:35 -0800 (PST)
Date: Wed, 16 Dec 2026 08:37:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b22be4f.7c3e3350.2473ef.0001.GAE@google.com>
Subject: [syzbot] [ext4?] WARNING: proc registration bug in jbd2_journal_destroy
From: syzbot <syzbot+e413bb4c3ce26b8a056d@syzkaller.appspotmail.com>
To: cmm@us.ibm.com, jack@suse.cz, johann.lombardi@bull.net, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	m.kozlowski@tuxland.pl, sandeen@redhat.com, syzkaller-bugs@googlegroups.com, 
	tytso@mit.edu
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    d74658b96e25 Merge tag 'drm-fixes-2026-12-16' of https://g..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=123eb36d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=241ed059340ca5cc
dashboard link: https://syzkaller.appspot.com/bug?extid=e413bb4c3ce26b8a056d
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/049b289b85d5/disk-d74658b9.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/38530a82cec8/vmlinux-d74658b9.xz
kernel image: https://storage.googleapis.com/syzbot-assets/d64ef6d4916a/bzImage-d74658b9.xz

The issue was bisected by AI to:

commit 8e85fb3f305b24b79c6d9cb7a56d22b062335ad3
Author: Johann Lombardi <johann.lombardi@bull.net>
Date:   Tue Jan 29 04:58:27 2008 +0000

    jbd2: jbd2 stats through procfs

reasoning:      https://syzkaller.appspot.com/ai_job?id=92a73bde-20d6-4558-87fb-18d99b859c09

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+e413bb4c3ce26b8a056d@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 8e85fb3f305b ("jbd2: jbd2 stats through procfs")

(syz.6.3233,15711,1):ocfs2_check_volume:2397 ERROR: ocfs2 journal load failed! -12
(syz.6.3233,15711,1):ocfs2_check_volume:2453 ERROR: status = -12
(syz.6.3233,15711,1):ocfs2_mount_volume:1772 ERROR: status = -12
------------[ cut here ]------------
name 'info'
WARNING: fs/proc/generic.c:742 at remove_proc_entry+0x35a/0x690 fs/proc/generic.c:742, CPU#1: syz.6.3233/15711
Modules linked in:
CPU: 1 UID: 0 PID: 15711 Comm: syz.6.3233 Tainted: G             L      syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
RIP: 0010:remove_proc_entry+0x35f/0x690 fs/proc/generic.c:742
Code: ff e9 14 ff ff ff e8 b0 9f 47 ff eb 05 e8 a9 9f 47 ff 48 c7 c7 c0 4c 33 90 e8 0d 85 8d 09 48 8d 3d d6 0d 43 0f 48 8b 74 24 08 <67> 48 0f b9 3a 48 83 c4 20 5b 41 5c 41 5d 41 5e 41 5f 5d e9 b4 8a
RSP: 0018:ffffc90003066f08 EFLAGS: 00010286

RAX: 8000000000000000 RBX: ffff888052b0ddc0 RCX: ffffffff9beca901
RDX: ffffc9001e777001 RSI: ffffffff8c48afa0 RDI: ffffffff91c4c410
RBP: 0000000000000004 R08: 0000000000000003 R09: 0000000000000004
R10: dffffc0000000000 R11: fffff5200060cdd0 R12: 0000000000000000
R13: ffffffff8c48afa0 R14: ffff888052b0de70 R15: dffffc0000000000
FS:  00007fe7e24966c0(0000) GS:ffff8881234eb000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000000110c2346c0 CR3: 000000005a455000 CR4: 0000000000350ef0
Call Trace:
 <TASK>
 jbd2_stats_proc_exit fs/jbd2/journal.c:1249 [inline]
 jbd2_journal_destroy+0x651/0x7f0 fs/jbd2/journal.c:2216
 ocfs2_journal_shutdown+0x52e/0xb60 fs/ocfs2/journal.c:1126
 ocfs2_mount_volume fs/ocfs2/super.c:1794 [inline]
 ocfs2_fill_super+0x5bd5/0x6a40 fs/ocfs2/super.c:1084
 get_tree_bdev_flags+0x436/0x500 fs/super.c:1821
 vfs_get_tree+0x92/0x2a0 fs/super.c:1881
 fc_mount fs/namespace.c:1282 [inline]
 do_new_mount_fc fs/namespace.c:3941 [inline]
 do_new_mount+0x325/0xb00 fs/namespace.c:4017
 do_mount fs/namespace.c:4381 [inline]
 __do_sys_mount fs/namespace.c:4608 [inline]
 __se_sys_mount+0x31d/0x420 fs/namespace.c:4585
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fe7e15aaf3a
Code: 48 c7 c2 e8 ff ff ff f7 d8 64 89 02 b8 ff ff ff ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 40 00 49 89 ca b8 a5 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fe7e2495e58 EFLAGS: 00000246 ORIG_RAX: 00000000000000a5
RAX: ffffffffffffffda RBX: 00007fe7e2495ee0 RCX: 00007fe7e15aaf3a
RDX: 0000200000000c40 RSI: 0000200000000c80 RDI: 00007fe7e2495ea0
RBP: 0000200000000c40 R08: 00007fe7e2495ee0 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000200000000c80
R13: 00007fe7e2495ea0 R14: 0000000000004448 R15: 0000200000000cc0
 </TASK>
----------------
Code disassembly (best guess):
   0:	ff                   	ljmp   (bad)
   1:	e9 14 ff ff ff       	jmp    0xffffff1a
   6:	e8 b0 9f 47 ff       	call   0xff479fbb
   b:	eb 05                	jmp    0x12
   d:	e8 a9 9f 47 ff       	call   0xff479fbb
  12:	48 c7 c7 c0 4c 33 90 	mov    $0xffffffff90334cc0,%rdi
  19:	e8 0d 85 8d 09       	call   0x98d852b
  1e:	48 8d 3d d6 0d 43 0f 	lea    0xf430dd6(%rip),%rdi        # 0xf430dfb
  25:	48 8b 74 24 08       	mov    0x8(%rsp),%rsi
* 2a:	67 48 0f b9 3a       	ud1    (%edx),%rdi <-- trapping instruction
  2f:	48 83 c4 20          	add    $0x20,%rsp
  33:	5b                   	pop    %rbx
  34:	41 5c                	pop    %r12
  36:	41 5d                	pop    %r13
  38:	41 5e                	pop    %r14
  3a:	41 5f                	pop    %r15
  3c:	5d                   	pop    %rbp
  3d:	e9                   	.byte 0xe9
  3e:	b4 8a                	mov    $0x8a,%ah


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
