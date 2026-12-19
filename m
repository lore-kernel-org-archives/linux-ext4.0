Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685978;
	b=hkPruc7W6GXkvmHdPSHLhUk+vvB5G2ydA2ft3c3/gb6DIfRNqXDJ1C6bVEYXHS44TApZ
	 llSF43Evo1lGAp2X9CaWYBACiJHOhKhJfTSR5hWFskm8ayHPkzAtqCw+UXNL+iUYSmGle
	 xzoVPXuGAApn4IAxFlwMdQ9wfY1a8lPPZoafS2ZflBfGTTjKRjTUAUUcdAN1t1xQHb03k
	 jRM67fGBxBKNO4Q9+5D35EUY2U1OyoQfAT5VsTQq5TGRUad4VnRNxO+Snrlwh1r+w4yMi
	 A5HTQ1Ed4147MiQ9Sx7zj05MiUoY6nSsd33fb5KmWZpLkStRcDa7A9wjfXFsdCLa6+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685978;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=db84c6ejVelLs6PYb9u+/FYmFNxFaUDY2LE7xHqeBk4=;
	b=4GzxQPUSRqpVCdOd3PvaWVo5dUW5ExIw3/ikmoP7Vkiuti+7xHxWhELkdBigPunho+8N
	 g4tUTAi1gPcmiCr5aPUn53PFafYexXUVntS7tg+ZWHgMWpc7QG8sTl37yHcPHCL6LjVHd
	 R2jTpCFqhriinpTTWWiN6htN4UMWI0X2VowpJcWDESQ9bbIuTSYJlW1dK7VD9s0DBHI7v
	 t9Nbix0L7KWfctqSYYpMT1GI7P9+0AIwxa+SrUCBRFYn7E8HzuSaty0Ot7MDdUCZX4PK3
	 cE8R2e6MW2X6z18rFRc/yXd/NwmXOW6125HFuCy1LsvWwlXX6B4AzdpAaexP8ug7/rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=TC37W7FU;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F83606A332;
	Sat, 19 Dec 2026 13:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F83606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=TC37W7FU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797685941;
	bh=db84c6ejVelLs6PYb9u+/FYmFNxFaUDY2LE7xHqeBk4=;
	h=From:Mime-Version:Subject:Message-Id:Date:To;
	b=TC37W7FU532d0kPBHmcZcKbItJdupKUoM62loiwNU+urNuAHKTxNUbe0k6hauamrb
	 TV7RZlaB1hQmB4OmybQGoxJWa+iiR49QI0whW2YBj9uFlj4MHUler2pxmaXIvDBENT
	 5sgUjYk3hH7jojlz+d9X0pOFSuWns9+SJvb5T61w=
X-QQ-mid: zesmtpgz4t1797685935t50c77354
X-QQ-Originating-IP: ZAx14no6NLzZEG1LKjLF5/cjPDSpjIPb5zvjmAEeO8E=
Received: from smtpclient.apple ( [114.94.184.153])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 21:12:13 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7826021352520421864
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
Subject: [BUG] ext4: reproducer for KASAN out-of-bounds/UAF read in
 ext4_search_dir()
Message-Id: <BAA39729-2D97-484A-97E5-F42E822DA4E4@m.fudan.edu.cn>
Date: Sat, 19 Dec 2026 21:12:02 +0800
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
 Jan Kara <jack@suse.cz>,
 Baokun Li <libaokun@linux.alibaba.com>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>,
 linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
To: Theodore Ts'o <tytso@mit.edu>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: MzNwb/pqyJTkJosRqqzjTXdizxc5VX3qgQaeMgB2utlZU9vevTMnj1JK
	ojd9TLTtesUl/8Y7mgjVGKIl1OBNFRpl9zGiDfqzyljwRHpsmZG5MatFlgJTeezqpKm0lNR
	zNEwea1Z2tv4594sbP6SUdT3syESOvStfjmppI0o6XTa9JAFmrmYgj3HIqN+7uTvnm/xFIm
	KrfE/pM5UuBhULyoYIEbYmFqxwXUeUDiJKwR1Bk9Wneo18o5jA434f3kNl3k1WZUYFXT6aR
	04x9y9GixMeaiQGirNk32GEiM3XOkSTS8IADjOMRBBDWG3/f11H47CxsAzWmcQEYBD9Z3xm
	8UuPHO1DVqN5uUr0gmmskL3zWIoJ3pHtJ091xEUT/6ZcMbNPYEwo40848h2Xkg/fqLPpvKn
	nnGnk77LdfqcLuE+fZzEmFra8uECnvuYXewGp5zUM38hidwa+eONkwX0290HFgwzoT8/K2r
	NGbdcWJMcC9Z3dNBcVlJjIJ6U9NfUwwgN9Qx5EKSzUZjFI8BpdkSng3dm49Q9mMIGE8AiAs
	Uafr92whzfWqNXmh1QAv/1cOO7wR/GmT8uCLWyjzhlobs2mwrGgy9Npjfo0DZ4r75GBt/yW
	5mshpwPgreNJWOtIlSWHQ84DVF/igxtg0zwTz3NCu6Ahu3qgqd/VA30Um9vfKDzUjJ97Nw3
	AXjrs+8aRfMHL00lC2QuFCXpxzJQfmXdFDHjbNjjZp1DzHZ4cUGbuBEno46B2dnxBfruCxk
	QPUb0wPETj+daxgWBvizTUBiqenAookvNe1xFd4X9mGYFiVm10fPfi0gaNHDGZWwywOYjZQ
	ZxiTfcpHgJBkxT1eW8eiclfhePNX1E+wFxbv/CODuR5dpHn9uzqkuc3yF5jaIB9clMiJtgI
	mQe99zlNL9j8ZlY+MNsYb94shgEdfdTQDsZX4XVTqo3Gqkm2AJNqKhHiZ1VpPZW6bGmfZQ8
	zScyvkWRUa1dy2UkIYPnsHI3h22LNCh4dSf6iz8M+8w7e8CwWYBabg9owz7L05rV2IiHuBn
	WGONY0YHohs8jJjhmIpaP4V7WY5+73evfhnpo7lq852j96/3WSvIXUwADWFrx8i5JCf773/
	g==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

Hi ext4 maintainers,

I have a standalone C reproducer for the KASAN 1-byte read in
ext4_search_dir() via ext4_find_inline_entry() that reproduces reliably
on next-20261217 (4ec6bc80cce1).

The call stack matches the open syzbot report "KASAN: use-after-free
Read in ext4_search_dir (3)" (which currently has no reproducer). On
openat() lookup of an inline directory, ext4_find_inline_entry()
(fs/ext4/inline.c:1682) calls ext4_search_dir() (fs/ext4/namei.c:1316),
where reading de->name_len walks past the inline directory buffer into
an adjacent freed page (refcount:0, reported by KASAN as
use-after-free).

Tested on:
  linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
  x86_64 QEMU, gcc 11.5.0

Config & reproducer:
  =
https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261=
217.config
  =
https://raw.githubusercontent.com/pghk13/poc/main/ext4-ext4_search_dir/rep=
ro.c

  gcc -O2 -pthread repro.c -o repro && ./repro

KASAN report:

BUG: KASAN: use-after-free in ext4_search_dir (fs/ext4/namei.c:1316)
Read of size 1 at addr ff11000016ca000a by task poc/246

CPU: 1 UID: 0 PID: 246 Comm: poc Not tainted 7.4.0-rc7-next-20261217 #1 =
PREEMPT(lazy)
Call Trace:
<TASK>
dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
print_address_description.constprop.0 (mm/kasan/report.c:378)
print_report (mm/kasan/report.c:482)
kasan_report (mm/kasan/report.c:595)
__asan_report_load1_noabort (mm/kasan/report_generic.c:378)
ext4_search_dir (fs/ext4/namei.c:1316)
ext4_find_inline_entry (fs/ext4/inline.c:1682)
__ext4_find_entry (fs/ext4/namei.c:1392)
ext4_lookup (fs/ext4/namei.c:1553 fs/ext4/namei.c:1619)
lookup_open (fs/namei.c:1941 fs/namei.c:1933 fs/namei.c:4660)
open_last_lookups (fs/namei.c:4896)
path_openat (fs/namei.c:5135 (discriminator 1))
do_file_open (fs/namei.c:5167)
do_sys_openat2 (fs/open.c:1501 (discriminator 1))
__x64_sys_openat (fs/open.c:1507 fs/open.c:1523 fs/open.c:1518 =
fs/open.c:1518)
</TASK>

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x1e =
pfn:0x16ca0

Memory state around the buggy address:
 ff11000016c9ff00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
 ff11000016c9ff80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
>ff11000016ca0000: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
                      ^
 ff11000016ca0080: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
 ff11000016ca0100: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff

Thanks,
Kun=
