Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009456;
	b=bTf8230BRTpGM3YZ+x2TQjxsOTUty3Hq3HV+RuhL51uMU/rjZqGO+VuBP0GdbkJr8eJv
	 nO1ZlsheXhfJfKsmdSRAnpQs8lWpBAjtsAEPAFoDqmAb3cFVITosCeaOuVIMFtDO+GyL9
	 W1RwbRuwIIc95wwHreGuQCy6Cb15jZoiy3vUZ4Bgp1JU5HsPfZUOkHYw1wUZLKydmYONR
	 QGO7fMwqSuq6tYj+nFR6wVivp2tU9QZOlidinYKmjH+sFk74d1HkupyhI2NdkAc/G5u4z
	 5+T3JYuFwAsv+0T53T1VI+I6VOYGGaKDW1+NB4uxg1xBnud30ka9cyT9IazwMOVDWNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009456;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=lKIBa+fjICKv6YISc8PL4Hxt/B11M6VjtCpQ8yCr028=;
	b=ppQ1ZUrNw5lfrA4z/nSeCWkONarZJmv/UcvP+L8BnVbl47gleWp2OJuqfqA0t54cISfe
	 N8NVu1iv2zjSEsSANbYqX1Kf3mObQMCJvOImdWkg4JSHhzVc4Sd8E8l42WbNwp8YDydnw
	 fI8GdErxdLZkGdqVvVtK17D+PVk4DHGhunDvyy8y3q0NdwVsmslMigH5EJAzwyUParIqP
	 x5OweSSLsePec/5BX51l5HgsXvSe9F/5LH6SUepQ91hR4HfPpMAsFSBaMMmMyi8U89vzJ
	 WyHwstPO3gqmzF4jW6+2FYgZHr83hARxq21V/ZKAzHS/Q7INaQU+2jgGaOmCz64uq9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W83NUkgu;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0F9606A691;
	Wed, 23 Dec 2026 07:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0F9606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W83NUkgu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=lK
	IBa+fjICKv6YISc8PL4Hxt/B11M6VjtCpQ8yCr028=; b=W83NUkguz8HFvPu7qJ
	LJ6IpFasYdxBoqr337++VJylZBYJKVkHgP/6vVEHftGCzp52vBo0eBmlszRN5MBM
	t+cL5EEiaNdenlMXrVeUpzldygpGObEdnPpdK9sNo+6sBp7PiNYgqXbIm6hA508x
	oL8bsxRxphZ0hu7NKiTb/KS0Y=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAHcglIcitrVVexMg--.32566S2;
	Wed, 23 Dec 2026 15:03:37 +0800 (CST)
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
Subject: [PATCH v3 2/2] ext4: verify hole ranges in mpage reads
Date: Wed, 23 Dec 2026 07:03:36 +0000
Message-Id: <20261223070336.728053-1-shawnq1@163.com>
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
X-CM-TRANSID:PSgvCgAHcglIcitrVVexMg--.32566S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr1Dtr1kCrW7trykCrW7urg_yoW8Zw1xp3
	ySgas5GFW8Gw1xCwsrWF1q9r1rCa48GF4UJFyxZ3WfZFy7WF4xW3WqgFyjvF4aqrZ7Xa4I
	qFsxtFyxWF4UA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jz-eOUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0AlUYmsrckktBAAA39

ext4_mpage_readpages() zeroes the suffix after finding a hole, but its
bio covers only the mapped prefix. The hole can therefore be returned without
verification. A tail hole beyond EOF must not be passed to fs-verity.

Zero the suffix, then verify it only when its first byte is before EOF. Submit
any pending bio before the synchronous Merkle-tree read so unrelated I/O is
not held while verification blocks.

Fixes: db85d14dc5c5 ("ext4: allow verity with fs block size < PAGE_SIZE")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Changes in v3:
- Skip verification when the zeroed suffix starts at or beyond EOF.
- Submit a pending bio before synchronous Merkle-tree verification.

Tested: Full x86_64 bzImage build. In the 1 KiB ext4 QEMU run, a tampered tail hole returned EIO; clean and valid sparse controls succeeded.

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

