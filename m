Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.45.100.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292397;
	b=qBZIVnp5PEaIwI6m7UGHjUZg6hz3LkuIl8/FHJQSgVkmXAtZpb9lGuvuz2OloqzhJEvM
	 XirK4QuPZQS4P9a9H+nLO4muKv0iR0wDALNvB9TM2p5z0IhnMP8xtAVk5KAPnW/lCoIjY
	 828joalLt1A0uv1rj6rFQ93bVt5biC9Jol+svwiFg/HF9HiM7tQlYS51uUGyP2l2T0tbT
	 YTf6jr+z3hoZmB6XcUj5h26EDcNp0bsPF24MfvIW0SCZQRQQ/mIKCFATYmlJtxn/pajCm
	 /svEtY5HiqHsl7582IRtBkHD++4lqG9JcPyv6JdmG3EYTANTo34tMfxrdykfuOl/RAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292397;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=APXcHa4hOExB3FI88sr+vR/A9NIVlPk4/NWAuvMT+3E=;
	b=Dz8Xc5s4g0Zs/6GdAWyUAz6GBTqfHsi6Ab+X0OPUYsr1Y3gd+P5ze9Rz6sm7sG086udI
	 zQBIuk9mpbIAVeRgOgL9vJeah0vS2doxnGuEq+7Hduigowq17poym8D1E19NSwlklF1fC
	 8AG+W5SXAJcTSjUhFS99zklWcoYMSfRSheqtUyIfy9c9DtElk+VpUPEcm6pBTbW5HY6df
	 bzX3lQ5UCMnAktJ6qNgkrfGINiMIs9U1Bn9EM9gW7mTo6tqr7SWT/CdAawkrqCdzGAvKn
	 oB2L7V6DDeC8qVmrwLhvh1JSgmXLwbFYIQQyXs3pOLvEKP4L1ATk0hDsKP60Mcz+eUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=geekplace.eu;
	spf=pass smtp.mailfrom=geekplace.eu;
	arc=none smtp.remote-ip=5.45.100.158
Received: from zulu.geekplace.eu (zulu.geekplace.eu [5.45.100.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F44D606A322;
	Thu,  3 Dec 2026 10:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F44D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=geekplace.eu
Received: from neo-pc.sch (unknown [IPv6:2001:4091:a245:83c3:34fb:50ff:feac:591b])
	by zulu.geekplace.eu (Postfix) with ESMTPSA id B23E24A04E2;
	Thu, 03 Dec 2026 11:06:32 +0100 (CET)
From: Florian Schmaus <flo@geekplace.eu>
Date: Thu, 03 Dec 2026 11:06:29 +0100
Subject: [PATCH 1/2] ext4: don't zero uptodate buffers in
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
Message-Id: <20261203-ext4-inline-readpage-v1-1-1dd69e69f53b@geekplace.eu>
References: <20261203-ext4-inline-readpage-v1-0-1dd69e69f53b@geekplace.eu>
In-Reply-To: <20261203-ext4-inline-readpage-v1-0-1dd69e69f53b@geekplace.eu>
To: Theodore Ts'o <tytso@mit.edu>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Tao Ma <boyu.mt@taobao.com>
Cc: linux-ext4@vger.kernel.org, Florian Schmaus <flo@geekplace.eu>, 
 =?utf-8?q?Ulrich_M=C3=BCller?= <ulm@gentoo.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5225; i=flo@geekplace.eu;
 h=from:subject:message-id; bh=YskmdkfJZ/QjrFWMxuUVus7q5h85Rf6IZ8Uq5UB1gC0=;
 b=owGbwMvMwMWoZLn8xddWhSDG02pJDNmC9uqFIQ2vD3hHzNH87Ht03adj7bvauX8WddyKuPe13
 ff1+l8vOhnXszAwcjHMFFNkmV7KOt9K8c7D7Ce/18EMYmUCmSIt0sAABCwMfLmJeaVGOkZ6ptqG
 eoZAho5RPEROj0Ejs7i4NLVIN62gyCEvvySxJDM/r1gvvyA1ryC9QC8tM60kIyO/qDgVaIReXmq
 Jpbm5qYGppZuxo5Ghi7OroZmTq4mbk6OrkZGxpaO5q4WbqYWpkYGpEQMXpwDMNZJ/OBhWH/t+q3
 E2t0fHqTk/V8/97mB98JfWFo8pZcv6RC8UhHTwX5vt0izwbce2VT57Cz7v3volvrgj/+yUdfNXc
 i9e3fWG9+Cv6y+2TbrwqNdwSsrBX/8nfzqSWBWuW3FKzvbXQl6BuY/PCvLJcl9S/+J44eWK+Nlq
 mS3T5nz5962n23BJ4Z/OnUu89opHrpSwcWRvOmP9ruf9oud2Tgf5jl4Ke9h8uHKFq+yVvIRZGRr
 3jfdvtVqV4WN3vjLwxvv4h7f59h7L1l+T9UZMT5rHsHltcZzFjbBp0xLt3kkenj53h0D5N9X+lf
 VZ384cEuN7f+TNOr8JsVlvNaN/9XCUnVb6s6h1yyPTB1HaPz6yMDZPjwYA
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

