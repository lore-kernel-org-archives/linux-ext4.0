Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519444;
	b=e7dy7XuViHhJBbu6JR5wIhWB2Kr/6CTvPUxF9J0UnRBs+fr116bgAimaFhX+7NTW8Aow
	 BTnT7lJuBN7DDljqRrsoWcRQXqQQX7TBQBwOgcXg6kTh07VQREf4byrL56Eb1zf6Mw/Pe
	 cLMKS5CVB5ocRbvPJIv0nPNWS/KbCsFCbHwod93yfoLRWBbzPsFm/ReLAz4hCpWv1y1WW
	 C0QxOK9xjm2Ga4ZqMczX+Z6cZWLqAYytGL5bZ2dJb3kMb6Yh75i1Vtq32EwDZzhSweZMH
	 8jhP2v015wXVtB419hGvgOuTNSAEEF/xLSBZU7NYbcIrCSjn4zM3saLEQpE0fHye/Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519444;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MRo3RWf8fRTYs90yWBhCGVyKx9ldcbIUBMszly9eLSw=;
	b=gvP5OcW2UeBM4incy3qxNkQh7Aqbxirw5TxAQp0BavrtjXLcmIO45qUFHBfn6jPwtc1e
	 FEjLaOdRUx46Wyh/0E9Tp4sqXAafUPKPmFRr3isDcPKvcEO77BBlKIii6p/SsnKh90/VW
	 sIZcxbcT8DEudO/gTfcGJGqSEezzArZvBnZdkGvJQZ6EpHQ3EhGmpLtsyuypiec0Vvg9k
	 lr1Sui5UaFM5uDcDBbHSvyhC1KqF1ULX3JpflNViiQW1CZS807Vl9EEFyz30c5CE1mZ4u
	 e83TrYhKVFnUQ/xuBKq6IxDnOnLQfy6/UGI4GBJo4lesp8deuEgzzsTnaAL7zevOMqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PX+7bPqs;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7A7606A31D;
	Thu, 17 Dec 2026 14:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E7A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PX+7bPqs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=MR
	o3RWf8fRTYs90yWBhCGVyKx9ldcbIUBMszly9eLSw=; b=PX+7bPqs5p0BcssDHm
	18uG9lPF6u9HJ7HphaLrmhXvFTiqvff7mtdvcjx4/9XhMYMh7gGwSinz7VcmZ/sJ
	DPLEcHF3r8kAP4i6y3KmgebdN/+XE+FvGCqnRIA7Jyckp6vPlJQxiqLUj64WvM/I
	Mw0NFoYBtuHsqOFc2pHOXknTo=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3nxcU+CNrk5ywQQ--.27983S2;
	Thu, 17 Dec 2026 22:56:20 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Theodore Ts'o <tytso@mit.edu>
Cc: Jan Kara <jack@suse.cz>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: [PATCH] fs: verify holes in block-backed fs-verity reads
Date: Thu, 17 Dec 2026 14:56:19 +0000
Message-Id: <20261217145619.3923467-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3nxcU+CNrk5ywQQ--.27983S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF1DJry7JF1kWFy8Jry3CFg_yoW5KrW5pa
	95Kas8tw4Fgw1a9FsrCF1vvF1rt3s3WFWUGFyxZw13Xa4UJwsagr1DJayDXFW2grn7XFyS
	qF45GFyUWF1UJa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j5VyxUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzxXm9Gsj+BUBMgAA3e

When a hole follows mapped data in an ext4 folio, ext4_mpage_readpages()
zero-fills the hole but verifies only the mapped prefix submitted in the
bio. When an interior hole is followed by mapped data, ext4 falls back to
block_read_full_folio(), which marks synchronous hole buffers uptodate
without verifying the zero-filled data.

A read can therefore return zeroes that do not match the fs-verity digest
instead of failing with EIO. This violates the fs-verity read contract:
filesystems must verify hole blocks against the Merkle tree.

Verify the zero-filled range in ext4's mpage path and verify synchronous
hole buffers in block_read_full_folio() before marking them uptodate.

Fixes: 22cfe4b48ccb ("ext4: add fs-verity read support")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: x86_64 KASAN baseline and patched builds and five-image QEMU runs on
Linux v7.4-rc7 (0c2bc7e77f8a46125d6da37a048612fe7dd4be24). The test modifies
disposable backing images after enabling fs-verity. On the baseline, tail-hole
and interior-hole tampering both return zeroes successfully. With the patch,
both return EIO and report FILE CORRUPTED. Clean and valid pre-existing sparse
controls still read successfully; mapped-data corruption returns EIO on both
kernels. Both QEMU runs exited successfully without a KASAN report, WARNING,
BUG, or panic.

Reproduction material: https://gist.github.com/shaos26/55694564c1eee657716cfc08bc710997

 fs/buffer.c        | 15 +++++++++++++--
 fs/ext4/readpage.c | 13 +++++++++----
 2 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/fs/buffer.c b/fs/buffer.c
index f951559e7d32c..b89e99c4034ea 100644
--- a/fs/buffer.c
+++ b/fs/buffer.c
@@ -2295,8 +2295,12 @@ int block_read_full_folio(struct folio *folio, get_block_t *get_block)
 	size_t blocksize;
 	int fully_mapped = 1;
 	bool page_error = false;
+	struct fsverity_info *vi = NULL;
 	loff_t limit = i_size_read(inode);
 
+	if (folio->index < DIV_ROUND_UP(inode->i_size, PAGE_SIZE))
+		vi = fsverity_get_info(inode);
+
 	/* This is needed for ext4. */
 	if (IS_ENABLED(CONFIG_FS_VERITY) && IS_VERITY(inode))
 		limit = inode->i_sb->s_maxbytes;
@@ -2325,8 +2329,15 @@ int block_read_full_folio(struct folio *folio, get_block_t *get_block)
 			if (!buffer_mapped(bh)) {
 				folio_zero_range(folio, bh_offset(bh),
 						blocksize);
-				if (!err)
-					set_buffer_uptodate(bh);
+				if (!err) {
+					/* Hole buffers skip bh_end_async_read(). */
+					if (vi &&
+					    !fsverity_verify_blocks(vi, folio, blocksize,
+								    bh_offset(bh)))
+						page_error = true;
+					else
+						set_buffer_uptodate(bh);
+				}
 				continue;
 			}
 			/*
diff --git a/fs/ext4/readpage.c b/fs/ext4/readpage.c
index c7b6cdb2e1243..139c4d9c14233 100644
--- a/fs/ext4/readpage.c
+++ b/fs/ext4/readpage.c
@@ -252,11 +252,16 @@ static int ext4_mpage_readpages(struct inode *inode, struct fsverity_info *vi,
 			}
 		}
 		if (first_hole != blocks_per_folio) {
-			folio_zero_segment(folio, first_hole << blkbits,
-					  folio_size(folio));
+			size_t hole_offset = first_hole << blkbits;
+			size_t hole_len = folio_size(folio) - hole_offset;
+
+			folio_zero_segment(folio, hole_offset, folio_size(folio));
+			/* Verify holes too; the bio below only covers mapped blocks. */
+			if (vi &&
+			    !fsverity_verify_blocks(vi, folio, hole_len,
+						   hole_offset))
+				goto set_error_page;
 			if (first_hole == 0) {
-				if (vi && !fsverity_verify_folio(vi, folio))
-					goto set_error_page;
 				folio_end_read(folio, true);
 				continue;
 			}

