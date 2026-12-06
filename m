Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574941;
	b=pZWm5amAu5t4YxhLQfFCaMsA/q7UxwHztvsRW/CeRLAn9i4BOfRbrwcK3GYXjHouY4CJ
	 7XYJ2tw7yqpt4b1LoV1rDBp3zkRJ4yC9bEXXmXTUNJzFbxkMD4qoumA4KXYor2zM3Ub2W
	 Srq9YQPsLSK9aVQEsl6Z0rxbXtIiYtIcAmDv3Tb74NCTvjVotKwmUTOVwNQB4D6F7aZbj
	 zwSlCd8KCrpoSwx5slck5FQHBKvBZkuocSXRbwFMq7MSvu2OZLGNuzfKPDfukTRMNenaV
	 nXGBzeu/qxJt7d+0POd7vSM/0tp8zOJZykH5kAV+6P0zJysJ+Jo0eRHKUBb2TagE92Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574941;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=8QVWwvkyYPMrNJ21qIP+EgSOvvuPsKLUdVNnHQaXACo=;
	b=qbL1JsLBDnf99QNnEatwJrGQj3IYlaR/9RgTS7wwk+OflHWropn1WgAAaVuuFWCzfGIZ
	 +/zaN7UrU2w0nkgUwFZVAnf1BtZ4lA7GAAW08jc5n47id/ZASvsNU6gleuRJtZq0p5J2u
	 2eATp5kn5GOkowdqoLAjqn0cq5jTZmHRvyhLaUnEsq41cU3aV3WP8ggn47BX0B3przUKG
	 y2v0qDrblpeV4UytR6KuWo2PW1PbNpSn5VBnI1N5d70PL3mBdsv/osGwVsTfdBo7IaoIb
	 j05m2gauxw6ppA21uKM/a1um5y1HKzrxP9tZNpnk+fh4646qLcYL8n9bcSoDZKP87Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.199
Received: from mail-oi2-f7.google.com (mail-oi2-f7.google.com [74.125.231.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6A4606A31F
	for <linux-ext4@vger.kernel.org>; Sun,  6 Dec 2026 16:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f7.google.com with SMTP id 5614622812f47-4b39374fab5so1052193b6e.1
        for <linux-ext4@vger.kernel.org>; Sun, 06 Dec 2026 08:35:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574939; x=1797179739;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8QVWwvkyYPMrNJ21qIP+EgSOvvuPsKLUdVNnHQaXACo=;
        b=s5OMZYBL8cEj8vyeo8l6bXNMY0ZIle1fuY+5WnQsIieL15eZs6nTbWHrxA76jkuvxl
         OLMwSpG9qAO0MUSe9GjaoiClsM4w2n/A5FHPGNO07sru6Z0XuUgNMm9QI7kyrWKsEtKu
         3F6E6CKhRa5uy7YN1YMTn3v3QxaMvyG2ndayFmR9lsuonH/FgKfmwUIh0BzAkXSpBMLr
         zE9OaQKPV5Q0mSQESkUHNllV4hKFVGfoM1gCXES7n9+BfYFfKVWX2HhPhhS/L6PfTSqv
         GEdH87+ok70Gn8z4yNQa7qV5C0zbCxL6MENYUbFBghLb0mFJZjfeTib9eL68PfaJhDXH
         AENw==
X-Forwarded-Encrypted: i=1; AL+hErH+430Yilk7FPs/WuE95t9l9uAYIrUKImOtpMSnUpPHTXS22GYi/7aB7tZUFm0xSNilq3+cgc96HNEi@vger.kernel.org
X-Gm-Message-State: APuU4Z+MHmzUabxPwceMkogegqv3H7T2rCCCG4ldxV7FUr+SRTJVCCez
	r4RdXhrf8NocW1ooe4TWmy+6x99IT2BO7IX4YpkkBdvmlrB30LgJWODpQqLL5FsMB9xpuGvuw1R
	ari3uRM6ANiJJZs29EuttCqgCasFmzbNMBe8rJ5l+wudX7f6PmVls0dIKuGA=
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:16a4:b0:4fa:8d48:3a5a with SMTP id
 5614622812f47-57f2077be3emr6955048b6e.38.1796574939127; Sun, 06 Dec 2026
 08:35:39 -0800 (PST)
Date: Sun, 06 Dec 2026 08:35:39 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b158edb.fe9f304b.d2479.0118.GAE@google.com>
Subject: [syzbot] [ext4?] INFO: task hung in ext4_fc_commit (2)
From: syzbot <syzbot+4ee057e61dec17f56dd3@syzkaller.appspotmail.com>
To: harshadshirwadkar@gmail.com, jack@suse.cz, linux-ext4@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, tytso@mit.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    d14d00a5fea1 Merge tag 'firewire-fixes-7.4-rc6' of git://g.=
.
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/li=
nux.git master
console output: https://syzkaller.appspot.com/x/log.txt?x=3D16370265580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3Dfc1834b4a2e3ba5=
4
dashboard link: https://syzkaller.appspot.com/bug?extid=3D4ee057e61dec17f56=
dd3
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=3D16056fbd58000=
0
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=3D1758c265580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/feace93cc091/disk-=
d14d00a5.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/18c2ebfb3762/vmlinux-=
d14d00a5.xz
kernel image: https://storage.googleapis.com/syzbot-assets/ec343562d5a0/bzI=
mage-d14d00a5.xz
mounted in repro: https://storage.googleapis.com/syzbot-assets/e12661cde27c=
/mount_0.gz
  fsck result: OK (log: https://syzkaller.appspot.com/x/fsck.log?x=3D126bf5=
d9580000)

The issue was bisected by AI to candidate commits (most relevant first):

commit 857d32f2618166765ce9306a246d0745afc76859
Author: Harshad Shirwadkar <harshadshirwadkar@gmail.com>
Date:   Thu May 8 17:59:03 2025 +0000

    ext4: rework fast commit commit path

commit 2729cfdcfa1cc49bef5a90d046fa4a187fdfcc69
Author: Harshad Shirwadkar <harshadshirwadkar@gmail.com>
Date:   Thu Dec 23 20:21:37 2021 +0000

    ext4: use ext4_journal_start/stop for fast commit transactions

reasoning:      https://syzkaller.appspot.com/ai_job?id=3D45c3dd91-5239-4b6=
8-b3a1-34ba7929c26a

AI-generated root cause summary:
A three-way circular deadlock occurs between ext4 fast commit, JBD2 update
barriers (journal->j_barrier), and kjournald2 transaction commit. In
ext4_fc_commit(), jbd2_fc_begin_commit() sets JBD2_FAST_COMMIT_ONGOING with=
out
acquiring journal->j_barrier, deferring jbd2_journal_lock_updates() until S=
tep 4
of ext4_fc_perform_commit(). A concurrent operation (such as EXT4_IOC_RESIZ=
E_FS)
calls jbd2_journal_lock_updates() which acquires journal->j_barrier and the=
n
calls jbd2_journal_flush(), blocking in jbd2_log_wait_commit() waiting for
kjournald2 to commit the running transaction. However, kjournald2 in
jbd2_journal_commit_transaction() blocks waiting on j_fc_wait for
JBD2_FAST_COMMIT_ONGOING to clear, while the fast commit task reaches Step =
4 and
blocks trying to acquire journal->j_barrier, creating an unresolvable circu=
lar
dependency that permanently hangs the filesystem.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3D4ee057e61=
dec17f56dd3

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+4ee057e61dec17f56dd3@syzkaller.appspotmail.com

INFO: task syz.3.40:6296 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz.3.40        state:D stack:21768 pid:6296  tgid:6293  ppid:5820   t=
ask_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x1760/0x5ba0 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 rt_mutex_schedule+0x76/0xf0 kernel/sched/core.c:7779
 rt_mutex_slowlock_block+0x540/0x6a0 kernel/locking/rtmutex.c:1670
 __rt_mutex_slowlock kernel/locking/rtmutex.c:1747 [inline]
 __rt_mutex_slowlock_locked kernel/locking/rtmutex.c:1787 [inline]
 rt_mutex_slowlock+0x2d4/0x780 kernel/locking/rtmutex.c:1827
 __rt_mutex_lock kernel/locking/rtmutex.c:1842 [inline]
 __mutex_lock_common kernel/locking/rtmutex_api.c:562 [inline]
 mutex_lock_nested+0x163/0x1d0 kernel/locking/rtmutex_api.c:580
 jbd2_journal_lock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
 ext4_fc_perform_commit fs/ext4/fast_commit.c:1408 [inline]
 ext4_fc_commit+0xff5/0x37a0 fs/ext4/fast_commit.c:1643
 ext4_do_fallocate+0x5ec/0xac0 fs/ext4/extents.c:5015
 ext4_fallocate+0x29a/0x410 fs/ext4/extents.c:5074
 vfs_fallocate+0x663/0x7f0 fs/open.c:338
 ksys_fallocate fs/open.c:362 [inline]
 __do_sys_fallocate fs/open.c:367 [inline]
 __se_sys_fallocate fs/open.c:365 [inline]
 __x64_sys_fallocate+0xbf/0x110 fs/open.c:365
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f1e8a0b9c99
RSP: 002b:00007f1e8970e028 EFLAGS: 00000246 ORIG_RAX: 000000000000011d
RAX: ffffffffffffffda RBX: 00007f1e8a345fa0 RCX: 00007f1e8a0b9c99
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000004
RBP: 00007f1e8a14b18b R08: 0000000000000000 R09: 0000000000000000
R10: 000000000008ffff R11: 0000000000000246 R12: 0000000000000000
R13: 00007f1e8a346038 R14: 00007f1e8a345fa0 R15: 00007fff9f6b4338
 </TASK>
INFO: task syz.3.40:6310 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz.3.40        state:D stack:28408 pid:6310  tgid:6293  ppid:5820   t=
ask_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x1760/0x5ba0 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7529
 jbd2_log_wait_commit+0x2c5/0x4d0 fs/jbd2/journal.c:688
 jbd2_journal_flush+0x224/0xd40 fs/jbd2/journal.c:2469
 __ext4_ioctl fs/ext4/ioctl.c:1654 [inline]
 ext4_ioctl+0x3003/0x4bb0 fs/ext4/ioctl.c:1959
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:598 [inline]
 __se_sys_ioctl+0xff/0x170 fs/ioctl.c:584
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f1e8a0b9c99
RSP: 002b:00007f1e896ed028 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007f1e8a346098 RCX: 00007f1e8a0b9c99
RDX: 0000200000004f40 RSI: 0000000040086607 RDI: 0000000000000003
RBP: 00007f1e8a14b18b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f1e8a346130 R14: 00007f1e8a346098 R15: 00007fff9f6b4338
 </TASK>
INFO: task jbd2/loop3-8:6302 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:jbd2/loop3-8    state:D stack:27504 pid:6302  tgid:6302  ppid:2      t=
ask_flags:0x240040 flags:0x00080000
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x1760/0x5ba0 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7529
 jbd2_journal_commit_transaction+0x5c2/0x5ce0 fs/jbd2/commit.c:444
 kjournald2+0x3bc/0x740 fs/jbd2/journal.c:201
 kthread+0x38b/0x470 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
INFO: task syz.1.58:6380 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz.1.58        state:D stack:21768 pid:6380  tgid:6378  ppid:5808   t=
ask_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x1760/0x5ba0 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 rt_mutex_schedule+0x76/0xf0 kernel/sched/core.c:7779
 rt_mutex_slowlock_block+0x540/0x6a0 kernel/locking/rtmutex.c:1670
 __rt_mutex_slowlock kernel/locking/rtmutex.c:1747 [inline]
 __rt_mutex_slowlock_locked kernel/locking/rtmutex.c:1787 [inline]
 rt_mutex_slowlock+0x2d4/0x780 kernel/locking/rtmutex.c:1827
 __rt_mutex_lock kernel/locking/rtmutex.c:1842 [inline]
 __mutex_lock_common kernel/locking/rtmutex_api.c:562 [inline]
 mutex_lock_nested+0x163/0x1d0 kernel/locking/rtmutex_api.c:580
 jbd2_journal_lock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
 ext4_fc_perform_commit fs/ext4/fast_commit.c:1408 [inline]
 ext4_fc_commit+0xff5/0x37a0 fs/ext4/fast_commit.c:1643
 ext4_do_fallocate+0x5ec/0xac0 fs/ext4/extents.c:5015
 ext4_fallocate+0x29a/0x410 fs/ext4/extents.c:5074
 vfs_fallocate+0x663/0x7f0 fs/open.c:338
 ksys_fallocate fs/open.c:362 [inline]
 __do_sys_fallocate fs/open.c:367 [inline]
 __se_sys_fallocate fs/open.c:365 [inline]
 __x64_sys_fallocate+0xbf/0x110 fs/open.c:365
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f354f689c99
RSP: 002b:00007f354ecde028 EFLAGS: 00000246 ORIG_RAX: 000000000000011d
RAX: ffffffffffffffda RBX: 00007f354f915fa0 RCX: 00007f354f689c99
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000004
RBP: 00007f354f71b18b R08: 0000000000000000 R09: 0000000000000000
R10: 000000000008ffff R11: 0000000000000246 R12: 0000000000000000
R13: 00007f354f916038 R14: 00007f354f915fa0 R15: 00007ffd6dff5d68
 </TASK>
INFO: task syz.1.58:6392 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz.1.58        state:D stack:28144 pid:6392  tgid:6378  ppid:5808   t=
ask_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x1760/0x5ba0 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7529
 jbd2_log_wait_commit+0x2c5/0x4d0 fs/jbd2/journal.c:688
 jbd2_journal_flush+0x224/0xd40 fs/jbd2/journal.c:2469
 __ext4_ioctl fs/ext4/ioctl.c:1654 [inline]
 ext4_ioctl+0x3003/0x4bb0 fs/ext4/ioctl.c:1959
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:598 [inline]
 __se_sys_ioctl+0xff/0x170 fs/ioctl.c:584
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f354f689c99
RSP: 002b:00007f354ecbd028 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007f354f916098 RCX: 00007f354f689c99
RDX: 0000200000004f40 RSI: 0000000040086607 RDI: 0000000000000003
RBP: 00007f354f71b18b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f354f916130 R14: 00007f354f916098 R15: 00007ffd6dff5d68
 </TASK>
INFO: task jbd2/loop1-8:6384 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:jbd2/loop1-8    state:D stack:27504 pid:6384  tgid:6384  ppid:2      t=
ask_flags:0x240040 flags:0x00080000
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x1760/0x5ba0 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7529
 jbd2_journal_commit_transaction+0x5c2/0x5ce0 fs/jbd2/commit.c:444
 kjournald2+0x3bc/0x740 fs/jbd2/journal.c:201
 kthread+0x38b/0x470 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>

Showing all locks held in the system:
locks held by rcuc/0/20: 4, last CPU#0:
 #0: ffffffff8f255c60 (local_bh){.+.+}-{1:3}, at: __local_bh_disable_ip+0x3=
d/0x420 kernel/softirq.c:186
 #1: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: __local_bh_disable_i=
p+0x3d/0x420 kernel/softirq.c:186
 #2: ffffffff8f3c1860 (rcu_callback){....}-{0:0}, at: local_bh_disable incl=
ude/linux/bottom_half.h:20 [inline]
 #2: ffffffff8f3c1860 (rcu_callback){....}-{0:0}, at: rcu_cpu_kthread+0x217=
/0x1700 kernel/rcu/tree.c:3000
 #3: ffff88813fffc4d8 (&zone->lock){+.+.}-{3:3}, at: spin_lock include/linu=
x/spinlock_rt.h:45 [inline]
 #3: ffff88813fffc4d8 (&zone->lock){+.+.}-{3:3}, at: free_one_page+0x44/0x2=
a0 mm/page_alloc.c:1564
locks held by kworker/1:1/38: 2, on CPU#1:
 #0: ffff888012e68d40 ((wq_completion)wg-crypt-wg1#7){+.+.}-{0:0}, at: rcu_=
lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff888012e68d40 ((wq_completion)wg-crypt-wg1#7){+.+.}-{0:0}, at: rcu_=
read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff888012e68d40 ((wq_completion)wg-crypt-wg1#7){+.+.}-{0:0}, at: proc=
ess_one_work kernel/workqueue.c:3472 [inline]
 #0: ffff888012e68d40 ((wq_completion)wg-crypt-wg1#7){+.+.}-{0:0}, at: proc=
ess_scheduled_works+0x99a/0x1650 kernel/workqueue.c:3590
 #1: ffffc90000af7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 =
[inline]
 #1: ffffc90000af7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [in=
line]
 #1: ffffc90000af7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3472 [inli=
ne]
 #1: ffffc90000af7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x1650 kernel/wo=
rkqueue.c:3590
locks held by pr/ttyS0/40: 3, on CPU#1:
 #0: ffffffff8f29b138 (console_srcu){....}-{0:0}, at: rcu_try_lock_acquire =
include/linux/rcupdate.h:314 [inline]
 #0: ffffffff8f29b138 (console_srcu){....}-{0:0}, at: srcu_read_lock_nmisaf=
e include/linux/srcu.h:538 [inline]
 #0: ffffffff8f29b138 (console_srcu){....}-{0:0}, at: console_srcu_read_loc=
k+0x30/0x60 kernel/printk/printk.c:291
 #1: ffffffff9b17bd98 (&port_lock_key){+.+.}-{3:3}, at: nbcon_emit_one kern=
el/printk/nbcon.c:1137 [inline]
 #1: ffffffff9b17bd98 (&port_lock_key){+.+.}-{3:3}, at: nbcon_kthread_func+=
0x6ac/0x8d0 kernel/printk/nbcon.c:1271
 #2: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire inc=
lude/linux/rcupdate.h:309 [inline]
 #2: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock includ=
e/linux/rcupdate.h:849 [inline]
 #2: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: __rt_spin_lock kerne=
l/locking/spinlock_rt.c:50 [inline]
 #2: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: rt_spin_lock+0x1e2/0=
x400 kernel/locking/spinlock_rt.c:57
locks held by khungtaskd/41: 1, on CPU#0:
 #0: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire inc=
lude/linux/rcupdate.h:309 [inline]
 #0: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock includ=
e/linux/rcupdate.h:849 [inline]
 #0: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: debug_show_all_locks=
+0x2e/0x180 kernel/locking/lockdep.c:6871
locks held by kworker/u8:7/177: 2, on CPU#0:
 #0: ffff888034986140 ((wq_completion)bat_events){+.+.}-{0:0}, at: rcu_lock=
_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff888034986140 ((wq_completion)bat_events){+.+.}-{0:0}, at: rcu_read=
_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff888034986140 ((wq_completion)bat_events){+.+.}-{0:0}, at: process_=
one_work kernel/workqueue.c:3472 [inline]
 #0: ffff888034986140 ((wq_completion)bat_events){+.+.}-{0:0}, at: process_=
scheduled_works+0x99a/0x1650 kernel/workqueue.c:3590
 #1: ffffc9000419fc40 ((work_completion)(&(&bat_priv->mcast.work)->work)){+=
.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000419fc40 ((work_completion)(&(&bat_priv->mcast.work)->work)){+=
.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000419fc40 ((work_completion)(&(&bat_priv->mcast.work)->work)){+=
.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3472 [inline]
 #1: ffffc9000419fc40 ((work_completion)(&(&bat_priv->mcast.work)->work)){+=
.+.}-{0:0}, at: process_scheduled_works+0x99a/0x1650 kernel/workqueue.c:359=
0
locks held by klogd/4965: 1, on CPU#0:
 #0: ffffffff8f3b3738 (syslog_lock){+.+.}-{4:4}, at: syslog_print+0x4a8/0x6=
10 kernel/printk/printk.c:1663
locks held by getty/5364: 2, last CPU#0:
 #0: ffff888037b780a0 (&tty->ldisc_sem){++++}-{0:0}, at: tty_ldisc_ref_wait=
+0x25/0x70 drivers/tty/tty_ldisc.c:243
 #1: ffffc900044f32e0 (&ldata->atomic_read_lock){+.+.}-{4:4}, at: n_tty_rea=
d+0x460/0x1360 drivers/tty/n_tty.c:2211
locks held by kworker/1:4/5795: 3, on CPU#1:
 #0: ffff88813fe02540 ((wq_completion)events_power_efficient){+.+.}-{0:0}, =
at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88813fe02540 ((wq_completion)events_power_efficient){+.+.}-{0:0}, =
at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88813fe02540 ((wq_completion)events_power_efficient){+.+.}-{0:0}, =
at: process_one_work kernel/workqueue.c:3472 [inline]
 #0: ffff88813fe02540 ((wq_completion)events_power_efficient){+.+.}-{0:0}, =
at: process_scheduled_works+0x99a/0x1650 kernel/workqueue.c:3590
 #1: ffffc9000490fc40 ((gc_work).work){+.+.}-{0:0}, at: rcu_lock_acquire in=
clude/linux/rcupdate.h:309 [inline]
 #1: ffffc9000490fc40 ((gc_work).work){+.+.}-{0:0}, at: rcu_read_lock inclu=
de/linux/rcupdate.h:849 [inline]
 #1: ffffc9000490fc40 ((gc_work).work){+.+.}-{0:0}, at: process_one_work ke=
rnel/workqueue.c:3472 [inline]
 #1: ffffc9000490fc40 ((gc_work).work){+.+.}-{0:0}, at: process_scheduled_w=
orks+0x99a/0x1650 kernel/workqueue.c:3590
 #2: ffffffff8ff2e658 ("ratelimiter_table_lock"){+.+.}-{3:3}, at: spin_lock=
 include/linux/spinlock_rt.h:45 [inline]
 #2: ffffffff8ff2e658 ("ratelimiter_table_lock"){+.+.}-{3:3}, at: wg_rateli=
miter_gc_entries+0x5d/0x470 drivers/net/wireguard/ratelimiter.c:63
locks held by kworker/u9:3/5816: 4, last CPU#0:
 #0: ffff888042300140 ((wq_completion)hci7){+.+.}-{0:0}, at: rcu_lock_acqui=
re include/linux/rcupdate.h:309 [inline]
 #0: ffff888042300140 ((wq_completion)hci7){+.+.}-{0:0}, at: rcu_read_lock =
include/linux/rcupdate.h:849 [inline]
 #0: ffff888042300140 ((wq_completion)hci7){+.+.}-{0:0}, at: process_one_wo=
rk kernel/workqueue.c:3472 [inline]
 #0: ffff888042300140 ((wq_completion)hci7){+.+.}-{0:0}, at: process_schedu=
led_works+0x99a/0x1650 kernel/workqueue.c:3590
 #1: ffffc9000489fc40 ((work_completion)(&hdev->cmd_sync_work)){+.+.}-{0:0}=
, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000489fc40 ((work_completion)(&hdev->cmd_sync_work)){+.+.}-{0:0}=
, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000489fc40 ((work_completion)(&hdev->cmd_sync_work)){+.+.}-{0:0}=
, at: process_one_work kernel/workqueue.c:3472 [inline]
 #1: ffffc9000489fc40 ((work_completion)(&hdev->cmd_sync_work)){+.+.}-{0:0}=
, at: process_scheduled_works+0x99a/0x1650 kernel/workqueue.c:3590
 #2: ffff88803f45cf80 (&hdev->req_lock){+.+.}-{4:4}, at: hci_cmd_sync_work+=
0x242/0x430 net/bluetooth/hci_sync.c:339
 #3: ffff88803f45c0b0 (&hdev->lock){+.+.}-{4:4}, at: hci_abort_conn_sync+0x=
9d1/0x1170 net/bluetooth/hci_sync.c:6484
locks held by syz.3.40/6296: 3, last CPU#1:
 #0: ffff888057790528 (sb_writers#4){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2765 [inline]
 #0: ffff888057790528 (sb_writers#4){.+.+}-{0:0}, at: vfs_fallocate+0x5e9/0=
x7f0 fs/open.c:337
 #1: ffff88806141e9b0 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: inode_=
lock include/linux/fs.h:1027 [inline]
 #1: ffff88806141e9b0 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: ext4_f=
allocate+0x1e3/0x410 fs/ext4/extents.c:5061
 #2: ffff88805c2821b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.3.40/6310: 2, last CPU#1:
 #0: ffff888057790528 (sb_writers#4){.+.+}-{0:0}, at: mnt_want_write_file+0=
x63/0x210 fs/namespace.c:575
 #1: ffff88805c2821b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.1.58/6380: 3, last CPU#1:
 #0: ffff8880565cc528 (sb_writers#4){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2765 [inline]
 #0: ffff8880565cc528 (sb_writers#4){.+.+}-{0:0}, at: vfs_fallocate+0x5e9/0=
x7f0 fs/open.c:337
 #1: ffff88805ae947d8 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: inode_=
lock include/linux/fs.h:1027 [inline]
 #1: ffff88805ae947d8 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: ext4_f=
allocate+0x1e3/0x410 fs/ext4/extents.c:5061
 #2: ffff888026e2e1b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.1.58/6392: 2, last CPU#1:
 #0: ffff8880565cc528 (sb_writers#4){.+.+}-{0:0}, at: mnt_want_write_file+0=
x63/0x210 fs/namespace.c:575
 #1: ffff888026e2e1b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.0.77/6467: 3, last CPU#1:
 #0: ffff88805a5ca528 (sb_writers#4){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2765 [inline]
 #0: ffff88805a5ca528 (sb_writers#4){.+.+}-{0:0}, at: vfs_fallocate+0x5e9/0=
x7f0 fs/open.c:337
 #1: ffff888044fec7d8 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: inode_=
lock include/linux/fs.h:1027 [inline]
 #1: ffff888044fec7d8 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: ext4_f=
allocate+0x1e3/0x410 fs/ext4/extents.c:5061
 #2: ffff888060c581b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.0.77/6481: 2, last CPU#0:
 #0: ffff88805a5ca528 (sb_writers#4){.+.+}-{0:0}, at: mnt_want_write_file+0=
x63/0x210 fs/namespace.c:575
 #1: ffff888060c581b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.2.94/6587: 3, last CPU#1:
 #0: ffff888057560528 (sb_writers#4){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2765 [inline]
 #0: ffff888057560528 (sb_writers#4){.+.+}-{0:0}, at: vfs_fallocate+0x5e9/0=
x7f0 fs/open.c:337
 #1: ffff888061401ab8 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: inode_=
lock include/linux/fs.h:1027 [inline]
 #1: ffff888061401ab8 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: ext4_f=
allocate+0x1e3/0x410 fs/ext4/extents.c:5061
 #2: ffff8880605aa1b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.2.94/6600: 2, last CPU#1:
 #0: ffff888057560528 (sb_writers#4){.+.+}-{0:0}, at: mnt_want_write_file+0=
x63/0x210 fs/namespace.c:575
 #1: ffff8880605aa1b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.4.101/6631: 3, last CPU#1:
 #0: ffff88803c7ac528 (sb_writers#4){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2765 [inline]
 #0: ffff88803c7ac528 (sb_writers#4){.+.+}-{0:0}, at: vfs_fallocate+0x5e9/0=
x7f0 fs/open.c:337
 #1: ffff888061403148 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: inode_=
lock include/linux/fs.h:1027 [inline]
 #1: ffff888061403148 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: ext4_f=
allocate+0x1e3/0x410 fs/ext4/extents.c:5061
 #2: ffff88803bfba1b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.4.101/6642: 2, last CPU#1:
 #0: ffff88803c7ac528 (sb_writers#4){.+.+}-{0:0}, at: mnt_want_write_file+0=
x63/0x210 fs/namespace.c:575
 #1: ffff88803bfba1b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.6.139/6930: 3, last CPU#0:
 #0: ffff88805db9c528 (sb_writers#4){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2765 [inline]
 #0: ffff88805db9c528 (sb_writers#4){.+.+}-{0:0}, at: vfs_fallocate+0x5e9/0=
x7f0 fs/open.c:337
 #1: ffff8880616074f8 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: inode_=
lock include/linux/fs.h:1027 [inline]
 #1: ffff8880616074f8 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: ext4_f=
allocate+0x1e3/0x410 fs/ext4/extents.c:5061
 #2: ffff8880402da1b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.6.139/6938: 2, last CPU#0:
 #0: ffff88805db9c528 (sb_writers#4){.+.+}-{0:0}, at: mnt_want_write_file+0=
x63/0x210 fs/namespace.c:575
 #1: ffff8880402da1b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.8.153/7044: 3, last CPU#1:
 #0: ffff88803c38a528 (sb_writers#4){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2765 [inline]
 #0: ffff88803c38a528 (sb_writers#4){.+.+}-{0:0}, at: vfs_fallocate+0x5e9/0=
x7f0 fs/open.c:337
 #1: ffff88805acb0428 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: inode_=
lock include/linux/fs.h:1027 [inline]
 #1: ffff88805acb0428 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: ext4_f=
allocate+0x1e3/0x410 fs/ext4/extents.c:5061
 #2: ffff8880681201b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.8.153/7047: 2, last CPU#1:
 #0: ffff88803c38a528 (sb_writers#4){.+.+}-{0:0}, at: mnt_want_write_file+0=
x63/0x210 fs/namespace.c:575
 #1: ffff8880681201b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.5.173/7153: 3, last CPU#1:
 #0: ffff8880388f0528 (sb_writers#4){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2765 [inline]
 #0: ffff8880388f0528 (sb_writers#4){.+.+}-{0:0}, at: vfs_fallocate+0x5e9/0=
x7f0 fs/open.c:337
 #1: ffff8880615a5320 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: inode_=
lock include/linux/fs.h:1027 [inline]
 #1: ffff8880615a5320 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: ext4_f=
allocate+0x1e3/0x410 fs/ext4/extents.c:5061
 #2: ffff88805f0fe1b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.5.173/7164: 2, last CPU#1:
 #0: ffff8880388f0528 (sb_writers#4){.+.+}-{0:0}, at: mnt_want_write_file+0=
x63/0x210 fs/namespace.c:575
 #1: ffff88805f0fe1b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.7.174/7156: 3, last CPU#1:
 #0: ffff88805f2d2528 (sb_writers#4){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2765 [inline]
 #0: ffff88805f2d2528 (sb_writers#4){.+.+}-{0:0}, at: vfs_fallocate+0x5e9/0=
x7f0 fs/open.c:337
 #1: ffff8880615a0f70 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: inode_=
lock include/linux/fs.h:1027 [inline]
 #1: ffff8880615a0f70 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: ext4_f=
allocate+0x1e3/0x410 fs/ext4/extents.c:5061
 #2: ffff8880354ea1b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.7.174/7166: 2, last CPU#0:
 #0: ffff88805f2d2528 (sb_writers#4){.+.+}-{0:0}, at: mnt_want_write_file+0=
x63/0x210 fs/namespace.c:575
 #1: ffff8880354ea1b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.9.193/7262: 3, last CPU#1:
 #0: ffff88805a8fa528 (sb_writers#4){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2765 [inline]
 #0: ffff88805a8fa528 (sb_writers#4){.+.+}-{0:0}, at: vfs_fallocate+0x5e9/0=
x7f0 fs/open.c:337
 #1: ffff88805ac874f8 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: inode_=
lock include/linux/fs.h:1027 [inline]
 #1: ffff88805ac874f8 (&sb->s_type->i_mutex_key#10){++++}-{4:4}, at: ext4_f=
allocate+0x1e3/0x410 fs/ext4/extents.c:5061
 #2: ffff88805a8f81b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.9.193/7269: 2, last CPU#1:
 #0: ffff88805a8fa528 (sb_writers#4){.+.+}-{0:0}, at: mnt_want_write_file+0=
x63/0x210 fs/namespace.c:575
 #1: ffff88805a8f81b0 (&journal->j_barrier){+.+.}-{4:4}, at: jbd2_journal_l=
ock_updates+0x2cc/0x370 fs/jbd2/transaction.c:886
locks held by syz.0.520/8074: 1, on CPU#0:
 #0: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire inc=
lude/linux/rcupdate.h:309 [inline]
 #0: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock includ=
e/linux/rcupdate.h:849 [inline]
 #0: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: class_rcu_constructo=
r include/linux/rcupdate.h:1216 [inline]
 #0: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: unwind_next_frame+0x=
8f/0x2550 arch/x86/kernel/unwind_orc.c:495
locks held by syz.1.521/8076: 4, on CPU#0:
 #0: ffff888037451128 (&f->f_pos_lock){+.+.}-{4:4}, at: fdget_pos+0x11e/0x1=
60 fs/file.c:1413
 #1: ffff88801d6ee528 (sb_writers#5){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2765 [inline]
 #1: ffff88801d6ee528 (sb_writers#5){.+.+}-{0:0}, at: vfs_write+0x231/0xbb0=
 fs/read_write.c:663
 #2: ffff88803c71ec90 (&sb->s_type->i_mutex_key#15){+.+.}-{4:4}, at: inode_=
lock include/linux/fs.h:1027 [inline]
 #2: ffff88803c71ec90 (&sb->s_type->i_mutex_key#15){+.+.}-{4:4}, at: shmem_=
file_write_iter+0x82/0x120 mm/shmem.c:3716
 #3: ffff88803c71edc8 (&xa->xa_lock#7){+.+.}-{3:3}, at: spin_lock_irq inclu=
de/linux/spinlock_rt.h:96 [inline]
 #3: ffff88803c71edc8 (&xa->xa_lock#7){+.+.}-{3:3}, at: shmem_add_to_page_c=
ache+0x76f/0xc10 mm/shmem.c:1152
locks held by syz.2.522/8078: 5, on CPU#0:
 #0: ffff888036c76928 (&f->f_pos_lock){+.+.}-{4:4}, at: fdget_pos+0x11e/0x1=
60 fs/file.c:1413
 #1: ffff88801d6ee528 (sb_writers#5){.+.+}-{0:0}, at: file_start_write incl=
ude/linux/fs.h:2765 [inline]
 #1: ffff88801d6ee528 (sb_writers#5){.+.+}-{0:0}, at: vfs_write+0x231/0xbb0=
 fs/read_write.c:663
 #2: ffff8880422c1a10 (&sb->s_type->i_mutex_key#15){+.+.}-{4:4}, at: inode_=
lock include/linux/fs.h:1027 [inline]
 #2: ffff8880422c1a10 (&sb->s_type->i_mutex_key#15){+.+.}-{4:4}, at: shmem_=
file_write_iter+0x82/0x120 mm/shmem.c:3716
 #3: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire inc=
lude/linux/rcupdate.h:309 [inline]
 #3: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock includ=
e/linux/rcupdate.h:849 [inline]
 #3: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: class_rcu_constructo=
r include/linux/rcupdate.h:1216 [inline]
 #3: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: unwind_next_frame+0x=
8f/0x2550 arch/x86/kernel/unwind_orc.c:495
 #4: ffff8880b843cfa0 (&rq->__lock){-...}-{2:2}, at: raw_spin_rq_lock_neste=
d+0x2d/0x160 kernel/sched/core.c:705
locks held by syz.4.523/8080: 3, on CPU#0:
 #0: ffff88804252b588 (vm_lock){++++}-{0:0}, at: lock_vma_under_rcu+0x1d1/0=
x500 mm/mmap_lock.c:338
 #1: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire inc=
lude/linux/rcupdate.h:309 [inline]
 #1: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock includ=
e/linux/rcupdate.h:849 [inline]
 #1: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: __pte_offset_map+0x2=
9/0x200 mm/pgtable-generic.c:302
 #2: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire inc=
lude/linux/rcupdate.h:309 [inline]
 #2: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock includ=
e/linux/rcupdate.h:849 [inline]
 #2: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: __rt_spin_lock kerne=
l/locking/spinlock_rt.c:50 [inline]
 #2: ffffffff8f3c1740 (rcu_read_lock){....}-{1:3}, at: rt_spin_lock+0x1e2/0=
x400 kernel/locking/spinlock_rt.c:57

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

NMI backtrace for cpu 0
CPU: 0 UID: 0 PID: 41 Comm: khungtaskd Not tainted syzkaller #0 PREEMPT_{RT=
,(full)}=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 nmi_cpu_backtrace+0x274/0x2d0 lib/nmi_backtrace.c:123
 nmi_trigger_cpumask_backtrace+0x17d/0x390 lib/nmi_backtrace.c:66
 trigger_all_cpu_backtrace include/linux/nmi.h:164 [inline]
 __sys_info lib/sys_info.c:157 [inline]
 sys_info+0x135/0x170 lib/sys_info.c:165
 check_hung_uninterruptible_tasks kernel/hung_task.c:377 [inline]
 watchdog+0x1073/0x10f0 kernel/hung_task.c:598
 kthread+0x38b/0x470 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
Sending NMI from CPU 0 to CPUs 1:
NMI backtrace for cpu 1
CPU: 1 UID: 0 PID: 40 Comm: pr/ttyS0 Not tainted syzkaller #0 PREEMPT_{RT,(=
full)}=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 11/25/2026
RIP: 0010:io_serial_in+0x77/0xc0 drivers/tty/serial/8250/8250_port.c:425
Code: e8 fe a1 51 fc 44 89 f9 d3 e3 49 83 ee 80 4c 89 f0 48 c1 e8 03 42 80 =
3c 20 00 74 08 4c 89 f7 e8 ef ae c5 fc 41 03 1e 89 da ec <0f> b6 c0 5b 41 5=
c 41 5e 41 5f e9 ca 78 08 06 cc 44 89 f9 80 e1 07
RSP: 0000:ffffc90000b178b8 EFLAGS: 00000202
RAX: 1ffffffff362f700 RBX: 00000000000003fd RCX: 0000000000000000
RDX: 00000000000003fd RSI: 0000000000000000 RDI: 0000000000000000
RBP: dffffc0000000000 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: ffffffff85767450 R12: dffffc0000000000
R13: 0000000000000000 R14: ffffffff9b17bdc0 R15: 0000000000000000
FS:  0000000000000000(0000) GS:ffff8881247f6000(0000) knlGS:000000000000000=
0
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f40ddb58000 CR3: 0000000035786000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 serial_in drivers/tty/serial/8250/8250.h:134 [inline]
 serial_lsr_in drivers/tty/serial/8250/8250.h:156 [inline]
 wait_for_lsr+0x190/0x300 drivers/tty/serial/8250/8250_port.c:2036
 serial8250_fifo_wait_for_lsr_thre drivers/tty/serial/8250/8250_port.c:3294=
 [inline]
 __serial8250_console_fifo_write+0xd0/0x3f0 drivers/tty/serial/8250/8250_po=
rt.c:3369
 serial8250_console_fifo_write drivers/tty/serial/8250/8250_port.c:3402 [in=
line]
 __serial8250_console_write drivers/tty/serial/8250/8250_port.c:3456 [inlin=
e]
 serial8250_console_write+0xaa2/0x1220 drivers/tty/serial/8250/8250_port.c:=
3520
 nbcon_emit_next_record+0xef5/0x1a90 kernel/printk/nbcon.c:-1
 nbcon_emit_one kernel/printk/nbcon.c:1157 [inline]
 nbcon_kthread_func+0x6d9/0x8d0 kernel/printk/nbcon.c:1271
 kthread+0x38b/0x470 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisec=
tion

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
