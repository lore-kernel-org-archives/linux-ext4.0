Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906521;
	b=2eRlgd58uczWQ3oj1ZfFCC3UIOgX7qANETuU2x70xx/9gVAIQu3jBAw1LeRFTxBU+ilM
	 ccuZUEhnWDUKNuGNA8be6NEJUntuKv8Ulc3m8W7Ipc66q0B3In5Azrk40HymMPD2Ntbeb
	 R3vIDsITwJbKBU234gSJY2pYLc843wGhzsMqHGcYX1qW1S64PrDry5t0Le5YvOuhM50pv
	 QS96IAvuwwdFvRuInaSjDsOVy8IDGwSVgRl1yQhJsISZriAufoExE9m5mKjbigUKeDIwn
	 kOG7ir5UHMvalu2q8M+YZSYHzn+1vp7eNy5NGci3p3qAR7QsWZPdohfmlUPXzpFQG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906521;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=25lJQWsUMRu1bKE2q9XZFFA0w4KSkk5cFH7BhMVSvYg=;
	b=PPtzs5o0jGidE+zxpoWlCV9X2vbYh3Io/KAIRfsMFKLL3WyBLuiTjW86yHLBxo2D/rtD
	 K6ftyPeL1DtmPCfFhdaqP4+18+Ac3iYLhPjJwGB823200W4PK/AZfuVHlqqOqTm0X/Iut
	 wM/ffBSWNv4rs1Yi6tnqLl4MkLVKdoZH6xhmW//s+2Nw2fPbOaMghyL1Eg/ApmtBYO0ea
	 17PqsK+EtV8WUi8O7n7vLh+iizc87Yt0rPsIU3tFILqrkYT0rALZH57NfrT/+eCTXvFrs
	 digd0fxioK4qDD3PCfnk29KJAmpHMYcA7j7ZZglRC8kG3c/saGxEc/mPNjgEF4jYdkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="BFVo9W/N";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74042606A68D;
	Sat,  2 Jan 2027 16:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74042606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BFVo9W/N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=25lJQWsUMRu1bKE2q9XZFFA0w4KSkk5cFH7BhMVSvYg=;
	b=BFVo9W/Nxu7OXYEms+xxV+3r/QbHKRwxWIL7ICCu94iYrR8IbkluUlo9jnImH+
	syhEb7BlzyXz8DJopsHALqo1hB1dGHTp3NMkZPGWG//W7A5i2wSGjQfgjOg07xa3
	fC/ktxHWFavVimaEEt/golW/sfHBDwg8bVvglJiLJHwPE=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgD3MAiAIjlrlrYGOg--.4966S2;
	Sun, 03 Jan 2027 00:14:57 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: ebiggers@kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	stable@vger.kernel.org
Subject: [PATCH v5 2/2] ext4: verify hole ranges in mpage reads
Date: Sat,  2 Jan 2027 16:14:56 +0000
Message-Id: <20261231052805.1f317030f74e4a38@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231052805.d7c04929a7ec42ef@163.com>
References: <20261231052805.d7c04929a7ec42ef@163.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgD3MAiAIjlrlrYGOg--.4966S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFW3Wr4ftFW5Cr4xJF47Jwb_yoW8Zw15p3
	9ag3Z5GrWrWw1xCan3W3Wqvr1rCa4rCF4UJFy7Zw43ZFy7WF4xGa4DKF1j9F4YqrZ3Wa4I
	qFsxtFyxWF4DJ37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jOhL8UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QHR32s5IoFf6gAA36

ext4_mpage_readpages() can receive a folio with mapped blocks followed by
holes. This occurs when filesystem blocks are smaller than PAGE_SIZE or
when large folios are used. The bio covers the mapped prefix, while the
zeroed suffix can contain in-file data that was not checked against the
fs-verity Merkle tree.

Zero the suffix and verify it when it starts before EOF. Submit any pending
bio before the synchronous Merkle-tree read so unrelated I/O is not held
while verification blocks.

Fixes: db85d14dc5c5 ("ext4: allow verity with fs block size < PAGE_SIZE")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v5:
- Re-thread the patch under the cover letter; the code is unchanged from v4.

Tested: xfstests generic/574 passed on ext4 in x86_64 QEMU with the fs-verity
hole-verification patches applied.

 fs/ext4/readpage.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/fs/ext4/readpage.c b/fs/ext4/readpage.c
index c7b6cdb2e1243..afc30ba42f785 100644
--- a/fs/ext4/readpage.c
+++ b/fs/ext4/readpage.c
@@ -252,11 +252,25 @@ static int ext4_mpage_readpages(struct inode *inode, struct fsverity_info *vi,
 			}
 		}
 		if (first_hole != blocks_per_folio) {
-			folio_zero_segment(folio, first_hole << blkbits,
-					  folio_size(folio));
-			if (first_hole == 0) {
-				if (vi && !fsverity_verify_folio(vi, folio))
+			size_t hole_offset = (size_t)first_hole << blkbits;
+			size_t hole_len = folio_size(folio) - hole_offset;
+
+			folio_zero_range(folio, hole_offset, hole_len);
+			/*
+			 * Verify the zeroed suffix because the bio below only covers
+			 * mapped blocks.  Submit pending I/O before blocking on the
+			 * Merkle tree.
+			 */
+			if (vi && pos + (loff_t)hole_offset < i_size_read(inode)) {
+				if (bio) {
+					blk_crypto_submit_bio(bio);
+					bio = NULL;
+				}
+				if (!fsverity_verify_blocks(vi, folio, hole_len,
+							    hole_offset))
 					goto set_error_page;
+			}
+			if (first_hole == 0) {
 				folio_end_read(folio, true);
 				continue;
 			}

