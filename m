Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506481;
	b=1noWrveZorefqsJ39PE3zmyAx3AXePG93Of0RaFdxXVkLRb6yVxYksmlKZspwQZWLMqx
	 yIJeRSaaoVRnOLDemDaz/nyhXa7Ziw6rIxWGUlPpJNOQRVze0exjkyutC/1tAP+JGmstT
	 Se1XMx5F+NEV21otCau9Sgnq/TIJwmWiKZUr/z9chwkwtoF89nvcdVlz7ZCKIumlC35dz
	 lUmgqB+iT9LIiPD0gnKMM7ZJnQkj490t+PGxr09GQGRO58EcB1w/p/3jXISeGQ5wnaA7B
	 gPXjXL+l1YOaAxPzvq9tFYAOPFn1WAEeHq6SVF3TNXJ4W9KU1+Bq8FBPTBnpvEpZmAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506481;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=Nh/JcbydDAz3EHKWEn+E3yH13CDPkM/Q2i01yUv27Ao=;
	b=HRlKt6hBFHX+g+rNblPBjwkQtN7rr2G5Fy6m4+TMg4ip44QXc5U2Obh39a36nczLYgus
	 DJsvanjtcT8Ym+BG2rX/T7L8Dtp6hBmH3D6xb5TcNk2+X2FMLP4lMPHggSxYu0KwHcN4I
	 N+B7W9WSj3MNdLAROiIrkVCWKUv51vA0CMjIUX7fgFdErlz5bJ2PtstCbuG8ZUheZfDwo
	 aaDZRk6ajwfKGqHJNy8dF0LqROc51+ZmOdfE+ORvZQe/SlU+KHUDhm+/nL/c1C8sWtMUr
	 X8xli2sMZxA+oj013d/PrnaaVTC/U21qTdEXAKOeT1Le/+ZOk35oQhw0rkZh8vJCIPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=diAdffTN;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE7A606A31D;
	Thu, 17 Dec 2026 11:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=diAdffTN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797506432;
	bh=Nh/JcbydDAz3EHKWEn+E3yH13CDPkM/Q2i01yUv27Ao=;
	h=From:Mime-Version:Subject:Message-Id:Date:To;
	b=diAdffTNkgSa4MBgEUlJuldU59QWjVt2p2GKYweOdihoI4x75mKRFr5YyHg7X+tEp
	 5Qk9vboUPuhCQOT0js2hWQjuEDrnjKrWsR43gDdt0Iv531MCsqzV1IioilKwciolyz
	 TTYh6tmwufP8jg+Ix6/WuBnORyKhtVQtBAKMHZ9Y=
X-QQ-mid: esmtpsz10t1797506427t2ca31ad6
X-QQ-Originating-IP: vEvDXSgoeJJhqHpfxys0J5/gFbatQEDQ3YWoOHse2Tk=
Received: from smtpclient.apple ( [202.120.234.212])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 17 Dec 2026 19:20:24 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7619800767507388454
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
Subject: [BUG] ext4: slab-use-after-free write in ext4_insert_dentry() after
 do_split() on encrypted+casefolded dir
Message-Id: <41CD172C-70C0-41CF-9979-3B303A88904F@m.fudan.edu.cn>
Date: Thu, 17 Dec 2026 19:20:12 +0800
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
 Jan Kara <jack@suse.cz>,
 Baokun Li <libaokun@linux.alibaba.com>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>,
 linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
To: Theodore Ts'o <tytso@mit.edu>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: MvW0gkkpO9JeSd2xvZ98qtNlf+/fWc8ut5sjdNrmYcmkKy/91vk2Oc+G
	hM0Z9YNGd1Ky+bQiiy1kWGWHpOxa3lO5VU5lKFg4cfbHK3EJrcX8lIZ8G7sVIwuUm9EiXPl
	AfAacrDpkukIoa/hlTBGCIBgROBjlqc3n03BvUYmD/L+Ji4p3RccqH//EixJqGV4jDGjqop
	SnLCrgiUbQWWB6a0PZvbyvoL6wwGTe0aBq1JIiMNZFR7yf8Q4FpN/GSV7EA2LGhfVrm/X45
	m+Cz/0ufaWNK/5GGAz8PVBu9DFbVEIj4DyWhYZVgWRXFgxVSAwzBCZwHrCNxAgTOhDRstpk
	bfhjy4Mhl8bs5nl4iGxsGhNKva6MBdh87ef7U7fe8Oc5drAxsAfeOdXhtS6z0+d+dqitXRo
	fVQDdHTUibhbf7yUOtRzF9lFUrRpZU3hHGB+epJujgcEjRuQTZi8gQlFMzOWUFBPOP2sVv9
	GjMg1oI2ajqTKZuixBHKUI7B+gi4vXazNSRsFs2BJWYn6+hMSguY76mUy7Aj23dHDQUBZOp
	x8qfCnP+TRhHORZ923Pzxa5rClDzeIWPiMlpcO5ah4GZ8vBw/YJVAhPSOjE/+HlCYEppyfy
	hqQPLBp8s2LhiQmQErRYSxeO0T46Z7xe0IOVrtEV+3jtMBbzTJ+iznbgJ5ejiQ0OLwgcrDJ
	3JfWKYjlK4X4zMvfIMYuFYivkXRD9JWDbOsH+Q0tcDliw4t9wonUx7FJxBAcMyMIVWc7elU
	EFeyvSiQ88rdhxCtNd0tarntILOoACanePp2ldhk8+dPRftGeLCEshOaVKRy7SuC0IvtWAS
	AkFyUdlIEtCSo4SU/G3FX3QKveB50foqX21s7ZyXqKnMzGaha70UBlP3PKlYHlclcDkDdrE
	fV3EsYrNZELfwQVpNqSuEyrv34WonCi02r/x2CSnQSrZ2Xu3Mh3XvEVjc5qbgbzN/G0K4PQ
	jt6+6Y9gRX4DCzrmxj39bJVWAjuitN70OfnMRuf7aOCZhLJ+H3Iil6Rp6p/UUZm4msrASoF
	CpabH/OA==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

Hi Ted and ext4 maintainers,

While auditing commit 94824ac9a8aa ("ext4: fix off-by-one error in
do_split"), we found a remaining out-of-bounds / slab-use-after-free
write in ext4_insert_dentry() that still reproduces on linux-next
(next-20261216, commit 7689e5ba871e9f586cf016f475187f3a31f645bd).

Root cause
----------
In an encrypted + casefolded directory (ext4_hash_in_dirent(dir) is
true), crafted entries (such as "."/".." or fake entries with
file_type 0xDE) pass ext4_check_dir_entry() with minimal hash-free
on-disk rec_len (12 bytes), whereas dx_move_dirents() and
dx_pack_dirents() repack them using hash-inclusive lengths (20 bytes
each).

Because do_split() (fs/ext4/namei.c:1807-1824) estimates split fullness
using raw map[i].size instead of the repacked length, dx_move_dirents()
can overfill the new leaf block (bh2), leaving less free space than the
entry being inserted (e.g., 43 repacked entries =3D 860 bytes in a =
1024-byte
block, leaving < 184 bytes). add_dirent_to_buf() then invokes
ext4_insert_dentry() directly on the returned de without verifying that
the remaining space fits fname_len(fname), causing memcpy() at
fs/ext4/namei.c:1942 to write 240 bytes past the end of the directory
block buffer into the adjacent page.

Environment
-----------
- Tree: linux-next next-20261216 =
(7689e5ba871e9f586cf016f475187f3a31f645bd)
- Arch: x86_64 (QEMU)
- Relevant config: CONFIG_EXT4_FS=3Dy, CONFIG_FS_ENCRYPTION=3Dy,
  CONFIG_UNICODE=3Dy, CONFIG_KASAN=3Dy, CONFIG_BLK_DEV_LOOP=3Dy

Decoded KASAN report
--------------------
BUG: KASAN: slab-use-after-free in ext4_insert_dentry =
(fs/ext4/namei.c:1942)
Write of size 240 at addr ff1100000f2e5f64 by task poc/240

CPU: 1 UID: 0 PID: 240 Comm: poc Not tainted 7.4.0-rc7-next-20261216 #1 =
PREEMPT(lazy)
Call Trace:
 <TASK>
 dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
 print_address_description.constprop.0 (mm/kasan/report.c:378)
 print_report (mm/kasan/report.c:482)
 kasan_report (mm/kasan/report.c:595)
 kasan_check_range (mm/kasan/generic.c:194 mm/kasan/generic.c:200)
 __asan_memcpy (mm/kasan/shadow.c:106)
 ext4_insert_dentry (fs/ext4/namei.c:1942)
 add_dirent_to_buf (fs/ext4/namei.c:1988)
 ext4_dx_add_entry (fs/ext4/namei.c:2490)
 __ext4_add_entry (fs/ext4/namei.c:2247)
 ext4_add_nondir (fs/ext4/namei.c:2320 fs/ext4/namei.c:2643)
 ext4_symlink (fs/ext4/namei.c:3273)
 vfs_symlink (fs/namei.c:5914 fs/namei.c:5893)
 filename_symlinkat (fs/namei.c:5939)
 __x64_sys_symlink (fs/namei.c:5966)
 </TASK>

The buggy address belongs to the physical page:
page: refcount:3 mapcount:0 mapping:00000000fc97041e index:0x3f =
pfn:0xf2e5
aops:def_blk_aops ino:700000 dentry name(?):""

Memory state around the buggy address:
 ff1100000f2e5f00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
 ff1100000f2e5f80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
>ff1100000f2e6000: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                   ^

Notes
-----
This issue was found with the assistance of automated testing / LLM
analysis, and has been manually verified on linux-next. A standalone C
reproducer and full .config are ready and can be shared privately with
the maintainer upon request (or posted on-list if preferred).

Best regards,
Kun Hu=
