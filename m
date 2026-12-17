Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.45.100.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513146;
	b=B+2ymzHP+0AFsR45dq1oEiA2Qu5lU6PV/CC2wGJ5J+K+g6H63KuKwYca0zbkiMQgKNCw
	 RZs24jmrv5fOnQud4ZoWa3OmOOWu+5FezIWtEJ6+dlgJL/HFpSVfaN7BAAPo5m2p8gu3j
	 0m2IPE0Q/X+AvwCbJdv7au/z1uyZgDq7uik9ssCQEBMiXH/QNx4jXSbtkZ7y3gASUk8ci
	 EYpNbF9mHziL0EAkzFr5efMuhCL3pLoRZjfgtSDo5VHnsr7lEd4xU5EHkUZW0GCPoRhmV
	 8Vd0Gv0Pds9w91Jaod9E77F2WJDZj1INKdLpqv0i2TzdD0fd/l9X6RnODC3Ski5nGLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513146;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+HH6IQtK5yMnFrKnO68K2cXn3vabzZ4+ZverB2HF7vc=;
	b=YcmZu0Scc1qXjGwJpqkxkBLeaTZWVv44g/DK95CPNPxOZ3hPRQxXSaKpgtpXdauYuqRH
	 UvVvi8uQqKRrrSrw6gWKT+Daj+3Yr31Xi3cSFinubNSrYPyW6m3oKKrgGDIpwNH+rZohn
	 gGv+XGaC3kO8cRqX2DnCvenRtI2LpV2IWi+3YkUKnca+rf4nbW3pX8f1QSnoXfQH+uP91
	 2GBMWcnJWWcU2dYK3HjcWSYdRMokmuDwGqvb1zhk0yIHiGm84SYlC3YOK5Wni1hX+m0ox
	 6Iywg0EsAY0StcT6TGZMJTRvSqtI+rK2GZVgZcrKqECLHOUlFk8I2dYd92Dt2sXaP6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=geekplace.eu;
	spf=pass smtp.mailfrom=geekplace.eu;
	dkim=pass header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b="NgXZZy/u";
	arc=none smtp.remote-ip=5.45.100.158
Received: from zulu.geekplace.eu (zulu.geekplace.eu [5.45.100.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124D3606A329;
	Thu, 17 Dec 2026 13:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 124D3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=NgXZZy/u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=geekplace.eu;
	s=202612; t=1797513142;
	bh=+HH6IQtK5yMnFrKnO68K2cXn3vabzZ4+ZverB2HF7vc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=NgXZZy/ur8yWnNfzuyx6dofgNYB+rs/kscDhgWFb8c5xgA98m28RgMww0ipfWveF2
	 g/x/I+TigCkaGO4fseN5a/mTTVJtnAykuNwUAF25oKCFD/F2SAk/OPXbG+b2UU4SrM
	 IUK+v/b+wF4NV6kprsH9Cf/+My9sz3DQ0rDTa4L9MB8+CKvaOJBW4ELvUVL03GeYwu
	 OiEbKP7hOg9nULjjhI95vcgdLOmww0MGGjnXi6MxTdavrSmRPHHLG7i2pgk7y2+9iM
	 b4/QOi+iJUMI6xX1KymaAw+8paLGT+3A66BPu15yggW/bTy8qjz8S0h3o9kb0pUsMr
	 NASX7Iy/weaIg==
Received: from neo-pc.sch (unknown [IPv6:2001:4090:a245:86a3:34fb:50ff:feac:591b])
	by zulu.geekplace.eu (Postfix) with ESMTPSA id BE3694A00C0;
	Thu, 17 Dec 2026 14:12:21 +0100 (CET)
From: Florian Schmaus <flo@geekplace.eu>
Date: Thu, 17 Dec 2026 14:12:18 +0100
Subject: [PATCH v2 1/2] ext4: don't zero uptodate buffers in
 ext4_readpage_inline()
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-ext4-inline-readpage-v2-1-55c33154d563@geekplace.eu>
References: <20261217-ext4-inline-readpage-v2-0-55c33154d563@geekplace.eu>
In-Reply-To: <20261217-ext4-inline-readpage-v2-0-55c33154d563@geekplace.eu>
To: Theodore Ts'o <tytso@mit.edu>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Tao Ma <boyu.mt@taobao.com>
Cc: linux-ext4@vger.kernel.org, Florian Schmaus <flo@geekplace.eu>, 
 =?utf-8?q?Ulrich_M=C3=BCller?= <ulm@gentoo.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5263; i=flo@geekplace.eu;
 h=from:subject:message-id; bh=t5wXPoT/C3kuwCsYylMNo8PI73glOokfHqHPMghTSgo=;
 b=owGbwMvMwMWoZLn8xddWhSDG02pJDNnK97eG/JAzi2STZFledfnume8SEtv/6rG7VN/ICu2cb
 zfr6XvOTsb1LAyMXAwzxRRZppeyzrdSvPMw+8nvdTCDWJlApkiLNDAAAQsDX25iXqmRjpGeqbah
 niGQoWMUD5HTY9DILC4uTS3STSsocsjLL0ksyczPK9bLL0jNK0gv0EvLTCvJyMgvKk4FGqGXl1p
 iaW5uamBq6WbsaGTo4uxqaObkauLm5OhqZGRs6WjuauFmamFqZGBqxMDFKQBzzSsd9v/V+S07Pk
 W1aumFJCX6XTig/57J+9KrC8e3unNcjPXhrb6aJ7DM8UGjhtHbQxf9fm7cv5O75M/ymb/CFpbVi
 kev/TY9eCnbip8Cq452d1VYsJhKNy0UWPLlxIb3C9wqrvuxWWhFH+6xrX8lfevPUYZjCfdvXHly
 p+bSHKlzOaU3enSX2fOJ2b7Tsk3evP/K3sxvRjIl29S0guQyOTQkKmZ7iOR5dIlf4o2K/jgr191
 LZfGU7Tfflq/ID32smCU2Z0uWmweHUf8H2dUh8okbpjsvYBT7rZ2zsU3Q9PHBTnl/ncksileWBy
 /Kd7WLulzTEJ8XbRu/+m6OTPy867GWt8XrVKVfX/Z5xziNZbXkIwA=
X-Developer-Key: i=flo@geekplace.eu; a=openpgp;
 fpr=1357B01865B2503C18453D208CAC2A9678548E35

When a file with inline data outgrows the inode, ext4 with delayed
allocation moves the data out of the inode in two steps, and the second
step only happens at writeback. If the block size is smaller than the
page size, such as 1 KiB blocks on x86, reading the file between the two
steps can replace freshly written data with zeroes, which writeback then
puts on disk.

The first step, ext4_da_convert_inline_data_to_extent(), copies the
inline data into the first folio and clears EXT4_STATE_MAY_INLINE_DATA.
The inline data itself and EXT4_INODE_INLINE_DATA stay in place until
the second step, when writeback calls ext4_destroy_inline_data(). Until
then, ext4_read_folio() hands every folio to ext4_readpage_inline(),
which assumes that only the first folio can hold data and zero-fills any
other folio that is not uptodate.

If the block size is smaller than the folio size, buffered writes that
fill a folio only partially leave the written buffers uptodate, but not
the folio. The last folio of a file written with small appending writes
is a typical example. Reading such a folio through ->read_folio() before
writeback replaces the written data with zeroes and marks the folio
uptodate. The folio is still dirty, so writeback then puts the zeroes on
disk as well.

Whether a read hits this depends on how it accesses the folio. read(2)
copies a range that lies within uptodate buffers directly, see
->is_partially_uptodate(), but calls ->read_folio() if the requested
range reaches into a buffer that is not uptodate, even one past EOF.
Page faults and splice, e.g. sendfile(2), always call ->read_folio() for
a folio that is not uptodate. With 1 KiB blocks and inline_data, a file
created with a few small writes and read back in one go loses its tail.
This prints 904 instead of 0:

  # mkfs.ext4 -b 1024 -O inline_data /dev/vdX && mount /dev/vdX /mnt
  # python3 -c '
  import os
  fd = os.open("/mnt/f", os.O_WRONLY | os.O_CREAT | os.O_TRUNC)
  for i in range(50):
      os.write(fd, b"x" * 100)
  os.close(fd)
  fd = os.open("/mnt/f", os.O_RDONLY)
  print(os.read(fd, 65536).count(0))'
  904

Gentoo's portage hit this once Python 3.14 started to read stdin with a
128 KiB buffer (Gentoo bug #987733): bash had written the ebuild
environment with many small writes, Python read it back with a tail of
NUL bytes, causing bash to refuse to source the result.

Fix this by zeroing only the buffers that are not uptodate and marking
them uptodate, leaving the others alone. As long as the inode has inline
data, no data blocks are allocated to the file, so a buffer that is not
uptodate is a hole. Folios without buffers are zeroed as before.

Fixes: 9c3569b50f12 ("ext4: add delalloc support for inline data")
Reported-by: Ulrich Müller <ulm@gentoo.org>
Closes: https://lore.kernel.org/ucxrjwzcv@gentoo.org
Closes: https://bugs.gentoo.org/987733
Cc: stable@vger.kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Florian Schmaus <flo@geekplace.eu>
---
 fs/ext4/inline.c | 40 +++++++++++++++++++++++++++++++++++++---
 1 file changed, 37 insertions(+), 3 deletions(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index acdc65ce4796..d5d42b288c64 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -558,6 +558,39 @@ static int ext4_read_inline_folio(struct inode *inode, struct folio *folio)
 	return ret;
 }
 
+/*
+ * Zero the parts of a folio beyond the inline data that are not uptodate.
+ *
+ * ext4_da_convert_inline_data_to_extent() leaves the inline data in place
+ * until writeback, so buffered writes may already have put data into this
+ * folio. With a block size smaller than the folio size, a folio that was
+ * only partially written is not uptodate, but the buffers that were written
+ * are, and they hold the only copy of that data, so keep them. All other
+ * blocks of the folio are holes: as long as the inode has inline data, no
+ * blocks are allocated for it, so they read as zeroes.
+ */
+static void ext4_inline_zero_folio(struct folio *folio)
+{
+	struct buffer_head *head = folio_buffers(folio);
+	struct buffer_head *bh;
+	size_t offset = 0;
+
+	if (!head) {
+		folio_zero_segment(folio, 0, folio_size(folio));
+		return;
+	}
+
+	bh = head;
+	do {
+		if (!buffer_uptodate(bh)) {
+			folio_zero_range(folio, offset, bh->b_size);
+			set_buffer_uptodate(bh);
+		}
+		offset += bh->b_size;
+		bh = bh->b_this_page;
+	} while (bh != head);
+}
+
 int ext4_readpage_inline(struct inode *inode, struct folio *folio)
 {
 	int ret = 0;
@@ -569,13 +602,14 @@ int ext4_readpage_inline(struct inode *inode, struct folio *folio)
 	}
 
 	/*
-	 * Current inline data can only exist in the 1st page,
-	 * So for all the other pages, just set them uptodate.
+	 * Current inline data can only exist in the 1st page. The other
+	 * pages hold either nothing or data written after a delalloc
+	 * conversion that has not been written back yet.
 	 */
 	if (!folio->index)
 		ret = ext4_read_inline_folio(inode, folio);
 	else if (!folio_test_uptodate(folio)) {
-		folio_zero_segment(folio, 0, folio_size(folio));
+		ext4_inline_zero_folio(folio);
 		folio_mark_uptodate(folio);
 	}
 

-- 
2.56.1

