Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009449;
	b=crJFUURfdNkLVU+Y9d4rbfr/LrPYKQIdDm4Njw50W/YFrnlyr2u4DzL9D6SVBrecydqF
	 M6Kq8WM7ZRI8SYyYwdJZbHJmNswV5p3fJsX9m/h9dBZNk4AlzHZpclo5ObOYbMsT+oJRa
	 OHiKXdn47zdGP1bUaqhWzb166TABVm7PadsyDFRc0rgKsK2gVgldHJGlg/fYu6qCI9uLG
	 jYxuwcMHV2oKj+9GQZN/RYHItWg9sQBH7bGMhcx4gFwjqnrKhQRErEAbReGKPCy5sEHfC
	 iQDqEfEBvyjabpiyUm7W7a/L0GWfMfCJzk4Cd6UIjkRDWsOn+1SbvF6WZh4tQmCT4SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009449;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ptBSiVFB3iUnGeJSID4728FOLiGr+HcSqbN/W0yepCo=;
	b=0Pi7YZGj91tZ4SrhdbNqRPrLhQLXOt/AfGJ1zR5QJacr1KnS/raXaqH95T/NP1IzWyQ2
	 040MBbKg1OQcEsYJsZxVGuP/hpOYmN9tfItPxF6vl1rMZyN5pJ5MaJtWI1cgnzk+YQ0LJ
	 USxbDH8ZY2cnDtSGWs9OvhGluZc3VqUYWtL4UCfIaXpF25XdlEun15wRPwbaSRfuz7beX
	 5ex2vNWIxVgOesg614wCqAh204u/SmvP8Rf5ni0Cfbv5Ujd4kyn1FpdY6qq6sIWw6zeUo
	 qJaLZ7cO1kYeDcU04/AictkHxaJad1Ej8WLdzYewMx4kUmWYyBwa3yLdEuqf5CjcKlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iBa5blE3;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AB060A2600;
	Wed, 23 Dec 2026 07:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40AB060A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iBa5blE3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=pt
	BSiVFB3iUnGeJSID4728FOLiGr+HcSqbN/W0yepCo=; b=iBa5blE3b08fRby5/+
	JUyZhrEj0P8bnGeFLipLu7OLObMZc5Af+H9bXlgHrSl8FSFuAAsOiBNAMbmegJsd
	++tYIUmNg5F5hJoIKzVhrr5y4YmbRRaVTO8RyS5B+o/m6pkYHRs7Wqw5LiOvOysf
	aHrWHUlXTjdj3CRPkFnq4Yt4o=
Received: from shaos.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHwX4+citrTgn5NQ--.2756S2;
	Wed, 23 Dec 2026 15:03:27 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Cc: ebiggers@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] fs: verify holes in block_read_full_folio
Date: Wed, 23 Dec 2026 07:03:26 +0000
Message-Id: <20261223070326.728018-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223070317.727984-1-shawnq1@163.com>
References: <20261223070317.727984-1-shawnq1@163.com>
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
X-CM-TRANSID:PygvCgDHwX4+citrTgn5NQ--.2756S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF4xWF1fGr4rGrWDZF45GFg_yoW8KrWUpF
	9Yka95trs5WFy7Ww10vF1fZr1ftas3Wr4UCFyxJw13XF1kXFnFgryDtw4DWFWUKrnxXa1v
	qFn8KryfWF1UuaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jOZ2-UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0B9RX2srcj8rvgAA3Z

block_read_full_folio() zeroes unmapped buffers and marks them uptodate
without checking their contents against an fs-verity Merkle tree. A later
read can therefore return a hole whose zeroes do not match the authenticated
file data.

For an fs-verity inode whose folio begins before EOF, obtain the verity info
and verify each in-file hole buffer after zeroing it. Leave holes beyond EOF
unverified, and preserve the existing error handling for failed block maps.

Fixes: 4fa512ce7051 ("fs/buffer.c: support fsverity in block_read_full_folio()")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Changes in v3:
- Simplify hole verification to a synchronous per-buffer check while the folio remains locked.

Tested: Full x86_64 bzImage build. In the 1 KiB ext4 QEMU run, a tampered interior hole returned EIO; clean and valid sparse controls succeeded.

 fs/buffer.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/fs/buffer.c b/fs/buffer.c
index 185b076f7fd76..bdb95fdc69b43 100644
--- a/fs/buffer.c
+++ b/fs/buffer.c
@@ -2292,14 +2292,19 @@ int block_read_full_folio(struct folio *folio, get_block_t *get_block)
 	struct inode *inode = folio->mapping->host;
 	sector_t iblock, lblock;
 	struct buffer_head *bh, *head, *prev = NULL;
+	struct fsverity_info *vi = NULL;
 	size_t blocksize;
 	int fully_mapped = 1;
 	bool page_error = false;
-	loff_t limit = i_size_read(inode);
+	loff_t i_size = i_size_read(inode);
+	loff_t limit = i_size;
 
-	/* This is needed for ext4. */
-	if (IS_ENABLED(CONFIG_FS_VERITY) && IS_VERITY(inode))
+	if (IS_ENABLED(CONFIG_FS_VERITY) && IS_VERITY(inode)) {
+		if (folio_pos(folio) < i_size)
+			vi = fsverity_get_info(inode);
+		/* This is needed for ext4. */
 		limit = inode->i_sb->s_maxbytes;
+	}
 
 	head = folio_create_buffers(folio, inode, 0);
 	blocksize = head->b_size;
@@ -2325,7 +2330,12 @@ int block_read_full_folio(struct folio *folio, get_block_t *get_block)
 			if (!buffer_mapped(bh)) {
 				folio_zero_range(folio, bh_offset(bh),
 						blocksize);
-				if (!err)
+				if (!err && vi &&
+				    bh_offset(bh) < i_size - folio_pos(folio) &&
+				    !fsverity_verify_blocks(vi, folio, blocksize,
+							    bh_offset(bh)))
+					page_error = true;
+				else if (!err)
 					set_buffer_uptodate(bh);
 				continue;
 			}

