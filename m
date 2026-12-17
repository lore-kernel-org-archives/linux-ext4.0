Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.45.100.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513147;
	b=Hh1N6DysTcw2T6D7/cae4UU3/xa8/7AHeQkUt4zLjdVPbA3e01Y81QXT6zQZ1fVXyWlg
	 YsMeHOjHnkn7Krx9bO2ILcPjqhjuHGrCiVeEn9wmpO6QuYumwlb0bpIIT0UmMPLnoCLDw
	 D+IrRZM1NxFI/qVAfV4VCskdGWsffnIFjjUS937WAMRxd91wkBl2elCKVqhIPIe/AsG+a
	 kxM2cwH+P2B6InHABgqv8MklEZAxsrNw0QraAZ6eWZuFj13dUvgq+nVXc/xHmltq0HPzm
	 fvDw6tA1bqV18bsdp92mATU4cuDpCO23t/nn1YW5qFIQaSrsmCeoGr84eherX/ctXbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513147;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/e4Fr+/DH3M7P7nINGvCj1sZsIOJvSdpOVSo0ovWglY=;
	b=W+4DBk/3WIMIlg+fQMzEGA6v84MCLYq28uX6eQbzGOg5xD32yYJsfz9hiiEz5VD8KD44
	 tZa9H4rFQoq79q1zBy5IcNRyfZlv1tFimKi4wnBDlT5CvCx8xCsnuCO4kDluzvTkWJZpK
	 oHAKi444ZRT8TY/7c8SfaFIvT6amVi1927xlIpcH6l1h6+06EL9rHbgQvm3pHx1pkVOrM
	 3d7F2t+N6vjvGpaV9/26vF4Oq4kW4XNV7dFBYWxgqEIxw4dEiL2tsMhAbEnkaYKnGE7X4
	 e7ZZ5+8NsOMHS+ABK8fPlU9tQ1KbQWgycjepTfzhYFd6xCT7Rrh7tpJBrD/0qdccEDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=geekplace.eu;
	spf=pass smtp.mailfrom=geekplace.eu;
	dkim=pass header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=uHuPv492;
	arc=none smtp.remote-ip=5.45.100.158
Received: from zulu.geekplace.eu (zulu.geekplace.eu [5.45.100.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124F3606A32C;
	Thu, 17 Dec 2026 13:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 124F3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=uHuPv492
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=geekplace.eu;
	s=202612; t=1797513141;
	bh=/e4Fr+/DH3M7P7nINGvCj1sZsIOJvSdpOVSo0ovWglY=;
	h=From:Subject:Date:To:Cc:From;
	b=uHuPv492+V+yeAhEYovK9pJVKWhNGCNoAVTJkLh3EC8tEtPoPebggfc8zrzLoWEme
	 sXBnju18KTYTR/ti6jEhxcw9K/O5/+k27SYzEJAho7QKuVUBUPMb+hkVfBEDKGZ3o5
	 VoWccS0AsHYA+VXZZ24YCR9vj+cpz+vweEDXj5U8zs8VymD00/um+dLKY+QFeRhMnD
	 vtTdShJNKYv0jy9uVsW7LR20GM9t+UnrP/1ZrhKceZq2Z0nb3yKqKOEanOV/nZowqW
	 pqnQ/el7XFduky7XfC7WKdNTvLJ/XgELvvcylFBwCPnZocOkVL2ZTF0Ws+dHQO1POl
	 TT3YibB0VDMeA==
Received: from neo-pc.sch (unknown [IPv6:2001:4090:a245:86a3:34fb:50ff:feac:591b])
	by zulu.geekplace.eu (Postfix) with ESMTPSA id 61DA84A002E;
	Thu, 17 Dec 2026 14:12:21 +0100 (CET)
From: Florian Schmaus <flo@geekplace.eu>
Subject: [PATCH v2 0/2] ext4: fix data loss when reading during inline data
 conversion
Date: Thu, 17 Dec 2026 14:12:17 +0100
Message-Id: <20261217-ext4-inline-readpage-v2-0-55c33154d563@geekplace.eu>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALHfI2sC/4WNQQ6CMBQFr0K6tqYtCOLKexgWpX3AV1NICwRDu
 LsFD+ByknnzVhbgCYHdkpV5zBSodxHUKWGm064FJxuZKaFyqUTKsYwZJ/cmB+6h7aCjkwlxlYU
 pMsiUxeng0dByZB/Vj8NUP2HGvbUbHYWx95/jd5a79+dillxwaW1eIi+bS1rfW+A1vLXBGROrt
 m37Aqa9lorNAAAA
X-Change-ID: 20261203-ext4-inline-readpage-400817c74e13
To: Theodore Ts'o <tytso@mit.edu>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Tao Ma <boyu.mt@taobao.com>
Cc: linux-ext4@vger.kernel.org, Florian Schmaus <flo@geekplace.eu>, 
 =?utf-8?q?Ulrich_M=C3=BCller?= <ulm@gentoo.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2185; i=flo@geekplace.eu;
 h=from:subject:message-id; bh=0a4buDMLcJUSmRIdxYrxRYOXreJKoKWaF2F2345d5iM=;
 b=owGbwMvMwMWoZLn8xddWhSDG02pJDNnK97d8fnvAKf+squO2u3VSNz1XhbhP5J+zjSOpb8We9
 tX8i3NtOxnXszAwcjHMFFNkmV7KOt9K8c7D7Ce/18EMYmUCmSIt0sAABCwMfLmJeaVGOkZ6ptqG
 eoZAho5RPEROj0Ejs7i4NLVIN62gyCEvvySxJDM/r1gvvyA1ryC9QC8tM60kIyO/qDgVaIReXmq
 Jpbm5qYGppZuxo5Ghi7OroZmTq4mbk6OrkZGxpaO5q4WbqYWpkYGpEQMXpwDMNbZp7P8zPmypLo
 tUV1m3pf2Po6zAtbSHqxYJTuXqlQ0OOeRzOunv3gvVF0oWhju9vCvV9+eQkFDZzdsylZOCZSybZ
 W2+7xW34V631+Hi1KD/+a+sRHeaXhQ30njE9Kq1x6LKm53nfHjZxTOvWMTStwZXVGlyygV6JzZ+
 FUkr1lp+Rlp7cbqUU9SWq1tZWJVmva9I/e4ZrmpwU3DlTc2u8Jun38Un5kSe/prNN/+mpPwVV46
 eRS+Dyk/tcIvcbs7NNX/R9N281ZqFF1ZLeU4//DDOcdmW9JUd4T8m8c8pCJvtcV034N4Omwulth
 Ei/YbnmyfKfnj9bAXv6Ys7uVm8xJ9M6Z0+23BvKVsJt8N67VdK1wE=
X-Developer-Key: i=flo@geekplace.eu; a=openpgp;
 fpr=1357B01865B2503C18453D208CAC2A9678548E35

Ulrich reported that on ext4 with 1 KiB blocks and inline_data, files
written with many small writes can end up with NUL bytes at the end [1].
Gentoo's portage ran into it once Python 3.14 started to read files with
a larger buffer.

After a delalloc conversion of inline data, ext4_readpage_inline() keeps
handling reads until writeback, and it zero-fills folios that already
hold written, uptodate buffers. Patch 1 fixes this and is tagged for
stable. Patch 2 adds a KUnit case for it. It is not tagged for stable,
as the inline data KUnit tests are new in 7.4.

Tested on 7.4-rc5 with files written as in the reproducer from patch 1
and read back through read(2), mmap, splice and sendfile. Without the
fix, all of these return NUL bytes, and the zeroes end up on disk. With
the fix, none do. All 562 ext4 KUnit tests pass, and the new case fails
without the fix.

[1] https://lore.kernel.org/ucxrjwzcv@gentoo.org

Signed-off-by: Florian Schmaus <flo@geekplace.eu>
---
Changes in v2:
- Patch 2: hold a reference to the buffers while checking them, as
  ext4_readpage_inline() unlocks the folio and reclaim could free
  them (Sashiko)
- Collected Reviewed-by from Jan
- Link to v1: https://patch.msgid.link/20261203-ext4-inline-readpage-v1-0-1dd69e69f53b@geekplace.eu

To: Theodore Ts'o <tytso@mit.edu>
To: Andreas Dilger <adilger.kernel@dilger.ca>
To: Baokun Li <libaokun@linux.alibaba.com>
To: Jan Kara <jack@suse.cz>
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: Zhang Yi <yi.zhang@huawei.com>
To: Tao Ma <boyu.mt@taobao.com>
Cc: linux-ext4@vger.kernel.org

---
Florian Schmaus (2):
      ext4: don't zero uptodate buffers in ext4_readpage_inline()
      ext4: test that ext4_readpage_inline() keeps uptodate buffers

 fs/ext4/inline-test.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 fs/ext4/inline.c      | 40 +++++++++++++++++++++++++++++++++++++---
 2 files changed, 79 insertions(+), 3 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-ext4-inline-readpage-400817c74e13

Best regards,
--  
Florian Schmaus <flo@geekplace.eu>

