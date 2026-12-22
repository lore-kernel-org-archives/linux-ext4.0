Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938166;
	b=2nX3dm6m5xZVzpmV6/0LvpMfx1vtf+kADFbRKsQJfwOJPy416tnNi4XTTyBcbfvl+axF
	 7wrImwku1FeenwZ2r6zp4rb0ujIcQ13yMvwRcCzVYWla/V+qJ4Z5Rh6NknV4wstkfxMZJ
	 6oqTJkhlrNIeiTL6SOkhlhuXO3J0HnJ8kjBkhl8n6V/NCZPQYMcSowt/M1OPVqsT3Jgtr
	 UZJgk2h1Woh3CY8gL73TOgev6AQrEPaX0WdGTCm5AO9vhDcI36ayLjNj3YW/C3UoXoJlN
	 YSz+bUrbAxUrwofLv7FimPdobHD1A9RhWfVNjCVqyTKj+3xxh8AueP3+i9PIhneBazw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938166;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=dpRBLYTqmDoe9trbb6Yyxo3cOThtKAsSe+9d+C7fqSQ=;
	b=CRzoLnjhRZYu7eM7/zoEemwQnp1W9B6lLlWh7Y2LWwg2XHaIw+2uMmo0hCU84J8nnDyb
	 8a7lxOtfVSzq40G91N9axyS8oCEcAPSq5vmBRtsaTjHi8jf9yB3+M/mr6ZkHzilPmdwlS
	 KdTrkv0K15lGAs5e7ZxbgvZ8nCbbtrkPHPP1wR3JFWV+X2rukhcQfsAu9W9wwOBFwvtkA
	 TLbIWKY9wWV2N0POU0T2TfWgfRtZeJadCZBG+PWkyHnjPrsDfUsIVw6L6srhw7MV+X82x
	 tG7a1dChoWa7YAf1U9zfwublIIJkoCpZfei3xlKkpk2LO+9wNKomOthR5X6ZKfZ+tuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hKm0ZJGB;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40300606A334;
	Tue, 22 Dec 2026 11:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40300606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hKm0ZJGB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=dp
	RBLYTqmDoe9trbb6Yyxo3cOThtKAsSe+9d+C7fqSQ=; b=hKm0ZJGBn8cGIAGfgi
	NOCZEdMhqUsrc3DgLYhKQ8UOFtWjV7e+58exjjFsXsWMH6jVQcLUgklknV+6QVx2
	MuuOego2jSkHGNwV11LRTveQ0YxZ2ZD0GNjNNbFQxfeBpja3TTfXlOETMt1XJD0d
	aZKtnTnzY4dS3QTdGuL5nzghU=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wB3VRHGWyprC8oMQg--.63098S2;
	Tue, 22 Dec 2026 19:15:18 +0800 (CST)
From: shaos <shawnq1@163.com>
To: linux-ext4@vger.kernel.org
Cc: Shawn Shao <shawnq1@163.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-fsdevel@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>,
	fsverity@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] ext4: verify hole ranges in mpage reads
Date: Tue, 22 Dec 2026 11:15:17 +0000
Message-Id: <20261222111517.216640-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222111501.216609-1-shawnq1@163.com>
References: <20261222111501.216609-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wB3VRHGWyprC8oMQg--.63098S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AryrGFWrWF1xZr1rGrWrAFb_yoW8Zw1rpa
	9Ygas3GFZ5W34xCws7XF1vvryrGa4rCr4UGF97Xw13ZFy3Xa18GasFga4Y9F4jqrZ7Xa4S
	qrs8tFy7XF1UA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piNzVUUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwdte2sqW8fW-QAA3o

From: Shawn Shao <shawnq1@163.com>

ext4_mpage_readpages() zero-fills the suffix of a folio after finding a
hole. When mapped data precedes the hole, the bio covers only the mapped
prefix and the zero-filled suffix is not verified against the fs-verity
Merkle tree. This affects ext4 when the filesystem block size is smaller
than PAGE_SIZE (supported since v6.3), or when large folios are enabled
(new in v6.19).

Submit a pending bio before synchronous verification, then verify the
zero-filled suffix before completing the folio. This also keeps the
all-hole case covered by the same range check.

Fixes: db85d14dc5c5 ("ext4: allow verity with fs block size < PAGE_SIZE")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Verify the exact hole range and submit the pending bio before the
  synchronous verification.

Tested: Five-image x86_64 QEMU run with 1 KiB ext4 blocks. A tampered
tail-hole read returned EIO; clean and valid sparse controls succeeded.

 fs/ext4/readpage.c |   16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/fs/ext4/readpage.c b/fs/ext4/readpage.c
index c7b6cdb2e1243..06db84ceccd09 100644
--- a/fs/ext4/readpage.c
+++ b/fs/ext4/readpage.c
@@ -252,11 +252,19 @@ static int ext4_mpage_readpages(struct inode *inode, struct fsverity_info *vi,
 			}
 		}
 		if (first_hole != blocks_per_folio) {
-			folio_zero_segment(folio, first_hole << blkbits,
-					  folio_size(folio));
+			size_t hole_offset = (size_t)first_hole << blkbits;
+			size_t hole_len = folio_size(folio) - hole_offset;
+
+			/* Any bio below only covers mapped blocks. */
+			if (vi && bio) {
+				blk_crypto_submit_bio(bio);
+				bio = NULL;
+			}
+			folio_zero_range(folio, hole_offset, hole_len);
+			if (vi && !fsverity_verify_blocks(vi, folio, hole_len,
+							  hole_offset))
+				goto set_error_page;
 			if (first_hole == 0) {
-				if (vi && !fsverity_verify_folio(vi, folio))
-					goto set_error_page;
 				folio_end_read(folio, true);
 				continue;
 			}

