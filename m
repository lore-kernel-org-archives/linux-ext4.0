Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615073;
	b=pOjJ/gI7aX1plklAJ/iEQYWX7kU8St76T5bMqdYWhCQlLUwDYWaiXvc1/pLD8+/SiaOl
	 pls3Qb8tlh0OwqMn23EdGpG0VJFImWgGkF/+q62GL0i7UBAyCY0UqRdPy1DHFDlWnPHKI
	 Oy+Xln+PpHeg6RDx53Xfrfeenc5iigjy7bAxBTHsEe5RdSX9zM0GeOIMWHHEiI6ORggFJ
	 vWa/hIjoTj3fsE0urGUp1erpHtg+lTdf9F5CHKRdexmTLMUYniSZVMGhM7OZ/ftwGkHOe
	 qZaK1I0KfvLKtjuYHmchYBLFwBjrhDg40dqTRjFZL3hng+7XKQ8ng+75i5HD0+EedWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615073;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=C43qXh3lzx8+Rsu6VrOlR4nNinNY7CEgEaSYxnX1sGs=;
	b=fBj+V1p1UcZN3ae2k+CTd9L94z3dV+1PHmcwFuoBLG+J/w69TBxTZ//c7hElU2tjoRe3
	 jFmpJb4pR5MB8edA+u9JY8h4VgPkv+UTpXnW59AWxyznG7y9e43zHUJelMQ/QFt1MzSbG
	 Oc34Fmxvn6fkMSIqvhwILcg08/nC94j0CN/E4iAoM8fw2trqgGViki4F7GmOBKnCKW0dq
	 TDJJwuhR4FGjSi+zfLDXKSNof1Z+kBbpNmPsf4qN3eFUUNkMjzIZvkZfo0JOHZGgHn1Pn
	 ZsnEtJLIyXpakM+LwMCWqvjHb88OldiSPl/GRtfEhzktA7qGeDP/fFqJh3dQWwyd2pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=sfLMeCEr;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAC1606A32D;
	Fri, 18 Dec 2026 17:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EAC1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=sfLMeCEr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797614987;
	bh=C43qXh3lzx8+Rsu6VrOlR4nNinNY7CEgEaSYxnX1sGs=;
	h=From:Mime-Version:Subject:Message-Id:Date:To;
	b=sfLMeCErzH8hoRkmL3Dz3CXhqeIgZc+tclhkXy7IcWTIUImd0wf5GZXwv4C+X1Hf1
	 9V99j/d92qctLRWAMouAaJAhnTZRnjPShSQCoOqha8prhbR9y4IavXVn3wrTLS4Uqg
	 qPQ3r5vM3/rz3GpqF21xsgvLkgW15CkyImhbDv/c=
X-QQ-mid: zesmtpgz5t1797614981tab513880
X-QQ-Originating-IP: h4GStOtEl1PpgPi/pjsTB9x0ihhisOS/GZkbYoLaF0w=
Received: from smtpclient.apple ( [202.120.234.212])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 01:29:39 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4996251620753218960
From: =?utf-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: [BUG] ocfs2/jbd2: null-ptr-deref in jbd2_journal_update_sb_errno() on
 mount failure
Message-Id: <0FA09DCE-DC1E-4E56-A460-4E540C82A3AE@m.fudan.edu.cn>
Date: Sat, 19 Dec 2026 01:29:28 +0800
Cc: Heming Zhao <heming.zhao@suse.com>,
 ocfs2-devel@lists.linux.dev,
 linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
To: Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>,
 Joseph Qi <joseph.qi@linux.alibaba.com>,
 Theodore Ts'o <tytso@mit.edu>,
 Jan Kara <jack@suse.cz>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: OPD0LeIz4IX2QMZ8QXpSwfk6/ohtY2d0xfHN7DUu6+Ig0Sier7mKJYtf
	3wFkxttR+4f2kL/Z0bdCUe+ElFPnTrHhP1LDL1e6o/DDBHz4s8F4lseQJ+SsobtOC3WJ2Lf
	FaAgWP90z7RLbCLO9yRcPu0P+PLGfg8hj+K0k13cMe99PvXmC16/kKb27j+f1gW5Q98Hvkx
	DO9LI8t/AloGmlbk7GWGP4eyygzVUrJcqWz51vdc1TfxfKo/7TF0EAswSy0QS19NNvw7ggm
	ou7ARvHWdQivniZOKCx0qUPYybGj57w5EGUapEWKcEG5klvvkHIqAGHixl4Aq/3P1erHXCR
	z5o6AQf1+RuRcyBic8a6ylUP88xrrHXy6S9QZP7Sprb0c5jbhdfT+a3kpwAX/rYNH+O+LGo
	c3yDLv6p8SHfu7HukHSYNN/QRAc3X3iwh3EE8gWkwveqZsRN6cm71NO/dRRAWxDQNEyftC9
	mM13wEYvuBgK1EhVkNdkqYIeQfI45G9zLHuLr1q6hWL/4qi7nHwnePr+7f04+TzgOf/5BL5
	tv1msOB9BgdmNPehkj91OL5yPAjVeZ72jKS71BBswD79ycJ3RWgmv8ybkCrCiloQ9/3d/bq
	TpFNTIrSCZxtAmtG+2AjIMs4fROH2W4olAoKl2E9SMAifiA3+rxbkZMwWrrtZd60MPDCrHm
	lPJwNEr+yNeaEybgcg3j/FaEcWdf9oeD8xA+WRrjAcYqw7l+cDR5hQM1LAESkN5rMQKHJL8
	YlD+UC/duIf00L/wHNWQ6v+xQP8+U6ybwaS3brV5fkHeZLhJC458/tXJM7Fz/9ugJQfpfug
	pHv+dPNK9zMvRdX5CtOk1PZ8yM4Ha8XLT1c/nLGuybuoSH0n1SxYJq/EqmwJx6YQ/IUkCYd
	BzEkLi0zUxFfCi5SNlObD5l2Gd8zpXvM536ujwMIWnM3285yu25K0zQ3PbL3RIu8WLvqW4j
	GyF63jFqQCZgvC5aWUwBFe2NDC0NCJ+Epq3UmHkJDxH2qdEei7iZJwZIuxhSsv6wZRQ2/t4
	KYdVyE0g7jtczhJm8n8Q4OEHNyM4igVrxGpWCre+ZRUaUR6AkTU5npgvWBRM4=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

Hi all,

Mounting a corrupted ocfs2 image hits a NULL pointer dereference in
jbd2_journal_update_sb_errno() on next-20261217 (4ec6bc80cce1).

When ocfs2_journal_load() fails with -EINVAL ("JBD2: Journal too short"
/ "JBD2: journal reset failed"), the mount error path runs
ocfs2_mount_volume -> ocfs2_journal_shutdown -> jbd2_journal_destroy ->
jbd2_journal_abort -> jbd2_journal_update_sb_errno =
(fs/jbd2/journal.c:2056),
which attempts to lock a NULL journal->j_sb_buffer (write of size 8 at
addr 0x0).

Preceding dmesg lines:
  JBD2: Journal too short (blocks 65794-16384).
  JBD2: journal reset failed
  (poc,257,0):ocfs2_journal_load:1189 ERROR: Failed to load journal!
  (poc,257,0):ocfs2_check_volume:2420 ERROR: ocfs2 journal load failed! =
-22
  (poc,257,0):ocfs2_check_volume:2476 ERROR: status =3D -22
  (poc,257,0):ocfs2_mount_volume:1795 ERROR: status =3D -22
  Aborting journal on device loop0-27.

Tested on:
  linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
  x86_64 QEMU, gcc 11.5.0

Config & reproducer:
  =
https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261=
217.config
  =
https://raw.githubusercontent.com/pghk13/poc/main/ocfs2-jbd2_journal_updat=
e_sb_errno/repro.c

  gcc -O2 -pthread repro.c -o repro && ./repro

KASAN report:

BUG: KASAN: null-ptr-deref in jbd2_journal_update_sb_errno =
(include/linux/instrumented.h:112 =
include/asm-generic/bitops/instrumented-lock.h:57 =
include/linux/buffer_head.h:481 include/linux/buffer_head.h:487 =
fs/jbd2/journal.c:2056)
Write of size 8 at addr 0000000000000000 by task poc/257

CPU: 0 UID: 0 PID: 257 Comm: poc Not tainted 7.4.0-rc7-next-20261217 #1 =
PREEMPT(lazy)
Call Trace:
<TASK>
dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
print_report (mm/kasan/report.c:485)
kasan_report (mm/kasan/report.c:595)
kasan_check_range (mm/kasan/generic.c:194 mm/kasan/generic.c:200)
__kasan_check_write (mm/kasan/shadow.c:37)
jbd2_journal_update_sb_errno (include/linux/instrumented.h:112 =
include/asm-generic/bitops/instrumented-lock.h:57 =
include/linux/buffer_head.h:481 include/linux/buffer_head.h:487 =
fs/jbd2/journal.c:2056)
jbd2_journal_abort (fs/jbd2/journal.c:2628)
jbd2_journal_destroy (fs/jbd2/journal.c:2179)
ocfs2_journal_shutdown (fs/ocfs2/journal.c:1126)
ocfs2_mount_volume.isra.0 (fs/ocfs2/super.c:1817)
ocfs2_fill_super (fs/ocfs2/super.c:1083)
get_tree_bdev_flags (fs/super.c:2111)
get_tree_bdev (fs/super.c:2134)
ocfs2_get_tree (fs/ocfs2/super.c:1196)
vfs_get_tree (fs/super.c:2171)
fc_mount (fs/namespace.c:1295)
do_new_mount (fs/namespace.c:4081 fs/namespace.c:4157)
path_mount (fs/namespace.c:4508)
__x64_sys_mount (fs/namespace.c:4521 fs/namespace.c:4748 =
fs/namespace.c:4725 fs/namespace.c:4725)
</TASK>

Note: this was found using automated testing with LLM assistance=20
and manually verified on next-20261217.

Thanks,
Kun Hu=
