Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821794;
	b=T3aDInDnpjG/uyQHXqyw9KSDVGxRNdQmmWaWW0Ov+jlHZJJALSTi3KXSn/UWqIhFLMz8
	 pgwCs/+60JZvJ5oflWB20hGHDHHRgnjl1aPqzW5UNZ6baJ/mADgjjRNfaqYxbsJ0B6kUU
	 L1QAyIHtS8RKNO/CTXs02PKXzbfY2knIrCHqm/cj7TslCBEllYljM2xy3zRT0FmPD2U6l
	 Cqe22XNNeSnV1OEZanJeS5iAUk/jlLbWOm04Y+cxUkYD2JRByx2Rqu4a8RkVPVPovQQrg
	 OH4EPM9/yPY2oW2wGcLE7jkizh+t2qdIA+lNkVgHISDMIMa47IMu1h4Au4goZ1FvXjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W34Le+fAkKOVr+9Zyr7x8CSg4E3k34xRwuDhxjlbdAI=;
	b=fIu1RQafAoIMmeJaG1aooVurtOSRXyM9sNB+lHAU/n2KfvCRg548qZ1saHbcBfw6T7Q9
	 qL/rUc143N4yx9/s+5vETi8MYF5g5bZyUaQfb14ngmYw04pw1T7ANvBJzgj1V4jtLZHrb
	 aFdk/MkomHq20n6dg8VjSd+nQKT9DOtro3b04hKWCfnFzPUVJH7FzxHgrXTWC+s1gBowJ
	 JwBaJ3dcYQsZG3Y5hAskW+eFnsHLF7zlARPCoummiroKTDGIjSEa05Y8o1QLJ91mzRZ/9
	 9LblbQKhSSB0wkOC7KkeufZ5XDIJYpQvshX0kPg3wHgfrkkVgGMtZF2TPffO0IMGs7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZE5Z2cE;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A26606A692
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 16:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A26606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZE5Z2cE
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so7038468f8f.3
        for <linux-ext4@vger.kernel.org>; Fri, 01 Jan 2027 08:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821793; x=1799426593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W34Le+fAkKOVr+9Zyr7x8CSg4E3k34xRwuDhxjlbdAI=;
        b=VZE5Z2cEz4v7MPuWt2di3YS5a9im50Q2GnMHW7n6UdDGAOgULSYT5b6IW84ZOoaiij
         MPOOwKGMxXK0dzLQeMlo6eqlzTqk80kKals6/e3LVTw6Ze8a3yltjpme1dWxV1uE3N1N
         3RTEuXb0BsUSF0LZY6udsRNZz4+tsBiy0+N36+A01txh7cqbX3yQCLhnD/mAx+HtsQ+t
         ss7n2GXXyhzfEXdOYNrNRRnkvJUehw6ZeSTftRUv97gESpkp6wTFLQZFToRI8kEB2f74
         VA/wwXAwZ7Q3i2TyXvFLN84fXVl/AfV8DwKmjHh2w5Oi7YJuZj1Ulkkd8JQgXVKPDmjX
         doBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821793; x=1799426593;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W34Le+fAkKOVr+9Zyr7x8CSg4E3k34xRwuDhxjlbdAI=;
        b=ZXyuQCteSNKp6AhiZQd7sZGrhMchDO/saITpaMULlBEq/DkkmvvOT3dw9N/2HzVhxK
         UANGRE5C2hQOcjtAj/jK7VL4phVv1HwJ7MBZ4qjZ7qqUc8Xo5xPhoR3ZCmNuevC+9TfU
         p7U482KfBp1CXCOU/xiyDAwPVLjjPpVIMTnXBQ+lXeStaSBS/nUhKGmwCYn0m2YfKIiO
         olc4tADduo40bX6bZmS/nD5S2sT+XwcTo9i3XBU0tRHALkfknNyMYbL6MHsTAyiI1cmi
         CuWj/S+H9NUCQalTPRXeqdxhR7rCblvNgDLH4ZAPAUa0ri64fjTQCk848800TEjjIKec
         /c1w==
X-Forwarded-Encrypted: i=1; AL+hErGk8Wp7fPuTC3almANTslFrlHdvGjmdwEyyFui3QInNGAoVaqf0773dtdCHONAgb50RcEWGd2FdrKwc@vger.kernel.org
X-Gm-Message-State: AB4q+uH7yozZ71OiC8Mi+7a0U+92m/9PotTv+leM8szCQBhR8SCz93yA
	6M0hrrza6zh5HXTZgC+Z+7EFxUqtTiusilm2b2/7VhtmQCWokkFVNyI0
X-Gm-Gg: AZFdTZeTYi/eYSrQARhSRb9rLdEdA6AnyF0W+WSzL2M1GdLt6gz5lZRuy2Wg6KNuCGX
	NJTrFv65zeNQFin5oX9X6VXMq+5LFPJHUDfFCfM2SZjMIbZlXLSoR9SlR8RSCdJAlvZ+isZd/Zz
	vZd5vWcQDhI5h7i7VUqKJCvyOHqEluybb1f9PSC/2jl1r1N+gZhFehZPGhLyHLSc4Z5mu4/Ktkg
	RezWZMOWgv78sautfW30OUwditKPbrhDsPTwfkDo5QiMzlBYIEz/cMuEzTJgc+q/nVHApz8sHjK
	lCAx+LN/ZfoQt9mpXzmt71LVcBpaEllbltok3wLaeMBPZCSMs3/2e5Zj6vi4oPeMUy673g7aPoR
	+kh+8ojrxN9IXuq+Q0RjEcllpVqDSK6SrPv/LMCODR4Et33zzrzZBGgPayw1L7ABeNh7YEDfXJa
	tihDNJedD82nFeutdOh3fbzv+TxG0sBf0F2hOKC+0kkBUNCJ6M0j1X/FotArAw0z7gRCYTSRW5F
	kqe/KLsE2h0smNjZwuIYpK1+ARabRkUiVjzpM53WNos6qzXsFxbvPuPogFjfqpKARjZM38Fc7S+
	syHwSE4CStX0A0fRX5fZuaUR4OE9v0QfM4s2eH71IjLHoN9LK8Mzbd2t9kOJDKg=
X-Received: by 2002:a05:6000:240f:b0:4f1:5c53:aceb with SMTP id ffacd0b85a97d-4f15c53af0cmr35294038f8f.44.1798821792663;
        Fri, 01 Jan 2027 08:43:12 -0800 (PST)
Received: from LENOVO.localdomain ([185.81.140.122])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm59811226f8f.18.2027.01.01.08.43.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:43:12 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Jingbo Fan <fanjingbo1@gmail.com>,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] ext4: zero stale pagecache data over a hole when zeroing the EOF block
Date: Fri,  1 Jan 2027 18:43:04 +0200
Message-ID: <20270101164304.472307-3-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101164304.472307-1-karimjobeily@gmail.com>
References: <20270101164304.472307-1-karimjobeily@gmail.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a file grows, ext4_block_zero_eof() zeroes the part of the old EOF
block that lies beyond EOF. If that block is a hole or a clean
unwritten block, ext4_load_tail_bh() returns NULL and nothing is done,
as there is nothing to zero on disk.

With blocksize < PAGE_SIZE the folio can still hold data in that range:
a store through a shared mapping beyond EOF can land in any block of
the folio that straddles EOF, and a later truncate can move EOF into
such a block without allocating it. pagecache_isize_extended() only
zeroes up to the new EOF, so the rest of that block keeps the stale
data. The next size extension makes it file content, and it reaches
the disk once the block is allocated:

	pwrite(fd, buf, 1000, 0);		/* 1k blocksize */
	p = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	memset(p + 1000, 0xee, 3096);
	munmap(p, 4096);
	ftruncate(fd, 3500);
	ftruncate(fd, 8192);
	pread(fd, buf, 4096, 0);

Bytes 3500..4095 read back as 0xee instead of zeroes. The same happens
when the second extension is a write or fallocate() beyond EOF.

Zero the range in the folio in that case. Nothing has to be written,
so the buffer is left alone and did_zero is not set.

Found with a randomized file operation tester that compares every read
with an in-memory model and stores data beyond EOF through mmap, run
on User Mode Linux; the sequence above was reduced from its failures.
An AI coding assistant (Claude) was used to write the tester, to
analyse the failures and to prepare this patch.

Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
No Fixes tag: I could not pin this on one commit.

"[PATCH -v2 27/32] ext4: zero dirty EOF folio tail before raising i_size
in ext4_setattr()" (20261119191719.1943298-28-tytso@mit.edu) zeroes the
folio from the old to the new EOF in ext4_truncate_up(). That is the
same folio, but not this case: here the stale data lies beyond the new
EOF of the first extension, in a block that is a hole, and it is the
next extension that exposes it. The two do not conflict as far as I can
see; I have not tested them together.

Not covered: inodes on the iomap buffered path (buffered_iomap).
ext4_block_iomap_zero_range() ends in iomap_zero_range(), which skips
holes in the same way, and the sequence above still fails there. The
other place to do this would be pagecache_isize_extended(), whose
zeroing sits behind the early return for a block that ends at a page
boundary; that would cover both paths. Tell me which you prefer and I
will send it.

 fs/ext4/inode.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b001..69c2d8872 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4740,9 +4740,11 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_set_aops);
  *
  * Return the loaded bh if it actually needs zeroing - in written, dirty
  * unwritten, or delalloc state. Return NULL if it's clean (i.e., a hole or
- * a clean unwritten block).
+ * a clean unwritten block). In that case the range is zeroed here in the
+ * folio, if it is uptodate, and nothing needs to be written.
  */
-static struct buffer_head *ext4_load_tail_bh(struct inode *inode, loff_t from)
+static struct buffer_head *ext4_load_tail_bh(struct inode *inode, loff_t from,
+					     loff_t length)
 {
 	unsigned int offset, blocksize, pos;
 	ext4_lblk_t iblock;
@@ -4783,13 +4785,18 @@ static struct buffer_head *ext4_load_tail_bh(struct inode *inode, loff_t from)
 		if (err < 0)
 			goto unlock;
 		/*
-		 * It's a hole or a clean unwritten block - nothing to do.
-		 * Note that a lookup-only get_block (without
+		 * It's a hole or a clean unwritten block - nothing to do on
+		 * disk. Note that a lookup-only get_block (without
 		 * EXT4_GET_BLOCKS_CREATE) never sets BH_Mapped for clean
 		 * unwritten extents.
+		 *
+		 * The folio can still hold data in this range that was
+		 * stored through mmap beyond EOF, so zero it in memory.
 		 */
 		if (!buffer_mapped(bh)) {
 			BUFFER_TRACE(bh, "still unmapped");
+			if (folio_test_uptodate(folio))
+				folio_zero_range(folio, offset, length);
 			goto unlock;
 		}
 	}
@@ -4818,7 +4825,7 @@ static int ext4_block_do_zero_range(struct inode *inode, loff_t from,
 	struct buffer_head *bh;
 	struct folio *folio;
 
-	bh = ext4_load_tail_bh(inode, from);
+	bh = ext4_load_tail_bh(inode, from, length);
 	if (IS_ERR_OR_NULL(bh))
 		return PTR_ERR_OR_ZERO(bh);
 
@@ -4849,7 +4856,7 @@ static int ext4_block_journalled_zero_range(struct inode *inode, loff_t from,
 	if (IS_ERR(handle))
 		return PTR_ERR(handle);
 
-	bh = ext4_load_tail_bh(inode, from);
+	bh = ext4_load_tail_bh(inode, from, length);
 	if (IS_ERR_OR_NULL(bh)) {
 		err = PTR_ERR_OR_ZERO(bh);
 		goto out_handle;
-- 
2.43.0

